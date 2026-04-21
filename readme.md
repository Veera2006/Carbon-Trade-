

## **Step 1: Install software**

1. Install MySQL Server
2. Install MySQL Workbench
3. Install Python

---

## **Step 2: Install required Python packages**

Open terminal:

```bash
pip install flask mysql-connector-python
```

---

## **Step 3: Import your database**

1. Open MySQL Workbench
2. Go to: **Server → Data Import**
3. Select:
   👉 *Import from Self-Contained File*
4. Choose your file:

   ```
   carbon_trade_db.sql
   ```
5. Click: **Start Import**

---

## **Step 4: Verify database**

1. Go to **Schemas (left panel)**
2. Click refresh 🔄
3. Check:

   * `carbon_trade_db` exists
   * Tables are visible

---

## **Step 5: Update `app.py` connection**

Open `app.py` and edit:

```python
conn = mysql.connector.connect(
    host="localhost",
    user="root",
    password="HIS_PASSWORD",
    database="carbon_trade_db"
)
```

---

## **Step 6: Run backend**

In terminal:

```bash
python app.py
```

OR (if Flask):

```bash
flask run
```

---

## **Step 7: Open project**

* Open browser:

  ```
  http://localhost:5000
  ```

  OR open your frontend HTML file

---

# ⚠️ **If something fails**

* MySQL not running → start it
* Wrong password → fix in `app.py`
* DB not found → re-import `.sql`

---

# 🎯 That’s it


