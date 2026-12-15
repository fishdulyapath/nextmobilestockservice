# NextStepMobileStockServiceAPI | LLM Wiki

เริ่มที่คำถาม แล้วตามไปยังซอร์ส Java ที่ลิงก์ในบทนั้น ข้อมูลตั้งต้นจาก revision 0b49425 วันที่ 2026-12-15 ไม่ใช่การรับรองรุ่นที่ deploy

| งาน | อ่าน |
|---|---|
| หา URL, HTTP method และชื่อเมธอด Java | [สารบัญ API](api.md) |
| ไล่ 400/403/404, Login, provider, สิทธิ์ | [โครงสร้างและสิทธิ์](architecture.md) |
| ราคาไม่ตรง ค้นหาไม่เจอ ยอดขายและสต็อกแยกสาขา | [สินค้าและยอดขาย](sales.md) |
| ตะกร้า ตรวจนับ โอน อนุมัติ บาร์โค้ด | [งานคลัง](inventory.md) |
| คอมไพล์ WAR ทดสอบ Java และตรวจรุ่น deploy | [ทดสอบและเผยแพร่](operations.md) |
| กติกาก่อนเริ่มและก่อนส่งงาน | [AGENTS](../AGENTS.md) · [ดูแล Wiki](maintenance.md) · [ประวัติ](log.md) |

แหล่งจริงคือ [src/java](../src/java/) ของ repo นี้ ฝั่ง Flutter อยู่ที่ `D:\flutterProject\2026\nextstepmobilestock` ดู wiki/index.md และ lib/repository/webservice_repository.dart ใน repo นั้น ไฟล์ Java ในราก Flutter เป็นสำเนา ไม่ใช่ซอร์สที่จะ deploy
