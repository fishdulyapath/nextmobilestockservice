# เส้นทางคำขอและสิทธิ์

[สารบัญ](index.md) · [API](api.md) · [ราคา](sales.md)

## จาก Flutter ไปฐานข้อมูล

1. Flutter ต่อ host กับ /NextStepMobileStockServiceAPI/service/v1 แล้วตามด้วย path ของเมธอด ตรวจ context ของ WAR ที่ deploy แยกจากพอร์ต
2. [ApplicationConfig](../src/java/MobileStockServiceApi/ApplicationConfig.java) ประกาศ service และลงทะเบียน [MobileStockServiceAPI](../src/java/MobileStockServiceApi/MobileStockServiceAPI.java) ที่ประกาศ v1 ส่วน [อีก ApplicationConfig](../src/java/RESTInterfaceService/ApplicationConfig.java) ประกาศ smlapi และลงทะเบียน resource เดียวกัน ไม่สรุปว่าทั้งสอง URL ทำงานจริงจนกว่าจะตรวจ container
3. สำหรับ CORS ตรวจ [filter ที่ service ลงทะเบียน](../src/java/SMLWebService/CORSFilter.java) และ [web.xml](../web/WEB-INF/web.xml) ส่วน servlet mapping ใน XML อยู่ในคอมเมนต์ อย่าสับสนกับ listener ของ log4j
4. ตัวอย่าง getProductInfoReport เรียก [ระบบเลือก config](../src/java/utils/_global.java) ผ่าน FILE_CONFIG(provider) แล้วใช้ [ตัวเชื่อมต่อ](../src/java/utils/_routine.java) เปิด database ที่แปลงเป็นตัวเล็ก ตรวจการจับคู่ provider กับฐานก่อนแก้ SQL

## การเข้าใช้

- authentication ใช้ provider_name, database_name, user_code, password ผ่าน query ต่างจาก provider, dbname, usercode ของกลุ่มรายงาน ดู success ใน JSON ด้วย ห้ามเก็บ URL พร้อม credential
- getErpUserPermission และ getErpUserPermissionLogin อ้าง msc_permission ส่วนการบันทึกใช้ upDatePermission แยก info_list ของหน้า “ตรวจสอบ” ออกจาก product_info_list ของ “เช็คราคาขายและยอดขาย”
- canViewProductInfo ตรวจผู้ใช้ใน erp_user และเงื่อนไข SUPERADMIN หรือ product_info_list=1 ใช้กับ getCustomerList, getProductInfoItems, getCustomerItemPrice, getProductInfoReport ไม่ใช่หลักฐานว่าทุก endpoint ตรวจเหมือนกัน
- ensureProductInfoPermissionColumn มี CREATE TABLE และ ALTER TABLE ส่วน ensurePricePermissionTable มี CREATE TABLE ดังนั้นถ้าเจอ 400 ให้ดู ERROR และสิทธิ์ฐานข้อมูลก่อนสรุปว่า URL ผิด
- getErpUserPricePermission, getErpUserPricePermissionLogin และ upDatePricePermission ใช้ msc_price_permission.price_0 ถึง price_9 ควบคุมช่องที่พนักงานเห็น ไม่ใช่ price_level ของลูกค้า
