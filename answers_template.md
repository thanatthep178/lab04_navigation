# Lab L4 · answers.md (TH)

ชื่อ-สกุล: 
รหัสนักศึกษา: 
ลิงก์ repo: 

## Q1 · Story สู่โค้ด
แต่ละหน้าจอและลูกศร ตอบ story ข้อไหน? เลือกลูกศรหนึ่งเส้นบนแผนผัง แล้วชี้บรรทัด push/pop ที่ตรงกันในโค้ดของคุณ


## Q2 · การไหลของข้อมูล
ทำไม Detail รับ Task ทาง constructor และ Home `await` ผลลัพธ์ แทนที่หน้าจออื่นจะแก้ลิสต์ของ Home เอง? ถ้าผู้ใช้กด back ค่าที่ได้คืออะไร และโค้ดคุณรับมืออย่างไร?


## Q3 · Lifecycle
log ของคุณแสดงลำดับอะไร (วาง log จริง) เพราะอะไร และแอปจริงควรบันทึกอะไรใน `onPause`?


## ตารางทดสอบ

| ประเภท | input หรือการกระทำ | ผลที่คาดหวัง | ผลจริง |
|---|---|---|---|
| Normal | + → พิมพ์ “Lab report” → Enter | แถวใหม่ “Lab report” สถานะ Open |  |
| Boundary | + → พิมพ์แต่ช่องว่าง → Enter | อยู่หน้า Add ไม่มีอะไรเพิ่ม |  |
| Failure | + → กดลูกศร back โดยไม่พิมพ์ | กลับ Home ลิสต์ไม่เปลี่ยน ไม่ crash |  |
| Normal | แตะแถว → Mark done | แถวนั้นแสดง Done |  |
| Lifecycle | เปิดแถว → ปุ่ม Home → เปิดแอปอีกครั้ง → back | initState → paused → dispose |  |

## การใช้ AI
(ใช้ AI ไหม ตัวไหน ใช้ทำอะไร · ไม่ใช้ เขียนว่า “ไม่ใช้”)

---

# Lab L4 · answers.md (EN)

Name: 
Student ID: 
Repo link: 

## Q1 · Story to code
Which story does each screen and arrow meet? Pick one arrow on your map and point at the matching push/pop line in your code.


## Q2 · Data flow
Why does Detail get the Task by constructor, and Home `await` a result, instead of the other screens changing Home’s list? What comes back when the user presses back, and how does your code handle it?


## Q3 · Lifecycle
What order does your log show (paste the real log), why, and what should a real app save in `onPause`?


## Test table

| Type | Input or action | Expected | Actual |
|---|---|---|---|
| Normal | + → type “Lab report” → Enter | new row “Lab report”, Open |  |
| Boundary | + → type only spaces → Enter | stays on Add, nothing added |  |
| Failure | + → back arrow, nothing typed | Home, list unchanged, no crash |  |
| Normal | tap a row → Mark done | that row shows Done |  |
| Lifecycle | open a row → Home button → reopen the app → back | initState → paused → dispose |  |

## AI use
(Did you use AI? Which tool, and for what? If not, write “none”.)
