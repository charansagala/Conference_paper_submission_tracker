# 🔐 Quick Reference: Admin Account Setup

## Create Admin Account (One-Time Setup)

### Option 1: Using MySQL Command Line
```bash
mysql -u root -p
# Enter your MySQL password
USE conference_tracker;
source create-admin-account.sql;
exit;
```

### Option 2: Using MySQL Workbench
1. Open MySQL Workbench
2. Connect to your database
3. Go to **File** → **Run SQL Script**
4. Select `create-admin-account.sql`
5. Click **Run**

### Option 3: Manual SQL Query
```sql
USE conference_tracker;

INSERT INTO admins (name, email, password, phone_number, created_at) 
VALUES (
    'System Administrator',
    'admin@conference.com',
    'admin123',
    '0000000000',
    NOW()
);
```

---

## Admin Login Credentials

| Field | Value |
|-------|-------|
| Email | `admin@conference.com` |
| Password | `admin123` |
| Role | ADMIN |

⚠️ **Change this password after first login!**

---

## Verify Admin Account

```sql
SELECT * FROM admins WHERE email = 'admin@conference.com';
```

Expected output:
```
+----+------------------------+-------------------------+-----------+--------------+
| id | name                   | email                   | password  | phone_number |
+----+------------------------+-------------------------+-----------+--------------+
|  1 | System Administrator   | admin@conference.com    | admin123  | 0000000000   |
+----+------------------------+-------------------------+-----------+--------------+
```

---

## Test Admin Login

1. Start your application
2. Go to `http://localhost:8080/login`
3. Enter:
   - Email: `admin@conference.com`
   - Password: `admin123`
   - Role: `ADMIN`
4. Click Login
5. Should redirect to Admin Dashboard

---

## Security Features Active

✅ Signup page: ADMIN option removed  
✅ Controller validation: ADMIN role blocked  
✅ Service layer: SecurityException for ADMIN  
✅ Admin dashboard: Role-based access control  
✅ Manual creation: Only via SQL script

---

## Quick Test Commands

### Test 1: Verify ADMIN can't signup
```bash
curl -X POST http://localhost:8080/signup \
  -d "name=Test" \
  -d "email=test@test.com" \
  -d "password=test123" \
  -d "confirmPassword=test123" \
  -d "phoneNumber=1234567890" \
  -d "role=ADMIN"
```
**Expected:** Error message about ADMIN role

### Test 2: Verify AUTHOR can signup
```bash
curl -X POST http://localhost:8080/signup \
  -d "name=John Doe" \
  -d "email=john@test.com" \
  -d "password=test123" \
  -d "confirmPassword=test123" \
  -d "phoneNumber=1234567890" \
  -d "role=AUTHOR"
```
**Expected:** Success, redirects to login

---

## Troubleshooting

### Issue: "Table 'admins' doesn't exist"
**Solution:** Run database setup script first
```bash
mysql -u root -p conference_tracker < database-setup.sql
```

### Issue: "Duplicate entry for email"
**Solution:** Admin already exists, try logging in or delete and recreate
```sql
DELETE FROM admins WHERE email = 'admin@conference.com';
-- Then run create-admin-account.sql again
```

### Issue: Can't login as admin
**Solution:** Verify account exists and credentials are correct
```sql
SELECT * FROM admins;
```

---

## Next Steps

1. ✅ Run `create-admin-account.sql`
2. ✅ Login as admin to verify
3. ✅ Change default password
4. ✅ Test signup with AUTHOR/REVIEWER
5. ✅ Verify ADMIN can't be selected in signup

---

*Last Updated: February 17, 2026*
