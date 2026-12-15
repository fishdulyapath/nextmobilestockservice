# สารบัญ API v1

[หน้าหลัก](index.md) · [การเชื่อมต่อ](architecture.md) · [เอกสารคลัง](inventory.md)

ค้นชื่อ path หรือ handler ใน [MobileStockServiceAPI.java](../src/java/MobileStockServiceApi/MobileStockServiceAPI.java) ตารางนี้ถอดจาก annotation ไม่ใช่ผลเรียก HTTP ใช้ตัวพิมพ์ตามจริง เช่น upDatePermission และ getDocWailList ตรวจ @QueryParam และการอ่าน body ในเมธอดก่อนสร้างคำขอ

**อย่ารันไล่ทั้งตาราง** กลุ่มสถานะอนุมัติและส่ง/ลบใช้ GET ที่อาจเขียนข้อมูล แม้แต่การตรวจสิทธิ์อาจมี DDL

## เข้าสู่ระบบและข้อมูลพื้นฐาน

| HTTP | Path ต่อท้าย /service/v1 | Java handler |
|---|---|---|
| GET | `/authentication` | `Authentication` |
| GET | `/getBranchList` | `getBranchList` |
| GET | `/getSupplier` | `getSupplier` |

## สินค้า ราคา และบาร์โค้ด

| HTTP | Path ต่อท้าย /service/v1 | Java handler |
|---|---|---|
| GET | `/getItemUnit` | `getItemUnit` |
| GET | `/getItemPrice` | `getItemPrice` |
| GET | `/getItemBarcodePrice` | `getItemBarcodePrice` |
| GET | `/getItemPriceStandard` | `getItemPriceStandard` |
| GET | `/getItemPriceNormal` | `getItemPriceNormal` |
| GET | `/getStockDetail` | `getStockDetail` |
| GET | `/getAccrued` | `getAccrued` |
| GET | `/getInventoryMaster` | `getInventoryMaster` |
| GET | `/getUnitMaster` | `getUnitMaster` |
| GET | `/getBarcodeMaster` | `getBarcodeMaster` |
| GET | `/checkBarcodeExists` | `checkBarcodeExists` |
| POST | `/createNewBarcode` | `createNewBarcode` |
| POST | `/updateBarcode` | `updateBarcode` |
| GET | `/getItemSearch` | `getItemSearch` |
| GET | `/getItemList` | `getItemList` |

## ลูกค้าและรายงานสินค้า

| HTTP | Path ต่อท้าย /service/v1 | Java handler |
|---|---|---|
| GET | `/getCustomerList` | `getCustomerList` |
| GET | `/getProductInfoItems` | `getProductInfoItems` |
| GET | `/getProductInfoReport` | `getProductInfoReport` |
| GET | `/getCustomerItemPrice` | `getCustomerItemPrice` |

## รูป รายละเอียด และคลัง

| HTTP | Path ต่อท้าย /service/v1 | Java handler |
|---|---|---|
| GET | `/images` | `_getImage` |
| GET | `/getItemDetailSheet` | `getItemDetailSheet` |
| GET | `/getItemDetail` | `getItemDetail` |
| GET | `/getItemScan` | `getItemScan` |
| GET | `/getItemBalance` | `getItemBalance` |
| GET | `/getWarehouse` | `getWarehouse` |
| GET | `/getAllWarehouse` | `getAllWarehouse` |
| GET | `/getAllLocation` | `getAllLocation` |
| GET | `/getLocation` | `getLocation` |

## สถานะอนุมัติ

| HTTP | Path ต่อท้าย /service/v1 | Java handler |
|---|---|---|
| GET | `/sendApprove` | `sendApprove` |
| GET | `/cancelApprove` | `cancelApprove` |
| GET | `/inApproveCartDoc` | `inApproveCartDoc` |

## สิทธิ์

| HTTP | Path ต่อท้าย /service/v1 | Java handler |
|---|---|---|
| GET | `/getErpUserPermission` | `getErpUserPermission` |
| POST | `/upDatePricePermission` | `upDatePricePermission` |
| GET | `/getErpUserPricePermission` | `getErpUserPricePermission` |
| GET | `/getErpUserPricePermissionLogin` | `getErpUserPricePermissionLogin` |
| GET | `/getErpUserPermissionLogin` | `getErpUserPermissionLogin` |
| POST | `/upDatePermission` | `upDatePermission` |

## บันทึกและประมวลผล

| HTTP | Path ต่อท้าย /service/v1 | Java handler |
|---|---|---|
| POST | `/approveSaveStock` | `approveSaveStock` |
| POST | `/approveSaveHandHeld` | `approveSaveHandHeld` |
| POST | `/approveSaveRequestTransfer` | `approveSaveRequestTransfer` |
| POST | `/approveSaveTransfer` | `approveSaveTransfer` |
| POST | `/approveSaveReceive` | `approveSaveReceive` |
| POST | `/approveProcessStock` | `approveProcessStock` |

## ส่งและลบเอกสาร

| HTTP | Path ต่อท้าย /service/v1 | Java handler |
|---|---|---|
| GET | `/sendCart` | `sendCart` |
| GET | `/sendSubCart` | `sendSubCart` |
| GET | `/deleteCart` | `deleteCart` |
| GET | `/deleteCartDoc` | `deleteCartDoc` |
| GET | `/deleteTagCard` | `deleteTagCard` |

## ค้นเอกสาร

| HTTP | Path ต่อท้าย /service/v1 | Java handler |
|---|---|---|
| GET | `/getCountSheetList` | `getCountSheetList` |
| GET | `/getCartList` | `getCartList` |
| GET | `/getCartSubList` | `getCartSubList` |
| GET | `/getCartSubSheetList` | `getCartSubSheetList` |
| GET | `/getDocApproveList` | `getDocApproveList` |
| GET | `/getDocHistoryList` | `getDocHistoryList` |
| GET | `/getDocWailList` | `getDocWailList` |
| GET | `/getDocData` | `getDocData` |
| GET | `/getDocSubData` | `getDocSubData` |
| GET | `/getDocSubDetail` | `getDocSubDetail` |
| GET | `/getDocDetail` | `getDocDetail` |

## รายงานสต็อก

| HTTP | Path ต่อท้าย /service/v1 | Java handler |
|---|---|---|
| GET | `/getReportStockZero` | `getReportStockZero` |
| GET | `/getReportStockAdjust` | `getReportStockAdjust` |
| GET | `/getReportNoCheck` | `getReportNoCheck` |
| GET | `/getReportStockDiff` | `getReportStockDiff` |

## ตะกร้าและการตรวจนับ

| HTTP | Path ต่อท้าย /service/v1 | Java handler |
|---|---|---|
| GET | `/getCartSubDetail` | `getCartSubDetail` |
| GET | `/getCartDetail` | `getCartDetail` |
| POST | `/mergeCart` | `mergeCart` |
| POST | `/updateCartItems` | `updateCartItems` |
| POST | `/updateDetailRemark` | `updateDetailRemark` |
| POST | `/createCart` | `createCart` |
| POST | `/createSubCart` | `createSubCart` |
| POST | `/saveTagCardCountSheet` | `saveTagCardCountSheet` |
| POST | `/saveCartDetail` | `saveCartDetail` |
| POST | `/saveTagCardCount` | `saveTagCardCount` |
| POST | `/saveImportRecount` | `saveImportRecount` |
| POST | `/saveTagCardDetail` | `saveTagCardDetail` |
| POST | `/deleteManyTagCode` | `deleteManyTagCode` |
| POST | `/saveCartSubDetail` | `saveCartSubDetail` |
| POST | `/updateCart` | `updateCart` |
