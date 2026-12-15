# ตะกร้า การอนุมัติ และบาร์โค้ด

[สารบัญ](index.md) · [API](api.md) · [ยอดขาย](sales.md)

อ้างอิง [MobileStockServiceAPI.java](../src/java/MobileStockServiceApi/MobileStockServiceAPI.java) ค้นด้วยชื่อ path เพื่อเปิดทั้งการอ่าน JSON และ SQL ในจุดเดียว

## ไล่เอกสารหายหรือยอดผิด

1. ตรวจ provider, dbname, branchcode, transflag และ search ของ getCartList เทียบกับ doc_no ใน msc_cart ตัวกรองจาก Flutter คือ 0 ตรวจนับ, 1 ขอโอน, 2 โอน, 4 แฮนเฮลด์ ไม่ใช่ status และไม่ใช่ trans_flag ของรายการขาย ERP
2. แยกตะกร้าหลัก msc_cart / msc_cart_detail กับตะกร้าย่อย msc_cart_sub / msc_cart_sub_detail ตาม createCart, createSubCart, saveCartDetail และ saveCartSubDetail ดู doc_ref ก่อนตาม sendSubCart ที่ปรับจำนวนในรายละเอียดหลักโดยจับคู่บาร์โค้ด สินค้า และหน่วย
3. ตรวจสถานะที่คำสั่งเขียนตามตาราง ไม่อนุมานว่าทุกเอกสารต้องผ่านทุกสถานะตามเลข

| คำสั่ง | ผลที่ควรตรวจในฐานทดสอบ |
|---|---|
| sendCart | msc_cart.status = 1 |
| sendApprove | status = 4 |
| inApproveCartDoc | status = 6 |
| cancelApprove | คืนสถานะหลักและรายการย่อยที่เกี่ยวข้องเป็น 0 |
| approveSaveStock, approveSaveHandHeld, approveSaveRequestTransfer, approveSaveTransfer, approveSaveReceive | status = 5 พร้อม doc_ref, user_approve และ approve_datetime |
| approveProcessStock | status = 5 แต่ตรวจ doc_no_add และ doc_no_minus |

ก่อนทดสอบบันทึก ตรวจ transaction ของแต่ละ handler แยกกัน รวมกรณีล้มเหลวกลางทางและส่งซ้ำ ตรวจทั้งเอกสารต้นทางและรายการ ERP ที่เกี่ยวข้อง อย่า retry อัตโนมัติเพียงเพราะ client timeout

## บาร์โค้ด

เริ่มที่ getInventoryMaster → getUnitMaster และ getBarcodeMaster → checkBarcodeExists ตรวจ createNewBarcode และ updateBarcode ทั้ง commit และ rollback จากนั้นอ่านกลับด้วยสินค้าและหน่วยเดิม ถ้าราคาไม่ขึ้นให้ตรวจ getItemBarcodePrice ซึ่งกรอง ic_inventory_barcode.status = 0 และอ่าน price, price_2, price_3, price_4 แยกจากราคาขายตามลูกค้า
