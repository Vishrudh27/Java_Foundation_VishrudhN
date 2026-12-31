# DAY 10 Set 03 Task 04

**Name: Vishrudh N**  
**Batch: 9**

## CHECK Constraint vs Trigger vs Stored Procedure

| Method | When it is useful | Hospital example |
|---|---|---|
| CHECK constraint | A simple condition involving values in the same row | Ensure occupied beds are between zero and the ward capacity. |
| Trigger | A rule that must run automatically during an INSERT, UPDATE or DELETE | Prevent an admission when the destination ward is full and maintain the occupancy count. |
| Stored procedure | A business operation involving multiple steps or tables | Reserve a bed, insert the admission and complete related records in one transaction. |

I used the following CHECK constraint to prevent an invalid occupancy value:

```sql
CHECK (occupied_beds >= 0 AND occupied_beds <= capacity)
```

The CHECK constraint alone cannot compare the number of rows in the admissions table with the capacity of a ward. That is why I used a trigger to reserve a bed before inserting an admission.

A stored procedure can be a better choice for a complete admission workflow involving several steps, error handling and transaction control. It should use an atomic reservation and must be the controlled entry point if it replaces the trigger. Otherwise, a direct INSERT could bypass its checks.

For this exercise, the CHECK constraint and trigger work together. The trigger automatically enforces the admission rule, and the CHECK constraint protects the occupancy value.

---

# DAY 10 Set 03 Task 05

**Name: Vishrudh N**  
**Batch: 9**

## Testing database triggers using JDBC

I would test the admission trigger from Java by connecting to MySQL through JDBC and using a PreparedStatement. The trigger runs automatically when the INSERT is executed. Java catches a SQLException when the trigger rejects the admission.

### Sample Java test

Use MySQL Connector/J and the existing sample database. Supply the database username and password through environment variables. The sample assumes ward 1 is full and ward 3 has available beds.

```java
import java.sql.*;

public class AdmissionTriggerTest {
    public static void main(String[] args) throws SQLException {
        String url = "jdbc:mysql://localhost:3306/hospital_bed_capacity";

        try (Connection con = DriverManager.getConnection(
                url, System.getenv("DB_USER"), System.getenv("DB_PASSWORD"))) {

            con.setAutoCommit(false);
            testAdmission(con, 3, false);
            testAdmission(con, 1, true);
        }
    }

    static void testAdmission(Connection con, int wardId,
                              boolean expectRejection) throws SQLException {
        String sql = "INSERT INTO admissions "
                   + "(patient_name, ward_id, admission_date) "
                   + "VALUES (?, ?, CURDATE())";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, "JDBC Test Patient");
            ps.setInt(2, wardId);

            int rows = ps.executeUpdate();
            if (expectRejection || rows != 1) {
                throw new AssertionError("Unexpected admission result");
            }
            System.out.println("PASS: Admission accepted");
        } catch (SQLException e) {
            if (!expectRejection
                    || !"45000".equals(e.getSQLState())
                    || e.getErrorCode() != 1644) {
                throw e;
            }
            System.out.println("PASS: " + e.getMessage());
        } finally {
            con.rollback(); // Keep the sample database unchanged.
        }
    }
}
```

### Test cases

| Test | Expected result |
|---|---|
| Insert into ward 3 with a free bed | One admission is inserted and occupancy increases within the transaction. The test rolls back. |
| Insert into full ward 1 | SQLException with SQLSTATE 45000, Error Code 1644, and no new admission. |
| Insert two patients into ward 2 with one free bed | A single multi-row INSERT fails; both rows and their trigger changes are rolled back. |
| Check occupancy and audit records using SELECT | Counts should match admission rows, and failed inserts should leave no audit rows. |

For the third test, I would execute one SQL statement with two VALUES rows through a PreparedStatement and check the same exception. I would then query the occupancy, admission count and audit records before ending the transaction. I would also check successful audit rows within the transaction before rolling back.

The SQL tests were verified in MySQL Workbench in Tasks 01–03. The JDBC code above is a proposed application-layer test; its execution and output have not been verified.
