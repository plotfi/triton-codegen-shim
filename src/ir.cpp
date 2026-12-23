#include "ir.h"

#include "llvm/Bitcode/BitcodeWriter.h"
#include "llvm/IR/CallingConv.h"
#include "llvm/IR/DebugInfo.h"
#include "llvm/IR/Function.h"
#include "llvm/IR/LLVMContext.h"
#include "llvm/IR/Module.h"
#include "llvm/IR/Verifier.h"
#include "llvm/IRReader/IRReader.h"
#include "llvm/Support/MemoryBuffer.h"
#include "llvm/Support/SourceMgr.h"
#include "llvm/Support/raw_ostream.h"

#include <memory>

namespace shim::ir {

namespace {

std::unique_ptr<llvm::Module> parse(llvm::StringRef module,
                                    llvm::LLVMContext &context,
                                    std::string &err) {
  llvm::SMDiagnostic diagnostic;
  auto buffer = llvm::MemoryBuffer::getMemBuffer(module, "shim-module",
                                                 /*RequiresNullTerminator=*/
                                                 false);
  auto parsed = llvm::parseIR(buffer->getMemBufferRef(), diagnostic, context);
  if (!parsed) {
    llvm::raw_string_ostream os(err);
    diagnostic.print("shim-module", os, /*ShowColors=*/false);
  }
  return parsed;
}

} // namespace

bool toText(llvm::StringRef module, std::string &text, std::string &err) {
  llvm::LLVMContext context;
  auto parsed = parse(module, context, err);
  if (!parsed)
    return false;
  llvm::raw_string_ostream os(text);
  parsed->print(os, nullptr);
  return true;
}

bool toBitcode(llvm::StringRef module, std::string &bitcode,
               std::string &err) {
  llvm::LLVMContext context;
  auto parsed = parse(module, context, err);
  if (!parsed)
    return false;
  llvm::raw_string_ostream verifyErrors(err);
  if (llvm::verifyModule(*parsed, &verifyErrors)) {
    verifyErrors.flush();
    err = "module failed verification:\n" + err;
    return false;
  }
  llvm::raw_string_ostream os(bitcode);
  llvm::WriteBitcodeToFile(*parsed, os);
  return true;
}

bool canonicalBitcode(llvm::StringRef module, std::string &bitcode,
                      std::string &err) {
  llvm::LLVMContext context;
  auto parsed = parse(module, context, err);
  if (!parsed)
    return false;
  llvm::StripDebugInfo(*parsed);
  parsed->setSourceFileName("");
  parsed->setModuleIdentifier("");
  llvm::raw_string_ostream os(bitcode);
  llvm::WriteBitcodeToFile(*parsed, os);
  return true;
}

bool kernels(llvm::StringRef module, std::vector<KernelSignature> &out,
             std::string &err) {
  llvm::LLVMContext context;
  auto parsed = parse(module, context, err);
  if (!parsed)
    return false;
  for (const llvm::Function &function : *parsed) {
    if (function.isDeclaration() ||
        function.getCallingConv() != llvm::CallingConv::AMDGPU_KERNEL)
      continue;
    KernelSignature signature;
    signature.name = function.getName().str();
    llvm::raw_string_ostream os(signature.type);
    function.getFunctionType()->print(os);
    os.flush();
    signature.callingConv = function.getCallingConv();
    out.push_back(std::move(signature));
  }
  return true;
}

} // namespace shim::ir
