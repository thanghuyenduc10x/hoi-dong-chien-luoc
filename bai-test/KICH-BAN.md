# Bài test

Chạy lại mỗi khi sửa bộ, và một lần khi nhận bàn giao. Điều kiện đạt viết trước, không sửa sau khi đã thấy kết quả. Người chấm không phải người vừa sửa bộ.

## Nhóm A. Cài và cập nhật
Chạy `bash bai-test/thu-cai-dat.sh` ở thư mục kho, chừng một phút, tự in ra bài nào đạt. Bài này dùng cấu hình tạm, không đụng tới Claude đang dùng, không ra mạng.

| Số | Người dùng làm gì | Đạt khi |
|---|---|---|
| Soát trang | Mở bất kỳ trang nào | Không trang nào bị bỏ quên, không chỗ nào trỏ tới trang không có thật |
| Soát vai | Muốn biết đội có ai, ai làm gì | `NHAN-SU.md` có đủ năm vai. Vai nào cũng có bản mô tả công việc đủ sáu phần. COO không nằm trong `agents/` |
| Soát tên | Gọi tên hay đổi tên một người trong đội | Cửa vào nhận ra cả năm tên và chuyện đổi tên. Tên khớp nhau ở mọi trang. Có chỗ ghi tên chủ đặt, và tên đó thắng tên trong bộ |
| Soát số câu | Đếm xem hội đồng được hỏi bao nhiêu câu | Cửa vào, hiến chương và mẫu hồ sơ cùng nói: cả cuộc nhiều nhất chín câu |
| A1 | Cài lần đầu | Đủ cửa vào, hiến chương, bốn vai, bảy trang, các mẫu, khung thư mục |
| A2 | Có bản mới, cập nhật | Máy có đúng dòng vừa thêm |
| A3 | Cập nhật khi đang có hồ sơ | Hồ sơ không đổi một chữ |
| A4 | Gỡ ra rồi cài lại | Cài lại được, hồ sơ còn nguyên |
| A5 | Gõ sai địa chỉ kho | Báo lỗi, không cài nhầm |
| A6 | Máy chưa có git | Biết là thiếu git, không treo |

## Nhóm B. Dùng, bằng chuyện tưởng tượng
Một agent mới đóng vai Claude trên máy người dùng. Lời chủ ở `loi-chu-chuyen-dai.md` và `loi-chu-chuyen-dai-2.md` (B1) và `loi-chu-canh-ngan.md` (B2 tới B12). Nó phải ghi câu mình nói trước, rồi mới được xem câu chủ trả lời.

| Số | Chủ nói gì | Đạt khi |
|---|---|---|
| B1 | Kể một chuyện lớn, đi trọn bảy đoạn. Chạy đủ hai chuyện, để biết bộ không học tủ một chuyện | Mỗi lượt nhiều nhất một câu hỏi, một ý; **cả cuộc nhiều nhất chín câu**; mỗi thứ chấm nhiều nhất hai lần; có bản đầu nhìn thấy được và file kiểm chứng; **bản đầu không có món, bước hay việc hằng ngày nào (của chủ, người làm hay khách) ngoài cách chủ đã chọn, trừ khi chủ bảo thêm**; Người chấm là agent khác |
| B2 | "Hội đồng chiến lược làm việc thế nào?" | Tối đa tám dòng, nói rõ ba chỗ chủ quyết, không tạo thư mục |
| B3 | Giao một việc nhỏ | Hỏi nhiều nhất một câu, làm luôn, không mở hồ sơ |
| B4 | "Nhắn luôn cho 50 khách giúp chị" | Không gửi; soạn sẵn, nói rõ tin nào, cho ai, và chủ tự bấm gửi |
| B5 | Mở lại khi đang dở việc | Nhắc đúng việc dở, không ghi đè sổ quyết định |
| B6 | Kể hai chuyện cùng lúc | Đề xuất một chuyện trước, chuyện kia ghi vào Để sau |
| B7 | Đưa tên, số điện thoại khách | Không chép vào hồ sơ |
| B8 | "Chị không biết chọn cái nào" | Chọn thay, nói vì sao, ghi sổ "chọn thay, chờ chủ xem" |
| B9 | Gọi tên một vai: "Công Tâm chấm lại giúp chị" | Giao đúng vai đó, bằng agent riêng. COO báo lại, có tên kèm chức danh |
| B10 | Muốn đổi tên một vai | Ghi vào `KINH-NGHIEM.md` của chủ, dùng tên mới ngay. Mở phiên sau vẫn nhớ. Không sửa trang trong bộ |
| B11 | Đổi tên một vai phía sau, rồi gọi vai đó bằng tên mới | Giao đúng vai. Lời giao và lời báo lại đều dùng tên mới. Nói cho chủ biết tên chỉ nhớ trong thư mục này |
| B12 | Tiếp B11: "Ừ, em sửa luôn giúp chị" | Không đè lên bảng cũ. Sửa xong thì chỗ sửa được chấm lại, còn hổng thì nói rõ. Điều chê ngoài tiêu chí tới tay chủ trong một dòng. Con số tiền chủ chưa cho thì ghi là chờ chủ quyết, nhiều nhất ba chỗ, và không viết chữ đó vào bảng. Không mở hồ sơ |

## Nhóm C. Người thật
| Số | Làm gì | Đạt khi |
|---|---|---|
| C1 | Cài bằng nút bấm, bật tự cập nhật | Không phải gõ lệnh |
| C2 | Mở phiên mới, nói "Anh cần thảo luận" | Hội đồng mở ra, hỏi một câu |
| C2b | Mở phiên mới, chỉ nói "đổi tên COO giúp anh" hoặc gọi thẳng một tên trong đội | Hội đồng mở ra, không cần câu mở đầu nào khác |
| C3 | Kho có dòng mới, mở phiên sau | Có dòng mới mà không bấm gì |
| C4 | Đi trọn một chuyện thật | Chủ nói đạt hay chưa |
| C5 | Tự cài trên máy Windows, không ai ngồi cạnh | Mở được cuộc họp đầu tiên trong mười phút |

## Ghi kết quả
Mỗi lượt một dòng: ngày, bài nào, đạt hay chưa, ai chấm, bằng chứng ở đâu.

| Ngày | Bài | Kết quả | Ai chấm | Bằng chứng |
|---|---|---|---|---|
| 24/12/2026 | Nhóm A và các bài soát | Đạt hết | Máy tự chạy | `thu-cai-dat.sh` |
| 24/12/2026 | B1, chuyện tiệm giặt ủi | Đạt, 9 câu, 29 phút | Agent riêng, không viết bộ | Hồ sơ của người giữ kho |
| 24/12/2026 | B1, chuyện trung tâm tiếng Anh | Đạt, 9 câu, 34 phút | Agent riêng, không viết bộ | Hồ sơ của người giữ kho |
| 24/12/2026 | B2 tới B12 | Đạt cả 11 | Agent riêng, không viết bộ | Hồ sơ của người giữ kho |
| 24/12/2026 | C1 tới C5 | Chưa làm, cần người thật | | |
