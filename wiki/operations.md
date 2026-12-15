# Build และการยืนยันผล

[สารบัญ](index.md) · [API](api.md) · [แนวทาง AI](../AGENTS.md)

## Java และ WAR

โครงการ NetBeans/Ant ใช้ [build.xml](../build.xml) ตรวจ nbproject/project.properties ในเครื่องก่อน build ค่าที่ตรวจตอนตั้งต้นคือ javac.source และ javac.target 1.8, war.name เป็น NextStepMobileStockServiceAPI.war ไฟล์ nbproject ถูก ignore ใน [.gitignore](../.gitignore) จึงต้องตรวจว่ามี metadata และ library ของ NetBeans ใน checkout ใหม่ด้วย

- ใช้ Clean and Build ใน NetBeans บนเครื่องพัฒนา แล้วตรวจ WAR ใน dist ก่อน deploy ไปยัง Tomcat ทดสอบ อย่าเขียน class ลง build/web ที่กำลังให้บริการโดยตรง
- หากคอมไพล์แยกด้วย JDK 17 ใช้ javac --release 8 และ classpath ของโปรเจกต์ ตรวจ major version 52 ด้วย javap -verbose เมื่อพบ UnsupportedClassVersionError ให้ตรวจ JVM ของ Tomcat และ class ที่ deploy จริง ไม่ใช่เฉพาะ JDK ใน terminal
- หลัง redeploy ตรวจ HTTP status, Content-Type และผลลัพธ์ของ endpoint ที่เปลี่ยนด้วยฐานทดสอบที่ได้รับอนุญาต ไม่ใช้ผลเปิดหน้า root แทนผล API

## เลือกชุดทดสอบ

ไฟล์เหล่านี้เป็น Java main ไม่ใช่ JUnit ให้คอมไพล์ลงโฟลเดอร์ทดสอบแยกจาก WAR และใส่ classes กับ dependencies ใน classpath

| คลาสที่รัน | สิ่งที่ตรวจ |
|---|---|
| [MobileStockServiceApi.ProductInfoSearchTest](../test/ProductInfoSearchTest.java) | การแบ่งคำและเงื่อนไขค้นหา |
| [ProductInfoPriceParityTest](../test/ProductInfoPriceParityTest.java) | สูตร BigDecimal เฉพาะกรณีที่กำหนด ไม่ได้เทียบ Marketplace สด |
| [MobileStockServiceApi.ProductInfoReportTest](../test/ProductInfoReportTest.java) | วันรายงานและผลรวมจากข้อมูลทดสอบ |
| [MobileStockServiceApi.ProductInfoReportSqlTest](../test/ProductInfoReportSqlTest.java) | SQL บนฐานทดสอบ ต้องส่งไฟล์ config และชื่อฐาน |
| [MobileStockServiceApi.ProductInfoReportLiveTest](../test/ProductInfoReportLiveTest.java) | รับ config, ชื่อฐาน และ SQL ที่จะรัน ตรวจคำสั่งก่อน ใช้เฉพาะ SELECT ที่อนุญาต |

สำหรับรายงาน ทดสอบทั้งฐานมีสาขาและไม่มีสาขา เปลี่ยนลูกค้าโดยคงหน่วย แล้วเปลี่ยนหน่วยโดยคงลูกค้า ตรวจยอดรวมและวันอ้างอิงตาม [กฎรายงาน](sales.md) ห้ามเผยแพร่ข้อมูลการเชื่อมต่อหรือผลดิบที่ระบุลูกค้า
