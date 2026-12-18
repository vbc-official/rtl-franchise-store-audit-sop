import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
