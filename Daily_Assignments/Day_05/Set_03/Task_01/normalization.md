# DAY 05 Set 03 Task 01

**Name: Vishrudh N**  
**Batch: 9**

# Hospital Patient Records

## Original spreadsheet

The hospital stores patient, doctor, visit and billing details in a single sheet.

| Patient | Address | Doctor | Department | Visit Date | Diagnosis | Prescription | Bill Amount |
|---|---|---|---|---|---|---|---:|
| Arun | Coimbatore | Ravi | General Medicine | 2026-12-01 | Fever | Paracetamol | 500 |
| Arun | Coimbatore | Ravi | General Medicine | 2026-12-05 | Cold | Cetirizine | 400 |
| Priya | Chennai | Kumar | Dermatology | 2026-12-08 | Allergy | Antihistamine | 800 |

Patient and doctor details are repeated for every visit.

## Anomalies

- **Insertion:** I cannot add a doctor independently without a visit record.
- **Update:** Changing a patient's address requires updating multiple rows.
- **Deletion:** Deleting a doctor's only visit may also remove the doctor's details.

## Functional dependencies

I assume each visit has one patient, one doctor, one diagnosis, one prescription and at most one bill. Each doctor belongs to one department. I use IDs because names may not be unique.

```text
patient_id -> patient_name, address
doctor_id -> doctor_name, department_id
department_id -> department_name
visit_id -> patient_id, doctor_id, visit_date, diagnosis, prescription, bill_amount
```

## First Normal Form (1NF)

Each column contains a single value. I add `visit_id` to uniquely identify each visit, since a patient may visit the same doctor more than once on the same day.

```text
visits(visit_id, patient_id, patient_name, address, doctor_id,
       doctor_name, department_id, department_name, visit_date,
       diagnosis, prescription, bill_amount)
PK: visit_id
```

## Second Normal Form (2NF)

The primary key is a single column (`visit_id`), so there are no partial dependencies. The relation already satisfies 2NF, but patient and doctor details are still repeated.

## Third Normal Form (3NF)

I remove the transitive dependencies by storing patient, doctor and department details separately.

```text
visit_id -> patient_id -> patient_name, address
visit_id -> doctor_id -> doctor_name, department_id
doctor_id -> department_id -> department_name
```

I also separate billing from visits to manage payment details independently. This is a design choice rather than a required 3NF decomposition under the stated dependencies. I add `status` for the billing requirement in Task 02 and make `visit_id` unique in billing to allow at most one bill per visit.

## Final normalized schema

| Table | Columns | Primary Key | Foreign Keys |
|---|---|---|---|
| patients | patient_id, patient_name, address | patient_id | - |
| departments | department_id, department_name | department_id | - |
| doctors | doctor_id, doctor_name, department_id | doctor_id | department_id |
| visits | visit_id, patient_id, doctor_id, visit_date, diagnosis, prescription | visit_id | patient_id, doctor_id |
| billing | bill_id, visit_id, bill_amount, status | bill_id | visit_id (UNIQUE) |

## ER diagram relationships

| Parent Table | Child Table | Relationship |
|---|---|---|
| departments | doctors | One-to-many |
| patients | visits | One-to-many |
| doctors | visits | One-to-many |
| visits | billing | One-to-zero-or-one |

The physical ER diagram will be generated in MySQL Workbench after creating the tables in Task 02.
