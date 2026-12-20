USE UniversityDB;

CREATE USER 'db_admin'@'localhost' IDENTIFIED BY 'Admin@123';
CREATE USER 'report_user'@'localhost' IDENTIFIED BY 'Report@123';

GRANT ALL PRIVILEGES ON UniversityDB.* TO 'db_admin'@'localhost';

GRANT SELECT ON UniversityDB.* TO 'report_user'@'localhost';

REVOKE INSERT, UPDATE, DELETE ON UniversityDB.* FROM 'report_user'@'localhost';

FLUSH PRIVILEGES;

SHOW GRANTS FOR 'db_admin'@'localhost';
SHOW GRANTS FOR 'report_user'@'localhost';

-- Backup command (run in CMD, not MySQL):
-- mysqldump -u root -p UniversityDB > UniversityDB_backup.sql
-- Restore command:
-- mysql -u root -p UniversityDB < UniversityDB_backup.sql
