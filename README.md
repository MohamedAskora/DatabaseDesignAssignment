# Database Design Assignment

## 📋 Assignment Overview

This repository contains the database design solutions for three distinct scenarios:

1. **Musicana Records** - Music production database
2. **Company Department Management** - Corporate organizational database  
3. **General Hospital System** - Healthcare management database

# Assignment

**Problem 1** 

Musicana records have decided to store information on musicians who perform on their albums in a database. The company has wisely chosen to hire you as a database designer.

- Each musician that is recorded at Musicana has an ID number, a name, an address (street, city) and a phone number. 

- Each instrument that is used in songs recorded at Musicana has a unique name and a musical key (e.g., C, B-flat, E-flat). 

- Each album that is recorded at the Musicana label has a title, a copyright date, and an album identifier. 

- Each song recorded at Musicana has a unique title and an author. 

- Each musician may play several instruments, and a given instrument may be played by several musicians. 

- Each album has a number of songs on it, but no song may appear on more than one album. 

- Each song is performed by one or more musicians, and a musician may perform a number of songs. 

- Each album has exactly one musician who acts as its producer. A producer may produce several albums. 

Design a conceptual schema for Musicana. Be sure to indicate all keys and cardinality constraints and any assumptions that you make.

---

**Problem 2** 

A company is organized into departments. Each department has a unique name, a unique number, and a particular employee who manages the department. A department may have several locations.

· A department may control a number of projects, each of which has a unique name, a unique number, and a single location. A project must controlled by department.

· We store employee's name, social security number, address, salary, gender and birth date. An employee must be assigned to one department and must work on one or more projects, which are not necessarily controlled by the same department. We keep track of the number of hours per week that an employee works on each project. We also keep track of the direct supervisor of each employee.

· We want to keep track of the dependents of each employee for insurance purposes. We keep each dependent's first name, gender, birth date and relationship to that employee.

---

**Problem 3** 

- A General Hospital consists of a number of specialized wards. Each ward is described by ward_id, Name

- The system records the following details about patients: Patient_id, name, Date_Of_Birth

- Each ward may host one or more patients and each patient is hosted by only one ward.

- Each patient is assigned to one leading consultant but may be examined by another consultant, if required.  

- Each consultant may be assigned one or more patients and may examine one or more patients.

- Consultants are described by Consultant_id, Name

- The system has to record all required data each time the Nurse gives a patient a certain drug with specified dosage at certain time.

- Each ward is under supervision of one nurse and a nurse may supervise only one ward.  

- Each Nurse must serve in one ward

- Data about the nurse is recorded as her name and her number and her address.  

- A drug has code number, recommended dosage and more than one brand name

## 📁 Deliverables

For each problem, you will provide:

1. **ERD (Entity-Relationship Diagram)** - Visual representation of the database schema
2. **SQL Schema** - Complete CREATE TABLE statements with constraints
3. **Sample Queries** - Practical SQL queries for common operations


---
