# TechLingo – Ngoại ngữ cho dân công nghệ

Web app học ngoại ngữ cho người đi làm trong lĩnh vực công nghệ. Học **tiếng Anh, tiếng Nga, tiếng Nhật, tiếng Trung** qua từ vựng IT, mẫu câu dùng ngay trong công việc, và các chủ đề đời sống: xe offroad, dã ngoại, giao tiếp hằng ngày. Tiến độ tính riêng cho từng ngôn ngữ.

## Tính năng

- **Học hôm nay**: hàng đợi gồm mục đến hạn ôn và mục mới theo mục tiêu mỗi ngày. Lịch ôn theo thuật toán SM-2 rút gọn (Quên / Khó / Ổn / Dễ).
- **5 dạng bài**: chọn nghĩa, chọn cách nói, nghe rồi chọn, thẻ tự đánh giá, xếp cụm thành câu (chạy được cả với tiếng Nhật/Trung không có khoảng trắng).
- **Nội dung**: 64 từ vựng × 8 chủ đề và 32 mẫu câu × 8 tình huống.
  - Công việc: Nền tảng IT, Lập trình, Họp & dự án, Cloud & bảo mật, Nhân sự & công sở · tình huống Daily standup, Code review, Email & chat, Xử lý sự cố, Phỏng vấn.
  - Đời sống: Xe cộ & offroad, Du lịch dã ngoại, Giao tiếp đời sống · tình huống Chuyến offroad, Cắm trại, Đời sống hằng ngày. Mỗi mục có phiên âm: IPA Anh–Mỹ (giọng en-US), Latin hoá tiếng Nga có trọng âm, kana + romaji, pinyin có dấu thanh.
- **Tình huống**: nghe cả đoạn, shadowing (mỗi câu đọc 2 lần, có khoảng dừng để nói theo).
- **Luyện nói**: so khớp theo từ (EN, RU) hoặc theo chữ (JA, ZH), tô xanh/đỏ, chấm 1–3 sao.
- **Hội thoại AI**: Claude nhập vai đồng nghiệp, bạn đi offroad, bạn cắm trại hoặc người bản xứ, trả lời kèm phiên âm, nghĩa tiếng Việt và sửa câu của người học. *Chỉ chạy khi mở trong Claude (artifact).*
- **Chữ viết**: katakana/hiragana, bảng chữ Kirin, 4 thanh điệu tiếng Trung, các âm tiếng Anh người Việt hay sai.
- **Cài đặt**: chọn giọng đọc từng ngôn ngữ, tốc độ đọc, sao lưu / khôi phục bằng mã, xoá tiến độ theo ngôn ngữ.

## Cách chạy

### Cách 1 – Mở nhanh
Mở `index.html` bằng Chrome hoặc Edge.

### Cách 2 – Chạy như ứng dụng (khuyên dùng)
- **Windows**: bấm đúp `Mo TechLingo (Windows).bat`.
- **macOS / Linux**: bấm đúp `Mo TechLingo (Mac-Linux).command` (cần `python3`).

App chạy ở `http://localhost:8766/` (khác cổng với English Garden nên mở cùng lúc được). Khi app đang mở, trong Chrome/Edge bấm biểu tượng **Cài đặt** ở thanh địa chỉ để cài thành ứng dụng, chạy được cả khi mất mạng.

### Cách 3 – GitHub Pages
**Settings → Pages → Deploy from a branch → `main` / `(root)` → Save.** Sau khoảng 1 phút app có địa chỉ `https://<tài-khoản>.github.io/<tên-repo>/`.

## Lưu ý

- **Giọng đọc** dùng giọng có sẵn của máy. Vào **Cài đặt › Giọng đọc › Kiểm tra toàn bộ** để app đọc thử từng giọng của 4 ngôn ngữ, đánh dấu giọng lỗi (câm, báo lỗi, đọc cụt, sai phương ngữ) và tự chọn giọng tốt nhất. Khi đang học mà giọng lỗi, app tự chuyển sang giọng kế tiếp. Nhiều máy Windows chưa có giọng tiếng Nga/Nhật/Trung: vào *Settings → Time & language → Speech → Add voices* để cài. Tab Cài đặt trong app báo ngôn ngữ nào đang thiếu giọng.
- **Luyện nói** cần Chrome/Edge, cho phép micro và có mạng (nhận dạng giọng nói chạy trên máy chủ của Google/Microsoft). Mở bằng Cách 2 hoặc Cách 3 để nhận đúng ngôn ngữ đang học.
- **Tiến độ** lưu trong trình duyệt, tách riêng theo từng cách mở. Chuyển máy: **Cài đặt → Sao chép mã sao lưu** rồi dán ở máy kia.
- **Nội dung tiếng Nga, Nhật, Trung** nên được người bản ngữ rà lại trước khi mở rộng.

## Thêm nội dung / ngôn ngữ

Toàn bộ dữ liệu nằm ở đầu khối `<script>` trong `index.html`:

- `TOPICS`: mỗi hàng là `[tiếng Việt, en, IPA, ru, phiên âm, ja, kana·romaji, zh, pinyin]`.
- `SCENES`: mỗi hàng là `[tiếng Việt, en, ru, phiên âm, ja, romaji, zh, pinyin]`. Dấu `|` tách các cụm cho bài xếp câu.
- Thêm ngôn ngữ mới (ví dụ tiếng Hàn): thêm khoá trong `LANGS`, thêm vào `COLS`, rồi thêm hai cột cho mỗi hàng.

Đổi nội dung thì tăng số phiên bản `CACHE` trong `sw.js` để máy đã cài nhận bản mới.

## Cấu trúc
```
index.html              Toàn bộ app (HTML + CSS + JS, không cần build)
manifest.webmanifest    Khai báo ứng dụng cài được (PWA)
sw.js                   Service worker – chạy offline
icons/                  Biểu tượng app
server.ps1, *.bat       Máy chủ local cho Windows
*.command               Máy chủ local cho macOS / Linux
```
