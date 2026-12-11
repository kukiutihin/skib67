#include <cstdio>
#include <cstdlib>
#include <exception>
#include <expected>
#include <filesystem>
#include <format>
#include <fstream>
#include <print>
#include <sstream>
#include <vector>

#include "bytecodegen.h"
#include "config.h"
#include "interpreter.h"
#include "parser.h"
#include "skibasmgen.h"
#include "skibytecode.h"
#include "typechecker.h"

void writeToFile(std::string_view path, std::string_view content) {
  std::filesystem::path fsPath{path};
  if (fsPath.has_parent_path())
    std::filesystem::create_directories(fsPath.parent_path());

  std::ofstream file(fsPath);
  if (!file)
    throw std::runtime_error(std::format("failed to create file: {}", path));

  file << content;
}

int main(int argc, char* argv[]) {
  try {
    auto config = readConfig(argc, argv);
    if (config.help) {
      std::println("{}", helpMsg);
      return 0;
    }

    Parser parser;
    TypeChecker checker;

    auto res = parser.parse(config.path).and_then([&](Program&& program) {
      return checker.check(program).transform(
          [&] { return std::move(program); });
    });

    if (!res) {
      std::println(stderr, "{}", errsToString(config.path.data(), res.error()));
      return EXIT_FAILURE;
    }

    if (config.interpret) {
      Interpreter interpreter;
      interpreter.interpret(*res);

    } else {
      BytecodeCompiler bcgen;
      auto bytecode = bcgen.compile(*res);

      if (config.bytecodeDump) {
        bc::Printer printer;
        std::stringstream s;
        for (const auto& func : bytecode.code) s << printer.print(func);
        auto outName = std::format(
            "{}_bc.txt", std::filesystem::path{config.path}.stem().string());
        auto outPath = std::filesystem::current_path() / outName;
        writeToFile(outPath.string(), s.str());
      }

      asmgen::SkibasmGenerator asmgen;
      auto skibasm = asmgen.generate(bytecode);

      if (config.skibasm) {
        isa::Printer printer;
        auto outName = std::format(
            "{}.s", std::filesystem::path{config.path}.stem().string());
        auto outPath = std::filesystem::current_path() / outName;
        writeToFile(outPath.string(), printer.print(skibasm.code));
      }
    }

  } catch (const std::exception& err) {
    std::println(stderr, "{}", err.what());
    return EXIT_FAILURE;
  }
}
