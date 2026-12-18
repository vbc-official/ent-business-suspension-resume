#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="014"
SKILL_SLUG="ent-business-suspension-resume"
REPO_URL="https://github.com/vbc-official/ent-business-suspension-resume.git"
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
  printf '  - %s: %s\n' "Thông tin doanh nghiệp" "Mã số doanh nghiệp, tên công ty, danh sách chi nhánh/VPĐD/địa điểm kinh doanh trực thuộc (nếu có)."
  printf '  - %s: %s\n' "Thời gian dự kiến" "Ngày bắt đầu tạm ngừng, ngày kết thúc dự kiến (tối đa 01 năm cho mỗi lần thông báo) hoặc ngày hoạt động trở lại trước hạn."
  printf '  - %s: %s\n' "Tình trạng thuế & hóa đơn" "Tình trạng hoàn thành tờ khai thuế kỳ hiện tại, nợ thuế (nếu có) và hóa đơn chưa sử dụng."
  printf '  - %s: %s\n' "Tình trạng lao động & BHXH" "Số lượng lao động đang đóng BHXH để làm thủ tục báo giảm lao động trước khi tạm ngừng."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Thông báo tạm ngừng kinh doanh hoặc Thông báo hoạt động trở lại trước thời hạn."
  printf '%s\n' "2. [ ] Nghị quyết/Quyết định và Biên bản họp của Chủ sở hữu / HĐTV / HĐQT."
  printf '%s\n' "3. [ ] Checklist hoàn tất nghĩa vụ thuế, báo giảm BHXH và khóa sử dụng hóa đơn trong thời gian tạm ngừng."
  printf '%s\n' "4. [ ] Lịch nhắc thời điểm hết hạn tạm ngừng để gia hạn hoặc khôi phục hoạt động."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Hoàn thành nghĩa vụ thuế, BHXH và hợp đồng trước khi tạm ngừng"
  printf '   - %s\n' "Rà soát và nộp các tờ khai thuế còn thiếu của kỳ trước/kỳ phát sinh giao dịch; thanh toán nợ thuế (nếu có) để tránh bị cưỡng chế."
  printf '   - %s\n' "Làm thủ tục báo giảm lao động tham gia BHXH, tất toán hoặc tạm dừng các hợp đồng dịch vụ định kỳ."
  printf '%s\n' "2. Ban hành Quyết định nội bộ và lập Thông báo"
  printf '   - %s\n' "Tổ chức họp và ban hành Nghị quyết/Quyết định của Chủ sở hữu / HĐTV / HĐQT về việc tạm ngừng hoặc tiếp tục kinh doanh trước hạn."
  printf '   - %s\n' "Lập Thông báo về việc tạm ngừng kinh doanh hoặc Thông báo tiếp tục kinh doanh trước thời hạn đã thông báo."
  printf '%s\n' "3. Nộp hồ sơ trước ít nhất 03 ngày làm việc"
  printf '   - %s\n' "Nộp hồ sơ trực tuyến qua Cổng thông tin quốc gia về đăng ký doanh nghiệp chậm nhất 03 ngày làm việc trước ngày dự kiến tạm ngừng hoặc hoạt động trở lại."
  printf '   - %s\n' "Lưu ý: Nếu doanh nghiệp có Chi nhánh/VPĐD/Địa điểm kinh doanh, phải làm thủ tục tạm ngừng cho cả các đơn vị phụ thuộc (hoặc theo quy định đồng bộ)."
  printf '%s\n' "4. Nhận Giấy xác nhận và quản lý nghĩa vụ trong thời gian tạm ngừng"
  printf '   - %s\n' "Nhận Giấy xác nhận về việc doanh nghiệp đăng ký tạm ngừng kinh doanh từ Phòng Đăng ký kinh doanh."
  printf '   - %s\n' "Tuyệt đối không xuất hóa đơn, không ký hợp đồng mới phát sinh doanh thu trong suốt thời gian tạm ngừng."
  printf '%s\n' "5. Theo dõi gia hạn hoặc làm thủ tục hoạt động trở lại"
  printf '   - %s\n' "Theo dõi ngày hết hạn tạm ngừng; nếu tiếp tục tạm ngừng phải nộp thông báo gia hạn trước ít nhất 03 ngày làm việc (tối đa mỗi lần 1 năm, không giới hạn tổng số lần theo LDN 2020)."
  printf '   - %s\n' "Khi hoạt động trở lại đúng hạn hoặc trước hạn, kích hoạt lại chữ ký số, hóa đơn điện tử và nộp tờ khai thuế bình thường."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Mốc thời gian bắt buộc: Doanh nghiệp phải thông báo bằng văn bản cho Cơ quan ĐKKD chậm nhất 03 ngày làm việc trước ngày tạm ngừng kinh doanh hoặc tiếp tục kinh doanh trước thời hạn."
  printf '  * %s\n' "Thời hạn tối đa mỗi lần: Không quá 01 năm cho một lần thông báo; hết 01 năm có thể thông báo gia hạn tiếp."
  printf '  * %s\n' "Quy tắc miễn lệ phí môn bài & khai thuế: Nếu tạm ngừng trọn năm dương lịch (từ 01/01 đến 31/12) và đã nộp thông báo đúng hạn, doanh nghiệp không phải nộp lệ phí môn bài của năm đó và không phải nộp hồ sơ khai thuế trong thời gian tạm ngừng (trừ trường hợp phát sinh nghĩa vụ)."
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
