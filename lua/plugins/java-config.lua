return {
  {
    "L3MON4D3/LuaSnip",
    config = function()
      local ls = require("luasnip")
      local s = ls.snippet
      local t = ls.text_node
      local i = ls.insert_node
      local f = ls.function_node

      ls.add_snippets("java", {
        s("javapro", {
          t({ "import java.util.Scanner;", "", "public class " }),
          f(function()
            return vim.fn.expand("%:t:r")
          end),
          t({
            " {",
            "    public static void main(String[] args) {",
            "        Scanner teclado = new Scanner(System.in);",
            "        ",
          }),
          i(1, "// seu código aqui"),
          t({ "", "", "        teclado.close();", "    }", "}" }),
        }),
        -- Cria a estrutura básica de uma classe com main
        s("classj", {
          t("public class "),
          f(function()
            return vim.fn.expand("%:t:r")
          end),
          t({ " {", "    public static void main(String[] args) {", "        " }),
          i(1, "// seu código aqui"),
          t({ "", "    }", "}" }),
        }),

        -- System.out.println rápido
        s("sysout", {
          t("System.out.println("),
          i(1, ""),
          t(");"),
        }),

        -- Método público genérico
        s("pubm", {
          t("public "),
          i(1, "void"),
          t(" "),
          i(2, "nomeDoMetodo"),
          t("("),
          i(3, ""),
          t({ ") {", "    " }),
          i(4, "// corpo"),
          t({ "", "}" }),
        }),

        -- Getter
        s("getter", {
          t("public "),
          i(1, "String"),
          t(" get"),
          i(2, "Campo"),
          t({ "() {", "    return this." }),
          i(3, "campo"),
          t({ ";", "}" }),
        }),

        -- Setter
        s("setter", {
          t("public void set"),
          i(1, "Campo"),
          t("("),
          i(2, "String"),
          t(" "),
          i(3, "campo"),
          t({ ") {", "    this." }),
          i(4, "campo"),
          t(" = "),
          i(5, "campo"),
          t({ ";", "}" }),
        }),

        -- Try-catch simples
        s("tryc", {
          t({ "try {", "    " }),
          i(1, "// código"),
          t({ "", "} catch (" }),
          i(2, "Exception"),
          t(" "),
          i(3, "e"),
          t({ ") {", "    e.printStackTrace();", "}" }),
        }),
      })
    end,
  },
}
