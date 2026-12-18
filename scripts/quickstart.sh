#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="224"
SKILL_SLUG="rtl-franchise-store-audit-sop"
REPO_URL="https://github.com/vbc-official/rtl-franchise-store-audit-sop.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Sổ tay tiêu chuẩn vận hành" "Các quy chuẩn về nhận diện thương hiệu, trưng bày, đồng phục, quy trình bán hàng, vệ sinh và bảo quản hàng hóa."
  printf '  - %s: %s\n' "Danh mục hàng hóa bắt buộc" "Danh sách sản phẩm/nguyên liệu bắt buộc nhập từ kho tổng (Core Items) và bảng giá bán niêm yết toàn hệ thống."
  printf '  - %s: %s\n' "Dữ liệu bán hàng & Nhập hàng" "Lịch sử nhập hàng từ kho tổng so sánh với doanh thu khai báo trên hệ thống POS của cửa hàng nhượng quyền."
  printf '  - %s: %s\n' "Hồ sơ pháp lý cửa hàng" "Giấy phép kinh doanh, giấy chứng nhận VSATTP, hồ sơ PCCC và nhật ký đào tạo nhân viên."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Bảng chấm điểm Franchise Store Audit (QSC & Compliance) kèm danh sách Lỗi Điểm liệt."
  printf '%s\n' "2. [ ] Quy trình SOP thực hiện Audit (Pre-audit -> On-site -> Chốt biên bản -> Theo dõi CAP)."
  printf '%s\n' "3. [ ] Mẫu Biên bản kiểm tra cửa hàng và Kế hoạch hành động khắc phục (CAP)."
  printf '%s\n' "4. [ ] Bảng phân tích đối chiếu doanh thu POS với sản lượng nhập hàng từ kho tổng phát hiện hàng ngoài luồng."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Xây dựng Bộ tiêu chí Audit (QSC & Compliance Scorecard)"
  printf '   - %s\n' "Thiết kế bảng chấm điểm gồm 4-5 nhóm: Chất lượng sản phẩm & Nguồn gốc hàng hóa (30%), Dịch vụ khách hàng & Thu ngân POS (25%), Vệ sinh & An toàn PCCC/VSATTP (25%), Trưng bày & Nhận diện thương hiệu (20%)."
  printf '   - %s\n' "Định nghĩa các 'Lỗi Điểm Liệt' (Critical/Zero-Tolerance Violations) như: bán hàng ngoài luồng, bán hàng hết hạn sử dụng, mất VSATTP nghiêm trọng -> tự động đánh rớt kỳ Audit dù tổng điểm cao."
  printf '%s\n' "2. Phân tích dữ liệu từ xa trước khi kiểm tra thực tế (Pre-Audit)"
  printf '   - %s\n' "So sánh tỷ lệ giữa lượng hàng/nguyên liệu nhập từ kho tổng với doanh thu bán ra trên POS để phát hiện bất thường (dấu hiệu tuồn hàng ngoài hoặc bán không xuất bill)."
  printf '   - %s\n' "Đọc đánh giá (Reviews) của khách hàng trên Google Maps, mạng xã hội về cửa hàng đó trong 30 ngày gần nhất."
  printf '%s\n' "3. Thực hiện kiểm tra trực tiếp tại cửa hàng (On-site / Mystery Shopper)"
  printf '   - %s\n' "Thực hiện Audit định kỳ (báo trước) hoặc Audit đột xuất (không báo trước) kết hợp đóng vai khách hàng bí mật (Mystery Shopper) để đánh giá thái độ phục vụ thực tế."
  printf '   - %s\n' "Kiểm tra ngẫu nhiên hạn sử dụng, hóa đơn nhập hàng, quầy thu ngân, kho chứa đồ và chụp ảnh minh chứng cho từng hạng mục đạt/không đạt."
  printf '%s\n' "4. Chốt biên bản tại chỗ và lập Kế hoạch khắc phục (CAP)"
  printf '   - %s\n' "Họp nhanh với Chủ cửa hàng/Quản lý ngay sau khi kiểm tra để thông báo điểm số, chỉ rõ các lỗi cần sửa và ký Biên bản Audit."
  printf '   - %s\n' "Lập Kế hoạch hành động khắc phục (Corrective Action Plan - CAP) ghi rõ hạn chót sửa lỗi (ví dụ 24h cho lỗi vệ sinh/giá bán, 7 ngày cho lỗi sửa chữa cơ sở vật chất)."
  printf '%s\n' "5. Theo dõi tái kiểm tra và áp dụng chế tài hợp đồng"
  printf '   - %s\n' "Yêu cầu cửa hàng gửi ảnh/video chứng minh đã khắc phục đúng hạn; tổ chức tái kiểm tra (Re-audit) trong vòng 15-30 ngày đối với cửa hàng xếp loại Kém."
  printf '   - %s\n' "Áp dụng cơ chế thưởng (ưu tiên mở rộng điểm mới, hỗ trợ marketing) cho cửa hàng hạng A và phạt vi phạm/chấm dứt hợp đồng nếu tái phạm lỗi Điểm liệt."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Điểm tuân thủ Audit (%) = (Tổng điểm đạt được của các mục áp dụng / Tổng điểm tối đa có thể đạt) * 100%."
  printf '  * %s\n' "Phân hạng chuẩn: Hạng A (>= 90%, không có lỗi Điểm liệt), Hạng B (75% - 89%), Hạng C (60% - 74%: Cần tái kiểm tra), Hạng F (< 60% hoặc có bất kỳ 01 lỗi Điểm liệt nào)."
  printf '  * %s\n' "Kiểm tra dấu hiệu hàng ngoài luồng: Tỷ lệ Giá vốn nhập từ Tổng công ty / Doanh thu POS nếu thấp hơn định mức chuẩn của chuỗi quá 5-10% là cảnh báo đỏ cần kiểm tra kho ngay."
    ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
