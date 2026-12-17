# Lab L4 · Answers (67112938)

## ตาราง Story → หน้าจอ → Route

| Story | หน้าจอ (Class) | Route และข้อมูลบนลูกศร |
| :--- | :--- | :--- |
| S1: See my task list | `HomeScreen` | หน้าจอเริ่มต้น (start screen / hub) แสดงรายการ task |
| S2: Add a task | `AddScreen` | `Home → Add`: `push AddScreen()` (ไม่ส่งข้อมูลเข้า) / `Add → Home`: `pop(Task(title))` |
| S3: Open a task, mark it done | `DetailScreen` | `Home → Detail`: `push DetailScreen(task: t)` / `Detail → Home`: `pop(true)` |
| S4: Going back never loses my list | `HomeScreen` (กด back จากหน้าอื่น) | กดปุ่มย้อนกลับ = `pop(null)` ลิสต์เดิมยังคงอยู่และแอปไม่ crash |

---

## ตารางทดสอบ 5 กรณี

| กรณี | การกระทำ | ผลที่คาดหวัง | ผลจริง |
| :--- | :--- | :--- | :--- |
| ปกติ | `+` → พิมพ์ `"Buy milk"` → Enter | แถวใหม่ `"Buy milk"` สถานะ `Open` | เพิ่มแถว `"Buy milk"` สถานะ `Open` บนหน้า Home (ทดสอบจริงบน S24 Ultra และผ่าน `flutter test`) |
| ขอบเขต | `+` → พิมพ์แต่ช่องว่าง → Enter | อยู่หน้า Add ไม่มีอะไรเพิ่ม | ผ่านการตรวจสอบใน `flutter test` (`All tests passed!`) อยู่หน้า Add ต่อและไม่เพิ่มรายการใหม่ |
| ล้มเหลว | `+` → กดลูกศร back โดยไม่พิมพ์ | กลับ Home ลิสต์ไม่เปลี่ยน ไม่ crash | ผ่านการตรวจสอบใน `flutter test` (`All tests passed!`) กลับหน้า Home รายการเดิมไม่หายและไม่ crash |
| ปกติ | แตะแถว `"Read T4 notes"` → กด `Mark done` | แถวนั้นแสดง `Done` | แถว `"Read T4 notes"` เปลี่ยนสถานะเป็น `Done` (ทดสอบจริงบน S24 Ultra และผ่าน `flutter test`) |
| Lifecycle | เปิดแถว → กดปุ่ม Home → เปิดแอปอีกครั้ง → กด back | `initState` → `paused` → `dispose` | ได้ลำดับ log `Detail: initState` → `App: paused` → `Detail: dispose` บน S24 Ultra |

ผลรวม `flutter test`: `00:05 +7: All tests passed!`

---

## Log Lifecycle จริง (จาก Debug Console / Terminal บน S24 Ultra)

```text
I/flutter (15846): Detail: initState
I/flutter (15846): App: paused
I/flutter (15846): Detail: dispose
```

---

## Q1 · Story สู่โค้ด
* **หน้าจอและลูกศรแต่ละเส้นตรงกับ story ข้อใด:**
  * `HomeScreen` เป็นหน้าเริ่มต้นและศูนย์กลางตอบ **S1** (ดูรายการ task) และรองรับ **S4** เมื่อกดย้อนกลับแล้วรายการเดิมไม่หาย
  * ลูกศรไป–กลับระหว่าง `Home` กับ `Add` (`push AddScreen()` และ `pop(Task(title))`) ตอบ **S2** (เพิ่ม task ใหม่) และเมื่อกดลูกศรย้อนกลับ (`pop(null)`) ตอบ **S4**
  * ลูกศรไป–กลับระหว่าง `Home` กับ `Detail` (`push DetailScreen(task: t)` และ `pop(true)`) ตอบ **S3** (เปิดดูรายละเอียดและทำเครื่องหมายว่าเสร็จแล้ว)
* **ตัวอย่างลูกศรหนึ่งเส้นที่ตรงกับโค้ด (เส้น S2: `Home ↔ Add`):**
  * ขาไปอยู่ใน `lib/screens/home_screen.dart` บรรทัดที่ 17–20 (`final task = await Navigator.push<Task>(context, MaterialPageRoute<Task>(builder: (_) => const AddScreen()));`)
  * ขากลับอยู่ใน `lib/screens/add_screen.dart` บรรทัดที่ 15 (`Navigator.pop(context, Task(t));`) และฝั่ง `HomeScreen` นำผลลัพธ์ไปอัปเดตลิสต์ในบรรทัดที่ 21–22 (`if (!mounted || task == null) return;` และ `setState(() => _tasks.add(task));`)

## Q2 · การไหลของข้อมูล
* **เหตุผลที่ `DetailScreen` รับ `Task` ทาง constructor และ `HomeScreen` ใช้ `await` รับผลลัพธ์:** การส่งข้อมูลผ่าน constructor ช่วยให้ `DetailScreen` รู้แค่ข้อมูลที่ต้องใช้แสดงผลโดยไม่ต้องผูกติดกับ state หรือวิธีเก็บลิสต์ภายในของ `HomeScreen` ส่วนการให้ `HomeScreen` เป็นเจ้าของลิสต์ `_tasks` และรอรับค่าจาก `await Navigator.push(...)` ทำให้มีจุดแก้ไขข้อมูลรวมศูนย์ที่เดียว (single source of truth) ลดความซับซ้อนและลดโอกาสเกิดบั๊กที่ UI ไม่อัปเดตเมื่อแก้ข้อมูลข้ามหน้าจอ
* **หากผู้ใช้กด back ค่าที่ได้คืออะไร และโค้ดรับมืออย่างไร:** จะได้ค่า `null` กลับมา ในโค้ด `lib/screens/home_screen.dart` ใช้ชนิดข้อมูลแบบ nullable (`Task?` และ `bool?` ผ่าน `Navigator.push<Task>` และ `Navigator.push<bool>`) และตรวจสอบก่อนเรียก `setState` ด้วย `if (!mounted || task == null) return;` ใน `_openAdd()` และ `if (!mounted || done != true) return;` ใน `_openDetail()` เพื่อป้องกัน error `type 'Null' is not a subtype` และไม่แก้ไขลิสต์เมื่อผู้ใช้ยกเลิก

## Q3 · Lifecycle
* **ลำดับ log ที่ได้และเหตุผล:** log แสดงลำดับ `Detail: initState` → `App: paused` → `Detail: dispose` เพราะเมื่อแตะเปิดหน้า Detail ตัว Flutter จะสร้าง `State` และเรียก `initState()` ครั้งเดียว จากนั้นเมื่อกดปุ่ม Home พับแอปลงไปเบื้องหลัง `AppLifecycleListener` จึงจับสถานะได้และเรียก `onPause()` และเมื่อสลับกลับเข้ามาในแอปแล้วกด back หน้า Detail ถูก pop ออกจาก navigation stack จึงเรียก `dispose()` เพื่อคืนทรัพยากร
* **สิ่งที่แอปจริงควรบันทึกใน `onPause`:** ควรบันทึกข้อมูลที่ยังไม่ได้เซฟลงที่เก็บถาวรหรือฐานข้อมูลในเครื่อง (เช่น ข้อความฉบับร่างในฟอร์ม รายการ task หรือตำแหน่งการอ่านล่าสุด) รวมถึงหยุดงานที่ใช้ทรัพยากรเบื้องหลังชั่วคราว เช่น การเล่นสื่อหรือตัวจับเวลา เพื่อป้องกันข้อมูลสูญหายหากระบบปิดแอปขณะอยู่เบื้องหลัง

## การใช้ AI
ใช้ผู้ช่วย AI ช่วยตรวจสอบโครงสร้างโค้ดทั้ง 5 ไฟล์ ช่วยจัดโครงร่างคำตอบและตารางทดสอบในไฟล์นี้ รวมถึงช่วยสร้างร่างแผนผัง navigation (`67112938_L4_S4.png`) โดยผู้เขียนได้นำโค้ดมารันจริงบน S24 Ultra เก็บภาพหน้าจอ S1–S3 บันทึก log lifecycle จากเครื่องจริง และรัน `flutter test` ตรวจสอบด้วยตนเองทั้งหมด