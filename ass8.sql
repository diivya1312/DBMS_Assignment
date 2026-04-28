-- Assignment No. 8
-- 1. Create Database PCCOE
use PCCOE


-- 2. Create following Collections
Teachers Collection (Insert sample documents)
db.Teachers.insertMany([
{ Tname: "Praveen", dno: 1, dname: "COMP", experience: 8, salary: 12000, date_of_joining: new Date("2018-06-10") },
{ Tname: "Amit", dno: 2, dname: "IT", experience: 5, salary: 9000, date_of_joining: new Date("2020-01-15") },
{ Tname: "Sneha", dno: 3, dname: "E&TC", experience: 7, salary: 15000, date_of_joining: new Date("2017-03-20") },
{ Tname: "Ravi", dno: 1, dname: "COMP", experience: 3, salary: 8000, date_of_joining: new Date("2022-08-01") }
])

Students Collection
db.Students.insertMany([
{ Sname: "ABC", roll_no: 1, class: "FY" },
{ Sname: "XYZ", roll_no: 2, class: "SY" },
{ Sname: "PQR", roll_no: 3, class: "TY" }
])

-- 3. Find the information about all teachers
db.Teachers.find()


-- 4. Find the information about all teachers of computer department
db.Teachers.find({ dname: "COMP" })


-- 5. Find the information about all teachers of computer, IT, and E&TC department
db.Teachers.find({ dname: { $in: ["COMP", "IT", "E&TC"] } })


-- 6. Find the information about all teachers of computer, IT, and E&TC department having salary ≥ 10000
db.Teachers.find({
    dname: { $in: ["COMP", "IT", "E&TC"] },
    salary: { $gte: 10000 }
})


-- 7. Find the student information having roll_no = 2 or Sname = xyz
db.Students.find({
    $or: [
        { roll_no: 2 },
        { Sname: "XYZ" }
    ]
})


-- 8. Update the experience of teacher Praveen to 10 years (insert if not exists)
db.Teachers.updateOne(
    { Tname: "Praveen" },
    { $set: { experience: 10 } },
    { upsert: true }
)


-- 9. Update the department of all the teachers working in IT department to COMP
db.Teachers.updateMany(
    { dname: "IT" },
    { $set: { dname: "COMP" } }
)


-- 10. Find the teachers name and their experience from teachers collection
db.Teachers.find(
    {},
    { Tname: 1, experience: 1, _id: 0 }
)


-- 11. Using Save() method insert one entry in department collection
db.Department.save({ dname: "COMP", dno: 1 })


-- 12. Using Save() method change the department of teacher Praveen to IT
db.Teachers.save({
    _id: ObjectId("PUT_EXISTING_ID_HERE"),
    Tname: "Praveen",
    dno: 2,
    dname: "IT",
    experience: 10,
    salary: 12000
})


-- 13. Delete all the documents from teachers collection having IT dept.
db.Teachers.deleteMany({ dname: "IT" })
14. Display first 3 documents in teachers collection in ascending order using pretty()
db.Teachers.find()
.sort({ Tname: 1 })
.limit(3)
.pretty()