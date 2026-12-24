/**
 * @file NQC grammar for tree-sitter
 * @author Amaan Qureshi <amaanq12@gmail.com>
 * @license MIT
 */

import C from "./grammar/c.js";

export default grammar(C, {
  name: "nqc",

  rules: {
    _top_level_item: ($, original) => choice(original, $.task_definition, $.subroutine_definition),

    _non_case_statement: ($, original) =>
      choice(
        original,
        $.until_statement,
        $.acquire_statement,
        $.monitor_statement,
        $.start_statement,
        $.stop_statement,
        $.repeat_statement,
      ),

    _top_level_statement: ($, original) =>
      choice(
        original,
        $.until_statement,
        $.acquire_statement,
        $.monitor_statement,
        $.start_statement,
        $.stop_statement,
        $.repeat_statement,
      ),

    task_definition: ($) =>
      seq(
        "task",
        field("name", $.identifier),
        field("parameters", $.parameter_list),
        field("body", $.compound_statement),
      ),

    subroutine_definition: ($) =>
      seq("sub", field("name", $.identifier), "(", ")", field("body", $.compound_statement)),

    until_statement: ($) => seq("until", field("condition", $.parenthesized_expression), field("body", $.statement)),

    acquire_statement: ($) =>
      prec.right(
        seq("acquire", field("item", $.parenthesized_expression), field("body", $.statement), optional($.catch_clause)),
      ),

    catch_clause: ($) =>
      seq("catch", optional(seq("(", field("event", $.expression), ")")), field("body", $.compound_statement)),

    monitor_statement: ($) =>
      prec.right(
        seq("monitor", field("item", $.parenthesized_expression), field("body", $.statement), repeat($.catch_clause)),
      ),

    repeat_statement: ($) => seq("repeat", field("count", $.parenthesized_expression), field("body", $.statement)),

    start_statement: ($) => seq("start", field("task", $.identifier), ";"),

    stop_statement: ($) => seq("stop", field("task", $.identifier), ";"),
  },
});
