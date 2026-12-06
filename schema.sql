-- 1. Add password and role to customers (we'll use this as our user table for simplicity)
ALTER TABLE customers ADD COLUMN IF NOT EXISTS password TEXT;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS role TEXT DEFAULT 'staff' CHECK (role IN ('admin', 'staff'));

-- 2. Create an expenses table
CREATE TABLE IF NOT EXISTS expenses (
  id SERIAL PRIMARY KEY,
  title TEXT NOT NULL,
  amount NUMERIC(10,2) NOT NULL,
  recorded_by TEXT NOT NULL,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 3. Create an Admin account (Username: Admin, Phone: 0000000000, Password: admin123)
-- Note: In a real production app, passwords must be hashed. For this prototype, we will keep it simple.
INSERT INTO customers (name, phone, password, role) 
VALUES ('System Admin', '0000000000', 'admin123', 'admin')
ON CONFLICT (phone) DO NOTHING;