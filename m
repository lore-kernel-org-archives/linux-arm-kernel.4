Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B047E606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 21:35:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PMVyhNND;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ewJa/XAT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:Mime-Version:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ylfsfh8wuiBD3jPA5l4sukCiz9sGyIJMpEZlBBkjo4c=; b=PMVyhNNDG1dILClul0iDQQBiRv
	61nx5AoJMnyL4kEsz2jgzPtiRhBj3lcra/2msKLWaGfjCqgNrMN5lX2yQwtByxye85J0/jRXx+VSp
	L3iNUrQTnvczD4pKaAQi6ww278TJohI4znSl10oxFyRiEgYAz1OrDNlzm12+BSmXUjensv0pKZYax
	9CvOk9WqfKskDkLre34TErtUy/8qEAjgYmpTwhpa0O/0IJm80BzILGa/G3gdbguU18SYpD+lwWBZj
	5gpXqWDBFXO+q6UQkH1bSsjMCPdEDWgbSYjbRE+9Mjd2Z80CweONlTldo5FpPzEMnMLULj7/xjoB/
	HBlqS5ZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagEH-00000007PWi-282r;
	Mon, 07 Dec 2026 21:26:37 +0000
Received: from mail-pl1-x646.google.com ([2607:f8b0:4864:20::646])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagEE-00000007PVh-0EJw
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 21:26:36 +0000
Received: by mail-pl1-x646.google.com with SMTP id d9443c01a7336-2f03aa5ff3bso47773025ad.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 13:26:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796678792; x=1797283592; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ylfsfh8wuiBD3jPA5l4sukCiz9sGyIJMpEZlBBkjo4c=;
        b=ewJa/XATg/fIqZCB+8e714WVaGHxEy6NPOTYLNFrBDzS7ajFSVgtBO5ymJvZGXC3b5
         j6Tqsgp4qChpChYweXTZjO3W8NlQ1R7C8QBlYw2HbbPL6Y+FJnsVCQAUmHDDKIfDsre6
         OXsChI/lVIe9BwBXu4f9LDuTGULR1xgetFhbkhecD6q6J2kfScBQ8vNOchKnPOjCpyys
         Fh3cdZFDI0wyU7XeTmfnHWWQPywYBj0kmUlJf59pMUIR2JIW6mQdjeH5OjS3eDnDymPU
         +MXGiVkqMwcqRfisadmZgXMtGPuiSiwaOs0iMUl8KiMRNX2+/vwugyPPfGgqUD8pgt9F
         6dOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796678792; x=1797283592;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ylfsfh8wuiBD3jPA5l4sukCiz9sGyIJMpEZlBBkjo4c=;
        b=LUy3NiKp7dM2r/eBd7cjs5BYGgHsPMaXo2NHrQG0n9IrhSoWllz5pluBi6s8f35tXP
         hn656Awcnct9rcw1Fr7RtPv2DSE9MWu98jIdjRRqyy2BezkogyzJAjfz/TR3sg2lnuJ/
         7WVEuixfK5V+h+mUSp7g0C+0pW7Atp9uES+dY8l8cIa7QciJ+JD6VsRJ3wiXA4aEAWxF
         TreGxLtZaELBOD33zlcyh1GNJycSx+ehPmeik4/mf6nxVt+txbl/vxexbpajsrCFaZJE
         wr6yu/LrnIsqvetR/n0DM+xCU+qqnfvmPYLEfGKjGjPBTdj+2dpUjR/P7GgHlt0MzgPd
         /iqw==
X-Forwarded-Encrypted: i=1; AL+hErGzMkQo4RxGzO5sUG5j33eXiGd7niCs7bhlJN0/4fIyDBHXGL01FI008uZVQb5iEIRqgrdiLvSSG+cN4/4uiHPr@lists.infradead.org
X-Gm-Message-State: AB4q+uEOkZyN8ofHnIv2sNiIsVpy8LKTEykimDKlX6QMKARkEn3njtYc
	kv2Mm5dH/vnXrsPO5bkH//uYuHCGo2LHU9ccJS5yoPvg03GGl0V/PTSuML4IEMQb/jsJIoAzHEh
	IEMLvg/jVPw==
X-Received: from ploh16.prod.google.com ([2002:a17:902:f710:b0:2f1:176b:b7ae])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:38c5:b0:2f0:4f8d:377a
 with SMTP id d9443c01a7336-2f1ba195dcdmr114546985ad.34.1796678791916; Mon, 07
 Dec 2026 13:26:31 -0800 (PST)
Date: Mon,  7 Dec 2026 13:26:17 -0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261207212625.1532012-1-irogers@google.com>
Subject: [RFC PATCH v3 0/8] unwind_user: Minimal DWARF CFI user-space unwinding
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Cc: jpoimboe@kernel.org, rostedt@goodmis.org, peterz@infradead.org, 
	mingo@redhat.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org, acme@kernel.org, namhyung@kernel.org, 
	linux-perf-users@vger.kernel.org, jremus@linux.ibm.com, 
	indu.bhagat@oracle.com, wnliu@google.com, dylanbhatch@google.com, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_132634_140887_BC53910F 
X-CRM114-Status: GOOD (  12.27  )
X-Spam-Score: -9.5 (---------)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-22.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Overview
========

This RFC v3 series introduces Minimal DWARF Call Frame Information (CFI)
user-space stack unwinding (UNWIND_USER_TYPE_CFI) in the Linux kernel
for deferred user callchains (unwind_user /
PERF_RECORD_CALLCHAIN_DEFERRED) across x86 (64-bit and 32-bit compat),
ARM64 (AArch64 and AArch32 compat), and RISC-V (RV64 and RV32 compat).

It enables reliable user-space stack unwinding across unmodified
binaries and shared libraries compiled with or without frame pointers
(-fomit-frame-pointer), using existing PT_GNU_EH_FRAME (.eh_frame_hdr /
.eh_frame) tables without introducing duplicate .sframe sections or
requiring new compiler, assembler, or dynamic-loader support.

Following feedback on RFC v2, this series has been narrowed strictly to
the core Minimal DWARF CFI interpreter, KUnit tests, user-space
unwind_user support, deferred perf_events kselftest, and MAINTAINERS.
All kernel-space unwinders, x86/arch .cfi_* assembly annotations, build
system changes, and build-time minification have been deferred from this
series. The optional standalone host verifier (renamed to verify_unwind
and extended with standalone x86-64 ORC verification) is split into a
separate companion RFC series.


Changes in v3
=============
Link: https://lore.kernel.org/r/20261125061523.1540234-1-irogers@google.com/

 - Restructured scope (feedback from Peter Zijlstra):
   * Deferred x86-64, ARM64, and RISC-V kernel-space unwinders, kernel
     .cfi_* assembly annotations, kbuild/linker changes, and
     scripts/min_eh_frame.c / scripts/eh_frame_min.py to separate future
     series.
   * Trimmed kernel-unwinder-only symbols (dwarf_cfi_scan_eh_frame_kmem,
     mod_dwarf_cfi_index, __start_eh_frame* linker declarations) from
     include/linux/unwind_dwarf_cfi.h and kernel/unwind/dwarf_cfi.c.
   * Split the optional standalone libLLVM static verifier out into a
     separate companion series (renamed from verify_cfi to verify_unwind
     and extended to verify stock CONFIG_UNWINDER_ORC=y vmlinux binaries
     without .eh_frame).
 - s390 readiness & API cleanup (feedback from Jens Remus):
   * Renamed enum dwarf_cfi_base / cfa_base to enum dwarf_cfi_cfa_rule /
     cfa_rule in include/linux/unwind_dwarf_cfi.h, and simplified the
     @cfa_off kernel-doc comment.
   * Added DWARF_CFI_RULE_VAL_OFFSET (for implicit/explicit SP value
     offsets such as s390 CFA = SP + 160), DWARF_CFI_RULE_REGISTER
     (DW_CFA_register with {sp,fp,ra}_reg fields), and
     dwarf_cfi_arch.sp_off initialized in dwarf_cfi_parse_cie().
   * Replaced the boolean flag soup in struct unwind_user_frame with
     explicit enum unwind_user_cfa_rule and enum unwind_user_reg_rule
     fields (plus {cfa,sp,fp,ra}_reg) aligned with struct dwarf_cfi_row,
     with explicit rule validation in kernel/unwind/user.c and
     user_cfi.c.
   * Added KUnit coverage for s390-style sp_off = -160,
     DW_CFA_val_offset, DW_CFA_register, and .eh_frame_hdr lookup
     (both datarel|sdata4 and pcrel|sdata4 table encodings).
 - Hardening & bug fixes:
   * Fixed VMA ELF header lookup in kernel/unwind/user_cfi.c to require
     a real regular file backing (S_ISREG(file_inode(vma->vm_file)->i_mode))
     and skip VM_MAYSHARE/special mappings, avoiding faults on private
     /dev/zero or device mappings.
   * Replaced unaligned helpers in kernel/unwind/dwarf_cfi.c with
     native-endian always-inlined cfi_get_u16/32/64() (__builtin_memcpy)
     and prevented Clang loop-idiom memcpy() lowering in
     cfi_read_bytes(), eliminating objtool --noinstr warnings under
     CONFIG_KMSAN=y + CONFIG_PROFILE_ALL_BRANCHES=y.


Motivation
==========

1. Limitations of Frame-Pointer-Only Unwinding
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
Many Linux distributions, language toolchains, and prebuilt shared
libraries compile with -fomit-frame-pointer by default, and even with
-fno-omit-frame-pointer, frame-pointer walks miss callers inside leaf
functions, prologues/epilogues, and hand-written assembly routines.

2. Drawbacks of SFrame (PT_GNU_SFRAME)
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
User-space ELF executables and shared libraries already ship .eh_frame
and .eh_frame_hdr (PT_GNU_EH_FRAME) for C++ exceptions, Rust panics,
pthread_cancel, and _Unwind_Backtrace(). Adding .sframe duplicates
unwind metadata (~2x footprint on disk), requires ecosystem-wide
rebuilds with -Wa,--gsframe, lacks upstream Clang/LLVM and RISC-V
relaxation support, and omits FDEs for DRAP stack-realigned frames.

3. Core Insight of Minimal DWARF CFI
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
With upstream deferred user-space unwinding
(PERF_RECORD_CALLCHAIN_DEFERRED / task_work) solving the faultability
barrier, an in-kernel .eh_frame_hdr / .eh_frame interpreter can match
SFrame's safety model by restricting its state machine to CFA, SP, FP,
and RA rules (plus AArch64 PAC-RET signing, a 4-entry remember_state
stack, and fixed 3-byte pattern matching for DRAP/sigreturn frames)
while decoding and ignoring callee-saved GPR spill opcodes:

 - O(1) stack memory, zero dynamic allocations, zero locks in the core
   interpreter, and bounded single-pass forward execution (CIE <= 128 B,
   FDE <= 4096 B, LEB128 <= 5 B, state stack <= 4) with Spectre v1/v1.1
   nospec hardening and KMSAN output unpoisoning.
 - Zero new UAPI and zero libc/ld.so changes: kernel/unwind/user_cfi.c
   resolves PT_GNU_EH_FRAME on demand from mapped ELF VMAs (vm_pgoff ==
   0) with a 4-slot per-walk VMA cache and drops mmap_read_lock() before
   issuing faultable copy_from_user() reads.
 - Full signal-frame unwinding (including SA_ONSTACK and interrupted
   leaf functions), 32-bit compat support (IA-32, AArch32, RV32), and
   per-frame fallback (CFI -> FP -> CFI) across anonymous/JIT VMAs.


Comparison with Related Upstream Work
=====================================

Jens Remus's RFC v2 for unwind_user .eh_frame handling (x86-64, s390):
Link: https://lore.kernel.org/r/20260821195259.2688377-1-jremus@linux.ibm.com/

Jens's series shares the same bounded Minimal DWARF motivation for
deferred user unwinding. Key differences:
 - On-demand VMA PT_GNU_EH_FRAME resolution (4-slot per-walk cache,
   zero mm_struct state, zero fork/clone duplication, zero new prctl()
   UAPI or ld.so changes) vs. mm maple tree + prctl() registration.
 - Multi-arch user unwinding across x86 (64/32), ARM64 (64/32 + PAC),
   and RISC-V (64/32), including signal frames and per-frame FP
   fallback.
 - Per Jens's feedback on RFC v2, this v3 incorporates the s390-ready
   rule model (sp_off, VAL_OFFSET, REGISTER, enum-based
   unwind_user_frame) so s390 support can layer directly on top.


Testing
=======

 - x86_64 KUnit in QEMU (CONFIG_UNWINDER_ORC=y +
   CONFIG_UNWIND_DWARF_CFI_KUNIT_TEST=y): 8/8 tests passed (including
   SP/FP/DRAP/sigreturn, ARM64 PAC / RISC-V leaf, s390 sp_off=-160 /
   VAL_OFFSET / DW_CFA_register, security rejections, and .eh_frame_hdr
   datarel/pcrel lookup).
 - Live QEMU boot (x86_64 v7.4-rc6+, CONFIG_UNWINDER_ORC=y,
   CONFIG_IA32_EMULATION=y):
   * Both 64-bit and 32-bit (-m32) builds of
     tools/testing/selftests/perf_events/unwind_user_cfi.c
     (-O2 -fomit-frame-pointer -fasynchronous-unwind-tables) passed
     live deferred perf_events unwinding across SP, VLA, DRAP,
     shrink-wrapped, and hybrid JIT FP frames (def=1 ok=1 leaf=1 shr=1
     jit=1 br=1 drap=1 vla=1 fp=1 entry=1).
   * Verified the booted ORC vmlinux with tools/unwind/verify_unwind:
     118,186 / 118,228 functions clean (99.96%, 4.46M instructions,
     0 kernel/unwind/ or FP mismatches).
 - Cross-builds with CONFIG_COMPAT=y:
   * arm64 (Clang LLVM=1): clean build, 0 warnings.
   * riscv64 (riscv64-linux-gnu-gcc): clean build, 0 warnings.
 - x86_64 KMSAN + CONFIG_PROFILE_ALL_BRANCHES=y + objtool --noinstr:
   0 warnings on kernel/unwind/{dwarf_cfi,user,user_cfi}.o.
 - kernel-doc -none -Werror and checkpatch.pl --strict: clean.

Ian Rogers (8):
  unwind: Add Minimal DWARF CFI bytecode interpreter
  unwind: Add KUnit tests for Minimal DWARF CFI interpreter
  unwind_user: Support Minimal DWARF CFI user-space unwinding
  x86: unwind_user: Support Minimal DWARF CFI user unwinding
  arm64: unwind_user: Support Minimal DWARF CFI and FP user unwinding
  riscv: unwind_user: Support Minimal DWARF CFI and FP user unwinding
  selftests/perf_events: Add Minimal DWARF CFI deferred user unwind test
  MAINTAINERS: Add Minimal DWARF CFI stack unwinding entry

 MAINTAINERS                                   |   11 +
 arch/Kconfig                                  |   19 +
 arch/arm64/Kconfig                            |    2 +
 arch/arm64/include/asm/unwind_user.h          |  148 ++
 arch/arm64/kernel/signal.c                    |   55 +
 arch/riscv/Kconfig                            |    2 +
 arch/riscv/include/asm/signal32.h             |    9 +
 arch/riscv/include/asm/unwind_user.h          |   85 +
 arch/riscv/kernel/compat_signal.c             |   45 +
 arch/riscv/kernel/signal.c                    |   57 +
 arch/x86/Kconfig                              |    1 +
 arch/x86/include/asm/unwind_user.h            |   45 +-
 include/linux/unwind_dwarf_cfi.h              |  160 ++
 include/linux/unwind_user.h                   |  104 +
 include/linux/unwind_user_types.h             |  143 +-
 kernel/unwind/Makefile                        |   14 +-
 kernel/unwind/dwarf_cfi.c                     | 1731 +++++++++++++++++
 kernel/unwind/dwarf_cfi_kunit.c               |  716 +++++++
 kernel/unwind/user.c                          |  244 ++-
 kernel/unwind/user_cfi.c                      |  404 ++++
 .../testing/selftests/perf_events/.gitignore  |    1 +
 tools/testing/selftests/perf_events/Makefile  |    4 +-
 .../selftests/perf_events/unwind_user_cfi.c   |  486 +++++
 23 files changed, 4452 insertions(+), 34 deletions(-)
 create mode 100644 arch/arm64/include/asm/unwind_user.h
 create mode 100644 arch/riscv/include/asm/unwind_user.h
 create mode 100644 include/linux/unwind_dwarf_cfi.h
 create mode 100644 kernel/unwind/dwarf_cfi.c
 create mode 100644 kernel/unwind/dwarf_cfi_kunit.c
 create mode 100644 kernel/unwind/user_cfi.c
 create mode 100644 tools/testing/selftests/perf_events/unwind_user_cfi.c

base-commit: 13781efe819fdb9a5f5b786f7711214566dde6f0
-- 
2.56.1.915.g69d5ec7298-goog


