#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="119"
SKILL_SLUG="ctr-debt-reconciliation-offset"
REPO_URL="https://github.com/vbc-official/ctr-debt-reconciliation-offset.git"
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
  printf '  - %s: %s\n' "Thông tin các Bên liên quan" "Tên pháp nhân, MST, người đại diện ký xác nhận (2 bên hoặc 3 bên A-B-C)."
  printf '  - %s: %s\n' "Kỳ đối chiếu & Chi tiết hóa đơn" "Số dư đầu kỳ, phát sinh tăng (số hóa đơn, ngày, số tiền), phát sinh giảm (chứng từ thanh toán), số dư cuối kỳ."
  printf '  - %s: %s\n' "Phân loại nợ quá hạn" "Số tiền trong hạn, số tiền quá hạn thanh toán và số ngày quá hạn (nếu có)."
  printf '  - %s: %s\n' "Cơ chế bù trừ (nếu bù trừ 2/3 bên)" "Các hóa đơn/hợp đồng đem ra bù trừ, số tiền bù trừ và phần chênh lệch còn lại phải thanh toán bằng chuyển khoản."
  printf '  - %s: %s\n' "Cam kết lộ trình trả nợ" "Ngày cam kết thanh toán phần nợ còn lại (nếu là đối chiếu nợ quá hạn)."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Biên bản đối chiếu công nợ chi tiết theo hóa đơn, có điều khoản thừa nhận nợ chuẩn BLDS 2015."
  printf '%s\n' "2. [ ] Thỏa thuận bù trừ công nợ 2 bên hoặc 3 bên đầy đủ căn cứ hóa đơn và số tiền bù trừ."
  printf '%s\n' "3. [ ] Quy định thanh toán chuyển khoản phần chênh lệch đảm bảo điều kiện khấu trừ thuế GTGT."
  printf '%s\n' "4. [ ] Checklist thẩm quyền người ký và lưu trữ chứng từ kế toán."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Tổng hợp sổ chi tiết công nợ theo từng Hợp đồng và Hóa đơn"
  printf '   - %s\n' "Liệt kê đầy đủ số dư đầu kỳ, từng hóa đơn phát sinh trong kỳ (Số, Ký hiệu, Ngày, Giá trị), từng lần thanh toán (Ngày, Số UNC, Số tiền) và số dư cuối kỳ."
  printf '   - %s\n' "Đối với thỏa thuận bù trừ: Liệt kê rõ nghĩa vụ phải trả của Bên A cho Bên B, của Bên B cho Bên C (hoặc trực tiếp giữa A và B)."
  printf '%s\n' "2. Thiết lập cấu trúc Biên bản đối chiếu công nợ chuẩn pháp lý"
  printf '   - %s\n' "Ghi rõ câu thừa nhận nghĩa vụ: 'Hai bên thống nhất xác nhận tính đến hết ngày ..., Bên A còn nợ Bên B số tiền là ... VNĐ và cam kết thanh toán đầy đủ vào ngày ...'."
  printf '   - %s\n' "Tách riêng phần nợ gốc và phần lãi chậm trả (nếu có) để tránh tranh cãi khi khởi kiện."
  printf '%s\n' "3. Xây dựng Thỏa thuận bù trừ công nợ 2 bên hoặc 3 bên (Triangular Offset)"
  printf '   - %s\n' "Đáp ứng đủ điều kiện Điều 378 BLDS 2015: Các nghĩa vụ đều là tiền hoặc tài sản cùng loại, đều đã đến hạn thanh toán và không thuộc trường hợp cấm bù trừ."
  printf '   - %s\n' "Ghi rõ giá trị được bù trừ ngang nhau và xác định chính xác số tiền chênh lệch còn lại bên nào phải chuyển khoản qua ngân hàng cho bên nào."
  printf '%s\n' "4. Kiểm tra điều kiện khấu trừ thuế GTGT khi bù trừ công nợ"
  printf '   - %s\n' "Đảm bảo thỏa thuận bù trừ công nợ có đầy đủ chữ ký, con dấu của cả 2 hoặc 3 bên và dẫn chiếu đúng số hóa đơn GTGT."
  printf '   - %s\n' "Quy định phần chênh lệch sau bù trừ (nếu >= 20 triệu đồng hoặc theo ngưỡng quy định) bắt buộc phải thanh toán qua ngân hàng để không bị loại khấu trừ thuế GTGT đầu vào."
  printf '%s\n' "5. Thu thập chữ ký đúng thẩm quyền để đảm bảo hiệu lực Tòa án/Thuế"
  printf '   - %s\n' "Biên bản đối chiếu công nợ dùng cho mục đích khởi kiện hoặc bắt đầu lại thời hiệu phải do Người đại diện theo pháp luật (hoặc người có Giấy ủy quyền hợp lệ) ký và đóng dấu công ty."
  printf '   - %s\n' "Lưu giữ bản gốc tại phòng Kế toán và gửi bản scan/bản cứng cho đối tác."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Công thức đối chiếu kỳ: Dư nợ cuối kỳ = Dư nợ đầu kỳ + Tổng phát sinh tăng (Hóa đơn bán ra) - Tổng phát sinh giảm (Tiền đã trả / Hàng trả lại / Chiết khấu)."
  printf '  * %s\n' "Công thức bù trừ 3 bên (A nợ B, B nợ C, C nợ A hoặc A trả thay): Số tiền bù trừ = Min(Công nợ A-B, Công nợ B-C, Công nợ C-A); phần chênh lệch còn lại thanh toán chuyển khoản."
  printf '  * %s\n' "Hiệu lực thời hiệu (Điều 157 BLDS 2015): Thời hiệu khởi kiện tranh chấp hợp đồng (03 năm) được tính lại từ ngày tiếp theo sau ngày bên có nghĩa vụ ký Biên bản đối chiếu thừa nhận nợ."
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
