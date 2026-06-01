"""
Run all tests by compiling .rara files and comparing against expected .asm output.
"""
import sys
from pathlib import Path
from antlr4 import CommonTokenStream, FileStream, ParseTreeWalker
from antlr.RaraLangLexer import RaraLangLexer
from antlr.RaraLangParser import RaraLangParser
from MIPSListener import MIPSListener


def compile_file(path: str) -> str:
    stream = FileStream(path, encoding="utf-8")
    lexer = RaraLangLexer(stream)
    tokens = CommonTokenStream(lexer)
    parser = RaraLangParser(tokens)
    tree = parser.prog()
    listener = MIPSListener()
    ParseTreeWalker().walk(listener, tree)
    return listener.output()


def run_tests():
    tests = sorted(Path("tests").glob("*.rara"))
    passed = 0
    failed = 0

    for rara in tests:
        asm = rara.with_suffix(".asm")
        if not asm.exists():
            print(f"  SKIP (no .asm): {rara.name}")
            continue

        try:
            result = compile_file(str(rara))
            expected = asm.read_text(encoding="utf-8")

            if result.strip() == expected.strip():
                print(f"  PASS: {rara.name}")
                passed += 1
            else:
                print(f"  FAIL: {rara.name}")
                print(f"    Expected in {asm.name}:")
                for i, (a, b) in enumerate(
                    zip(expected.strip().splitlines(), result.strip().splitlines())
                ):
                    if a != b:
                        print(f"    Diff at line {i+1}:")
                        print(f"      expected: {a}")
                        print(f"      got:      {b}")
                        break
                if len(expected.strip().splitlines()) != len(result.strip().splitlines()):
                    print(f"    Line count mismatch: expected {len(expected.strip().splitlines())}, got {len(result.strip().splitlines())}")
                failed += 1
        except Exception as e:
            print(f"  ERROR: {rara.name} — {e}")
            import traceback
            traceback.print_exc()
            failed += 1

    print(f"\n{'='*40}")
    print(f"  Total: {passed + failed}, Passed: {passed}, Failed: {failed}")
    return failed == 0


if __name__ == "__main__":
    success = run_tests()
    sys.exit(0 if success else 1)
