#!/usr/bin/env node
"use strict";

const fs = require("fs");
const path = require("path");

const SKILL_SPEC = {
  "id": "119",
  "slug": "ctr-debt-reconciliation-offset",
  "title": "Lập Biên bản đối chiếu công nợ và thỏa thuận bù trừ công nợ 3 bên",
  "description": "Soạn thảo Biên bản đối chiếu xác nhận công nợ định kỳ (làm căn cứ cắt đứt/bắt đầu lại thời hiệu khởi kiện theo BLDS 2015) và Thỏa thuận bù trừ công nợ 2 bên hoặc 3 bên hợp lệ theo pháp luật thuế và kế toán.",
  "category": "Hợp đồng B2B & Hành chính Nghị định 30/2020",
  "language": "vi",
  "nd30Compliant": true,
  "inputsRequired": [
    {
      "field": "Thông tin các Bên liên quan",
      "detail": "Tên pháp nhân, MST, người đại diện ký xác nhận (2 bên hoặc 3 bên A-B-C)."
    },
    {
      "field": "Kỳ đối chiếu & Chi tiết hóa đơn",
      "detail": "Số dư đầu kỳ, phát sinh tăng (số hóa đơn, ngày, số tiền), phát sinh giảm (chứng từ thanh toán), số dư cuối kỳ."
    },
    {
      "field": "Phân loại nợ quá hạn",
      "detail": "Số tiền trong hạn, số tiền quá hạn thanh toán và số ngày quá hạn (nếu có)."
    },
    {
      "field": "Cơ chế bù trừ (nếu bù trừ 2/3 bên)",
      "detail": "Các hóa đơn/hợp đồng đem ra bù trừ, số tiền bù trừ và phần chênh lệch còn lại phải thanh toán bằng chuyển khoản."
    },
    {
      "field": "Cam kết lộ trình trả nợ",
      "detail": "Ngày cam kết thanh toán phần nợ còn lại (nếu là đối chiếu nợ quá hạn)."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Tổng hợp sổ chi tiết công nợ theo từng Hợp đồng và Hóa đơn",
      "actions": [
        "Liệt kê đầy đủ số dư đầu kỳ, từng hóa đơn phát sinh trong kỳ (Số, Ký hiệu, Ngày, Giá trị), từng lần thanh toán (Ngày, Số UNC, Số tiền) và số dư cuối kỳ.",
        "Đối với thỏa thuận bù trừ: Liệt kê rõ nghĩa vụ phải trả của Bên A cho Bên B, của Bên B cho Bên C (hoặc trực tiếp giữa A và B)."
      ]
    },
    {
      "stepTitle": "Thiết lập cấu trúc Biên bản đối chiếu công nợ chuẩn pháp lý",
      "actions": [
        "Ghi rõ câu thừa nhận nghĩa vụ: 'Hai bên thống nhất xác nhận tính đến hết ngày ..., Bên A còn nợ Bên B số tiền là ... VNĐ và cam kết thanh toán đầy đủ vào ngày ...'.",
        "Tách riêng phần nợ gốc và phần lãi chậm trả (nếu có) để tránh tranh cãi khi khởi kiện."
      ]
    },
    {
      "stepTitle": "Xây dựng Thỏa thuận bù trừ công nợ 2 bên hoặc 3 bên (Triangular Offset)",
      "actions": [
        "Đáp ứng đủ điều kiện Điều 378 BLDS 2015: Các nghĩa vụ đều là tiền hoặc tài sản cùng loại, đều đã đến hạn thanh toán và không thuộc trường hợp cấm bù trừ.",
        "Ghi rõ giá trị được bù trừ ngang nhau và xác định chính xác số tiền chênh lệch còn lại bên nào phải chuyển khoản qua ngân hàng cho bên nào."
      ]
    },
    {
      "stepTitle": "Kiểm tra điều kiện khấu trừ thuế GTGT khi bù trừ công nợ",
      "actions": [
        "Đảm bảo thỏa thuận bù trừ công nợ có đầy đủ chữ ký, con dấu của cả 2 hoặc 3 bên và dẫn chiếu đúng số hóa đơn GTGT.",
        "Quy định phần chênh lệch sau bù trừ (nếu >= 20 triệu đồng hoặc theo ngưỡng quy định) bắt buộc phải thanh toán qua ngân hàng để không bị loại khấu trừ thuế GTGT đầu vào."
      ]
    },
    {
      "stepTitle": "Thu thập chữ ký đúng thẩm quyền để đảm bảo hiệu lực Tòa án/Thuế",
      "actions": [
        "Biên bản đối chiếu công nợ dùng cho mục đích khởi kiện hoặc bắt đầu lại thời hiệu phải do Người đại diện theo pháp luật (hoặc người có Giấy ủy quyền hợp lệ) ký và đóng dấu công ty.",
        "Lưu giữ bản gốc tại phòng Kế toán và gửi bản scan/bản cứng cho đối tác."
      ]
    }
  ],
  "rules": [
    "Công thức đối chiếu kỳ: Dư nợ cuối kỳ = Dư nợ đầu kỳ + Tổng phát sinh tăng (Hóa đơn bán ra) - Tổng phát sinh giảm (Tiền đã trả / Hàng trả lại / Chiết khấu).",
    "Công thức bù trừ 3 bên (A nợ B, B nợ C, C nợ A hoặc A trả thay): Số tiền bù trừ = Min(Công nợ A-B, Công nợ B-C, Công nợ C-A); phần chênh lệch còn lại thanh toán chuyển khoản.",
    "Hiệu lực thời hiệu (Điều 157 BLDS 2015): Thời hiệu khởi kiện tranh chấp hợp đồng (03 năm) được tính lại từ ngày tiếp theo sau ngày bên có nghĩa vụ ký Biên bản đối chiếu thừa nhận nợ."
  ],
  "pitfalls": [
    "Biên bản đối chiếu công nợ chỉ có nhân viên kế toán ký nháy mà không có chữ ký người đại diện theo pháp luật và dấu công ty, dẫn đến Tòa án không công nhận giá trị bắt đầu lại thời hiệu.",
    "Thực hiện bù trừ công nợ 3 bên nhưng thiếu văn bản thỏa thuận có đủ chữ ký cả 3 bên, khiến cơ quan thuế loại thuế GTGT đầu vào vì thiếu chứng từ thanh toán không dùng tiền mặt hợp lệ.",
    "Phần chênh lệch sau khi bù trừ công nợ được thanh toán bằng tiền mặt thay vì chuyển khoản ngân hàng."
  ],
  "checklist": [
    "Biên bản đối chiếu công nợ chi tiết theo hóa đơn, có điều khoản thừa nhận nợ chuẩn BLDS 2015.",
    "Thỏa thuận bù trừ công nợ 2 bên hoặc 3 bên đầy đủ căn cứ hóa đơn và số tiền bù trừ.",
    "Quy định thanh toán chuyển khoản phần chênh lệch đảm bảo điều kiện khấu trừ thuế GTGT.",
    "Checklist thẩm quyền người ký và lưu trữ chứng từ kế toán."
  ]
};

function buildTemplate() {
  const tpl = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    tpl[item.field] = "";
  }
  return tpl;
}

function validateInput(payload) {
  const present = [];
  const missing = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const val = payload[item.field];
    if (val === undefined || val === null || String(val).trim() === "") missing.push(item.field);
    else present.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const score = total > 0 ? Math.round((present.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missing.length === 0, readinessPercent: score, presentFields: present, missingFields: missing };
}

function main() {
  const args = process.argv.slice(2);
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const target = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(target, JSON.stringify(buildTemplate(), null, 2) + "\n", "utf8");
    console.log("Created template:", target);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const result = validateInput(JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")));
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  if (args.includes("--checklist")) {
    SKILL_SPEC.checklist.forEach((item, i) => console.log(`${i + 1}. [ ] ${item}`));
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    requiredFields: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (require.main === module) {
  main();
}

module.exports = { SKILL_SPEC, buildTemplate, validateInput };
