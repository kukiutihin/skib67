#pragma once

#include <filesystem>
#include <format>
#include <stdexcept>
#include <string_view>

struct Config {
  bool interpret = false;
  bool bytecodeDump = false;
  bool help = false;
  bool skibasm = false;
  std::filesystem::path path;
};

constexpr std::string_view helpMsg =
    "Usage: skibc <path to source file> <flag>*\n"
    "Flags:\n"
    "\t-i \tThe program will be interpreted, asm and bytecode will not be "
    "generated.\n"
    "\t-bd\tPrints bytecode represented as text to <filename>.txt\n"
    "\t-s \tDumps generated skibasm into <filename>.s.";

static inline Config readConfig(int argc, char* argv[]) {
  Config config{};
  if (argc < 2) throw std::runtime_error("incorrect usage, try to call --help");

  if (std::string_view(argv[1]) == "--help") {
    config.help = true;
    return config;
  }

  config.path = argv[1];

  for (std::size_t i = 2; i < argc; i++) {
    if (std::string_view(argv[i]) == "--help") {
      config.help = true;
      return config;
    }

    if (std::string_view(argv[i]) == "-i")
      config.interpret = true;
    else if (std::string_view(argv[i]) == "-bd")
      config.bytecodeDump = true;
    else if (std::string_view(argv[i]) == "-s")
      config.skibasm = true;
    else
      throw std::runtime_error(std::format("unknown flag: {}", argv[i]));
  }
  return config;
}
