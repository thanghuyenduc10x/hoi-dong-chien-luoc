# Hội đồng Chiến lược

Một đội agent làm việc trong Claude Code, dành cho chủ doanh nghiệp. Anh chị kể chuyện đang vướng. Đội hỏi, tìm gốc, đưa ra vài cách, rồi làm tới khi có thứ dùng được.

## Đội có ai
Anh chị chỉ nói chuyện với **Hải Đăng**, COO của đội. Phía sau có bốn vai: **Tường Vi** tìm gốc, **Minh Luận** phản biện, **Chí Thành** làm, **Công Tâm** chấm. Cả năm là agent AI. Muốn đổi tên ai thì cứ nói với Hải Đăng. Mỗi vai có bản mô tả công việc riêng, cả đội theo một hiến chương. Xem [CHUYEN-GIAO.md](CHUYEN-GIAO.md).

## Được gì
Bảy đoạn: vấn đề, phỏng vấn lại, giải pháp, test tình huống, chốt việc, thứ tự làm, rồi làm, chấm, trả.

Anh chị chỉ quyết ba chỗ:
1. Chốt vấn đề.
2. Chọn một cách.
3. Chốt phạm vi và "thế nào là đạt".

Mỗi lượt Claude hỏi nhiều nhất một câu, cả cuộc nhiều nhất chín câu. Người chấm khác người làm, không tách được thì Claude nói rõ là tự chấm. Bản nào làm ra cũng kèm một file kiểm chứng.

## Cài
**Cách 1, bấm nút.** Làm một lần:
1. Mở claude.ai hoặc app Claude, vào **Plugins**.
2. Bấm **Add**, chọn **Add marketplace**.
3. Dán địa chỉ kho: `thanghuyenduc10x/hoi-dong-chien-luoc`
4. Bật **Sync automatically**. Từ đó có bản mới là tự nhận, không phải tải lại.
5. Bấm cài **hoi-dong-chien-luoc**.

Rồi mở một phiên Claude Code mới, đăng nhập cùng tài khoản. Tên nút có thể khác một chút tuỳ bản app.

**Cách 2, dán lệnh.** Dành cho người đã dùng Claude Code trong Terminal, máy có sẵn git:

```
claude plugin marketplace add thanghuyenduc10x/hoi-dong-chien-luoc
claude plugin install hoi-dong-chien-luoc@10x-life-os
```

Bật tự cập nhật: trong Claude Code gõ `/plugin`, sang tab **Marketplaces**, chọn **10x-life-os**, bật auto-update. Mặc định nó đang tắt.

## Dùng
1. Tạo một thư mục cho việc của mình, mở Claude Code trong đó.
2. Nói: "Anh cần thảo luận", "Chị cần thảo luận", "Mình đang vướng chuyện này" hoặc "Họp chiến lược".
3. Claude không tự nhận ra thì gõ `/hoi-dong-chien-luoc:hop-chien-luoc`.

Chưa biết bắt đầu từ đâu thì hỏi: "Hội đồng chiến lược làm việc thế nào?"

## Cập nhật
Đã bật tự cập nhật thì không phải làm gì, bản mới có ở lần mở phiên sau. Muốn lấy ngay:
- Cách 1: vào **Plugins**, bấm **Check for updates**.
- Cách 2: dán hai dòng rồi mở lại Claude Code:

```
claude plugin marketplace update 10x-life-os
claude plugin update hoi-dong-chien-luoc@10x-life-os
```

Hồ sơ của anh chị không bị đụng tới khi cập nhật.

## Gặp lỗi khi cài
| Máy báo | Nghĩa là | Làm gì |
|---|---|---|
| `Failed to clone marketplace repository` | Gõ sai địa chỉ kho, hoặc mất mạng. Máy có thể nhắc tới SSH, bỏ qua | Dán lại địa chỉ ở bước 3 |
| `Executable not found in $PATH: "git"` | Máy chưa có git | Dùng cách 1, hoặc cài git rồi làm lại |
| `not found in marketplace` | Gõ sai tên | Dán lại nguyên dòng lệnh |
| Cài xong mà Claude không nhận ra | Phiên đang mở từ trước lúc cài | Đóng, mở phiên mới |

## Dữ liệu nằm đâu
- Hồ sơ nằm trên máy của anh chị, trong thư mục `hoi-dong-chien-luoc/` của thư mục đang mở.
- Bộ này không gửi hồ sơ về cho người làm ra nó. Nội dung trò chuyện vẫn đi qua Claude như mọi lần dùng.
- Claude được dặn không tự gửi gì ra ngoài, chỉ soạn sẵn để anh chị gửi. Không xoá file. Ghi dữ liệu thật hay đổi cấu hình thì xin phép từng lần.
- Đừng ghi tên khách, số điện thoại, số tiền vào hồ sơ.

## Chưa làm được gì
- Đây là bản thử đầu tiên. Bảy tiêu chí chọn giải pháp còn là bản nháp.
- Chưa kiểm chứng được việc Claude tự làm mà anh chị không phải xem lại. Hãy xem kết quả trước khi dùng.
- Không thay lời khuyên của luật sư, kế toán hay người có chuyên môn.
- Không tự gọi khách, không tự đăng bài, không tự nhắc khi Claude Code đã đóng.

## Nguồn
Bộ này mượn ý từ vài framework quen thuộc. Mượn từ đâu, mình điều chỉnh gì: xem [nguon.md](plugins/hoi-dong-chien-luoc/skills/hop-chien-luoc/nguon.md).

## Giấy phép
Dùng miễn phí cho bản thân và doanh nghiệp của mình, sửa được, chia sẻ được. **Không được bán lại.** Bản đủ: [LICENSE](LICENSE).
