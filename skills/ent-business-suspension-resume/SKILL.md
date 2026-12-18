---
name: ent-business-suspension-resume
description: >-
  Kích hoạt khi: Doanh nghiệp gặp khó khăn tạm thời, tái cấu trúc hoặc chưa có dự án mới và muốn tạm ngừng hoạt động hợp pháp để không phát sinh lệ phí môn bài năm tiếp theo. Hướng dẫn thủ tục thông báo tạm ngừng kinh doanh (tối đa 1 năm/lần) hoặc hoạt động trở lại trước thời hạn đã thông báo, kèm xử lý nghĩa vụ thuế, hóa đơn và bảo hiểm xã hội trong thời gian tạm ngừng. Đầu ra: Thông báo tạm ngừng kinh doanh hoặc Thông báo hoạt động trở lại trước thời hạn.
---

# Thủ tục tạm ngừng kinh doanh và hoạt động trở lại trước hạn

> **Nhóm chuyên môn:** Pháp lý Doanh nghiệp & Đăng ký Kinh doanh | **Repository:** `vbc-official/ent-business-suspension-resume`

## 1. Khi nào kích hoạt
- Doanh nghiệp gặp khó khăn tạm thời, tái cấu trúc hoặc chưa có dự án mới và muốn tạm ngừng hoạt động hợp pháp để không phát sinh lệ phí môn bài năm tiếp theo.
- Doanh nghiệp đang tạm ngừng nhưng có cơ hội kinh doanh mới nên muốn đăng ký hoạt động trở lại trước thời hạn.
- Cần kiểm tra thời hạn nộp thông báo trước ít nhất 3 ngày làm việc và nghĩa vụ thuế trước khi tạm ngừng.

## 2. Căn cứ pháp lý & Chuẩn nghiệp vụ
- Luật Doanh nghiệp số 59/2020/QH14 (Điều 206 về Tạm ngừng, đình chỉ hoạt động, chấm dứt kinh doanh).
- Nghị định hướng dẫn về đăng ký doanh nghiệp hiện hành (quy trình thông báo tạm ngừng và tiếp tục kinh doanh trước hạn).
- Nghị định 126/2020/NĐ-CP và Nghị định 139/2016/NĐ-CP (nghĩa vụ nộp hồ sơ khai thuế và miễn lệ phí môn bài khi tạm ngừng trọn năm dương lịch).

## Quy chuẩn Kỹ thuật Trình bày Văn bản & Hợp đồng Chuẩn Nhà nước (Nghị định 30/2020/NĐ-CP)

Khi soạn thảo hoặc xuất bản in văn bản hành chính, hợp đồng, hồ sơ thủ tục hành chính, bắt buộc tuân thủ **Phụ lục I Nghị định 30/2020/NĐ-CP**:

| Thành phần kỹ thuật | Quy chuẩn bắt buộc |
| :--- | :--- |
| **Khổ giấy** | Khổ **A4 (210 mm x 297 mm)**, mặc định trình bày theo chiều dài (portrait); chỉ xoay ngang (landscape) khi có bảng, biểu rộng không làm phụ lục riêng. |
| **Định lề trang** | Lề trên: **20-25 mm** - Lề dưới: **20-25 mm** - Lề trái: **30-35 mm** - Lề phải: **15-20 mm**. |
| **Phông chữ & Bảng mã** | Phông **Times New Roman**, bảng mã **Unicode (TCVN 6909:2001)**, chữ **màu đen**. |
| **Cỡ chữ nội dung chính** | Cỡ **13 hoặc 14** (kiểu chữ đứng); lùi đầu dòng đoạn 1 cm hoặc 1,27 cm; khoảng cách đoạn tối thiểu 6 pt; giãn dòng đơn đến 1,5 lines. |
| **Đánh số trang** | Đánh bằng **chữ số Ả Rập** (cỡ 13-14, kiểu chữ đứng), **canh giữa lề trên** và **ẩn số trang 1**. |
| **Thể thức đầu trang** | Quốc hiệu (12-13 pt in hoa đậm) & Tiêu ngữ (13-14 pt đậm, gạch chân liền); Tên cơ quan (12-13 pt in hoa đậm, gạch dưới dài 1/3-1/2); Số/ký hiệu (13 pt đứng); Địa danh, ngày tháng năm (13-14 pt nghiêng, ngày < 10 và tháng 1, 2 thêm số 0). |

Mẫu HTML/CSS in A4 chuẩn đã được đính kèm sẵn tại `templates/mau-van-ban-a4-nd30.html`.


## 3. Dữ liệu đầu vào cần thu thập
| Thông tin cần có | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Thông tin doanh nghiệp** | Mã số doanh nghiệp, tên công ty, danh sách chi nhánh/VPĐD/địa điểm kinh doanh trực thuộc (nếu có). |
| **Thời gian dự kiến** | Ngày bắt đầu tạm ngừng, ngày kết thúc dự kiến (tối đa 01 năm cho mỗi lần thông báo) hoặc ngày hoạt động trở lại trước hạn. |
| **Tình trạng thuế & hóa đơn** | Tình trạng hoàn thành tờ khai thuế kỳ hiện tại, nợ thuế (nếu có) và hóa đơn chưa sử dụng. |
| **Tình trạng lao động & BHXH** | Số lượng lao động đang đóng BHXH để làm thủ tục báo giảm lao động trước khi tạm ngừng. |

## 4. Quy trình thực hiện từng bước
### Bước 1: Hoàn thành nghĩa vụ thuế, BHXH và hợp đồng trước khi tạm ngừng
  - Rà soát và nộp các tờ khai thuế còn thiếu của kỳ trước/kỳ phát sinh giao dịch; thanh toán nợ thuế (nếu có) để tránh bị cưỡng chế.
  - Làm thủ tục báo giảm lao động tham gia BHXH, tất toán hoặc tạm dừng các hợp đồng dịch vụ định kỳ.

### Bước 2: Ban hành Quyết định nội bộ và lập Thông báo
  - Tổ chức họp và ban hành Nghị quyết/Quyết định của Chủ sở hữu / HĐTV / HĐQT về việc tạm ngừng hoặc tiếp tục kinh doanh trước hạn.
  - Lập Thông báo về việc tạm ngừng kinh doanh hoặc Thông báo tiếp tục kinh doanh trước thời hạn đã thông báo.

### Bước 3: Nộp hồ sơ trước ít nhất 03 ngày làm việc
  - Nộp hồ sơ trực tuyến qua Cổng thông tin quốc gia về đăng ký doanh nghiệp chậm nhất 03 ngày làm việc trước ngày dự kiến tạm ngừng hoặc hoạt động trở lại.
  - Lưu ý: Nếu doanh nghiệp có Chi nhánh/VPĐD/Địa điểm kinh doanh, phải làm thủ tục tạm ngừng cho cả các đơn vị phụ thuộc (hoặc theo quy định đồng bộ).

### Bước 4: Nhận Giấy xác nhận và quản lý nghĩa vụ trong thời gian tạm ngừng
  - Nhận Giấy xác nhận về việc doanh nghiệp đăng ký tạm ngừng kinh doanh từ Phòng Đăng ký kinh doanh.
  - Tuyệt đối không xuất hóa đơn, không ký hợp đồng mới phát sinh doanh thu trong suốt thời gian tạm ngừng.

### Bước 5: Theo dõi gia hạn hoặc làm thủ tục hoạt động trở lại
  - Theo dõi ngày hết hạn tạm ngừng; nếu tiếp tục tạm ngừng phải nộp thông báo gia hạn trước ít nhất 03 ngày làm việc (tối đa mỗi lần 1 năm, không giới hạn tổng số lần theo LDN 2020).
  - Khi hoạt động trở lại đúng hạn hoặc trước hạn, kích hoạt lại chữ ký số, hóa đơn điện tử và nộp tờ khai thuế bình thường.

## 5. Công thức & Quy tắc kiểm soát
- Mốc thời gian bắt buộc: Doanh nghiệp phải thông báo bằng văn bản cho Cơ quan ĐKKD chậm nhất 03 ngày làm việc trước ngày tạm ngừng kinh doanh hoặc tiếp tục kinh doanh trước thời hạn.
- Thời hạn tối đa mỗi lần: Không quá 01 năm cho một lần thông báo; hết 01 năm có thể thông báo gia hạn tiếp.
- Quy tắc miễn lệ phí môn bài & khai thuế: Nếu tạm ngừng trọn năm dương lịch (từ 01/01 đến 31/12) và đã nộp thông báo đúng hạn, doanh nghiệp không phải nộp lệ phí môn bài của năm đó và không phải nộp hồ sơ khai thuế trong thời gian tạm ngừng (trừ trường hợp phát sinh nghĩa vụ).

## 6. Lỗi thường gặp & Checklist nghiệm thu
### Lỗi thực tế cần tránh
- [!] Nộp thông báo tạm ngừng vào ngày 02/01 hoặc sau ngày 01/01 dẫn đến không trọn năm dương lịch và vẫn phải đóng lệ phí môn bài cả năm.
- [!] Nộp hồ sơ trễ hơn mốc 03 ngày làm việc trước ngày bắt đầu tạm ngừng khiến hồ sơ bị từ chối phải sửa lại ngày.
- [!] Quên tạm ngừng các Địa điểm kinh doanh/Chi nhánh hoặc vẫn lỡ xuất hóa đơn điện tử trong thời gian đã thông báo tạm ngừng.

### Checklist đầu ra bắt buộc
- [ ] Thông báo tạm ngừng kinh doanh hoặc Thông báo hoạt động trở lại trước thời hạn.
- [ ] Nghị quyết/Quyết định và Biên bản họp của Chủ sở hữu / HĐTV / HĐQT.
- [ ] Checklist hoàn tất nghĩa vụ thuế, báo giảm BHXH và khóa sử dụng hóa đơn trong thời gian tạm ngừng.
- [ ] Lịch nhắc thời điểm hết hạn tạm ngừng để gia hạn hoặc khôi phục hoạt động.
