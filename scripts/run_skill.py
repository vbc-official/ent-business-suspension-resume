#!/usr/bin/env python3
"""Python runner and input validator for ent-business-suspension-resume."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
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
