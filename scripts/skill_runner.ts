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
  "id": "014",
  "slug": "ent-business-suspension-resume",
  "title": "Thủ tục tạm ngừng kinh doanh và hoạt động trở lại trước hạn",
  "description": "Hướng dẫn thủ tục thông báo tạm ngừng kinh doanh (tối đa 1 năm/lần) hoặc hoạt động trở lại trước thời hạn đã thông báo, kèm xử lý nghĩa vụ thuế, hóa đơn và bảo hiểm xã hội trong thời gian tạm ngừng.",
  "category": "Pháp lý Doanh nghiệp & Đăng ký Kinh doanh",
  "language": "vi",
  "nd30Compliant": true,
  "inputsRequired": [
    {
      "field": "Thông tin doanh nghiệp",
      "detail": "Mã số doanh nghiệp, tên công ty, danh sách chi nhánh/VPĐD/địa điểm kinh doanh trực thuộc (nếu có)."
    },
    {
      "field": "Thời gian dự kiến",
      "detail": "Ngày bắt đầu tạm ngừng, ngày kết thúc dự kiến (tối đa 01 năm cho mỗi lần thông báo) hoặc ngày hoạt động trở lại trước hạn."
    },
    {
      "field": "Tình trạng thuế & hóa đơn",
      "detail": "Tình trạng hoàn thành tờ khai thuế kỳ hiện tại, nợ thuế (nếu có) và hóa đơn chưa sử dụng."
    },
    {
      "field": "Tình trạng lao động & BHXH",
      "detail": "Số lượng lao động đang đóng BHXH để làm thủ tục báo giảm lao động trước khi tạm ngừng."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Hoàn thành nghĩa vụ thuế, BHXH và hợp đồng trước khi tạm ngừng",
      "actions": [
        "Rà soát và nộp các tờ khai thuế còn thiếu của kỳ trước/kỳ phát sinh giao dịch; thanh toán nợ thuế (nếu có) để tránh bị cưỡng chế.",
        "Làm thủ tục báo giảm lao động tham gia BHXH, tất toán hoặc tạm dừng các hợp đồng dịch vụ định kỳ."
      ]
    },
    {
      "stepTitle": "Ban hành Quyết định nội bộ và lập Thông báo",
      "actions": [
        "Tổ chức họp và ban hành Nghị quyết/Quyết định của Chủ sở hữu / HĐTV / HĐQT về việc tạm ngừng hoặc tiếp tục kinh doanh trước hạn.",
        "Lập Thông báo về việc tạm ngừng kinh doanh hoặc Thông báo tiếp tục kinh doanh trước thời hạn đã thông báo."
      ]
    },
    {
      "stepTitle": "Nộp hồ sơ trước ít nhất 03 ngày làm việc",
      "actions": [
        "Nộp hồ sơ trực tuyến qua Cổng thông tin quốc gia về đăng ký doanh nghiệp chậm nhất 03 ngày làm việc trước ngày dự kiến tạm ngừng hoặc hoạt động trở lại.",
        "Lưu ý: Nếu doanh nghiệp có Chi nhánh/VPĐD/Địa điểm kinh doanh, phải làm thủ tục tạm ngừng cho cả các đơn vị phụ thuộc (hoặc theo quy định đồng bộ)."
      ]
    },
    {
      "stepTitle": "Nhận Giấy xác nhận và quản lý nghĩa vụ trong thời gian tạm ngừng",
      "actions": [
        "Nhận Giấy xác nhận về việc doanh nghiệp đăng ký tạm ngừng kinh doanh từ Phòng Đăng ký kinh doanh.",
        "Tuyệt đối không xuất hóa đơn, không ký hợp đồng mới phát sinh doanh thu trong suốt thời gian tạm ngừng."
      ]
    },
    {
      "stepTitle": "Theo dõi gia hạn hoặc làm thủ tục hoạt động trở lại",
      "actions": [
        "Theo dõi ngày hết hạn tạm ngừng; nếu tiếp tục tạm ngừng phải nộp thông báo gia hạn trước ít nhất 03 ngày làm việc (tối đa mỗi lần 1 năm, không giới hạn tổng số lần theo LDN 2020).",
        "Khi hoạt động trở lại đúng hạn hoặc trước hạn, kích hoạt lại chữ ký số, hóa đơn điện tử và nộp tờ khai thuế bình thường."
      ]
    }
  ],
  "rules": [
    "Mốc thời gian bắt buộc: Doanh nghiệp phải thông báo bằng văn bản cho Cơ quan ĐKKD chậm nhất 03 ngày làm việc trước ngày tạm ngừng kinh doanh hoặc tiếp tục kinh doanh trước thời hạn.",
    "Thời hạn tối đa mỗi lần: Không quá 01 năm cho một lần thông báo; hết 01 năm có thể thông báo gia hạn tiếp.",
    "Quy tắc miễn lệ phí môn bài & khai thuế: Nếu tạm ngừng trọn năm dương lịch (từ 01/01 đến 31/12) và đã nộp thông báo đúng hạn, doanh nghiệp không phải nộp lệ phí môn bài của năm đó và không phải nộp hồ sơ khai thuế trong thời gian tạm ngừng (trừ trường hợp phát sinh nghĩa vụ)."
  ],
  "pitfalls": [
    "Nộp thông báo tạm ngừng vào ngày 02/01 hoặc sau ngày 01/01 dẫn đến không trọn năm dương lịch và vẫn phải đóng lệ phí môn bài cả năm.",
    "Nộp hồ sơ trễ hơn mốc 03 ngày làm việc trước ngày bắt đầu tạm ngừng khiến hồ sơ bị từ chối phải sửa lại ngày.",
    "Quên tạm ngừng các Địa điểm kinh doanh/Chi nhánh hoặc vẫn lỡ xuất hóa đơn điện tử trong thời gian đã thông báo tạm ngừng."
  ],
  "checklist": [
    "Thông báo tạm ngừng kinh doanh hoặc Thông báo hoạt động trở lại trước thời hạn.",
    "Nghị quyết/Quyết định và Biên bản họp của Chủ sở hữu / HĐTV / HĐQT.",
    "Checklist hoàn tất nghĩa vụ thuế, báo giảm BHXH và khóa sử dụng hóa đơn trong thời gian tạm ngừng.",
    "Lịch nhắc thời điểm hết hạn tạm ngừng để gia hạn hoặc khôi phục hoạt động."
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
