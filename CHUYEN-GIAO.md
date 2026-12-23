# Chuyển giao Hội đồng Chiến lược

Thứ anh chị nhận là **một đội agent**, không phải một câu lệnh. Đội có COO điều phối, bốn vai phía sau, một hiến chương, một quy trình bảy đoạn, một bộ mẫu và một bộ bài test. Cài vào Claude Code là đội có mặt.

Chỉ muốn dùng thì đọc `README.md`. Trang này dành cho người nhận bàn giao, người sửa, người dạy lại.

## 1. Đội có những ai

```
                    CHỦ
        quyết ba chỗ, chỉ nói với một người
                     │
              HẢI ĐĂNG · COO
      hỏi, chia việc, giữ hồ sơ, báo kết quả
     ┌──────────┬────┴─────┬───────────┐
 TƯỜNG VI   MINH LUẬN   CHÍ THÀNH   CÔNG TÂM
 Tìm gốc    Phản biện   Người làm   Người chấm
 vì sao     mình sai    làm một bản  chấm theo
 xảy ra     ở đâu       theo phiếu   thước có sẵn
```

| Trang | Trong đó có gì |
|---|---|
| [Hiến chương](plugins/hoi-dong-chien-luoc/skills/hop-chien-luoc/HIEN-CHUONG.md) | Đội để làm gì, ai được quyết gì, tám điều luật, an toàn |
| [Nhân sự](plugins/hoi-dong-chien-luoc/skills/hop-chien-luoc/NHAN-SU.md) | Danh sách năm vai: lo việc gì, vào đoạn nào, quyền tới đâu |
| [Hải Đăng · COO](plugins/hoi-dong-chien-luoc/skills/hop-chien-luoc/COO.md) | Mô tả công việc |
| [Cửa vào](plugins/hoi-dong-chien-luoc/skills/hop-chien-luoc/SKILL.md) | Cách COO mở họp, hỏi chủ, dẫn qua bảy đoạn |
| [Tường Vi · Tìm gốc](plugins/hoi-dong-chien-luoc/agents/tim-goc.md) | Mô tả công việc |
| [Minh Luận · Phản biện](plugins/hoi-dong-chien-luoc/agents/phan-bien.md) | Mô tả công việc |
| [Chí Thành · Người làm](plugins/hoi-dong-chien-luoc/agents/nguoi-lam.md) | Mô tả công việc |
| [Công Tâm · Người chấm](plugins/hoi-dong-chien-luoc/agents/nguoi-cham.md) | Mô tả công việc |

Mỗi bản mô tả công việc có cùng sáu phần: có mặt để làm gì, nhận gì, làm gì, trả ra gì, không được làm gì, thế nào là đạt.

**Vì sao thư mục `agents/` chỉ có bốn trang?** COO là phiên đang nói chuyện với chủ, không phải vai được gọi ra. Đặt COO vào `agents/` thì Claude sẽ gọi thêm một COO nữa.

## 2. Đội làm việc thế nào

| Đoạn | Ai vào | Ra cái gì | Mẫu |
|---|---|---|---|
| 1. Vấn đề | Điều phối, Tìm gốc, Phản biện, Người chấm | Một câu vấn đề có gốc. **Chủ chốt** | `cau-van-de.md` |
| 2. Phỏng vấn lại | Điều phối | Nguồn lực, giới hạn, hướng không đi | `ho-so.md` |
| 3. Giải pháp | Điều phối | Ba cách, mỗi cách một thông cáo. **Chủ chọn** | `thong-cao-nam-dong.md` |
| 4. Test tình huống | Người chấm | Cách đã chọn qua hết 5 tới 10 chuyện trên giấy | Trong trang đoạn 4 |
| 5. Chốt và PRD | Điều phối, Người chấm | Tờ chốt việc một trang. **Chủ chốt** | `prd-va-roadmap.md` |
| 6. Roadmap | Điều phối | Thứ tự làm, chỗ rủi ro nhất đi trước | `prd-va-roadmap.md` |
| 7. Làm, chấm, trả | Người làm, Người chấm | Thứ dùng được, kèm bằng chứng | `loi-giao-nguoi-cham.md`, `file-kiem-chung.md` |

Từng bước của mỗi đoạn: thư mục `huong-dan/`, mỗi đoạn một trang, bước nào cũng kèm cách kiểm.

## 3. Bộ mẫu
Nằm ở `plugins/hoi-dong-chien-luoc/skills/hop-chien-luoc/`:
- `mau/`: bảy mẫu trống, đội tự lấy ra điền.
- `khung-du-an/`: ba file đội chép sang máy của chủ khi bắt đầu việc lớn đầu tiên. Cấu trúc thư mục và cách đặt tên hồ sơ nằm trong `DOC-TRUOC.md` ở đó.

## 4. Bài test
Ở [bai-test/KICH-BAN.md](bai-test/KICH-BAN.md), điều kiện đạt viết trước:
- **Nhóm A, cài và cập nhật:** một lệnh, chừng một phút, tự in ra bài nào đạt.
- **Nhóm B, dùng:** mười chuyện tưởng tượng, có sẵn lời của chủ.
- **Nhóm C, người thật:** năm bài, làm trên máy của người nhận.

## 5. Hai bản, đừng lẫn

| | Bản chuyển giao | Bản đang dùng |
|---|---|---|
| Là gì | Đội, quy trình, mẫu, bài test | Đội đang làm việc cho một chủ cụ thể |
| Ở đâu | Kho này | Thư mục cùng tên mà đội tạo ra trong chỗ làm việc của chủ, không phải kho này |
| Có dữ liệu thật không | Không bao giờ | Có: vấn đề, quyết định, thứ làm ra |
| Ai sửa | Người giữ kho | Chủ và đội của chủ |
| Khi có bản mới | Thay mới hoàn toàn | Không bị đụng tới |

**Điều học được đi một chiều, qua một cửa:** thử ở bản đang dùng trước. Đạt rồi thì viết lại cho người lạ hiểu, bỏ hết phần riêng, chạy bài test, rồi mới đưa vào bản chuyển giao. Không chép thẳng file từ bản đang dùng sang.

Muốn chỉnh riêng cho mình thì ghi vào `KINH-NGHIEM.md` trong thư mục làm việc, lần nào mở họp đội cũng đọc file đó. Đừng sửa vào bản quy trình đã cài: lần cập nhật sau sẽ mất.

## 6. Nhận bàn giao trong bốn bước
1. **Cài** theo `README.md`, bật tự cập nhật ngay lúc đó.
2. **Đọc** hiến chương, rồi hỏi: "Hội đồng chiến lược làm việc thế nào?"
3. **Đi trọn một chuyện nhỏ, có thật,** của chính người nhận, có người bàn giao ngồi cùng.
4. **Tự mở lần hai,** không ai ngồi cạnh. Tự đi hết được là bàn giao xong.

Về bài test: người bàn giao chạy nhóm A trước buổi, người nhận làm nhóm C trong buổi.

## 7. Dành cho người giữ kho

```
hoi-dong-chien-luoc/
├── README.md                 cài, dùng, cập nhật
├── CHUYEN-GIAO.md            trang này
├── bai-test/                 kịch bản, lời chủ mẫu, lệnh thử cài
├── .claude-plugin/           để Claude nhận ra kho
└── plugins/hoi-dong-chien-luoc/
    ├── agents/               mô tả công việc bốn vai phía sau
    └── skills/hop-chien-luoc/
        ├── HIEN-CHUONG.md    luật chung của cả đội
        ├── NHAN-SU.md        danh sách năm vai
        ├── COO.md            mô tả công việc COO
        ├── SKILL.md          cửa vào, COO đọc đầu tiên
        ├── huong-dan/        bảy đoạn, đánh số 1 tới 7
        ├── mau/              mẫu trống
        ├── khung-du-an/      chép sang máy của chủ
        └── nguon.md          mượn ý từ đâu
```

**Tên nào Claude Code bắt buộc, tên nào mình tự đặt:**
| Tên | Ai đặt | Đổi được không |
|---|---|---|
| `.claude-plugin/`, `plugin.json`, `marketplace.json` | Claude Code | Không. Đổi là không cài được |
| `skills/`, `SKILL.md`, `agents/` | Claude Code | Không. Đổi là Claude không thấy đội |
| `name`, `description`, `tools` ở đầu trang | Claude Code | Giữ chữ khoá. `name` viết không dấu, nối bằng gạch ngang |
| `HIEN-CHUONG.md`, `NHAN-SU.md`, `COO.md`, `huong-dan/`, `mau/`, `khung-du-an/`, `nguon.md` | Mình | Được, nhưng phải sửa mọi chỗ trỏ tới nó |
| `CHUYEN-GIAO.md`, `bai-test/` | Mình, cho người đọc | Được. Claude không cần tới khi chạy |

Claude không đoán nghĩa của tên file. Nó đọc `SKILL.md` trước, rồi mở đúng những trang `SKILL.md` chỉ tới. Trang nào không được chỉ tới thì coi như không có, bài thử nhóm A tự bắt lỗi này. Đừng để luật trong một file `CLAUDE.md` ở kho: người cài không nhận được.

**Đặt tên:** chữ không dấu, nối bằng gạch ngang. Trang đọc theo thứ tự thì có số đứng đầu. Trang phải đọc trước và sổ thì viết hoa. Mỗi điều chỉ nằm một chỗ, nơi khác trỏ về.

**Sửa ở đâu:**
| Muốn đổi | Sửa trang |
|---|---|
| Luật cả đội, an toàn | `HIEN-CHUONG.md` |
| Một vai làm gì, không được làm gì | Trang của vai đó trong `agents/`, COO thì `COO.md`. Đổi quyền thì sửa cả `NHAN-SU.md` |
| Cách đi một đoạn | Trang của đoạn đó trong `huong-dan/` |
| Cách hỏi chủ, số câu hỏi | `SKILL.md` |

**Trước khi đưa bản mới lên:**
- [ ] `bash bai-test/thu-cai-dat.sh` đạt cả nhóm A.
- [ ] Bài nhóm B dính tới chỗ vừa sửa đã chạy lại. Người chấm không phải người sửa.
- [ ] Không có tên người thật, tên khách, số điện thoại, số tiền, đường dẫn máy, mật khẩu.
- [ ] File nào được nhắc tới thì file đó có thật.

Máy cảnh báo thiếu số bản là cố ý: không ghi số thì lần đẩy nào người dùng cũng nhận được.
