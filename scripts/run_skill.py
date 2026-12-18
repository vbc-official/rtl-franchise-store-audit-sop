#!/usr/bin/env python3
"""Python runner and input validator for rtl-franchise-store-audit-sop."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "224",
  "slug": "rtl-franchise-store-audit-sop",
  "title": "Kiểm tra tuân thủ tiêu chuẩn vận hành tại các cửa hàng nhượng quyền",
  "description": "Xây dựng bộ tiêu chuẩn kiểm tra (Store Audit Checklist), quy trình thanh tra định kỳ/đột xuất và cơ chế chấm điểm tuân thủ (QSC) cho hệ thống cửa hàng nhượng quyền hoặc chi nhánh chuỗi nhằm bảo vệ chất lượng thương hiệu đồng nhất.",
  "category": "Bán lẻ, POS, Kho vận & Chuỗi cung ứng",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Sổ tay tiêu chuẩn vận hành",
      "detail": "Các quy chuẩn về nhận diện thương hiệu, trưng bày, đồng phục, quy trình bán hàng, vệ sinh và bảo quản hàng hóa."
    },
    {
      "field": "Danh mục hàng hóa bắt buộc",
      "detail": "Danh sách sản phẩm/nguyên liệu bắt buộc nhập từ kho tổng (Core Items) và bảng giá bán niêm yết toàn hệ thống."
    },
    {
      "field": "Dữ liệu bán hàng & Nhập hàng",
      "detail": "Lịch sử nhập hàng từ kho tổng so sánh với doanh thu khai báo trên hệ thống POS của cửa hàng nhượng quyền."
    },
    {
      "field": "Hồ sơ pháp lý cửa hàng",
      "detail": "Giấy phép kinh doanh, giấy chứng nhận VSATTP, hồ sơ PCCC và nhật ký đào tạo nhân viên."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Xây dựng Bộ tiêu chí Audit (QSC & Compliance Scorecard)",
      "actions": [
        "Thiết kế bảng chấm điểm gồm 4-5 nhóm: Chất lượng sản phẩm & Nguồn gốc hàng hóa (30%), Dịch vụ khách hàng & Thu ngân POS (25%), Vệ sinh & An toàn PCCC/VSATTP (25%), Trưng bày & Nhận diện thương hiệu (20%).",
        "Định nghĩa các 'Lỗi Điểm Liệt' (Critical/Zero-Tolerance Violations) như: bán hàng ngoài luồng, bán hàng hết hạn sử dụng, mất VSATTP nghiêm trọng -> tự động đánh rớt kỳ Audit dù tổng điểm cao."
      ]
    },
    {
      "stepTitle": "Phân tích dữ liệu từ xa trước khi kiểm tra thực tế (Pre-Audit)",
      "actions": [
        "So sánh tỷ lệ giữa lượng hàng/nguyên liệu nhập từ kho tổng với doanh thu bán ra trên POS để phát hiện bất thường (dấu hiệu tuồn hàng ngoài hoặc bán không xuất bill).",
        "Đọc đánh giá (Reviews) của khách hàng trên Google Maps, mạng xã hội về cửa hàng đó trong 30 ngày gần nhất."
      ]
    },
    {
      "stepTitle": "Thực hiện kiểm tra trực tiếp tại cửa hàng (On-site / Mystery Shopper)",
      "actions": [
        "Thực hiện Audit định kỳ (báo trước) hoặc Audit đột xuất (không báo trước) kết hợp đóng vai khách hàng bí mật (Mystery Shopper) để đánh giá thái độ phục vụ thực tế.",
        "Kiểm tra ngẫu nhiên hạn sử dụng, hóa đơn nhập hàng, quầy thu ngân, kho chứa đồ và chụp ảnh minh chứng cho từng hạng mục đạt/không đạt."
      ]
    },
    {
      "stepTitle": "Chốt biên bản tại chỗ và lập Kế hoạch khắc phục (CAP)",
      "actions": [
        "Họp nhanh với Chủ cửa hàng/Quản lý ngay sau khi kiểm tra để thông báo điểm số, chỉ rõ các lỗi cần sửa và ký Biên bản Audit.",
        "Lập Kế hoạch hành động khắc phục (Corrective Action Plan - CAP) ghi rõ hạn chót sửa lỗi (ví dụ 24h cho lỗi vệ sinh/giá bán, 7 ngày cho lỗi sửa chữa cơ sở vật chất)."
      ]
    },
    {
      "stepTitle": "Theo dõi tái kiểm tra và áp dụng chế tài hợp đồng",
      "actions": [
        "Yêu cầu cửa hàng gửi ảnh/video chứng minh đã khắc phục đúng hạn; tổ chức tái kiểm tra (Re-audit) trong vòng 15-30 ngày đối với cửa hàng xếp loại Kém.",
        "Áp dụng cơ chế thưởng (ưu tiên mở rộng điểm mới, hỗ trợ marketing) cho cửa hàng hạng A và phạt vi phạm/chấm dứt hợp đồng nếu tái phạm lỗi Điểm liệt."
      ]
    }
  ],
  "rules": [
    "Điểm tuân thủ Audit (%) = (Tổng điểm đạt được của các mục áp dụng / Tổng điểm tối đa có thể đạt) * 100%.",
    "Phân hạng chuẩn: Hạng A (>= 90%, không có lỗi Điểm liệt), Hạng B (75% - 89%), Hạng C (60% - 74%: Cần tái kiểm tra), Hạng F (< 60% hoặc có bất kỳ 01 lỗi Điểm liệt nào).",
    "Kiểm tra dấu hiệu hàng ngoài luồng: Tỷ lệ Giá vốn nhập từ Tổng công ty / Doanh thu POS nếu thấp hơn định mức chuẩn của chuỗi quá 5-10% là cảnh báo đỏ cần kiểm tra kho ngay."
  ],
  "pitfalls": [
    "Chỉ kiểm tra khi có báo trước khiến cửa hàng chuẩn bị đối phó (dọn dẹp, giấu hàng ngoài đi) không phản ánh đúng thực tế vận hành hàng ngày.",
    "Chấm điểm cảm tính không có tiêu chí định lượng rõ ràng và không chụp ảnh làm bằng chứng dẫn đến tranh cãi với đối tác nhượng quyền.",
    "Audit xong để đó, không theo dõi việc khắc phục lỗi (CAP) khiến các cửa hàng nhượng quyền nhờn luật."
  ],
  "checklist": [
    "Bảng chấm điểm Franchise Store Audit (QSC & Compliance) kèm danh sách Lỗi Điểm liệt.",
    "Quy trình SOP thực hiện Audit (Pre-audit -> On-site -> Chốt biên bản -> Theo dõi CAP).",
    "Mẫu Biên bản kiểm tra cửa hàng và Kế hoạch hành động khắc phục (CAP).",
    "Bảng phân tích đối chiếu doanh thu POS với sản lượng nhập hàng từ kho tổng phát hiện hàng ngoài luồng."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
