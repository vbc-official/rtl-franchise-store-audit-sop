# Kiểm tra tuân thủ tiêu chuẩn vận hành tại các cửa hàng nhượng quyền

> **Nhóm chuyên môn:** Bán lẻ, POS, Kho vận & Chuỗi cung ứng | **Kho độc lập:** `vbc-official/rtl-franchise-store-audit-sop` | **Giấy phép:** MIT

Xây dựng bộ tiêu chuẩn kiểm tra (Store Audit Checklist), quy trình thanh tra định kỳ/đột xuất và cơ chế chấm điểm tuân thủ (QSC) cho hệ thống cửa hàng nhượng quyền hoặc chi nhánh chuỗi nhằm bảo vệ chất lượng thương hiệu đồng nhất.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Kiểm tra tuân thủ tiêu chuẩn vận hành tại các cửa hàng nhượng quyền** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Chuỗi bán lẻ hoặc F&B mở rộng theo mô hình nhượng quyền (Franchise) cần đảm bảo mọi cửa hàng tuân thủ đúng công thức, trưng bày và dịch vụ.
- Phát hiện dấu hiệu cửa hàng nhượng quyền tự ý nhập hàng ngoài luồng (hàng lậu/hàng kém chất lượng), bán sai giá niêm yết hoặc xuống cấp vệ sinh.
- Cần quy trình đánh giá minh bạch để khen thưởng các cửa hàng xuất sắc và xử phạt/chấn chỉnh các cửa hàng vi phạm hợp đồng.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `rtl-franchise-store-audit-sop` để thực hiện: Kiểm tra tuân thủ tiêu chuẩn vận hành tại các cửa hàng nhượng quyền."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Kiểm tra tuân thủ tiêu chuẩn vận hành tại các cửa hàng nhượng quyền."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Kiểm tra tuân thủ tiêu chuẩn vận hành tại các cửa hàng nhượng quyền."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Luật Thương mại 2005 (Mục 8 Chương VI về Nhượng quyền thương mại) và Nghị định 35/2006/NĐ-CP quy định quyền kiểm tra, giám sát của Bên nhượng quyền.
- Hợp đồng Nhượng quyền thương mại và Sổ tay vận hành (Operations Manual) đã ký kết giữa hai bên.
- Tiêu chuẩn đánh giá QSC (Quality - Service - Cleanliness) phổ biến trong quản trị chuỗi bán lẻ và F&B.

## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Sổ tay tiêu chuẩn vận hành** | Các quy chuẩn về nhận diện thương hiệu, trưng bày, đồng phục, quy trình bán hàng, vệ sinh và bảo quản hàng hóa. |
| **Danh mục hàng hóa bắt buộc** | Danh sách sản phẩm/nguyên liệu bắt buộc nhập từ kho tổng (Core Items) và bảng giá bán niêm yết toàn hệ thống. |
| **Dữ liệu bán hàng & Nhập hàng** | Lịch sử nhập hàng từ kho tổng so sánh với doanh thu khai báo trên hệ thống POS của cửa hàng nhượng quyền. |
| **Hồ sơ pháp lý cửa hàng** | Giấy phép kinh doanh, giấy chứng nhận VSATTP, hồ sơ PCCC và nhật ký đào tạo nhân viên. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Sổ tay tiêu chuẩn vận hành": "<Các quy chuẩn về nhận diện thương hiệu, trưng bà>",
  "Danh mục hàng hóa bắt buộc": "<Danh sách sản phẩm/nguyên liệu bắt buộc nhập từ >",
  "Dữ liệu bán hàng & Nhập hàng": "<Lịch sử nhập hàng từ kho tổng so sánh với doanh >",
  "Hồ sơ pháp lý cửa hàng": "<Giấy phép kinh doanh, giấy chứng nhận VSATTP, hồ>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Xây dựng Bộ tiêu chí Audit (QSC & Compliance Scorecard)
  - Thiết kế bảng chấm điểm gồm 4-5 nhóm: Chất lượng sản phẩm & Nguồn gốc hàng hóa (30%), Dịch vụ khách hàng & Thu ngân POS (25%), Vệ sinh & An toàn PCCC/VSATTP (25%), Trưng bày & Nhận diện thương hiệu (20%).
  - Định nghĩa các 'Lỗi Điểm Liệt' (Critical/Zero-Tolerance Violations) như: bán hàng ngoài luồng, bán hàng hết hạn sử dụng, mất VSATTP nghiêm trọng -> tự động đánh rớt kỳ Audit dù tổng điểm cao.

### Bước 2: Phân tích dữ liệu từ xa trước khi kiểm tra thực tế (Pre-Audit)
  - So sánh tỷ lệ giữa lượng hàng/nguyên liệu nhập từ kho tổng với doanh thu bán ra trên POS để phát hiện bất thường (dấu hiệu tuồn hàng ngoài hoặc bán không xuất bill).
  - Đọc đánh giá (Reviews) của khách hàng trên Google Maps, mạng xã hội về cửa hàng đó trong 30 ngày gần nhất.

### Bước 3: Thực hiện kiểm tra trực tiếp tại cửa hàng (On-site / Mystery Shopper)
  - Thực hiện Audit định kỳ (báo trước) hoặc Audit đột xuất (không báo trước) kết hợp đóng vai khách hàng bí mật (Mystery Shopper) để đánh giá thái độ phục vụ thực tế.
  - Kiểm tra ngẫu nhiên hạn sử dụng, hóa đơn nhập hàng, quầy thu ngân, kho chứa đồ và chụp ảnh minh chứng cho từng hạng mục đạt/không đạt.

### Bước 4: Chốt biên bản tại chỗ và lập Kế hoạch khắc phục (CAP)
  - Họp nhanh với Chủ cửa hàng/Quản lý ngay sau khi kiểm tra để thông báo điểm số, chỉ rõ các lỗi cần sửa và ký Biên bản Audit.
  - Lập Kế hoạch hành động khắc phục (Corrective Action Plan - CAP) ghi rõ hạn chót sửa lỗi (ví dụ 24h cho lỗi vệ sinh/giá bán, 7 ngày cho lỗi sửa chữa cơ sở vật chất).

### Bước 5: Theo dõi tái kiểm tra và áp dụng chế tài hợp đồng
  - Yêu cầu cửa hàng gửi ảnh/video chứng minh đã khắc phục đúng hạn; tổ chức tái kiểm tra (Re-audit) trong vòng 15-30 ngày đối với cửa hàng xếp loại Kém.
  - Áp dụng cơ chế thưởng (ưu tiên mở rộng điểm mới, hỗ trợ marketing) cho cửa hàng hạng A và phạt vi phạm/chấm dứt hợp đồng nếu tái phạm lỗi Điểm liệt.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Điểm tuân thủ Audit (%) = (Tổng điểm đạt được của các mục áp dụng / Tổng điểm tối đa có thể đạt) * 100%.
- Phân hạng chuẩn: Hạng A (>= 90%, không có lỗi Điểm liệt), Hạng B (75% - 89%), Hạng C (60% - 74%: Cần tái kiểm tra), Hạng F (< 60% hoặc có bất kỳ 01 lỗi Điểm liệt nào).
- Kiểm tra dấu hiệu hàng ngoài luồng: Tỷ lệ Giá vốn nhập từ Tổng công ty / Doanh thu POS nếu thấp hơn định mức chuẩn của chuỗi quá 5-10% là cảnh báo đỏ cần kiểm tra kho ngay.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Chỉ kiểm tra khi có báo trước khiến cửa hàng chuẩn bị đối phó (dọn dẹp, giấu hàng ngoài đi) không phản ánh đúng thực tế vận hành hàng ngày.
- [!] Chấm điểm cảm tính không có tiêu chí định lượng rõ ràng và không chụp ảnh làm bằng chứng dẫn đến tranh cãi với đối tác nhượng quyền.
- [!] Audit xong để đó, không theo dõi việc khắc phục lỗi (CAP) khiến các cửa hàng nhượng quyền nhờn luật.

### Checklist đầu ra bắt buộc
- [ ] Bảng chấm điểm Franchise Store Audit (QSC & Compliance) kèm danh sách Lỗi Điểm liệt.
- [ ] Quy trình SOP thực hiện Audit (Pre-audit -> On-site -> Chốt biên bản -> Theo dõi CAP).
- [ ] Mẫu Biên bản kiểm tra cửa hàng và Kế hoạch hành động khắc phục (CAP).
- [ ] Bảng phân tích đối chiếu doanh thu POS với sản lượng nhập hàng từ kho tổng phát hiện hàng ngoài luồng.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/rtl-franchise-store-audit-sop.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\rtl-franchise-store-audit-sop` (Windows) hoặc `~/.gemini/config/plugins/rtl-franchise-store-audit-sop` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/rtl-franchise-store-audit-sop/` vào `.agents/skills/rtl-franchise-store-audit-sop` hoặc `.claude/skills/rtl-franchise-store-audit-sop`.

### Cấu trúc tệp trong Repository
```text
rtl-franchise-store-audit-sop/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/rtl-franchise-store-audit-sop/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
