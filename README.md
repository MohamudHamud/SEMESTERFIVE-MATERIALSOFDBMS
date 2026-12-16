
<p align="center">
  <img src="assets/banner/banner.png" alt="CityCot University — Semester Five Lecture Materials — Introduction to Database (DBMS)" width="100%">
</p>

<p align="center">
  <img alt="University" src="https://img.shields.io/badge/CityCot_University-FCIT-0B2A45?style=for-the-badge">
  <img alt="Course" src="https://img.shields.io/badge/Course-Introduction_to_Database_(DBMS)-0175B1?style=for-the-badge">
  <img alt="Semester" src="https://img.shields.io/badge/Semester-Five-1B998B?style=for-the-badge">
  <img alt="Tools" src="https://img.shields.io/badge/Tools-XAMPP_·_phpMyAdmin_·_MySQL_·_draw.io-F2B134?style=for-the-badge">
  <img alt="Slides" src="https://img.shields.io/badge/Slides-PowerPoint_%2B_PDF-C81F28?style=for-the-badge">
</p>

# 📚 Semester Five — Class Lecture Materials

Lecture slide decks, practical lab decks and SQL scripts for **Introduction to Database (DBMS Fundamentals)** at **CityCot University, Faculty of Computing and IT (FCIT)**.
Every lecture deck follows the course textbook chapter by chapter: its definitions, worked examples, tables, review questions and the lab activity.
All practical work uses the book's sample database, **`citycot_university`**.

> **Lecturer:** Engr Mohamud Abdullahi Hamud

---

## 🗂️ Contents

- [Chapters](#-chapters)
  - [Chapter 4 · ER Diagrams: Relationships, Cardinality and Participation](#chapter-4--er-diagrams-relationships-cardinality-and-participation)
  - [Chapter 5 · Keys and ER-to-Relational Mapping](#chapter-5--keys-and-er-to-relational-mapping)
  - [Chapter 6 · Relational Model & Integrity Constraints](#chapter-6--relational-model--integrity-constraints)
  - [Chapter 7 · Functional Dependencies](#chapter-7--functional-dependencies)
- [Practicals](#-practicals)
  - [Lab 5 & Lab 6 · Keys, Mapping and Integrity Constraints](#lab-5--lab-6--keys-mapping-and-integrity-constraints)
  - [From Design to a Real Database](#from-design-to-a-real-database)
  - [Constraints: Create and View](#constraints-create-and-view)
- [Week 15 Revision](#-week-15-revision)
- [SQL scripts](#-sql-scripts)
- [How to use these materials](#-how-to-use-these-materials)
- [Repository structure](#-repository-structure)

---

## 📖 Chapters

| # | Chapter | Sections | Slides | Download |
|:-:|---|---|:-:|---|
| 4 | **ER Diagrams: Relationships, Cardinality and Participation** | 4.1 – 4.6 | 48 | [PowerPoint](slides/chapter-04/DBMS_Chapter04_ER_Diagrams_Relationships.pptx) · [PDF](slides/chapter-04/DBMS_Chapter04_ER_Diagrams_Relationships.pdf) |
| 5 | **Keys and ER-to-Relational Mapping** | 5.1 – 5.4 | 26 | [PowerPoint](slides/chapter-05/DBMS_Chapter05_Keys_ER_Mapping.pptx) · [PDF](slides/chapter-05/DBMS_Chapter05_Keys_ER_Mapping.pdf) |
| 6 | **Relational Model & Integrity Constraints** | 6.1 – 6.5 | 21 | [PowerPoint](slides/chapter-06/DBMS_Chapter06_Relational_Model_Integrity.pptx) · [PDF](slides/chapter-06/DBMS_Chapter06_Relational_Model_Integrity.pdf) |
| 7 | **Functional Dependencies** | 7.1 – 7.6 | 23 | [PowerPoint](slides/chapter-07/DBMS_Chapter07_Functional_Dependencies.pptx) · [PDF](slides/chapter-07/DBMS_Chapter07_Functional_Dependencies.pdf) |

---

### Chapter 4 · ER Diagrams: Relationships, Cardinality and Participation

<p align="center">
  <img src="assets/chapter-04/cover.png" alt="Chapter 4 cover slide" width="80%">
</p>

How entities are connected, how many can take part, and how to draw it all as an ER diagram.

| Section | Topic |
|---|---|
| 4.1 | Relationships and relationship terms |
| 4.2 | Degree of a relationship: unary, binary, ternary |
| 4.3 | Cardinality ratios: 1:1, 1:N, N:1, M:N |
| 4.4 | Participation constraints and (min, max) notation |
| 4.5 | ER diagram notations: Chen and Crow's Foot |
| 4.6 | Developing a complete ER diagram for the university database |

Also included: Figures 4.1 and 4.2 from the book, worked examples, flash-card review blocks, and **Lab Activity 4** (draw.io).

<details>
<summary><b>🖼️ Slide preview</b></summary>
<br>
<img src="assets/chapter-04/preview.png" alt="Chapter 4 slide preview" width="100%">
</details>

📥 **[Download PowerPoint](slides/chapter-04/DBMS_Chapter04_ER_Diagrams_Relationships.pptx)** · **[View PDF](slides/chapter-04/DBMS_Chapter04_ER_Diagrams_Relationships.pdf)**

---

### Chapter 5 · Keys and ER-to-Relational Mapping

<p align="center">
  <img src="assets/chapter-05/cover.png" alt="Chapter 5 cover slide" width="80%">
</p>

The keys that identify every row, and the rules that turn an ER diagram into real tables.

| Section | Topic |
|---|---|
| 5.1 | Why keys matter |
| 5.2 | Types of keys: super, candidate, primary, alternate, foreign, composite, natural and surrogate |
| 5.3 | Mapping ER diagrams to tables (the 10 mapping steps) |
| 5.4 | Worked mapping of the university database, Figure 5.1 and `DESCRIBE` |

Also included: prime and non-prime attributes, common mistakes, review questions and **Lab Activity 5**.

<details>
<summary><b>🖼️ Slide preview</b></summary>
<br>
<img src="assets/chapter-05/preview.png" alt="Chapter 5 slide preview" width="100%">
</details>

📥 **[Download PowerPoint](slides/chapter-05/DBMS_Chapter05_Keys_ER_Mapping.pptx)** · **[View PDF](slides/chapter-05/DBMS_Chapter05_Keys_ER_Mapping.pdf)**

---

### Chapter 6 · Relational Model & Integrity Constraints

<p align="center">
  <img src="assets/chapter-06/cover.png" alt="Chapter 6 cover slide" width="80%">
</p>

The rules a database enforces so that its data always stays correct.

| Section | Topic |
|---|---|
| 6.1 | The relational model: degree and cardinality |
| 6.2 | Properties of relations |
| 6.3 | Integrity constraints: domain, key, entity integrity, referential integrity |
| 6.4 | Operations that can violate constraints |
| 6.5 | Referential actions: CASCADE, SET NULL, RESTRICT |

Also included: every constraint tested in phpMyAdmin with the real error messages, review questions and **Lab Activity 6**.

<details>
<summary><b>🖼️ Slide preview</b></summary>
<br>
<img src="assets/chapter-06/preview.png" alt="Chapter 6 slide preview" width="100%">
</details>

📥 **[Download PowerPoint](slides/chapter-06/DBMS_Chapter06_Relational_Model_Integrity.pptx)** · **[View PDF](slides/chapter-06/DBMS_Chapter06_Relational_Model_Integrity.pdf)**

---

### Chapter 7 · Functional Dependencies

<p align="center">
  <img src="assets/chapter-07/cover.png" alt="Chapter 7 cover slide" width="80%">
</p>

Which attributes decide which: the tool behind keys and normalization.

| Section | Topic |
|---|---|
| 7.1 | What is a functional dependency? Determinant and dependent |
| 7.2 | Types: trivial, non-trivial, full, partial, transitive, multivalued |
| 7.3 | Armstrong's axioms and derived rules |
| 7.4 | Attribute closure (X⁺) |
| 7.5 | Using closure to find candidate keys |
| 7.6 | The role of FDs in database design |

Also included: two "in simple words" explanation slides, Figure 7.1, presenter notes on every slide, review questions and **Lab Activity 7**.

<details>
<summary><b>🖼️ Slide preview</b></summary>
<br>
<img src="assets/chapter-07/preview.png" alt="Chapter 7 slide preview" width="100%">
</details>

📥 **[Download PowerPoint](slides/chapter-07/DBMS_Chapter07_Functional_Dependencies.pptx)** · **[View PDF](slides/chapter-07/DBMS_Chapter07_Functional_Dependencies.pdf)**

---

## 🧪 Practicals

Step-by-step lab decks: each step shows the SQL to run and the result you should see.

| Practical | Covers | Slides | Download |
|---|---|:-:|---|
| **Lab 5 & Lab 6 · Keys, Mapping and Integrity Constraints** | Chapters 5 – 6 | 27 | [PowerPoint](practicals/lab-05-06/DBMS_Practical_Lab5_Lab6_Keys_Mapping_Integrity.pptx) · [PDF](practicals/lab-05-06/DBMS_Practical_Lab5_Lab6_Keys_Mapping_Integrity.pdf) |
| **From Design to a Real Database** | Chapters 1 – 6 | 32 | [PowerPoint](practicals/design-to-database/DBMS_Practical_Design_to_Real_Database.pptx) · [PDF](practicals/design-to-database/DBMS_Practical_Design_to_Real_Database.pdf) |
| **Constraints: Create and View** | Chapter 6 | 21 | [PowerPoint](practicals/constraints/DBMS_Practical_Constraints_Create_and_View.pptx) · [PDF](practicals/constraints/DBMS_Practical_Constraints_Create_and_View.pdf) |

### Lab 5 & Lab 6 · Keys, Mapping and Integrity Constraints

<p align="center">
  <img src="assets/practical-lab-05-06/cover.png" alt="Lab 5 and Lab 6 cover slide" width="80%">
</p>

| Part | Steps |
|---|---|
| A · Lab Activity 5 | Start XAMPP, run `citycot_university.sql`, show the schema diagram, read keys with `DESCRIBE`, map a multivalued attribute, map the Library ER diagram |
| B · Lab Activity 6 | Test domain, key, entity and referential integrity constraints; violate each constraint on `courses`; `ON DELETE CASCADE`; choose referential actions |

<details>
<summary><b>🖼️ Slide preview</b></summary>
<br>
<img src="assets/practical-lab-05-06/preview.png" alt="Lab 5 and Lab 6 slide preview" width="100%">
</details>

### From Design to a Real Database

<p align="center">
  <img src="assets/practical-design-to-database/cover.png" alt="Design to Real Database cover slide" width="80%">
</p>

The complete flow in 6 stages, all on `citycot_university` (students, departments, courses and classes):

| Stage | What you do |
|:-:|---|
| 1 | **Requirements**: business rules, entities and attributes |
| 2 | **Three-schema architecture**: external, conceptual and internal levels |
| 3 | **ER diagram**: attribute types, relationships, cardinality and participation |
| 4 | **Relational schema**: mapping rules and the schema diagram |
| 5 | **Real database**: `CREATE DATABASE`, `CREATE TABLE`, `INSERT`, `UPDATE` |
| 6 | **Use & test**: views, constraints, data independence and `ON DELETE CASCADE` |

<details>
<summary><b>🖼️ Slide preview</b></summary>
<br>
<img src="assets/practical-design-to-database/preview.png" alt="Design to Real Database slide preview" width="100%">
</details>

### Constraints: Create and View

<p align="center">
  <img src="assets/practical-constraints/cover.png" alt="Constraints practical cover slide" width="80%">
</p>

| Part | Steps |
|---|---|
| A | Open the MySQL command line (XAMPP Shell) and phpMyAdmin |
| B | Create the six constraints with names (`pk_`, `uq_`, `chk_`, `fk_`) and test them |
| C | Add and drop constraints with `ALTER TABLE` |
| D | View constraints: `SHOW CREATE TABLE`, `information_schema`, and phpMyAdmin |

<details>
<summary><b>🖼️ Slide preview</b></summary>
<br>
<img src="assets/practical-constraints/preview.png" alt="Constraints practical slide preview" width="100%">
</details>

---

## 🔁 Week 15 Revision

<p align="center">
  <img src="assets/revision-week-15/cover.png" alt="Week 15 revision cover slide" width="80%">
</p>

One deck to revise **Chapters 1 – 7** before the final examination: key terms and a quick check for every chapter (questions, then answers), the mapping summary, worked problems with solutions, revision checklists, exam tips, and a practical test.

<details>
<summary><b>🖼️ Slide preview</b></summary>
<br>
<img src="assets/revision-week-15/preview.png" alt="Week 15 revision slide preview" width="100%">
</details>

📥 **[Download PowerPoint](revision/week-15/DBMS_Week15_Revision_Ch1-7.pptx)** · **[View PDF](revision/week-15/DBMS_Week15_Revision_Ch1-7.pdf)** · 44 slides

---

## 🗄️ SQL scripts

Run any script in **phpMyAdmin** (SQL tab) or the **MySQL command line**. Running a database script again resets it to its original state.

| Script | What it does | Used in |
|---|---|---|
| [`citycot_university.sql`](sql/citycot_university.sql) | The book's sample database (Appendix A): departments, lecturers, students, courses, enrollments | Chapters 5 – 7, Lab 5 & Lab 6 |
| [`citycot_university_full.sql`](sql/citycot_university_full.sql) | Full version: adds classes, student phones, dependants and the student / lecturer views (Puntland `0907` phone numbers) | Design to Real Database |
| [`ch6_constraint_tests.sql`](sql/ch6_constraint_tests.sql) | Statements that test each integrity constraint, with the expected errors | Chapter 6, Lab 6 |
| [`citycot_practice_flow.sql`](sql/citycot_practice_flow.sql) | Stage 6 tests of the Design to Real Database practical | Design to Real Database |
| [`constraints_practice.sql`](sql/constraints_practice.sql) | Create, test, add, drop and view named constraints on an `exams` table | Constraints practical |

---

## 🧭 How to use these materials

| If you are… | Do this |
|---|---|
| **A student** | Open the **PDF** to read the slides on your phone or computer, then read the same chapter in the course book. |
| **Doing a practical** | Start **XAMPP** (Apache + MySQL), open **phpMyAdmin**, run the SQL script for that practical, then follow the deck step by step and compare your result with the slide. |
| **Drawing ER diagrams** (Chapter 4) | Use **draw.io / diagrams.net**, and draw the university diagram yourself before you look at Figure 4.1. |
| **Revising for an exam** | Use the **Week 15 Revision** deck, then redo the worked examples (mapping, closure, candidate keys) without looking. |

📦 **Download everything at once:** click the green **Code** button at the top of this page, then **Download ZIP**.

---

## 📁 Repository structure

```text
SEMESTERFIVE-MATERIALSOFDBMS/
├── README.md
├── slides/
│   ├── chapter-04/  (.pptx and .pdf)
│   ├── chapter-05/
│   ├── chapter-06/
│   └── chapter-07/
├── practicals/
│   ├── lab-05-06/
│   ├── design-to-database/
│   └── constraints/
├── revision/
│   └── week-15/
├── sql/              (.sql scripts for phpMyAdmin / MySQL)
└── assets/
    ├── banner/banner.png
    └── chapter-NN/ · practical-*/ · revision-week-15/  (cover.png, preview.png)
```

New chapters follow the same pattern: `slides/chapter-NN/` for the decks and `assets/chapter-NN/` for the pictures.

---

<p align="center">
  <sub>© CityCot University · Faculty of Computing and IT · Prepared by Engr Mohamud Abdullahi Hamud</sub>
</p>
