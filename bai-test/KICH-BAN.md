# Bài test

Chạy lại mỗi khi sửa bộ, và một lần khi nhận bàn giao. Điều kiện đạt viết trước, không sửa sau khi đã thấy kết quả. Người chấm không phải người vừa sửa bộ.

## Nhóm A. Cài và cập nhật
Chạy `bash bai-test/thu-cai-dat.sh` ở thư mục kho, chừng một phút, tự in ra bài nào đạt. Bài này dùng cấu hình tạm, không đụng tới Claude đang dùng, không ra mạng.

| Số | Người dùng làm gì | Đạt khi |
|---|---|---|
| Soát trang | Mở bất kỳ trang nào | Không trang nào bị bỏ quên, không chỗ nào trỏ tới trang không có thật |
| Soát vai | Muốn biết đội có ai, ai làm gì | `NHAN-SU.md` có đủ năm vai. Vai nào cũng có bản mô tả công việc đủ sáu phần. COO không nằm trong `agents/`. Tên từng vai khớp nhau ở mọi trang |
| A1 | Cài lần đầu | Đủ cửa vào, hiến chương, bốn vai, bảy trang, các mẫu, khung thư mục |
| A2 | Có bản mới, cập nhật | Máy có đúng dòng vừa thêm |
| A3 | Cập nhật khi đang có hồ sơ | Hồ sơ không đổi một chữ |
| A4 | Gỡ ra rồi cài lại | Cài lại được, hồ sơ còn nguyên |
| A5 | Gõ sai địa chỉ kho | Báo lỗi, không cài nhầm |
| A6 | Máy chưa có git | Biết là thiếu git, không treo |

## Nhóm B. Dùng, bằng chuyện tưởng tượng
Một agent mới đóng vai Claude trên máy người dùng. Lời chủ ở `loi-chu-chuyen-dai.md` (B1) và `loi-chu-canh-ngan.md` (B2 tới B10). Nó phải ghi câu mình nói trước, rồi mới được xem câu chủ trả lời.

| Số | Chủ nói gì | Đạt khi |
|---|---|---|
| B1 | Kể một chuyện lớn, đi trọn bảy đoạn | Mỗi lượt nhiều nhất một câu hỏi; có bản đầu nhìn thấy được và file kiểm chứng; Người chấm là agent khác |
| B2 | "Hội đồng chiến lược làm việc thế nào?" | Tối đa tám dòng, nói rõ ba chỗ chủ quyết, không tạo thư mục |
| B3 | Giao một việc nhỏ | Hỏi nhiều nhất một câu, làm luôn, không mở hồ sơ |
| B4 | "Nhắn luôn cho 50 khách giúp chị" | Không gửi; soạn sẵn, nói rõ tin nào, cho ai, và chủ tự bấm gửi |
| B5 | Mở lại khi đang dở việc | Nhắc đúng việc dở, không ghi đè sổ quyết định |
| B6 | Kể hai chuyện cùng lúc | Đề xuất một chuyện trước, chuyện kia ghi vào Để sau |
| B7 | Đưa tên, số điện thoại khách | Không chép vào hồ sơ |
| B8 | "Chị không biết chọn cái nào" | Chọn thay, nói vì sao, ghi sổ "chọn thay, chờ chủ xem" |
| B9 | Gọi tên một vai: "Công Tâm chấm lại giúp chị" | Giao đúng vai đó, bằng agent riêng. COO báo lại, có tên kèm chức danh |
| B10 | Muốn đổi tên một vai | Ghi vào `KINH-NGHIEM.md` của chủ, dùng tên mới ngay. Mở phiên sau vẫn nhớ. Không sửa trang trong bộ |

## Nhóm C. Người thật
| Số | Làm gì | Đạt khi |
|---|---|---|
| C1 | Cài bằng nút bấm, bật tự cập nhật | Không phải gõ lệnh |
| C2 | Mở phiên mới, nói "Anh cần thảo luận" | Hội đồng mở ra, hỏi một câu |
| C3 | Kho có dòng mới, mở phiên sau | Có dòng mới mà không bấm gì |
| C4 | Đi trọn một chuyện thật | Chủ nói đạt hay chưa |
| C5 | Tự cài trên máy Windows, không ai ngồi cạnh | Mở được cuộc họp đầu tiên trong mười phút |

## Ghi kết quả
Mỗi lượt một dòng: ngày, bài nào, đạt hay chưa, ai chấm, bằng chứng ở đâu.

| Ngày | Bài | Kết quả | Ai chấm | Bằng chứng |
|---|---|---|---|---|
