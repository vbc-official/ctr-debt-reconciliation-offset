# Lập Biên bản đối chiếu công nợ và thỏa thuận bù trừ công nợ 3 bên

> **Nhóm chuyên môn:** Hợp đồng B2B & Hành chính Nghị định 30/2020 | **Kho độc lập:** `vbc-official/ctr-debt-reconciliation-offset` | **Giấy phép:** MIT

Soạn thảo Biên bản đối chiếu xác nhận công nợ định kỳ (làm căn cứ cắt đứt/bắt đầu lại thời hiệu khởi kiện theo BLDS 2015) và Thỏa thuận bù trừ công nợ 2 bên hoặc 3 bên hợp lệ theo pháp luật thuế và kế toán.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Lập Biên bản đối chiếu công nợ và thỏa thuận bù trừ công nợ 3 bên** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 5 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Kế toán cần đối chiếu, xác nhận số dư công nợ phải thu/phải trả cuối tháng, cuối quý hoặc cuối năm phục vụ kiểm toán và trích lập dự phòng.
- Công nợ sắp hết thời hiệu khởi kiện (03 năm) cần ký Biên bản đối chiếu công nợ để bắt đầu lại thời hiệu khởi kiện theo Điều 157 BLDS 2015.
- Hai hoặc ba doanh nghiệp có giao dịch mua bán chéo nhau muốn thực hiện bù trừ công nợ không dùng tiền mặt để đủ điều kiện khấu trừ thuế GTGT.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `ctr-debt-reconciliation-offset` để thực hiện: Lập Biên bản đối chiếu công nợ và thỏa thuận bù trừ công nợ 3 bên."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Lập Biên bản đối chiếu công nợ và thỏa thuận bù trừ công nợ 3 bên."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Lập Biên bản đối chiếu công nợ và thỏa thuận bù trừ công nợ 3 bên."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Bộ luật Dân sự 91/2015/QH13 (Điều 157: Bắt đầu lại thời hiệu khởi kiện khi bên có nghĩa vụ thừa nhận một phần hoặc toàn bộ nghĩa vụ; Điều 378-380: Bù trừ nghĩa vụ).
- Luật Thuế GTGT & Nghị định hướng dẫn (quy định chứng từ thanh toán không dùng tiền mặt đối với phương thức bù trừ công nợ).
- Thông tư 200/2014/TT-BTC / Thông tư 133/2016/TT-BTC (hạch toán bù trừ công nợ phải thu - phải trả).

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


## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Thông tin các Bên liên quan** | Tên pháp nhân, MST, người đại diện ký xác nhận (2 bên hoặc 3 bên A-B-C). |
| **Kỳ đối chiếu & Chi tiết hóa đơn** | Số dư đầu kỳ, phát sinh tăng (số hóa đơn, ngày, số tiền), phát sinh giảm (chứng từ thanh toán), số dư cuối kỳ. |
| **Phân loại nợ quá hạn** | Số tiền trong hạn, số tiền quá hạn thanh toán và số ngày quá hạn (nếu có). |
| **Cơ chế bù trừ (nếu bù trừ 2/3 bên)** | Các hóa đơn/hợp đồng đem ra bù trừ, số tiền bù trừ và phần chênh lệch còn lại phải thanh toán bằng chuyển khoản. |
| **Cam kết lộ trình trả nợ** | Ngày cam kết thanh toán phần nợ còn lại (nếu là đối chiếu nợ quá hạn). |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Thông tin các Bên liên quan": "<Tên pháp nhân, MST, người đại diện ký xác nhận (>",
  "Kỳ đối chiếu & Chi tiết hóa đơn": "<Số dư đầu kỳ, phát sinh tăng (số hóa đơn, ngày, >",
  "Phân loại nợ quá hạn": "<Số tiền trong hạn, số tiền quá hạn thanh toán và>",
  "Cơ chế bù trừ (nếu bù trừ 2/3 bên)": "<Các hóa đơn/hợp đồng đem ra bù trừ, số tiền bù t>",
  "Cam kết lộ trình trả nợ": "<Ngày cam kết thanh toán phần nợ còn lại (nếu là >"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Tổng hợp sổ chi tiết công nợ theo từng Hợp đồng và Hóa đơn
  - Liệt kê đầy đủ số dư đầu kỳ, từng hóa đơn phát sinh trong kỳ (Số, Ký hiệu, Ngày, Giá trị), từng lần thanh toán (Ngày, Số UNC, Số tiền) và số dư cuối kỳ.
  - Đối với thỏa thuận bù trừ: Liệt kê rõ nghĩa vụ phải trả của Bên A cho Bên B, của Bên B cho Bên C (hoặc trực tiếp giữa A và B).

### Bước 2: Thiết lập cấu trúc Biên bản đối chiếu công nợ chuẩn pháp lý
  - Ghi rõ câu thừa nhận nghĩa vụ: 'Hai bên thống nhất xác nhận tính đến hết ngày ..., Bên A còn nợ Bên B số tiền là ... VNĐ và cam kết thanh toán đầy đủ vào ngày ...'.
  - Tách riêng phần nợ gốc và phần lãi chậm trả (nếu có) để tránh tranh cãi khi khởi kiện.

### Bước 3: Xây dựng Thỏa thuận bù trừ công nợ 2 bên hoặc 3 bên (Triangular Offset)
  - Đáp ứng đủ điều kiện Điều 378 BLDS 2015: Các nghĩa vụ đều là tiền hoặc tài sản cùng loại, đều đã đến hạn thanh toán và không thuộc trường hợp cấm bù trừ.
  - Ghi rõ giá trị được bù trừ ngang nhau và xác định chính xác số tiền chênh lệch còn lại bên nào phải chuyển khoản qua ngân hàng cho bên nào.

### Bước 4: Kiểm tra điều kiện khấu trừ thuế GTGT khi bù trừ công nợ
  - Đảm bảo thỏa thuận bù trừ công nợ có đầy đủ chữ ký, con dấu của cả 2 hoặc 3 bên và dẫn chiếu đúng số hóa đơn GTGT.
  - Quy định phần chênh lệch sau bù trừ (nếu >= 20 triệu đồng hoặc theo ngưỡng quy định) bắt buộc phải thanh toán qua ngân hàng để không bị loại khấu trừ thuế GTGT đầu vào.

### Bước 5: Thu thập chữ ký đúng thẩm quyền để đảm bảo hiệu lực Tòa án/Thuế
  - Biên bản đối chiếu công nợ dùng cho mục đích khởi kiện hoặc bắt đầu lại thời hiệu phải do Người đại diện theo pháp luật (hoặc người có Giấy ủy quyền hợp lệ) ký và đóng dấu công ty.
  - Lưu giữ bản gốc tại phòng Kế toán và gửi bản scan/bản cứng cho đối tác.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Công thức đối chiếu kỳ: Dư nợ cuối kỳ = Dư nợ đầu kỳ + Tổng phát sinh tăng (Hóa đơn bán ra) - Tổng phát sinh giảm (Tiền đã trả / Hàng trả lại / Chiết khấu).
- Công thức bù trừ 3 bên (A nợ B, B nợ C, C nợ A hoặc A trả thay): Số tiền bù trừ = Min(Công nợ A-B, Công nợ B-C, Công nợ C-A); phần chênh lệch còn lại thanh toán chuyển khoản.
- Hiệu lực thời hiệu (Điều 157 BLDS 2015): Thời hiệu khởi kiện tranh chấp hợp đồng (03 năm) được tính lại từ ngày tiếp theo sau ngày bên có nghĩa vụ ký Biên bản đối chiếu thừa nhận nợ.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Biên bản đối chiếu công nợ chỉ có nhân viên kế toán ký nháy mà không có chữ ký người đại diện theo pháp luật và dấu công ty, dẫn đến Tòa án không công nhận giá trị bắt đầu lại thời hiệu.
- [!] Thực hiện bù trừ công nợ 3 bên nhưng thiếu văn bản thỏa thuận có đủ chữ ký cả 3 bên, khiến cơ quan thuế loại thuế GTGT đầu vào vì thiếu chứng từ thanh toán không dùng tiền mặt hợp lệ.
- [!] Phần chênh lệch sau khi bù trừ công nợ được thanh toán bằng tiền mặt thay vì chuyển khoản ngân hàng.

### Checklist đầu ra bắt buộc
- [ ] Biên bản đối chiếu công nợ chi tiết theo hóa đơn, có điều khoản thừa nhận nợ chuẩn BLDS 2015.
- [ ] Thỏa thuận bù trừ công nợ 2 bên hoặc 3 bên đầy đủ căn cứ hóa đơn và số tiền bù trừ.
- [ ] Quy định thanh toán chuyển khoản phần chênh lệch đảm bảo điều kiện khấu trừ thuế GTGT.
- [ ] Checklist thẩm quyền người ký và lưu trữ chứng từ kế toán.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/ctr-debt-reconciliation-offset.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\ctr-debt-reconciliation-offset` (Windows) hoặc `~/.gemini/config/plugins/ctr-debt-reconciliation-offset` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/ctr-debt-reconciliation-offset/` vào `.agents/skills/ctr-debt-reconciliation-offset` hoặc `.claude/skills/ctr-debt-reconciliation-offset`.

### Cấu trúc tệp trong Repository
```text
ctr-debt-reconciliation-offset/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/ctr-debt-reconciliation-offset/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
├── templates/mau-van-ban-a4-nd30.html  # Mẫu in A4 chuẩn NĐ 30/2020/NĐ-CP
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
