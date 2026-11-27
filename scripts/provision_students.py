#!/usr/bin/env python3
"""
ScholarshipHive PMS - Bulk Student Account Provisioning Script
==============================================================
Reads all student records from the PMS database.
Provisions individual login accounts using each student's registered email address.
Sets initial temporary password to 'password123!' with mandatory password change on first login.
Ensures 100% idempotency: safe to run multiple times without creating duplicate accounts.
Generates an audit report detailing total students, accounts created, already existing, and invalid/missing emails.
"""

import os
import sys
import sqlite3
import re
import datetime
import bcrypt

DEFAULT_DB_PATH = os.path.abspath(os.path.join(
    os.path.dirname(__file__),
    r"..\..\..\Downloads\training-portal-package\training-portal-package\database\training_portal.sqlite"
))

EMAIL_REGEX = re.compile(r"^[a-zA-Z0-9_.+-]+@[a-zA-Z0-9-]+\.[a-zA-Z0-9-.]+$")
DEFAULT_PASSWORD = b"password123!"

def provision_students(db_path=DEFAULT_DB_PATH):
    print("=" * 65)
    print("SCHOLARSHIPHIVE PMS - BULK STUDENT ACCOUNT PROVISIONING")
    print("=" * 65)
    print(f"Target Database: {db_path}")

    if not os.path.exists(db_path):
        print(f"ERROR: Database file not found at {db_path}")
        sys.exit(1)

    conn = sqlite3.connect(db_path)
    c = conn.cursor()

    # 1. Ensure required profile fields exist in students table
    for col in ['phone', 'cnic', 'address', 'city']:
        try:
            c.execute(f"ALTER TABLE students ADD COLUMN {col} TEXT")
            print(f"  [DB Schema] Added column: {col}")
        except sqlite3.OperationalError:
            pass  # Column already exists

    conn.commit()

    # 2. Query all student records
    c.execute("SELECT id, name, email FROM students ORDER BY id ASC")
    students = c.fetchall()
    total_students = len(students)

    # 3. Query existing accounts in users table
    c.execute("SELECT id, username, student_id FROM users WHERE role = 'student'")
    existing_users = c.fetchall()

    existing_by_student_id = {row[2]: row for row in existing_users if row[2] is not None}
    existing_by_username = {row[1].lower(): row for row in existing_users if row[1]}

    # 4. Compute default password hash (Bcrypt with $2y$ prefix for standard PHP compatibility)
    salt = bcrypt.gensalt(10)
    raw_hash = bcrypt.hashpw(DEFAULT_PASSWORD, salt).decode('utf-8')
    if raw_hash.startswith('$2b$'):
        default_hash = '$2y$' + raw_hash[4:]
    else:
        default_hash = raw_hash

    created_count = 0
    already_existing_count = 0
    missing_email_count = 0
    invalid_email_count = 0
    failed_count = 0

    sample_created = []
    missing_samples = []
    invalid_samples = []

    for s_id, s_name, s_email in students:
        # Check if student already has a provisioned user account
        if s_id in existing_by_student_id:
            already_existing_count += 1
            continue

        if not s_email or not s_email.strip():
            missing_email_count += 1
            if len(missing_samples) < 5:
                missing_samples.append((s_id, s_name))
            continue

        clean_email = s_email.strip().lower()
        if not EMAIL_REGEX.match(clean_email):
            invalid_email_count += 1
            if len(invalid_samples) < 5:
                invalid_samples.append((s_id, s_name, s_email))
            continue

        # Check for username collision
        if clean_email in existing_by_username:
            failed_count += 1
            continue

        try:
            now_str = datetime.datetime.now().strftime("%Y-%m-%d %H:%M:%S")
            c.execute("""
                INSERT INTO users (name, username, password_hash, role, student_id, active, must_change_password, created_at, department)
                VALUES (?, ?, ?, 'student', ?, 1, 1, ?, 'student')
            """, (s_name, clean_email, default_hash, s_id, now_str))

            user_id = c.lastrowid
            existing_by_student_id[s_id] = (user_id, clean_email, s_id)
            existing_by_username[clean_email] = (user_id, clean_email, s_id)
            created_count += 1

            if len(sample_created) < 8:
                sample_created.append({'id': s_id, 'name': s_name, 'email': clean_email, 'user_id': user_id})
        except Exception as e:
            print(f"  [ERROR] Failed to insert student {s_id} ({clean_email}): {e}")
            failed_count += 1

    conn.commit()
    conn.close()

    print("\n" + "=" * 65)
    print("PROVISIONING AUDIT REPORT")
    print("=" * 65)
    print(f"Total Student Records:         {total_students}")
    print(f"Accounts Successfully Created: {created_count}")
    print(f"Accounts Already Existing:     {already_existing_count}")
    print(f"Missing Email Addresses:       {missing_email_count}")
    print(f"Invalid Email Addresses:       {invalid_email_count}")
    print(f"Failed Account Creations:      {failed_count}")
    print("=" * 65)

    if sample_created:
        print("\nSample Newly Provisioned Accounts:")
        for s in sample_created:
            print(f"  Student #{s['id']:<4} | {s['name']:<22} | Username/Email: {s['email']}")

    if missing_samples:
        print("\nSample Missing Emails (Requires Officer Profile Update):")
        for sid, name in missing_samples:
            print(f"  Student #{sid}: {name}")

    print("\n[SUCCESS] Bulk student provisioning operation completed safely.\n")
    return {
        'total': total_students,
        'created': created_count,
        'already_existing': already_existing_count,
        'missing': missing_email_count,
        'invalid': invalid_email_count,
        'failed': failed_count
    }

if __name__ == '__main__':
    db = sys.argv[1] if len(sys.argv) > 1 else DEFAULT_DB_PATH
    provision_students(db)
