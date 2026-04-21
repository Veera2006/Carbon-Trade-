from flask import Flask, render_template, request, redirect, session, jsonify
import mysql.connector
import os
from werkzeug.security import generate_password_hash, check_password_hash

app = Flask(__name__)
app.secret_key = os.environ.get('SECRET_KEY', os.urandom(32))

def get_db():
    return mysql.connector.connect(
        host='localhost',
        user='root',
        password=os.environ.get('DB_PASSWORD', 'Veer@1008'),
        database='carbon_trade_db'
    )

# ─────────────────────────────────────
# LOGIN
# ─────────────────────────────────────
@app.route('/', methods=['GET', 'POST'])
def login():
    if request.method == 'POST':
        username = request.form['username']        # ← fix this too, was 'root'
        password = request.form['password']        # ← fix this too, was 'Veer@1008'
        db = get_db()
        cursor = db.cursor(dictionary=True)
        cursor.execute("SELECT * FROM users WHERE username=%s", (username,))
        user = cursor.fetchone()
        db.close()
        if user and check_password_hash(user['password_hash'], password):
            session['user_id']  = user['user_id']
            session['username'] = user['username']
            session['role']     = user['role']
            return redirect('/dashboard')
        return render_template('login.html', error='Invalid username or password')

    # GET request — fetch real stats
    db = get_db()
    cursor = db.cursor(dictionary=True)

    cursor.execute("SELECT COUNT(*) AS total FROM project")
    total_projects = cursor.fetchone()['total']

    cursor.execute("SELECT COALESCE(SUM(quantity), 0) AS total FROM carbon_credits WHERE status='available'")
    total_credits = cursor.fetchone()['total']

    cursor.execute("SELECT COUNT(DISTINCT country) AS total FROM project")
    total_countries = cursor.fetchone()['total']

    cursor.execute("SELECT COUNT(*) AS total FROM users")
    total_users = cursor.fetchone()['total']

    db.close()

    return render_template('login.html',
        total_projects=total_projects,
        total_credits=int(total_credits),
        total_countries=total_countries,
        total_users=total_users
    )
@app.route('/reject/<int:proj_id>')
def reject(proj_id):
    if session.get('role') != 'admin':
        return redirect('/')
    db = get_db()
    cursor = db.cursor()
    cursor.execute("UPDATE project SET status='rejected' WHERE proj_id=%s", (proj_id,))
    cursor.execute("INSERT INTO audit_log(action, description) VALUES('PROJECT_REJECTED', %s)",
                   (f'Project {proj_id} rejected by admin',))
    db.commit()
    db.close()
    return redirect('/admin')


@app.route('/admin')
def admin():
    if 'user_id' not in session or session['role'] != 'admin':
        return redirect('/')
    db = get_db()
    cursor = db.cursor(dictionary=True)

    cursor.execute("SELECT * FROM audit_log ORDER BY logged_at DESC LIMIT 50")
    logs = cursor.fetchall()

    cursor.execute("SELECT * FROM leaderboard")
    leaderboard = cursor.fetchall()

    cursor.execute("SELECT * FROM emission_status")
    emissions = cursor.fetchall()

    cursor.execute("SELECT * FROM users")
    users = cursor.fetchall()

    # Projects with verifier info joined
    cursor.execute("""
        SELECT p.*,
               c.company_name,
               v.name AS verifier_name,
               vl.verified_on
        FROM project p
        LEFT JOIN company c ON p.company_id = c.company_id
        LEFT JOIN verification_link vl ON p.proj_id = vl.proj_id
        LEFT JOIN verification v ON vl.verifier_id = v.verifier_id
        ORDER BY FIELD(p.status,'pending','active','completed','rejected')
    """)
    projects = cursor.fetchall()

    db.close()
    return render_template('admin.html',
                           logs=logs,
                           leaderboard=leaderboard,
                           emissions=emissions,
                           users=users,
                           projects=projects)
@app.route('/report', methods=['GET', 'POST'])
def report():
    if session.get('role') != 'admin':
        return redirect('/')
 
    transactions = []
    audit_logs   = []
    from_date    = ''
    to_date      = ''
    report_type  = 'both'
    error        = None
 
    if request.method == 'POST':
        from_date   = request.form.get('from_date', '')
        to_date     = request.form.get('to_date', '')
        report_type = request.form.get('report_type', 'both')
 
        if from_date > to_date:
            error = "From date cannot be after To date."
        else:
            db     = get_db()
            cursor = db.cursor(dictionary=True)
 
            # ── Transactions ──────────────────────────────────────────────
            if report_type in ('both', 'transactions'):
                cursor.execute("""
                    SELECT t.trans_id, u.username, t.amount, t.type,
                           t.description, t.trans_date
                    FROM transactions t
                    JOIN users u ON t.user_id = u.user_id
                    WHERE DATE(t.trans_date) BETWEEN %s AND %s
                    ORDER BY t.trans_date DESC
                """, (from_date, to_date))
                transactions = cursor.fetchall()
 
            # ── Audit Log ─────────────────────────────────────────────────
            if report_type in ('both', 'audit'):
                cursor.execute("""
                    SELECT a.log_id, u.username, a.action,
                           a.description, a.logged_at
                    FROM audit_log a
                    JOIN users u ON a.user_id = u.user_id
                    WHERE DATE(a.logged_at) BETWEEN %s AND %s
                    ORDER BY a.logged_at DESC
                """, (from_date, to_date))
                audit_logs = cursor.fetchall()
 
            db.close()
 
    return render_template('report.html',
                           transactions=transactions,
                           audit_logs=audit_logs,
                           from_date=from_date,
                           to_date=to_date,
                           report_type=report_type,
                           error=error)
 
@app.route('/verify/<int:proj_id>', methods=['GET', 'POST'])
def verify_project(proj_id):
    if session.get('role') != 'admin':
        return redirect('/')
    db = get_db()
    cursor = db.cursor(dictionary=True)

    if request.method == 'POST':
        verifier_id = request.form['verifier_id']
        notes       = request.form['notes']

        # Insert into verification_link
        cursor.execute("""
            INSERT INTO verification_link(proj_id, verifier_id, verified_on, notes)
            VALUES (%s, %s, CURDATE(), %s)
            ON DUPLICATE KEY UPDATE verified_on=CURDATE(), notes=%s
        """, (proj_id, verifier_id, notes, notes))

        # Approve the project
        cursor.execute("UPDATE project SET status='active' WHERE proj_id=%s", (proj_id,))

        # Log to audit
        cursor.execute("""
            INSERT INTO audit_log(user_id, action, description)
            VALUES (%s, 'PROJECT_APPROVED', %s)
        """, (session['user_id'],
              f'Project {proj_id} verified by verifier ID {verifier_id} and approved'))

        db.commit()
        db.close()
        return redirect('/admin')

    # GET — load project details and available verifiers
    cursor.execute("""
        SELECT p.*, c.company_name
        FROM project p
        LEFT JOIN company c ON p.company_id = c.company_id
        WHERE p.proj_id = %s
    """, (proj_id,))
    project = cursor.fetchone()

    cursor.execute("SELECT * FROM verification")
    verifiers = cursor.fetchall()

    db.close()
    return render_template('verify.html', project=project, verifiers=verifiers)
# ─────────────────────────────────────
# REGISTER
# ─────────────────────────────────────
@app.route('/register', methods=['GET', 'POST'])
def register():
    if request.method == 'POST':
        username = request.form['username']
        email    = request.form['email']
        password = request.form['password']
        confirm  = request.form['confirm']
        role     = request.form['role']
        company  = request.form['company']
        country  = request.form['country']
        industry = request.form['industry']

        if password != confirm:
            return render_template('register.html', error='Passwords do not match')
        if len(password) < 6:
            return render_template('register.html', error='Password must be at least 6 characters')

        hashed = generate_password_hash(password)
        db = get_db()
        cursor = db.cursor(dictionary=True)

        cursor.execute("SELECT user_id FROM users WHERE username=%s OR email=%s", (username, email))
        existing = cursor.fetchone()
        if existing:
            db.close()
            return render_template('register.html', error='Username or email already taken')

        try:
            cursor.callproc('register_user', [username, email, hashed, role])
            db.commit()

            cursor.execute("SELECT user_id FROM users WHERE username=%s", (username,))
            new_user = cursor.fetchone()
            new_user_id = new_user['user_id']

            cursor.execute(
                "INSERT INTO company(user_id, company_name, country, industry) VALUES (%s, %s, %s, %s)",
                (new_user_id, company, country, industry)
            )
            db.commit()

            cursor.execute(
                "INSERT INTO audit_log(user_id, action, description) VALUES (%s, %s, %s)",
                (new_user_id, 'USER_REGISTERED', f'New user {username} registered as {role}')
            )
            db.commit()
            db.close()
            return render_template('register_success.html', username=username)

        except Exception as e:
            db.rollback()
            db.close()
            return render_template('register.html', error=f'Registration failed: {str(e)}')

    return render_template('register.html')

@app.route('/logout')
def logout():
    session.clear()
    return redirect('/')

# ─────────────────────────────────────
# DASHBOARD
# ─────────────────────────────────────
@app.route('/dashboard')
def dashboard():
    if 'user_id' not in session:
        return redirect('/')
    db = get_db()
    cursor = db.cursor(dictionary=True)

    cursor.execute("SELECT * FROM users WHERE user_id=%s", (session['user_id'],))
    user = cursor.fetchone()

    cursor.callproc('get_portfolio', [session['user_id']])
    portfolio = []
    for result in cursor.stored_results():
        portfolio = result.fetchall()

    cursor.callproc('get_trade_history', [session['user_id']])
    trades = []
    for result in cursor.stored_results():
        trades = result.fetchall()

    cursor.execute("SELECT get_total_credits(%s) AS total", (session['user_id'],))
    total_credits = cursor.fetchone()['total']

    db.close()
    return render_template('dashboard.html',
                           user=user,
                           portfolio=portfolio,
                           trades=trades,
                           total_credits=total_credits)

# ─────────────────────────────────────
# MARKETPLACE
# ─────────────────────────────────────
@app.route('/market')
def market():
    if 'user_id' not in session:
        return redirect('/')
    db = get_db()
    cursor = db.cursor(dictionary=True)
    cursor.execute("SELECT * FROM market_summary")
    listings = cursor.fetchall()
    db.close()
    return render_template('market.html', listings=listings)

# ─────────────────────────────────────
# CHECKOUT (Buy Review Page)
# ─────────────────────────────────────
@app.route('/checkout/<int:credit_id>', methods=['POST'])
def checkout(credit_id):
    if 'user_id' not in session:
        return redirect('/')

    try:
        quantity = int(request.form['quantity'])
    except (ValueError, KeyError):
        return render_template('market.html', error='Invalid quantity')

    if quantity <= 0:
        return render_template('market.html', error='Quantity must be greater than zero')

    db = get_db()
    cursor = db.cursor(dictionary=True)
    cursor.execute("""
        SELECT c.credit_id, c.quantity, c.price, c.expires_on,
               p.proj_name, p.type AS project_type, p.country,
               u.username AS seller, u.user_id AS seller_id
        FROM carbon_credits c
        JOIN project p ON c.proj_id = p.proj_id
        JOIN users u ON c.owner_id = u.user_id
        WHERE c.credit_id = %s
    """, (credit_id,))
    credit = cursor.fetchone()

    if not credit:
        db.close()
        return render_template('market.html', error='Credit listing not found')

    if quantity > credit['quantity']:
        db.close()
        return render_template('market.html', error=f'Only {credit["quantity"]} credits available')

    cursor.execute("SELECT balance FROM users WHERE user_id = %s", (session['user_id'],))
    buyer = cursor.fetchone()
    db.close()

    total = round(credit['price'] * quantity, 2)
    balance_after = round(buyer['balance'] - total, 2)

    return render_template('checkout.html',
                           credit=credit,
                           quantity=quantity,
                           total=total,
                           balance=buyer['balance'],
                           balance_after=balance_after)

# ─────────────────────────────────────
# BUY CONFIRM
# ─────────────────────────────────────
@app.route('/buy/<int:credit_id>', methods=['POST'])
def buy(credit_id):
    if 'user_id' not in session:
        return redirect('/')

    try:
        quantity = int(request.form['quantity'])
    except (ValueError, KeyError):
        return render_template('receipt.html', error='Invalid quantity')

    if quantity <= 0:
        return render_template('receipt.html', error='Quantity must be greater than zero')

    db = get_db()
    cursor = db.cursor(dictionary=True)
    cursor.execute("""
        SELECT c.*, p.proj_name, p.type AS project_type, p.country,
               u.username AS seller
        FROM carbon_credits c
        JOIN project p ON c.proj_id = p.proj_id
        JOIN users u ON c.owner_id = u.user_id
        WHERE c.credit_id = %s
    """, (credit_id,))
    credit = cursor.fetchone()

    if not credit:
        db.close()
        return render_template('receipt.html', error='Credit listing not found')

    total = round(credit['price'] * quantity, 2)
    try:
        cursor2 = db.cursor()
        cursor2.callproc('buy_credits', [session['user_id'], credit_id, quantity])
        db.commit()
        cursor3 = db.cursor(dictionary=True)
        cursor3.execute("SELECT balance FROM users WHERE user_id=%s", (session['user_id'],))
        new_balance = cursor3.fetchone()['balance']
        db.close()
        return render_template('receipt.html',
                               credit=credit,
                               quantity=quantity,
                               total=total,
                               new_balance=new_balance,
                               transaction_id=f"TXN{credit_id}{session['user_id']}{quantity}")
    except Exception as e:
        db.rollback()
        db.close()
        return render_template('receipt.html', error=str(e))

# ─────────────────────────────────────
# SELL REVIEW
# ─────────────────────────────────────
@app.route('/sell', methods=['GET', 'POST'])
def sell():
    if 'user_id' not in session:
        return redirect('/')
    if request.method == 'POST':
        try:
            credit_id = int(request.form['credit_id'])
            new_price = float(request.form['price'])
        except (ValueError, KeyError):
            return render_template('sell.html', error='Invalid credit ID or price')

        if new_price <= 0:
            return render_template('sell.html', error='Price must be greater than zero')

        db = get_db()
        cursor = db.cursor(dictionary=True)
        cursor.execute("""
            SELECT c.*, p.proj_name, p.type AS project_type, p.country
            FROM carbon_credits c
            JOIN project p ON c.proj_id = p.proj_id
            WHERE c.credit_id = %s AND c.owner_id = %s
        """, (credit_id, session['user_id']))
        credit = cursor.fetchone()
        db.close()
        if not credit:
            return render_template('sell.html', error='Credit not found or you do not own it')
        return render_template('sell_review.html', credit=credit, new_price=new_price)
    return render_template('sell.html')

# ─────────────────────────────────────
# SELL CONFIRM
# ─────────────────────────────────────
@app.route('/sell/confirm', methods=['POST'])
def sell_confirm():
    if 'user_id' not in session:
        return redirect('/')

    try:
        credit_id = int(request.form['credit_id'])
        new_price = float(request.form['price'])
    except (ValueError, KeyError):
        return render_template('receipt.html', error='Invalid credit ID or price')

    if new_price <= 0:
        return render_template('receipt.html', error='Price must be greater than zero')

    db = get_db()
    cursor = db.cursor()
    try:
        cursor.callproc('list_credit_for_sale', [session['user_id'], credit_id, new_price])
        db.commit()
        db.close()
        return render_template('receipt.html',
                               listed=True,
                               credit_id=credit_id,
                               new_price=new_price,
                               transaction_id=f"LST{credit_id}{session['user_id']}")
    except Exception as e:
        db.rollback()
        db.close()
        return render_template('receipt.html', error=str(e))

# ─────────────────────────────────────
# PROJECTS
# ─────────────────────────────────────
@app.route('/projects', methods=['GET', 'POST'])
def projects():
    if 'user_id' not in session:
        return redirect('/')

    success = ''
    error   = ''

    if request.method == 'POST':
        proj_name  = request.form['proj_name']
        proj_type  = request.form['type']
        country    = request.form['country']
        longitude  = request.form.get('longitude', 0.0)
        latitude   = request.form.get('latitude', 0.0)

        db = get_db()
        cursor = db.cursor(dictionary=True)

        # Get company_id for this user
        cursor.execute("SELECT company_id FROM company WHERE user_id=%s", (session['user_id'],))
        comp = cursor.fetchone()

        if not comp:
            error = 'You need a company profile to submit a project.'
            db.close()
        else:
            try:
                cursor2 = db.cursor()
                cursor2.callproc('submit_project', [
                    proj_name, proj_type, country,
                    float(longitude), float(latitude),
                    comp['company_id']
                ])
                db.commit()
                db.close()
                success = f'Project "{proj_name}" submitted successfully! Waiting for admin approval.'
            except Exception as e:
                db.rollback()
                db.close()
                error = str(e)

    db = get_db()
    cursor = db.cursor(dictionary=True)

    # Projects with credit count
    cursor.execute("""
        SELECT p.*,
               COUNT(cc.credit_id)      AS credit_listings,
               COALESCE(SUM(cc.quantity), 0) AS total_credits,
               COALESCE(AVG(cc.price), 0)    AS avg_price
        FROM project p
        LEFT JOIN carbon_credits cc ON p.proj_id = cc.proj_id AND cc.status = 'available'
        GROUP BY p.proj_id
        ORDER BY p.created_at DESC
    """)
    projects = cursor.fetchall()

    # Stats
    cursor.execute("SELECT COUNT(*) AS total FROM project")
    total = cursor.fetchone()['total']

    cursor.execute("SELECT COUNT(*) AS total FROM project WHERE status='active'")
    active = cursor.fetchone()['total']

    cursor.execute("SELECT COUNT(*) AS total FROM project WHERE status='pending'")
    pending = cursor.fetchone()['total']

    cursor.execute("SELECT COUNT(*) AS total FROM project WHERE status='completed'")
    completed = cursor.fetchone()['total']

    # Check if user has company
    cursor.execute("SELECT company_id FROM company WHERE user_id=%s", (session['user_id'],))
    has_company = cursor.fetchone()

    db.close()
    return render_template('projects.html',
                           projects=projects,
                           total=total,
                           active=active,
                           pending=pending,
                           completed=completed,
                           has_company=has_company,
                           success=success,
                           error=error)

# ─────────────────────────────────────
# ADMIN
# ─────────────────────────────────────

@app.route('/approve/<int:proj_id>')
def approve(proj_id):
    if session.get('role') != 'admin':
        return redirect('/')
    db = get_db()
    cursor = db.cursor()
    cursor.callproc('approve_project', [proj_id])
    db.commit()
    db.close()
    return redirect('/projects')

@app.route('/expire_credits')
def expire_credits():
    if session.get('role') != 'admin':
        return redirect('/')
    db = get_db()
    cursor = db.cursor()
    cursor.callproc('expire_old_credits', [])
    db.commit()
    db.close()
    return redirect('/admin')

# ─────────────────────────────────────
# TRANSFER CREDITS
# ─────────────────────────────────────
@app.route('/transfer', methods=['GET', 'POST'])
def transfer():
    if 'user_id' not in session:
        return redirect('/')
    if request.method == 'POST':
        try:
            to_user   = int(request.form['to_user'])
            credit_id = int(request.form['credit_id'])
            quantity  = int(request.form['quantity'])
        except (ValueError, KeyError):
            return render_template('message.html', message='Invalid transfer details')

        if quantity <= 0:
            return render_template('message.html', message='Quantity must be greater than zero')

        db = get_db()
        cursor = db.cursor()
        try:
            cursor.callproc('transfer_credits', [session['user_id'], to_user, credit_id, quantity])
            db.commit()
            message = 'Transfer successful!'
        except Exception as e:
            db.rollback()
            message = str(e)
        db.close()
        return render_template('message.html', message=message)

    db = get_db()
    cursor = db.cursor(dictionary=True)
    cursor.execute("SELECT credit_id, quantity, price, status FROM carbon_credits WHERE owner_id=%s AND status='available'", (session['user_id'],))
    my_credits = cursor.fetchall()
    cursor.execute("SELECT user_id, username FROM users WHERE user_id != %s", (session['user_id'],))
    other_users = cursor.fetchall()
    db.close()
    return render_template('transfer.html', my_credits=my_credits, other_users=other_users)

# ─────────────────────────────────────
# CANCEL LISTING
# ─────────────────────────────────────
@app.route('/cancel/<int:credit_id>', methods=['POST'])
def cancel_listing(credit_id):
    if 'user_id' not in session:
        return redirect('/')
    db = get_db()
    cursor = db.cursor()
    try:
        cursor.callproc('cancel_listing', [session['user_id'], credit_id])
        db.commit()
        message = 'Listing cancelled successfully'
    except Exception as e:
        db.rollback()
        message = str(e)
    db.close()
    return render_template('message.html', message=message)

# ─────────────────────────────────────
# ANALYTICS PAGE
# ─────────────────────────────────────
@app.route('/analytics')
def analytics():
    if 'user_id' not in session:
        return redirect('/')
    db = get_db()
    cursor = db.cursor(dictionary=True)

    cursor.execute("SELECT * FROM trade_summary LIMIT 30")
    trade_summary = cursor.fetchall()

    cursor.execute("SELECT * FROM top_projects")
    top_projects = cursor.fetchall()

    cursor.execute("SELECT * FROM user_activity ORDER BY total_trades DESC")
    user_activity = cursor.fetchall()

    cursor.callproc('generate_emission_report')
    emission_report = []
    for result in cursor.stored_results():
        emission_report = result.fetchall()

    rank_cursor = db.cursor()
    rank_cursor.execute("""
        SELECT ranked FROM (
            SELECT username, RANK() OVER (ORDER BY total_trades DESC) AS ranked
            FROM leaderboard
        ) AS r
        WHERE username = (SELECT username FROM users WHERE user_id = %s)
    """, (session['user_id'],))
    row = rank_cursor.fetchone()
    my_rank = row[0] if row else 'N/A'

    db.close()
    return render_template('analytics.html',
                           trade_summary=trade_summary,
                           top_projects=top_projects,
                           user_activity=user_activity,
                           emission_report=emission_report,
                           my_rank=my_rank)
import io
import csv
from flask import session, request, redirect, render_template, make_response

@app.route('/export_csv', methods=['POST'])
def export_csv():
    if session.get('role') != 'admin':
        return redirect('/')
 
    from_date   = request.form['from_date']
    to_date     = request.form['to_date']
    export_type = request.form.get('export_type', 'transactions')  # 'transactions' or 'audit'
 
    db     = get_db()
    cursor = db.cursor(dictionary=True)
 
    output   = io.StringIO()
    writer   = csv.writer(output)
    filename = f"{export_type}_{from_date}_to_{to_date}.csv"
 
    if export_type == 'audit':
        cursor.execute("""
            SELECT a.log_id, u.username, a.action,
                   a.description, a.logged_at
            FROM audit_log a
            JOIN users u ON a.user_id = u.user_id
            WHERE DATE(a.logged_at) BETWEEN %s AND %s
            ORDER BY a.logged_at DESC
        """, (from_date, to_date))
        rows = cursor.fetchall()
 
        writer.writerow(['Log ID', 'Username', 'Action', 'Description', 'Logged At'])
        for r in rows:
            writer.writerow([r['log_id'], r['username'], r['action'],
                             r['description'], r['logged_at']])
 
    else:  # transactions
        cursor.execute("""
            SELECT t.trans_id, u.username, t.amount, t.type,
                   t.description, t.trans_date
            FROM transactions t
            JOIN users u ON t.user_id = u.user_id
            WHERE DATE(t.trans_date) BETWEEN %s AND %s
            ORDER BY t.trans_date DESC
        """, (from_date, to_date))
        rows = cursor.fetchall()
 
        writer.writerow(['Trans ID', 'Username', 'Amount', 'Type', 'Description', 'Date & Time'])
        for r in rows:
            writer.writerow([r['trans_id'], r['username'], r['amount'],
                             r['type'], r['description'], r['trans_date']])
 
    db.close()
 
    response = make_response(output.getvalue())
    response.headers['Content-Disposition'] = f'attachment; filename={filename}'
    response.headers['Content-Type'] = 'text/csv'
    return response
if __name__ == '__main__':
    app.run(debug=True)