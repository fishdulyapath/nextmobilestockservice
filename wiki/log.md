# ประวัติ Wiki

[สารบัญ](index.md) · [วิธีดูแล](maintenance.md)

## 2026-12-18 | ตรวจที่เก็บรายบรรทัด

ปรับ MobileStockServiceAPI.java และ inventory.md คอมไพล์ Java 8 ผ่าน ทดสอบ API dev กับ kbgtest สร้าง msc_cart และ msc_cart_detail ตาม README Flutter ทดสอบที่เก็บผิดถูกปฏิเสธ อ่านกลับ NSSHF1218-0, -1, -2 พบต้นทาง 2308 และ 2605 ครบ โอนจริงเหลือ 1 และ 5 ปลายทาง 0112 ได้ 2 แฮนเฮลด์ NSSHF1218-4 และ -4-2 แยกที่เก็บถูกต้อง ยังไม่ได้ทดสอบ mergeCart กับเอกสารจริง

## 2026-12-15 | ตั้งต้น backend

อ้างอิง Java revision 0b49425 ตรวจ annotation ใน MobileStockServiceAPI.java, SQL ใน ProductInfoReport.java, การลงทะเบียน resource และชุดทดสอบ เพิ่ม [AGENTS.md](../AGENTS.md) และ [ตัวตรวจ Wiki](../tools/check-wiki.ps1) สำหรับลิงก์และรายการ API ไม่มีการแก้ runtime หรือทดสอบฐานข้อมูลสด
