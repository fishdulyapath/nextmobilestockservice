# สินค้า ราคา และยอดขาย

[สารบัญ](index.md) · [สิทธิ์](architecture.md) · [ทดสอบ](operations.md)

อ่าน [handler](../src/java/MobileStockServiceApi/MobileStockServiceAPI.java) คู่กับ [ProductInfoReport](../src/java/MobileStockServiceApi/ProductInfoReport.java) กลุ่มนี้รับ provider, dbname, usercode ตรวจสิทธิ์ก่อนอ่านข้อมูลธุรกิจ

## ค้นหาและราคา

- getCustomerList ค้น ar_customer.code และ name_1 จำกัด 50 รายการ getProductInfoItems แยก search ตามช่องว่างด้วย productInfoSearchTerms ทุกคำต้องตรง แต่ละคำอาจอยู่คนละคอลัมน์ใน code, name_1, name_2, name_eng_1, name_eng_2 หรือ barcode ของ ic_inventory_barcode ตัวอย่าง “ซี 3 สี” ไม่ต้องติดกัน
- getCustomerItemPrice รับ itemcode, unitcode, custcode, sale_type (0–2), vat_type (0–3) ถ้าส่ง 0 จะทับค่าประเภทจาก pos_basket ต่างจากไม่ส่งพารามิเตอร์ ตรวจ data.source ก่อนแก้สูตร
- ลำดับแรก ic_inventory_price ตามหน่วย วันที่ จำนวน 1 และประเภทขาย เรียงเฉพาะลูกค้า → กลุ่ม → ทั่วไป (price_3 → price_2 → price_1) ภาษี 0 อ่าน sale_price1 นอกนั้น sale_price2
- เมื่อไม่พบแถวจึงลอง ic_inventory_price_formula ใช้ price_0 เป็นฐาน เลือกช่องตาม ar_customer.price_level แล้วเรียก productInfoFormulaPrice ระวัง formulaSaleTypes กรณีขายเชื่อใช้ (0) ไม่เหมือนตัวกรองตารางแรก
- หากยังไม่พบแถว ดู erp_option.get_last_price_type: 1 ใช้รายการล่าสุด 2 ใช้ค่าเฉลี่ย ส่ง source เป็น last_sale ทั้งคู่ ตรวจการบวก VAT และ vatRate ด้วย foundPrice วัดว่าพบแถว ไม่ใช่ว่าตัวเลขถูกต้อง ห้ามเปลี่ยน null เป็น 0 โดยไม่ตรวจผู้เรียก

## getProductInfoReport

รับ month เพื่อรองรับ client เดิม แต่คำนวณจากวันนี้ใน Asia/Bangkok คืน month, previous_month และ as_of_date กรณี itemcode ว่างหรือหน่วยไม่ถูกต้องตอบ 400 ไม่มีสิทธิ์ 403 ไม่พบสินค้า 404

1. หน่วยเริ่มต้นจาก ic_inventory.unit_standard หากเปลี่ยน unitcode อ่านอัตราจาก ic_unit_use ตรวจ stand_value และ divide_value ก่อนเทียบยอด
2. รวมจำนวนขายเดือนก่อนเต็มเดือนและเดือนนี้ถึงวันนี้ ไม่ใช่ยอดเงิน ใช้ ic_trans_detail.trans_flag=44 ตัดรายการยกเลิกและ set_ref_line ที่ไม่ว่าง ตรวจหัว ic_trans ด้วย doc_no และ trans_flag โดยไม่บังคับสาขาหัวตรงกับรายละเอียด
3. AP คือลูกค้า ar_customer.code ตรงกับ ic_trans.cust_code หากว่างรวมทุกลูกค้า การเปลี่ยน AP ไม่ควรเปลี่ยนสต็อกของสินค้าเดียวกัน หน่วยเดียวกัน ณ เวลาเดียวกัน
4. สต็อกจาก sml_ic_function_stock_balance_warehouse_location ตามคลังและวันรายงาน คงยอดขายที่ไม่มี master แล้วไว้ด้วย ตรวจผลรวมแต่ละคลังกับสาขาและยอดรวมก่อนแก้การจัดกลุ่ม
5. has_branches เป็นจริงเมื่อ erp_branch_list มีรหัสนอกเหนือจากค่าว่างและ 0000 ถ้าเป็นเท็จ Flutter รวมคลังรหัสซ้ำข้ามกลุ่มเก่าเอง หากมีสาขาต้องรักษาคู่รหัสสาขาและคลัง
