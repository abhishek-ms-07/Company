import sqlite3
From datetime import datetime

DATABASE = "company.db"

# Datebase connection
def connect_db():
	return sqlite3.connect(DATABASE)
    
    # Create employee table
    def create_table():
    conn = connect_db()
    cursor = conn.cursor()
    
    cursor.execute("""
CREATE TABLE IF NOT EXISTS
employees(
			employee_id  INTEGER
PRIMARY KEY AUTOINCREMENT,
name TEXT NOT NULL,
department TEXT NOT
NULL,
		salary REAL NOT NULL,
        joining_date TEXT NOT
NULL,
		email TEXT UNIQUE NOT
NULL,
		Phone TEXT NOT NULL
        )
	""")
    conn.commit()
    conn.close()
    
# Add employee

def add_employee():
			Print("\n========== ADD EMPLOYEE ==========")
            
            name = input("Enter Employee Name:")
									department = input("Enter Department: ")
				salary = Float(input("Enter salary; "))
                joining_date = input("Enter joining Date(YYYY-MM- DD): ")
                email = input("Enter Email: ")
                phone = input("Enter Phone: ")
                
                conn = connect_db()
                cursor = conn.cursor ()
                
                try:
					cursor.excute("""
								INSERT INTO  employees
                                (name.department,
	salary,joining_date,email,phone)
    VALUES
    (?, ?, ?, ?, ?,?)
					""",(name,department,salary,joining_date,email,phone))
                    
                    conn.commit()
                    print("\nEmployee added 
            
		
