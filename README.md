# Phòng Chiến lược

Một bộ quy trình cho Claude Code, dành cho chủ doanh nghiệp. Anh chị kể chuyện đang vướng. Claude hỏi, tìm gốc, đưa ra vài cách, rồi làm tới khi có thứ dùng được.

## Được gì
Bảy đoạn: vấn đề, phỏng vấn lại, giải pháp, test tình huống, chốt và PRD, roadmap, rồi làm, chấm, trả.

Anh chị chỉ quyết ba chỗ:
1. Chốt vấn đề.
2. Chọn một cách.
3. Chốt phạm vi và "thế nào là đạt".

Mỗi lượt Claude chỉ hỏi một câu. Người chấm luôn khác người làm. Bản nào làm ra cũng kèm một file kiểm chứng.

## Cài
**Cách 1, bấm nút.** Làm một lần:
1. Mở claude.ai hoặc app Claude, vào **Plugins**.
2. Bấm **Add**, chọn **Add marketplace**.
3. Dán địa chỉ kho: `<CHU-KHO>/<TEN-KHO>`
4. Bật **Sync automatically**. Từ đó có bản mới là tự nhận, không phải tải lại.
5. Bấm cài **phong-chien-luoc**.

Rồi mở một phiên Claude Code mới, đăng nhập cùng tài khoản. Tên nút có thể khác một chút tuỳ bản app.

**Cách 2, dán lệnh.** Dành cho người đã dùng Claude Code trong Terminal, máy có sẵn git:

```
claude plugin marketplace add <CHU-KHO>/<TEN-KHO>
claude plugin install phong-chien-luoc@10x-life-os
```

Bật tự cập nhật: trong Claude Code gõ `/plugin`, sang tab **Marketplaces**, chọn **10x-life-os**, bật auto-update. Mặc định nó đang tắt.

## Dùng
1. Tạo một thư mục cho việc của mình, mở Claude Code trong đó.
2. Nói: "Anh cần thảo luận", "Chị cần thảo luận", "Mình đang vướng chuyện này" hoặc "Họp chiến lược".
3. Claude không tự nhận ra thì gõ `/phong-chien-luoc:hop-chien-luoc`.

Chưa biết bắt đầu từ đâu thì hỏi: "Phòng chiến lược làm việc thế nào?"

## Cập nhật
Đã bật tự cập nhật thì không phải làm gì, bản mới có ở lần mở phiên sau. Muốn lấy ngay:
- Cách 1: vào **Plugins**, bấm **Check for updates**.
- Cách 2: dán hai dòng rồi mở lại Claude Code:

```
claude plugin marketplace update 10x-life-os
claude plugin update phong-chien-luoc@10x-life-os
```

Hồ sơ của anh chị không bị đụng tới khi cập nhật.

## Dữ liệu nằm đâu
- Hồ sơ nằm trên máy của anh chị, trong thư mục `phong-chien-luoc/` của thư mục đang mở. Cập nhật bộ này không đụng tới hồ sơ.
- Bộ này không gửi hồ sơ về cho người làm ra nó. Nội dung trò chuyện vẫn đi qua Claude như mọi lần dùng.
- Claude được dặn không gửi gì ra ngoài, không xoá file, và xin phép từng lần khi một việc chạm ra ngoài.
- Đừng ghi tên khách, số điện thoại, số tiền vào hồ sơ.

## Chưa làm được gì
- Đây là bản thử đầu tiên. Bảy tiêu chí chọn giải pháp còn là bản nháp.
- Chưa kiểm chứng được việc Claude tự làm mà anh chị không phải xem lại. Hãy xem kết quả trước khi dùng.
- Không thay lời khuyên của luật sư, kế toán hay người có chuyên môn.
- Không tự gọi khách, không tự đăng bài, không tự nhắc khi Claude Code đã đóng.

## Nguồn
Bộ này mượn ý từ vài framework quen thuộc. Cuối mỗi trang trong `huong-dan/` có bảng ghi mượn từ đâu, mình điều chỉnh gì. Mình nói "mượn từ", không nói "theo chuẩn", vì có phần mới đọc qua bài viết và bản tóm tắt, chưa đọc trọn sách gốc.
