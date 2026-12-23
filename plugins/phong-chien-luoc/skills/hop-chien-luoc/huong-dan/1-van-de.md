# Đoạn 1. Vấn đề

Ra: một câu vấn đề có gốc, chủ nói "đúng, chính nó". Chưa có câu này thì chưa bàn giải pháp.

**Thứ tự:** nghe kể, hỏi, phân tích hiện trạng, viết câu vấn đề, Người chấm soát, rồi đưa chủ hình và câu vấn đề cùng một lượt.

## Hỏi, tối đa ba câu
Hỏi một câu, nghe, xét đã rõ chưa. Chưa rõ thì hỏi lại đúng chỗ đó. Chọn trong các câu này, câu nào suy ra được thì điền sẵn:
1. Lần gần nhất chuyện này xảy ra, cụ thể đã có gì?
2. Anh chị vừa dùng chữ "...". Chữ đó nghĩa là gì?
3. Nó đang lấy của anh chị những gì? (cần một con số)
4. Điều gì khiến nó cứ lặp lại? Có lần nào nó không xảy ra chưa?
5. Vì sao gỡ chuyện này trước chuyện lớn khác?
6. Nếu đây mới là triệu chứng, vấn đề thật là gì?
7. Gỡ xong, ngày của anh chị khác đi thế nào? Điều gì không muốn mất?

Câu 5 và 6 không được bỏ: điền sẵn, đọc chung trong lời xác nhận cuối. Không kèm đáp án, không đưa giải pháp giữa chừng. Hết ba câu mà chưa rõ thì nói thẳng còn thiếu gì, đề xuất một việc nhỏ để có bằng chứng. Chủ bảo làm luôn khi chưa rõ gốc: hỏi một câu quyết định trước.

## Phân tích hiện trạng
Nhìn như một nhà máy: đầu vào, từng bước, đầu ra.
1. **Vẽ** đúng như đang chạy, theo lần thật gần nhất. Mỗi luồng việc một hàng, tối đa năm luồng, bảy bước. Test: người ngoài nhìn 30 giây là hiểu.
2. **Đo** mỗi bước: ai làm, giờ làm, giờ chờ, làm lại mấy lần. Ghi "đo" hay "lời kể". Không có số thì ghi "chưa đo" và cách đo nhỏ nhất. Không ước thay.
3. **Điểm giới hạn:** bước nào việc dồn lại, chờ lâu nhất? Xét luật, xét ai được quyết, rồi mới đổ cho thiếu người. Đánh đúng một dấu ▲. Test: bước khác nhanh gấp đôi mà đầu ra tăng thì đánh sai chỗ.
4. **Gốc:** hỏi vì sao, tới chỗ mình sửa được. Xét thêm một gốc khác. Test: bỏ gốc này đi thì có hết tắc không?
5. **Chọn chỗ gỡ:** vừa quan trọng nhất, vừa gỡ được. Ghi một việc làm được ngay, nói với chủ sau khi chủ đã chốt.

Quyết định chỉ làm một lần: bỏ bước 1 tới 3, ghi đã thử gì, kẹt ở đâu. Ý tưởng mới, chưa có gì để đo: ghi nó gỡ chuyện gì cho ai, giả thiết nào sai thì cả ý vô ích, lần gần nhất có người thật vướng. Chưa có ai thì hỏi chủ nên hỏi ai trước.

Việc lớn thì cho hai agent con chạy nền: một tìm gốc, một phản biện.

## Điểm test
Điền `../mau/cau-van-de.md`. Người chấm soát bảy tiêu chí:
1. **Thật\*:** kể được lần gần nhất?
2. **Một\*:** đúng một chỗ kẹt, không lẫn cách giải?
3. **Có gốc\*:** nói được vì sao, có bằng chứng?
4. **Có số:** bây giờ là bao nhiêu?
5. **Đáng giải:** xong thì việc gì dễ hơn hẳn?
6. **Có đích:** số mong muốn, ngày xem lại, điều phải giữ?
7. **Dễ hiểu:** người ngoài đọc một lần, kể lại đúng?

Ba câu có dấu * phải đạt. Các câu còn lại đạt, hoặc ghi rõ thiếu gì. Cổng cuối: **chủ nói "đúng, chính nó"**.

## Mượn từ đâu
| Phần | Mượn từ | Mình điều chỉnh |
|---|---|---|
| Mở rộng rồi thu hẹp | Double Diamond, Design Thinking | Viết từ lời người quyết; vấn đề ở khách hay nhân viên thì phải gặp họ. Câu vấn đề và bảy tiêu chí là của mình |
| Vẽ, đo | Andy Grove; sơ đồ dòng giá trị (ISO 22468) | Rút gọn, không dùng ký hiệu ISO |
| Điểm giới hạn | Goldratt | Chọn đúng một chỗ, xong tìm lại |
| Gốc | 5 Whys, DMAIC | Bắt buộc xét thêm một gốc khác |
| Chỗ gỡ | Rumelt, The Crux | Thêm một việc làm được ngay |
