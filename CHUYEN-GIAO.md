# Bộ tài liệu chuyển giao

Dành cho người nhận bộ này để dùng, sửa, hoặc dạy lại cho người khác. Người chỉ muốn dùng thì đọc `README.md`.

## Hai thư mục, đừng lẫn
| | Bộ quy trình (kho này) | Thư mục làm việc |
|---|---|---|
| Ở đâu | GitHub, máy tự tải về | Trên máy người dùng |
| Chứa gì | Cách làm, mẫu trống | Vấn đề, quyết định, thứ làm ra |
| Ai sửa | Người giữ kho | Người dùng và Claude |
| Khi có bản mới | Thay mới hoàn toàn | Không bị đụng tới |

Vì vậy đừng sửa thẳng vào bản quy trình trên máy người dùng: lần cập nhật sau sẽ mất.

## Cấu trúc kho

```
phong-chien-luoc/
├── README.md                      cài, dùng, cập nhật
├── CHUYEN-GIAO.md                 trang này
├── .claude-plugin/marketplace.json   để Claude nhận ra kho
└── plugins/phong-chien-luoc/
    ├── .claude-plugin/plugin.json
    └── skills/hop-chien-luoc/
        ├── SKILL.md               cửa vào: vai, bảy đoạn, luật chung
        ├── huong-dan/             mỗi đoạn một trang, đánh số 1 tới 7
        ├── mau/                   mẫu trống để điền
        └── khung-du-an/           ba file chép sang máy người dùng lần đầu
```

Cấu trúc thư mục làm việc và cách đặt tên: xem `khung-du-an/DOC-TRUOC.md`.

## Cách đặt tên trong kho
- Tên file, thư mục: chữ không dấu, nối bằng gạch ngang.
- Trang đọc theo thứ tự thì có số đứng đầu: `1-van-de.md`.
- Trang phải đọc trước, sổ và trang chuyển giao viết hoa: `README.md`, `SO-QUYET-DINH.md`.
- Mỗi điều chỉ nằm một chỗ. Nơi khác cần thì trỏ về.

## Sửa một đoạn
1. Sửa đúng trang của đoạn đó trong `huong-dan/`. Luật chung cho mọi đoạn thì sửa ở `SKILL.md`.
2. Giữ khuôn của trang: vào cần gì, từng bước kèm test, ra cái gì.
3. Chạy thử với một chuyện tưởng tượng, từ đầu tới hết đoạn vừa sửa.
4. Người khác chấm, không phải người sửa.

## Trước khi đưa bản mới lên
- [ ] `claude plugin validate .` không báo lỗi. Cảnh báo thiếu số bản là cố ý: không ghi số thì lần đẩy nào người dùng cũng nhận được.
- [ ] Không có tên người thật, tên khách, số điện thoại, số tiền, đường dẫn máy, mật khẩu.
- [ ] File nào được nhắc tới thì file đó có thật.
- [ ] Đã cài thử trên một máy hoặc một cấu hình sạch.
- [ ] Đã có người khác chạy thử.

## Bàn giao cho một người mới
1. Gửi địa chỉ kho và trang `README.md`.
2. Ngồi cùng lúc cài. Bật tự cập nhật ngay lúc đó.
3. Cùng đi trọn một chuyện nhỏ, có thật, của chính họ.
4. Họ tự mở lần hai, không có ai ngồi cạnh. Tự đi hết được là bàn giao xong.
