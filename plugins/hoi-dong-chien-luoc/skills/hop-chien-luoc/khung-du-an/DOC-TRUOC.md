# Đọc trước

Thư mục này là nơi Hội đồng Chiến lược làm việc cho anh chị. Mọi thứ ở đây là của anh chị, nằm trên máy của anh chị.

## Mở đâu trước
1. `SO-QUYET-DINH.md`: ai quyết gì, ngày nào, vì sao.
2. Thư mục của việc đang làm, mở `HO-SO.md`, xem dòng "Đang ở".

## Cấu trúc

```
hoi-dong-chien-luoc/
├── DOC-TRUOC.md            trang này
├── SO-QUYET-DINH.md        sổ quyết định, chỉ ghi thêm
├── KINH-NGHIEM.md          điều đã học, dùng cho việc sau
├── PD-01-<tên ngắn>/       mỗi vấn đề một thư mục
│   ├── HO-SO.md            bảy đoạn, từ vấn đề tới kết quả
│   ├── V0/  V1/  ...       thứ làm ra, mỗi bản một thư mục
│   └── KIEM-V0.md  ...     bằng chứng bản đó đạt hay chưa
└── PD-02-<tên ngắn>/
```

Thư mục nào chưa cần thì chưa có, không tạo sẵn thư mục trống.

## Cách đặt tên
| Thứ | Tên | Ví dụ |
|---|---|---|
| Vấn đề | `PD-<hai số>-<ba tới năm chữ không dấu>` | `PD-01-giao-banh-tre` |
| Bản làm ra | `V<số>`, bắt đầu từ V0 | `V0` |
| File kiểm chứng | `KIEM-V<số>.md`, cùng số với bản làm ra | `KIEM-V0.md` |

Số đã dùng thì không dùng lại, kể cả khi việc bị bỏ.

## Ai ghi gì
| File | Ai ghi | Luật |
|---|---|---|
| `SO-QUYET-DINH.md` | Claude ghi, anh chị nói | Chỉ ghi thêm ở cuối, không sửa dòng cũ. Claude chọn thay thì ghi rõ là chọn thay |
| `HO-SO.md` | Claude | Lời của anh chị chép nguyên văn, chỗ có tên khách, số điện thoại, số tiền thay bằng [đã bỏ] |
| `KIEM-V<số>.md` | Người làm ghi phần thử, người chấm ghi phần chấm | Không có file này thì bản đó chưa xong |
| `KINH-NGHIEM.md` | Claude đề xuất, anh chị đồng ý mới ghi | Mỗi điều một dòng |

## Đừng để ở đây
Tên khách, số điện thoại, số tiền, mật khẩu. Chỉ ghi chỗ đang cất.
