Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B2C4606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 20:50:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LZDKqH2o;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PwvtEFpw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ctCdRA2xBthKziH+8dizxfSs6Zpg+GlVgZIt6cs9o84=; b=LZDKqH2onIjIzzob6hNUNoYfEb
	m/EfzwBM54Q/owGvASgWWjruOGz44nzx0nzwAcYfW9Xt6mV69wFvIH3dGAkMqv8ClAME7xEzYvtdp
	yr2YBqG9WpZZo2eMehxuvnYIqCl3cCqhLEfYZ+ZID5dJotgj0kAgJ6/oLBFHODUvXyWbGo4mFCd+i
	oiLMosNa4sp2wtckqLhABLngd29JpGNj+AIisdjnHdyy/PfsAtaLzqj8VBIFWm3H8gKZRNctYVwDu
	tACnSBfUeDJEger8hQPtds12Hd65jASpylVQBhSx35tQZcAVlLneeONRimFhR/6CWyEiJb386va6r
	4JFlZ13g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6oS-0000000BXak-0wi9;
	Tue, 22 Dec 2026 20:50:24 +0000
Received: from mail-dl1-x1245.google.com ([2607:f8b0:4864:20::1245])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6oP-0000000BXZi-0pt1
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 20:50:23 +0000
Received: by mail-dl1-x1245.google.com with SMTP id a92af1059eb24-1b77be1cc6dso1474075c88.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 12:50:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797972620; x=1798577420; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ctCdRA2xBthKziH+8dizxfSs6Zpg+GlVgZIt6cs9o84=;
        b=PwvtEFpwuZiOLHfz19MT6HCV9nNmbM98+2c1TbHthk9JGYeDU4LnXRhH2YCg5J2cQY
         G52BkvcaYr2lbOuTWkR2JW/9pnGevIR7hM3jhHuU+VfzP7pSEZE++YTLGGzeGwvhl/9/
         OEfeCIcr52ipiDJpzZ11GLNcGcAB4eCNskK56X2+7sa57riP+s8gRKlGGzOGaJ6de0Hm
         WGxm2rHND9VQG3tEpn+nsiFhpmZo/qMz+c9ihN+F+6EnQM9wAI1YeiFn51U4x7BU8l8X
         aJfGJI9MSYtp1Qj/EtCkAcOdSc3nonjtnaH4+bo11QbGPZI3YJHZsuhVKE4Y2C7Eobot
         gpdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972620; x=1798577420;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ctCdRA2xBthKziH+8dizxfSs6Zpg+GlVgZIt6cs9o84=;
        b=P5VO0au8bNNrdemrkrv+tJoVy+yEaZJHf4t+vfteJ/WigEIdcZL+D/Cb6edncZMH9k
         IMWayX4q5Q/vL+isGwb7SExPWXchpGEjJsPqt0LCyOtsTPcVp+xcXi740ZLSbrtgMPRJ
         UMOyTGAvcx6EF2t5mp1fezbzZXE3/98e/ux3pYtvvCo2A9aORwSRWm9rmi1bR4DVho+L
         TOUuRrblDppKFq5C6jz5IjjU7VFG78ZobIy9WqsAcJwZTDtBB68pZ93QbONNC9x+BBtj
         sG3Uj19T4u6J6m41O7ypAeJaq4halLm5DFxDM49zXenhZN4ONvhSV0hXH9oGO8izE2Ub
         OaBg==
X-Forwarded-Encrypted: i=1; AL+hErHz+vET1itDg0FX2rg6mDcVLmEBGnApJBr/0OkNt4UF0woGnLV8bQArvPrwlRiAf5SZc0N7+TKh4AwBlGzcQ0iq@lists.infradead.org
X-Gm-Message-State: AB4q+uEsKYA18LHNW8AAHsx2IiyIAnHITIXN3DSlblInk6IAyLmaixxb
	Ltwlo9a5THgywAn/fmp4yhOodhwhNoFf71OYkZrUkqVNZWi3Y9nlNlHXYBXRDa5VzqreBwSM+rw
	TRfT2wA==
X-Received: from dldyr27-n1.prod.google.com ([2002:a05:701b:451b:10b0:1c6:431:4d81])
 (user=weihsu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:cc05:10b0:1bc:def4:fde0
 with SMTP id a92af1059eb24-1c9b98bd919mr2962948c88.24.1797972619465; Tue, 22
 Dec 2026 12:50:19 -0800 (PST)
Date: Tue, 22 Dec 2026 20:50:16 +0000
In-Reply-To: <20261222001432.2966576-1-weihsu@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261222001432.2966576-1-weihsu@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222205016.99056-1-weihsu@google.com>
Subject: [PATCH bpf-next v2] bpf, arm32: Implement 32- and 64-bit BPF_ATOMIC JIT
From: Wei-chung Hsu <weihsu@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Russell King <linux@armlinux.org.uk>
Cc: Puranjay Mohan <puranjay@kernel.org>, Kuan-Wei Chiu <visitorckw@gmail.com>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, bpf@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Wei-chung Hsu <weihsu@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_125021_282205_8943FE92 
X-CRM114-Status: GOOD (  22.81  )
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
X-Spam-Status: No, score=-28.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Implement BPF_STX | BPF_ATOMIC | BPF_W and BPF_STX | BPF_ATOMIC | BPF_DW
(BPF_ADD, BPF_AND, BPF_OR, BPF_XOR with and without BPF_FETCH, BPF_XCHG,
and BPF_CMPXCHG) in arch/arm/net/bpf_jit_32.c. Unhandled atomic opcodes
(such as BPF_LOAD_ACQ / BPF_STORE_REL) continue to fall through to
notyet.

Use C atomic32/atomic64 wrapper helpers matching the existing
jit_udiv64 / jit_mod64 helper pattern in arch/arm/net/bpf_jit_32.c (and
similar to MIPS32's emit_atomic_r64() helper calls). Dispatching via C
helpers covers all 32-bit ARM sub-architectures uniformly (ARMv5/ARMv6
with CONFIG_GENERIC_ATOMIC64, ARMv6K/ARMv7-A ldrex/strex and
ldrexd/strexd, SMP/UP barriers, OABI/EABI, and Thumb-2 interworking)
without duplicating sub-arch assembly loops in the JIT.

Non-fetching atomics (BPF_ADD/AND/OR/XOR without BPF_FETCH) dispatch to
atomic_*() / atomic64_*() instead of atomic*_fetch_*() to avoid
unnecessary full memory barriers (dmb ish) on counter updates.
jit_atomic64_cmpxchg() takes (u64 old, u64 new_val, atomic64_t *ptr) so
both 64-bit arguments occupy r0:r1 and r2:r3 and ptr sits at [sp+0]
identically under EABI and OABI while keeping sp 8-byte aligned.

Handle misaligned PTR_TO_MEM atomics flagged by
bpf_insn_maybe_misaligned() (such as bpf_dynptr_data() or global
function pointer arguments). On ARMv6/v7, ldrex/ldrexd fault on
unaligned addresses and arch/arm/mm/alignment.c does not emulate
exclusives. When maybe_misaligned is set, emit a runtime alignment
check (addr & (is_dw ? 7 : 3)); if misaligned, skip the atomic helper,
call bpf_prog_report_misaligned(pc), and zero any fetch destination
register (matching arm64/x86 recovery semantics). Statically aligned
atomics emit zero extra instructions.

Tested on ARMv7 (QEMU virt cortex-a15, 4 CPUs) with
CONFIG_BPF_JIT_ALWAYS_ON=y:
- Verified all 20 32-bit and 64-bit BPF_ATOMIC operations, positive and
  negative imm8m offsets (+16, -8), non-imm8m offset (+1032), R0
  aliasing, stacked registers, and aligned/misaligned PTR_TO_MEM
  atomics via bpf_dynptr_from_mem + bpf_dynptr_data (misaligned BPF_W
  at +1/+2 and BPF_DW at +4: no Oops, untouched memory, zeroed fetch
  result, and BPF_STDERR reporting when lockless SLUB kmalloc_nolock()
  is enabled) on bpf-next via BPF_PROG_TEST_RUN (37/37 passed).
- Also verified all 148 BPF_ATOMIC vectors in Linux 7.3's test_bpf.ko
  (basic ops, side effects, 32-bit src zext preservation, all register
  combinations, and all operand magnitudes): 148/148 jited:1 PASS.
- Compile-tested arch/arm/net/bpf_jit_32.o with W=1 across ARMv7 (ARM,
  Thumb-2, UP, CONFIG_FRAME_POINTER, CONFIG_BPF_SYSCALL=n) and ARMv5
  (multi_v5_defconfig with CONFIG_GENERIC_ATOMIC64=y).

Signed-off-by: Wei-chung Hsu <weihsu@google.com>
---
Changes in v2:
- Handle misaligned PTR_TO_MEM atomics flagged by
  bpf_insn_maybe_misaligned() (per Sashiko AI review): store env in
  struct jit_ctx and emit a runtime alignment check only when
  maybe_misaligned is true, skipping the atomic op, reporting via
  bpf_prog_report_misaligned(pc), and zeroing any fetch result on
  misaligned access so ARMv6/v7 does not Oops in ldrex/ldrexd.
- Add 8 aligned/misaligned PTR_TO_MEM test cases via bpf_dynptr_from_mem
  + bpf_dynptr_data and compile-test with CONFIG_BPF_SYSCALL=n.
- Link to v1: https://lore.kernel.org/all/20261222001432.2966576-1-weihsu@google.com/

 arch/arm/net/bpf_jit_32.c | 290 +++++++++++++++++++++++++++++++++++++-
 1 file changed, 289 insertions(+), 1 deletion(-)

diff --git a/arch/arm/net/bpf_jit_32.c b/arch/arm/net/bpf_jit_32.c
index 16ae9c435..7ba45cfba 100644
--- a/arch/arm/net/bpf_jit_32.c
+++ b/arch/arm/net/bpf_jit_32.c
@@ -7,6 +7,7 @@
  * Copyright (c) 2011 Mircea Gherzan <mgherzan@gmail.com>
  */
 
+#include <linux/atomic.h>
 #include <linux/bpf.h>
 #include <linux/bitops.h>
 #include <linux/compiler.h>
@@ -194,6 +195,7 @@ static const s8 bpf2a32[][2] = {
  */
 
 struct jit_ctx {
+	const struct bpf_verifier_env *env;
 	const struct bpf_prog *prog;
 	unsigned int idx;
 	unsigned int prologue_bytes;
@@ -256,6 +258,111 @@ static s64 jit_smod64(s64 dividend, s64 divisor)
 	return dividend - q * divisor;
 }
 
+/* Wrappers for 32-bit and 64-bit eBPF atomic operations */
+static void jit_atomic32_add(u32 val, atomic_t *ptr)
+{
+	atomic_add(val, ptr);
+}
+
+static void jit_atomic32_and(u32 val, atomic_t *ptr)
+{
+	atomic_and(val, ptr);
+}
+
+static void jit_atomic32_or(u32 val, atomic_t *ptr)
+{
+	atomic_or(val, ptr);
+}
+
+static void jit_atomic32_xor(u32 val, atomic_t *ptr)
+{
+	atomic_xor(val, ptr);
+}
+
+static u32 jit_atomic32_fetch_add(u32 val, atomic_t *ptr)
+{
+	return (u32)atomic_fetch_add(val, ptr);
+}
+
+static u32 jit_atomic32_fetch_and(u32 val, atomic_t *ptr)
+{
+	return (u32)atomic_fetch_and(val, ptr);
+}
+
+static u32 jit_atomic32_fetch_or(u32 val, atomic_t *ptr)
+{
+	return (u32)atomic_fetch_or(val, ptr);
+}
+
+static u32 jit_atomic32_fetch_xor(u32 val, atomic_t *ptr)
+{
+	return (u32)atomic_fetch_xor(val, ptr);
+}
+
+static u32 jit_atomic32_xchg(u32 val, atomic_t *ptr)
+{
+	return (u32)atomic_xchg(ptr, val);
+}
+
+static u32 jit_atomic32_cmpxchg(u32 old, u32 new_val, atomic_t *ptr)
+{
+	return (u32)atomic_cmpxchg(ptr, old, new_val);
+}
+
+static void jit_atomic64_add(u64 val, atomic64_t *ptr)
+{
+	atomic64_add(val, ptr);
+}
+
+static void jit_atomic64_and(u64 val, atomic64_t *ptr)
+{
+	atomic64_and(val, ptr);
+}
+
+static void jit_atomic64_or(u64 val, atomic64_t *ptr)
+{
+	atomic64_or(val, ptr);
+}
+
+static void jit_atomic64_xor(u64 val, atomic64_t *ptr)
+{
+	atomic64_xor(val, ptr);
+}
+
+static u64 jit_atomic64_fetch_add(u64 val, atomic64_t *ptr)
+{
+	return (u64)atomic64_fetch_add(val, ptr);
+}
+
+static u64 jit_atomic64_fetch_and(u64 val, atomic64_t *ptr)
+{
+	return (u64)atomic64_fetch_and(val, ptr);
+}
+
+static u64 jit_atomic64_fetch_or(u64 val, atomic64_t *ptr)
+{
+	return (u64)atomic64_fetch_or(val, ptr);
+}
+
+static u64 jit_atomic64_fetch_xor(u64 val, atomic64_t *ptr)
+{
+	return (u64)atomic64_fetch_xor(val, ptr);
+}
+
+static u64 jit_atomic64_xchg(u64 val, atomic64_t *ptr)
+{
+	return (u64)atomic64_xchg(ptr, val);
+}
+
+/*
+ * Keep both u64 arguments first so old sits in r0:r1, new_val sits in
+ * r2:r3, and ptr is passed at [sp+0] identically under both EABI and OABI.
+ */
+static u64 jit_atomic64_cmpxchg(u64 old, u64 new_val, atomic64_t *ptr)
+{
+	return (u64)atomic64_cmpxchg(ptr, old, new_val);
+}
+
 static inline void _emit(int cond, u32 inst, struct jit_ctx *ctx)
 {
 	inst |= (cond << 28);
@@ -1490,6 +1597,180 @@ static inline void emit_push_r64(const s8 src[], struct jit_ctx *ctx)
 	emit(ARM_PUSH(reg_set), ctx);
 }
 
+static inline void patch_branch(struct jit_ctx *ctx, unsigned int from,
+				int cond, unsigned int to)
+{
+	if (ctx->target) {
+		u32 inst = ARM_B(to - from - 2) | (cond << 28);
+
+		ctx->target[from] = __opcode_to_mem_arm(inst);
+	}
+}
+
+static int emit_a32_atomic(const s8 dst[], const s8 src[], s16 off, s32 imm,
+			   bool is_dw, bool maybe_misaligned,
+			   struct jit_ctx *ctx)
+{
+	const s8 *tmp = bpf2a32[TMP_REG_1];
+	const s8 *tmp2 = bpf2a32[TMP_REG_2];
+	unsigned int jmp_misaligned_idx = 0;
+	const s8 *rs;
+	s8 rd32;
+	u32 fn;
+
+	switch (imm) {
+	case BPF_ADD:
+		fn = is_dw ? (u32)jit_atomic64_add : (u32)jit_atomic32_add;
+		break;
+	case BPF_ADD | BPF_FETCH:
+		fn = is_dw ? (u32)jit_atomic64_fetch_add :
+			     (u32)jit_atomic32_fetch_add;
+		break;
+	case BPF_AND:
+		fn = is_dw ? (u32)jit_atomic64_and : (u32)jit_atomic32_and;
+		break;
+	case BPF_AND | BPF_FETCH:
+		fn = is_dw ? (u32)jit_atomic64_fetch_and :
+			     (u32)jit_atomic32_fetch_and;
+		break;
+	case BPF_OR:
+		fn = is_dw ? (u32)jit_atomic64_or : (u32)jit_atomic32_or;
+		break;
+	case BPF_OR | BPF_FETCH:
+		fn = is_dw ? (u32)jit_atomic64_fetch_or :
+			     (u32)jit_atomic32_fetch_or;
+		break;
+	case BPF_XOR:
+		fn = is_dw ? (u32)jit_atomic64_xor : (u32)jit_atomic32_xor;
+		break;
+	case BPF_XOR | BPF_FETCH:
+		fn = is_dw ? (u32)jit_atomic64_fetch_xor :
+			     (u32)jit_atomic32_fetch_xor;
+		break;
+	case BPF_XCHG:
+		fn = is_dw ? (u32)jit_atomic64_xchg : (u32)jit_atomic32_xchg;
+		break;
+	case BPF_CMPXCHG:
+		fn = is_dw ? (u32)jit_atomic64_cmpxchg :
+			     (u32)jit_atomic32_cmpxchg;
+		break;
+	default:
+		return -EFAULT;
+	}
+
+	rd32 = arm_bpf_get_reg32(dst_lo, tmp[1], ctx);
+	if (off != 0) {
+		int off_imm = off > 0 ? imm8m(off) : imm8m(-(s32)off);
+
+		if (off_imm >= 0) {
+			emit(off > 0 ? ARM_ADD_I(tmp[1], rd32, off_imm) :
+				       ARM_SUB_I(tmp[1], rd32, off_imm), ctx);
+		} else {
+			emit_a32_mov_i(tmp[0], off, ctx);
+			emit(ARM_ADD_R(tmp[1], rd32, tmp[0]), ctx);
+		}
+	} else if (rd32 != tmp[1]) {
+		emit(ARM_MOV_R(tmp[1], rd32), ctx);
+	}
+
+	if (is_dw) {
+		rs = arm_bpf_get_reg64(src, tmp2, ctx);
+		if (rs != tmp2) {
+			emit(ARM_MOV_R(tmp2[1], rs[1]), ctx);
+			emit(ARM_MOV_R(tmp2[0], rs[0]), ctx);
+		}
+	} else {
+		s8 rs32 = arm_bpf_get_reg32(src_lo, tmp2[1], ctx);
+
+		if (rs32 != tmp2[1])
+			emit(ARM_MOV_R(tmp2[1], rs32), ctx);
+	}
+
+	emit(ARM_PUSH(CALLER_MASK), ctx);
+
+	if (maybe_misaligned) {
+		emit(ARM_TST_I(tmp[1], is_dw ? 7 : 3), ctx);
+		jmp_misaligned_idx = ctx->idx;
+		_emit(ARM_COND_NE, ARM_B(0), ctx);
+	}
+
+	if (imm == BPF_CMPXCHG) {
+		if (is_dw) {
+			emit(ARM_MOV_R(ARM_R2, tmp2[1]), ctx);
+			emit(ARM_MOV_R(ARM_R3, tmp2[0]), ctx);
+			/*
+			 * tmp[1] (r6) < tmp[0] (r7), so pushing both places
+			 * ptr at [sp+0] and keeps sp 8-byte aligned across
+			 * EABI and OABI.
+			 */
+			emit(ARM_PUSH(BIT(tmp[1]) | BIT(tmp[0])), ctx);
+		} else {
+			emit(ARM_MOV_R(ARM_R1, tmp2[1]), ctx);
+			emit(ARM_MOV_R(ARM_R2, tmp[1]), ctx);
+		}
+	} else {
+		if (is_dw) {
+			emit(ARM_MOV_R(ARM_R0, tmp2[1]), ctx);
+			emit(ARM_MOV_R(ARM_R1, tmp2[0]), ctx);
+			emit(ARM_MOV_R(ARM_R2, tmp[1]), ctx);
+		} else {
+			emit(ARM_MOV_R(ARM_R0, tmp2[1]), ctx);
+			emit(ARM_MOV_R(ARM_R1, tmp[1]), ctx);
+		}
+	}
+
+	emit_mov_i(ARM_IP, fn, ctx);
+	emit_blx_r(ARM_IP, ctx);
+	if (is_dw && imm == BPF_CMPXCHG)
+		emit(ARM_ADD_I(ARM_SP, ARM_SP, 8), ctx);
+
+	if (imm & BPF_FETCH) {
+		emit(ARM_MOV_R(tmp2[1], ARM_R0), ctx);
+		if (is_dw)
+			emit(ARM_MOV_R(tmp2[0], ARM_R1), ctx);
+		else if (!ctx->prog->aux->verifier_zext)
+			emit(ARM_MOV_I(tmp2[0], 0), ctx);
+	}
+
+	if (maybe_misaligned) {
+		unsigned int jmp_done_idx = ctx->idx;
+
+		emit(ARM_B(0), ctx);
+
+		/*
+		 * Misaligned PTR_TO_MEM atomic: skip the exclusive op (which
+		 * would trigger an unhandled alignment fault on ARMv6/v7),
+		 * report to the program stream, and zero any fetch result.
+		 */
+		patch_branch(ctx, jmp_misaligned_idx, ARM_COND_NE, ctx->idx);
+		emit(ARM_MOV_R(ARM_R0, ARM_PC), ctx);
+		emit_mov_i(ARM_IP, (u32)bpf_prog_report_misaligned, ctx);
+		emit_blx_r(ARM_IP, ctx);
+		if (imm & BPF_FETCH) {
+			emit(ARM_MOV_I(tmp2[1], 0), ctx);
+			if (is_dw || !ctx->prog->aux->verifier_zext)
+				emit(ARM_MOV_I(tmp2[0], 0), ctx);
+		}
+		patch_branch(ctx, jmp_done_idx, ARM_COND_AL, ctx->idx);
+	}
+
+	emit(ARM_POP(CALLER_MASK), ctx);
+
+	if (imm & BPF_FETCH) {
+		const s8 *ret_reg = (imm == BPF_CMPXCHG) ?
+				    bpf2a32[BPF_REG_0] : src;
+		if (is_dw) {
+			arm_bpf_put_reg64(ret_reg, tmp2, ctx);
+		} else {
+			arm_bpf_put_reg32(ret_reg[1], tmp2[1], ctx);
+			if (!ctx->prog->aux->verifier_zext)
+				arm_bpf_put_reg32(ret_reg[0], tmp2[0], ctx);
+		}
+	}
+
+	return 0;
+}
+
 static void build_prologue(struct jit_ctx *ctx)
 {
 	const s8 arm_r0 = bpf2a32[BPF_REG_0][1];
@@ -1866,7 +2147,13 @@ static int build_insn(const struct bpf_insn *insn, struct jit_ctx *ctx)
 	/* Atomic ops */
 	case BPF_STX | BPF_ATOMIC | BPF_W:
 	case BPF_STX | BPF_ATOMIC | BPF_DW:
-		goto notyet;
+		if (emit_a32_atomic(dst, src, off, imm,
+				    BPF_SIZE(code) == BPF_DW,
+				    bpf_insn_maybe_misaligned(ctx->env,
+							      ctx->prog, i),
+				    ctx))
+			goto notyet;
+		break;
 	/* STX: *(size *)(dst + off) = src */
 	case BPF_STX | BPF_MEM | BPF_W:
 	case BPF_STX | BPF_MEM | BPF_H:
@@ -2123,6 +2410,7 @@ struct bpf_prog *bpf_int_jit_compile(struct bpf_verifier_env *env, struct bpf_pr
 		return prog;
 
 	memset(&ctx, 0, sizeof(ctx));
+	ctx.env = env;
 	ctx.prog = prog;
 	ctx.cpu_architecture = cpu_architecture();
 
-- 
2.98.0.rc2.307.g244b56dba8-goog


