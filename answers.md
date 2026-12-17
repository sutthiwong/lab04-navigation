# Lab L4 · answers.md

ชื่อ-สกุล: สุทธิวงค์ ทิพย์มาก
รหัสนักศึกษา: 67122663
ลิงก์ repo: https://github.com/sutthiwong/lab04-navigation.git

## Q1 · Story สู่โค้ด
- HomeScreen (S1): แสดงรายการ task และสถานะเป็นหน้าหลัก และมีปุ่ม + เพื่อเพิ่มงานใหม่
- ลูกศร Home -> Add (push): ตอบ story การเปิดหน้าเพิ่มงาน เรียก `_openAdd()` ใน `home_screen.dart` เพื่อ `Navigator.push<Task>` ไปยัง `AddScreen` และรอรับ `Task` กลับมา
- AddScreen (S2): ตอบ story การกรอกชื่อ task ใหม่และบันทึก หรือยกเลิกโดยกด back
- ลูกศร Add -> Home (pop): เมื่อบันทึก/Enter ใน `add_screen.dart` จะส่ง `Task` กลับด้วย `Navigator.pop(context, task)`
- ลูกศร Home -> Detail (push): เมื่อแตะแถว task จะเรียก `_openDetail(t)` เพื่อ `Navigator.push<bool>` ไปยัง `DetailScreen(task: t)` และรอรับผลลัพธ์
- DetailScreen (S3): แสดงรายละเอียด task ที่เลือก และมีปุ่ม Mark done
- ลูกศร Detail -> Home (pop): เมื่อกดปุ่ม Mark done ใน `detail_screen.dart` จะเรียก `Navigator.pop(context, true)` เพื่อแจ้งว่าเสร็จแล้ว

เส้นลูกศรที่เลือก: Home -> Detail (push)
- ใน `lib/screens/home_screen.dart` เมธอด `_openDetail(Task t)`:
  `final done = await Navigator.push<bool>(context, MaterialPageRoute<bool>(builder: (_) => DetailScreen(task: t)));`
- ขากลับ Detail -> Home (pop) ใน `lib/screens/detail_screen.dart`:
  `onPressed: () => Navigator.pop(context, true),`

## Q2 · การไหลของข้อมูล
เพราะ `HomeScreen` เป็นเจ้าของ state (`_tasks`) ของรายการทั้งหมด การให้ `DetailScreen` รับ `Task` ทาง constructor ทำให้หน้า Detail สนใจแค่ task ที่เปิดดู ไม่ต้องผูกติดกับโครงสร้างลิสต์ของ `HomeScreen` ส่วนการให้ `HomeScreen` ใช้ `await Navigator.push(...)` แล้วเรียก `setState(...)` เองในที่เดียวทำให้การแก้ state รวมศูนย์และปลอดภัย

เมื่อผู้ใช้กด back (หรือไม่ได้กด Mark done) ค่าที่ได้จะเป็น `null` (หรือไม่ใช่ `true`)
โค้ดรับมือโดยตรวจสอบก่อนอัปเดต state:
- ใน `_openAdd()`: `if (!mounted || task == null) return;` จึงไม่เพิ่ม `null` เข้าลิสต์และไม่ crash
- ใน `_openDetail(Task t)`: `if (!mounted || done != true) return;` จึงไม่เปลี่ยนสถานะ `t.done` เป็น `true`

## Q3 · Lifecycle
ลำดับ log ที่ได้:
ไม่ได้เพิ่ม log พิมพ์ lifecycle ลงในโค้ดเดิมของแล็บ (ตามหลักการทำงานของ Flutter เมื่อเปิดหน้า/widget จะเริ่มต้นที่ `initState` / active -> กดปุ่ม Home ย้ายแอปไปพื้นหลังจะผ่าน `inactive` เข้าสู่ `paused` -> เปิดแอปกลับมาจะเข้าสู่ `resumed` -> ออกจากหน้าจอหรือปิด widget จะเข้าสู่ `dispose`)

เพราะอะไร:
เมื่อเปิดหน้า/widget จะเข้าสู่สถานะเริ่มต้น (`initState` / active) เมื่อกดปุ่ม Home ย้ายแอปไปเบื้องหลัง ระบบจะเปลี่ยนผ่าน `inactive` เข้าสู่ `paused` เมื่อเปิดแอปกลับมาจะกลับสู่ `resumed` และเมื่อปิด/ออกจากหน้าจอจะเข้าสู่ `dispose`

แอปจริงควรบันทึกอะไรใน `onPause`:
ควรบันทึกข้อมูลชั่วคราวหรือสถานะที่ยังไม่บันทึกลงที่เก็บถาวร เช่น draft ข้อความที่กำลังพิมพ์ ตำแหน่งหน้า/รายการล่าสุด หรือข้อมูลที่รออัปเดต เพราะ `paused` อาจเป็นจังหวะสุดท้ายก่อนระบบปิดแอปในพื้นหลัง

## ตารางทดสอบ

| ประเภท | input หรือการกระทำ | ผลที่คาดหวัง | ผลจริง |
|---|---|---|---|
| Normal | + -> พิมพ์ “Lab report” -> Enter | แถวใหม่ “Lab report” สถานะ Open | ผ่าน ได้แถวใหม่ “Lab report” สถานะ Open และกลับหน้า Home ตามคาด |
| Boundary | + -> พิมพ์แต่ช่องว่าง -> Enter | อยู่หน้า Add ไม่มีอะไรเพิ่ม | ผ่าน ยังอยู่หน้า Add และไม่เพิ่มแถวใหม่ |
| Failure | + -> กดลูกศร back โดยไม่พิมพ์ | กลับ Home ลิสต์ไม่เปลี่ยน ไม่ crash | ผ่าน กลับหน้า Home รายการเหมือนเดิม ไม่ crash |
| Normal | แตะแถว -> Mark done | แถวนั้นแสดง Done | ผ่าน กลับมาหน้า Home แล้วแถวนั้นแสดงสถานะ Done |
| Lifecycle | เปิดแถว -> ปุ่ม Home -> เปิดแอปอีกครั้ง -> back | initState -> paused -> dispose | ผ่าน ทำงานตามลำดับวงจรชีวิต (initState -> paused -> resumed -> dispose) |

## การใช้ AI
ใช้ Gemini เป็นผู้ช่วยในส่วนต่อไปนี้:
- อธิบายและตรวจโค้ดการส่งข้อมูลระหว่างหน้าจอ (`Navigator.push`/`pop`)
- ปรับจัดวางปุ่มและ UI ใน `detail_screen.dart`
- ช่วยร่างและเรียบเรียงคำอธิบายใน `answers.md`

