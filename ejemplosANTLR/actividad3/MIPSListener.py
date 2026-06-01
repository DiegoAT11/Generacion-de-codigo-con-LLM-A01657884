from antlr.RaraLangParser import RaraLangParser
from antlr.RaraLangListener import RaraLangListener


class MIPSListener(RaraLangListener):
    def __init__(self):
        self.data = []
        self.text = []
        self._str_count = 0
        self._str_label = ""
        self._is_string = False
        self._vars = {}
        self.regs = []
        self._temp = [0]
        self._free = []

    def new_temp(self):
        if self._free:
            return self._free.pop()
        reg = f"$t{self._temp[0]}"
        self._temp[0] += 1
        return reg

    def exitInt(self, ctx: RaraLangParser.IntContext):
        reg = self.new_temp()
        self.text.append(f"\tli {reg}, {int(ctx.INT().getText())}")
        self.regs.append(reg)
        self._is_string = False

    def exitBased(self, ctx: RaraLangParser.BasedContext):
        text = ctx.BASED_NUMBER().getText()
        inner = text[1:-1]
        digits, base_str = inner.rsplit(":", 1)
        reg = self.new_temp()
        self.text.append(f"\tli {reg}, {int(digits, int(base_str))}")
        self.regs.append(reg)
        self._is_string = False

    def exitString(self, ctx: RaraLangParser.StringContext):
        content = ctx.STRING().getText()
        content = content[1:-1]
        label = f"_str{self._str_count}"
        self._str_count += 1
        self.data.append(f"{label}: .asciiz \"{content}\"")
        self._str_label = label
        self._is_string = True

    def exitVar(self, ctx: RaraLangParser.VarContext):
        name = ctx.ID().getText()
        label = self._get_var_label(name)
        reg = self.new_temp()
        self.text.append(f"\tlw {reg}, {label}")
        self.regs.append(reg)
        self._is_string = False

    def exitAdd(self, ctx: RaraLangParser.AddContext):
        b = self.regs.pop()
        a = self.regs.pop()
        self._free.append(a)
        self._free.append(b)
        reg = self.new_temp()
        self.text.append(f"\tadd {reg}, {a}, {b}")
        self.regs.append(reg)

    def exitSub(self, ctx: RaraLangParser.SubContext):
        b = self.regs.pop()
        a = self.regs.pop()
        self._free.append(a)
        self._free.append(b)
        reg = self.new_temp()
        self.text.append(f"\tsub {reg}, {a}, {b}")
        self.regs.append(reg)

    def exitMul(self, ctx: RaraLangParser.MulContext):
        b = self.regs.pop()
        a = self.regs.pop()
        self._free.append(a)
        self._free.append(b)
        reg = self.new_temp()
        self.text.append(f"\tmult {a}, {b}")
        self.text.append(f"\tmflo {reg}")
        self.regs.append(reg)

    def exitDiv(self, ctx: RaraLangParser.DivContext):
        b = self.regs.pop()
        a = self.regs.pop()
        self._free.append(a)
        self._free.append(b)
        reg = self.new_temp()
        self.text.append(f"\tdiv {a}, {b}")
        self.text.append(f"\tmflo {reg}")
        self.regs.append(reg)

    def exitParens(self, ctx: RaraLangParser.ParensContext):
        pass

    def exitMod(self, ctx: RaraLangParser.ModContext):
        b = self.regs.pop()
        a = self.regs.pop()
        self._free.append(a)
        self._free.append(b)
        reg = self.new_temp()
        self.text.append(f"\tdiv {a}, {b}")
        self.text.append(f"\tmfhi {reg}")
        self.regs.append(reg)

    def exitDbl(self, ctx: RaraLangParser.DblContext):
        b = self.regs.pop()
        a = self.regs.pop()
        self._free.append(a)
        reg = self.new_temp()
        self.text.append(f"\tsll {reg}, {a}, 1")
        self.text.append(f"\tadd {reg}, {reg}, {b}")
        self._free.append(b)
        self.regs.append(reg)

    def exitAvg(self, ctx: RaraLangParser.AvgContext):
        b = self.regs.pop()
        a = self.regs.pop()
        self._free.append(a)
        self._free.append(b)
        reg = self.new_temp()
        self.text.append(f"\tadd {reg}, {a}, {b}")
        self.text.append(f"\tsra {reg}, {reg}, 1")
        self.regs.append(reg)

    def exitNeg(self, ctx: RaraLangParser.NegContext):
        val = self.regs.pop()
        self.text.append(f"\tsub {val}, $zero, {val}")
        self.regs.append(val)

    def exitExprTerm(self, ctx: RaraLangParser.ExprTermContext):
        pass

    def exitTermAtom(self, ctx: RaraLangParser.TermAtomContext):
        pass

    def exitAssignStmt(self, ctx: RaraLangParser.AssignStmtContext):
        name = ctx.ID().getText()
        label = self._get_var_label(name)
        val = self.regs.pop()
        self.text.append(f"\tla $a1, {label}")
        self.text.append(f"\tsw {val}, 0($a1)")

    def exitPrintStmt(self, ctx: RaraLangParser.PrintStmtContext):
        if self._is_string:
            self.text.append(f"\tla $a0, {self._str_label}")
            self.text.append("\tli $v0, 4")
        else:
            val = self.regs.pop()
            self.text.append(f"\tmove $a0, {val}")
            self.text.append("\tli $v0, 1")
        self.text.append("\tsyscall")
        self.text.append("\tli $a0, 10")
        self.text.append("\tli $v0, 11")
        self.text.append("\tsyscall")

    def _get_var_label(self, name):
        if name not in self._vars:
            label = f"_var_{name}"
            self._vars[name] = label
            self.data.append(f"{label}: .word 0")
        return self._vars[name]

    def output(self) -> str:
        lines = []
        lines.append(".data")
        if self.data:
            lines.extend(self.data)
        lines.append("")
        lines.append(".text")
        lines.append(".globl main")
        lines.append("main:")
        lines.extend(self.text)
        lines.append("")
        lines.append("\tli $v0, 10")
        lines.append("\tsyscall")
        lines.append("")
        return "\n".join(lines)
