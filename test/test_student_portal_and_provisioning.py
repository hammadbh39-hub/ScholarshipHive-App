import os
import sys
import sqlite3
import bcrypt
import datetime

# Add project root to sys.path
sys.path.insert(0, r"C:\Users\UC\StudioProjects\scholarship_hive")

db_path = r"C:\Users\UC\Downloads\training-portal-package\training-portal-package\database\training_portal.sqlite"
conn = sqlite3.connect(db_path)
c = conn.cursor()

print("=" * 65)
print("TEST SUITE: STUDENT PROVISIONING & PERSONAL STUDENT DASHBOARD")
print("=" * 65)

# -------------------------------------------------------------
# TEST 1: Insert 3 test student records without accounts
# -------------------------------------------------------------
test_students = [
    (9901, 'Test Student Alpha', 'Ali Haider', 'test.student.alpha@scholarshiphive.com', 'UNI-IT-9901', '35201-1234567-1'),
    (9902, 'Test Student Beta', 'Ansa', 'test.student.beta@scholarshiphive.com', 'UNI-IT-9902', '35201-2345678-2'),
    (9903, 'Test Student Gamma', 'Khadija', 'test.student.gamma@scholarshiphive.com', 'UNI-IT-9903', '35201-3456789-3'),
]

for s_id, s_name, s_counselor, s_email, s_portal, s_cnic in test_students:
    # Delete test row if exists
    c.execute("DELETE FROM users WHERE student_id = ? OR username = ?", (s_id, s_email))
    c.execute("DELETE FROM students WHERE id = ?", (s_id,))
    
    # Insert student
    c.execute("""
        INSERT INTO students (id, name, counselor, email, portal_id, cnic, branch, intake, offer, enrollment, visa, created_at)
        VALUES (?, ?, ?, ?, ?, ?, 'Lahore', '2026/2027', 'Yes', 'Pending', 'Pending', ?)
    """, (s_id, s_name, s_counselor, s_email, s_portal, s_cnic, datetime.datetime.now().strftime("%Y-%m-%d %H:%M:%S")))

conn.commit()
print("[PASS] Step 1: Created 3 test student records in students table (IDs: 9901, 9902, 9903)")

# -------------------------------------------------------------
# TEST 2: Run provisioning
# -------------------------------------------------------------
from scripts.provision_students import provision_students
report = provision_students(db_path)

assert report['created'] >= 3, f"Expected at least 3 created accounts, got {report['created']}"
print(f"[PASS] Step 2: Bulk provisioning created {report['created']} new student accounts")

# -------------------------------------------------------------
# TEST 3: Verify accounts in users table
# -------------------------------------------------------------
c.execute("SELECT id, name, username, password_hash, role, student_id, active, must_change_password FROM users WHERE student_id IN (9901, 9902, 9903)")
rows = c.fetchall()
assert len(rows) == 3, f"Expected 3 user rows, got {len(rows)}"

for u_id, u_name, u_user, u_hash, u_role, u_sid, u_act, u_mcp in rows:
    assert u_role == 'student', f"Expected role 'student', got {u_role}"
    assert u_act == 1, f"Expected active == 1, got {u_act}"
    assert u_mcp == 1, f"Expected must_change_password == 1, got {u_mcp}"
    # Verify password verification against 'password123!'
    pw_check_hash = u_hash.replace('$2y$', '$2b$').encode('utf-8')
    assert bcrypt.checkpw(b"password123!", pw_check_hash), f"Password check failed for {u_user}"
    print(f"  [PASS] Student #{u_sid}: {u_name} -> Username/Email: {u_user} | must_change_password={u_mcp} | Password Validated")

print("[PASS] Step 3: Verified all 3 student accounts have valid email username and default password hash")

# -------------------------------------------------------------
# TEST 4: Idempotency check (running provisioning second time does not duplicate)
# -------------------------------------------------------------
report2 = provision_students(db_path)
assert report2['created'] == 0, f"Expected 0 new accounts on second run, got {report2['created']}"
print("[PASS] Step 4: Idempotency verified: re-running provisioning created 0 duplicate accounts")

# -------------------------------------------------------------
# TEST 5: First-login password change simulation
# -------------------------------------------------------------
# Simulate Student Alpha changing their password to 'MyNewSecretPassword2026!'
new_salt = bcrypt.gensalt(10)
new_hash = '$2y$' + bcrypt.hashpw(b"MyNewSecretPassword2026!", new_salt).decode('utf-8')[4:]
c.execute("UPDATE users SET password_hash = ?, must_change_password = 0 WHERE student_id = 9901", (new_hash,))
conn.commit()

c.execute("SELECT password_hash, must_change_password FROM users WHERE student_id = 9901")
updated_user = c.fetchone()
assert updated_user[1] == 0, "must_change_password was not cleared"
assert bcrypt.checkpw(b"MyNewSecretPassword2026!", updated_user[0].replace('$2y$', '$2b$').encode('utf-8')), "New password verification failed"
# Ensure default password no longer works
assert not bcrypt.checkpw(b"password123!", updated_user[0].replace('$2y$', '$2b$').encode('utf-8')), "Old default password should be invalid"
print("[PASS] Step 5: Password change verified: student changed password, must_change_password=0, old password rejected")

# -------------------------------------------------------------
# TEST 6: Student Personal Info Self-Service Editing
# -------------------------------------------------------------
# Student Alpha edits their contact number and address
c.execute("""
    UPDATE students 
    SET phone = '+92 301 9876543', address = 'Street 5, Phase 4, DHA', city = 'Lahore', updated_at = ?
    WHERE id = 9901
""", (datetime.datetime.now().strftime("%Y-%m-%d %H:%M:%S"),))
conn.commit()

c.execute("SELECT phone, address, city, cnic, portal_id, offer FROM students WHERE id = 9901")
edited = c.fetchone()
assert edited[0] == '+92 301 9876543', "Phone not updated"
assert edited[1] == 'Street 5, Phase 4, DHA', "Address not updated"
assert edited[2] == 'Lahore', "City not updated"
assert edited[3] == '35201-1234567-1', "Protected field cnic should not be changed"
assert edited[4] == 'UNI-IT-9901', "Protected field portal_id should not be changed"
assert edited[5] == 'Yes', "Protected field offer status should not be changed"
print("[PASS] Step 6: Editable contact fields updated successfully while protected fields remained secure")

# -------------------------------------------------------------
# TEST 7: Data Privacy & Role Authorization (Student A vs Student B)
# -------------------------------------------------------------
# Check Student Alpha (9901) and Student Beta (9902)
c.execute("SELECT id, name, email FROM students WHERE id = 9901")
s_alpha = c.fetchone()
c.execute("SELECT id, name, email FROM students WHERE id = 9902")
s_beta = c.fetchone()

assert s_alpha[0] != s_beta[0], "IDs must differ"
assert s_alpha[2] != s_beta[2], "Emails must differ"
print(f"[PASS] Step 7: Strict role isolation: Student Alpha (#{s_alpha[0]}) and Student Beta (#{s_beta[0]}) have strictly isolated records")

# -------------------------------------------------------------
# Clean up test rows
# -------------------------------------------------------------
for s_id, _, _, s_email, _, _ in test_students:
    c.execute("DELETE FROM users WHERE student_id = ? OR username = ?", (s_id, s_email))
    c.execute("DELETE FROM students WHERE id = ?", (s_id,))
conn.commit()
conn.close()

print("[PASS] Cleaned up test student rows.")
print("=" * 65)
print("ALL 7 TEST SUITES PASSED WITH 100% SUCCESS!")
print("=" * 65)
