Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BF21606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 03:05:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Vx1Ofkhv;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gs0Q7pyh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EGyP78PNeyWcu5AvXazLJ1aWtPyCZ/gGYalOd1lzxzA=; b=Vx1Ofkhvtsnlh7
	TzQtMPbi9xaCPsK3gGtpNYKQsvb0+xIEilbmqv2E1bjFNJVWUMh/rgfgnJWHUp2fu+nnXb4SuegD0
	4xMN3IcvmoUNWnb8JDwg+G1OHtIwC5o5YIF1r2V93tY7R9Z4MvgmRqCZW1G3lkb5PXg3BGaZYt3du
	iE/5ifH+/a4qUdEO083i16BqaNtYVVhPshRcM7R2EVLKjAtDh6XMrbVmwZJUo2hAQ+PMWBdc9Pqfy
	nvJ0O8Da5Xq7SdVimQJ3HsqnSn9izFqy3gmpm1ET01ZKqa+75oa7BTKoJRoxOHP2aqxlkMlp9Skce
	M90El5zr3FEjR/3HyRkA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaP2g-00000004VeB-35zo;
	Mon, 07 Dec 2026 03:05:30 +0000
Received: from mail-pf1-x42b.google.com ([2607:f8b0:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaP2e-00000004Vc0-0Qoh
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 03:05:29 +0000
Received: by mail-pf1-x42b.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so1121886b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 19:05:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796612727; x=1797217527; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EGyP78PNeyWcu5AvXazLJ1aWtPyCZ/gGYalOd1lzxzA=;
        b=gs0Q7pyh1uoo2YGqE592G17QB0VcpRmWivmQFmdmOw2XZifFq3rG6HmMgwvB7cDD70
         1um9F2BGtiVR7jmxrQQFSXBJuYcTmIuZpIcjqQhQBHb2RMtMqyD6dllwXiPE9i4o88ro
         TKTa6eDIB0XYzhYLD1X3Jd+w83SD8phQXB2OsjmJHqIdhKssO8NITsDmxMd3km3QsdXP
         8YfN8xycbj9vGXRySiaqo9iu7ZKozv0oK24Y4nfI49Ds5gH/THVZcYzNS+MEj+ibuS3P
         y4IVLmq3BIOGl2AtNpYzEtfevMa1Z6ftD4285/q9SXTqSDZqWOFO3mMULpOgoYV2yVyn
         wkvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612727; x=1797217527;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EGyP78PNeyWcu5AvXazLJ1aWtPyCZ/gGYalOd1lzxzA=;
        b=B255mLFdKvSGVMTTkmFn4C7X7l4kjmTzz8FjcGVzWE/0NBCXxQQT8hh5lr/2x1a89P
         S4hHLmeV7uAOl0bUbJEF/9Qmwp09P1C1CLIzikxwsmny9VBqjbXgPURcvbvM25JfQq2U
         hjb88FCCTB98O6rN4hhPii1A/A2qEjXw53qhJ0snYDz+bHAgHVgKjbSD9oYnNvCDFbW/
         LnTfLlBBQlOusqICkd+M0j8lvzA4ZOiqLwr7JqfZVChW0ggdMzXseZ5u09pVNWhUsVrb
         7YiISRIKdLx68p5yEti4DL2znf1JA1wCj8bhjPxRQMcS57fzuTd8qbT8SfeIyUKmmHXt
         owAg==
X-Forwarded-Encrypted: i=1; AL+hErGRdaOYhig/TIN4g0jan9NZS9pfl/TCVw8/Fly+dxTgdhlYE0sBlQsGEKUxoCbSPPSAoFSRd2GueD0PADpmQvjo@lists.infradead.org
X-Gm-Message-State: APuU4Z+gW2lnRpfUYZ5gb0uLtzgNOolhjfCf7sgHTL/IzC8iNdrtucch
	PDWvAsxvnH07/nV0Xupq1zn8IEfi83CTO7v7edFCKdAmpmcILWvxXIQU
X-Gm-Gg: AZFdTZdCKgadB9s2FI5rLuHQtQyS1Ec0ZddoKn0CvunEu2+XqCkkoHAUSdktBn+goxs
	VV7UR7TZUSid0vuvfg5yshDSyWMeF71Lz3J6PoPDoEHsfRZ0QvBx1JBhSxKWQiGhSssSb2R829f
	i545/QJYuzgchKyUoWArALWcY6E4zVz8T2ch1hO6N6F+z4nDuJMDh0oC9O6A9UCg6pvmgpYs4zF
	3avmK6T/n1IU1UXEaTAM05xjpqHecvYl7rUcr0zwy7b4S836447vMmAc7D/Y/JGmA4a+Y+CdUPo
	WBwrWFFUjAkuMsQ/NwpqOHh8PIJVYPNFX5zXvNU50t3pfBzUXf30KXXzYPZcamri/XVYdd9wKVg
	h4+AjL2ntpB2HXSScOIf3YvVghyKUoxC6kiOSX8Ro5JebR2+S7QJqSKo5jQ1+X0XVvC8RAXp6NH
	wWhDAUhFQrgvQP2rKCQc0l+OZm033KLlGojPtEgBeJBomeaPRKAzNC1Z18RlY17wEUGJz8rKQh4
	HTnN2nnWIbj/uZn8npmqIdwovQ+4xljY7YHU8A96i1a7iuSGVFJiD2Lw1fFFdGWtfQV3dALk2wY
	2oenMme6ne8KUD/PWqrpSWD+XZLixQs1x3Yrvy0mpR/4edDYy2fG59Vg3Vi8PDm0vL1pgUZ0pBX
	2iR+lTx0E6XCpNhqHw9mnLFrwZL2wk001S/tZrJrOHua8XAC6yoGhlFfBUGFNOe8osrHHFrPc6D
	U8klxt7utlWiKfSAriWfA=
X-Received: by 2002:a05:6a00:418d:b0:8e0:feb:2030 with SMTP id d2e1a72fcca58-8e00feb22d9mr4346820b3a.60.1796612726800;
        Sun, 06 Dec 2026 19:05:26 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.246])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e1e8745081sm590781b3a.33.2026.12.06.19.05.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:05:26 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	puranjay@kernel.org,
	xukuohai@huaweicloud.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH bpf-next 5/7] bpf, x86: Combine pairs of insns
Date: Mon,  7 Dec 2026 03:04:52 +0000
Message-ID: <20261207030454.1522917-6-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207030454.1522917-1-alexei.starovoitov@gmail.com>
References: <20261207030454.1522917-1-alexei.starovoitov@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_190528_181221_51108CF3 
X-CRM114-Status: GOOD (  28.32  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alexei Starovoitov <ast@kernel.org>

BPF has no flags, no three operand add and no per-cpu load, so compilers
emit two or three BPF insns for what is one insn on x86:

  BPF                          old                     new
  ---------------------------  ----------------------  -------------------
  w1 &= 4                      andl $4, %edi           andl $4, %edi
  if r1 == 0 goto L            testq %rdi, %rdi        je L
                               je L

  r1 = r2                      movq %rsi, %rdi         leaq 8(%rsi), %rdi
  r1 += 8                      addq $8, %rdi

  r1 = *(u64 *)(r1 + 0)        movq (%rdi,%r12), %rdi  movl (%rdi,%r12), %edi
  w1 = w1                      movl %edi, %edi

  r0 = &current_task           movq $addr, %rax        movq %gs:addr, %rax
  r0 = percpu(r0)              addq %gs:off, %rax
  r0 = *(u64 *)(r0 + 0)        movq (%rax), %rax

Look at the previous or the next insn and emit the shorter form. The third
case is a pointer to arena that is loaded from arena and cast right away.
The last one is bpf_get_smp_processor_id() and bpf_get_current_task().

Insns can be combined only if there is no jump to the second one. Collect
jump targets in a bitmap before the first pass.

Addresses in jited_line_info have to grow, so an insn that can be the only
one in its line is not removed.

A walk over a list in arena takes 1.7 ns per node instead of 2.2 ns on
Icelake, and bpf_get_smp_processor_id() in a loop 0.37 ns instead of
0.46 ns. lea alone makes libarena selftests 2.5% smaller,
test_xdp_noinline 3.0%, profiler2 5.2%.

verifier_jit_inline compares JITed insns. They are different with constant
blinding, which other tests turn on. Run it serially with bpf_jit_harden=0.
Skip it without JIT and without SMP.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 arch/x86/net/bpf_jit_comp.c                   | 202 +++++++++++++++++-
 .../selftests/bpf/prog_tests/verifier.c       |  29 ++-
 .../selftests/bpf/progs/verifier_jit_inline.c |   4 +-
 3 files changed, 228 insertions(+), 7 deletions(-)

diff --git a/arch/x86/net/bpf_jit_comp.c b/arch/x86/net/bpf_jit_comp.c
index 3c492c055f80..bbe9c0b8f751 100644
--- a/arch/x86/net/bpf_jit_comp.c
+++ b/arch/x86/net/bpf_jit_comp.c
@@ -128,6 +128,8 @@ static int bpf_size_to_x86_bytes(int bpf_size)
 #define X86_JNE 0x75
 #define X86_JBE 0x76
 #define X86_JA  0x77
+#define X86_JS  0x78
+#define X86_JNS 0x79
 #define X86_JL  0x7C
 #define X86_JGE 0x7D
 #define X86_JLE 0x7E
@@ -302,6 +304,8 @@ struct jit_landing {
 
 struct jit_context {
 	int cleanup_addr; /* Epilogue code offset */
+	unsigned long *jmp_target; /* insns that are not only reached from the one in front */
+	unsigned long *whole_line; /* insns that have all the code of their line info */
 
 	/*
 	 * Program specific offsets of labels in the code; these rely on the
@@ -1229,7 +1233,7 @@ static void emit_alu_imm(u8 **pprog, u32 op, u32 dst_reg, s32 imm, bool is64)
 	}
 	inc = op == BPF_ADD ? imm == 1 : imm == -1;
 	maybe_emit_1mod(&prog, dst_reg, is64);
-	/* inc or dec for +-1, the flags are not read across instructions */
+	/* inc or dec for +-1, CF is not read across instructions */
 	if ((op == BPF_ADD || op == BPF_SUB) && (imm == 1 || imm == -1))
 		EMIT2(0xFF, add_1reg(inc ? 0xC0 : 0xC8, dst_reg));
 	else if (is_imm8(imm))
@@ -2724,6 +2728,156 @@ static bool leads_to_exit(const struct bpf_prog *prog, int i)
 	return insn->code == (BPF_JMP | BPF_EXIT) && !insn->src_reg;
 }
 
+static void find_jmp_targets(const struct bpf_verifier_env *env, const struct bpf_prog *prog,
+			     unsigned long *target)
+{
+	const struct bpf_insn *insn = prog->insnsi;
+	int i;
+
+	for (i = 0; i < prog->len; i++, insn++) {
+		if (bpf_insn_is_indirect_target(env, prog, i))
+			__set_bit(i, target);
+		if ((BPF_CLASS(insn->code) == BPF_JMP || BPF_CLASS(insn->code) == BPF_JMP32) &&
+		    BPF_OP(insn->code) != BPF_CALL && BPF_OP(insn->code) != BPF_EXIT)
+			__set_bit(i + 1 + bpf_jmp_offset(insn), target);
+	}
+	__set_bit(prog->len, target);
+}
+
+/* r1 = r1, r1 = le64 r1, goto +0 */
+static bool can_have_no_code(const struct bpf_insn *insn)
+{
+	return (insn->code == (BPF_ALU64 | BPF_MOV | BPF_X) && insn->dst_reg == insn->src_reg) ||
+	       insn->code == (BPF_ALU | BPF_END | BPF_FROM_LE) ||
+	       insn->code == (BPF_JMP | BPF_JA) || insn->code == (BPF_JMP32 | BPF_JA);
+}
+
+/* Addresses in jited_line_info have to grow, so each line needs some code */
+static void find_whole_lines(const struct bpf_prog *prog, unsigned long *whole)
+{
+	const struct bpf_line_info *linfo = prog->aux->linfo;
+	u32 i, off;
+
+	for (i = prog->aux->linfo_idx; i + 1 < prog->aux->nr_linfo; i++) {
+		off = linfo[i].insn_off - prog->aux->subprog_start;
+		if (off + 1 >= prog->len)
+			break;
+		if (linfo[i + 1].insn_off == linfo[i].insn_off + 1 ||
+		    can_have_no_code(&prog->insnsi[off + 1]))
+			__set_bit(off, whole);
+	}
+}
+
+static bool is_zext(const struct bpf_insn *insn, u32 reg)
+{
+	return insn->code == (BPF_ALU | BPF_MOV | BPF_X) && !insn->off &&
+	       insn->dst_reg == reg && insn->src_reg == reg;
+}
+
+/* Does @insn leave the upper half of dst_reg clear? */
+static bool clears_upper_half(const struct bpf_insn *insn)
+{
+	switch (insn->code) {
+	case BPF_ALU64 | BPF_MOV | BPF_K:
+	case BPF_ALU64 | BPF_AND | BPF_K:
+		return insn->imm >= 0;
+	case BPF_LDX | BPF_PROBE_MEM32 | BPF_B:
+	case BPF_LDX | BPF_PROBE_MEM32 | BPF_H:
+	case BPF_LDX | BPF_PROBE_MEM32 | BPF_W:
+	case BPF_LDX | BPF_MEM | BPF_B:
+	case BPF_LDX | BPF_MEM | BPF_H:
+	case BPF_LDX | BPF_MEM | BPF_W:
+		return insn->src_reg != BPF_REG_PARAMS;
+	}
+	if (BPF_CLASS(insn->code) != BPF_ALU)
+		return false;
+	switch (BPF_OP(insn->code)) {
+	case BPF_ADD:
+	case BPF_SUB:
+	case BPF_AND:
+	case BPF_OR:
+	case BPF_XOR:
+	case BPF_MOV:
+		return true;
+	}
+	return false;
+}
+
+/* The code of @alu is right in front of @jmp, which compares with 0. Are the flags good for it? */
+static bool has_set_flags(const struct bpf_insn *alu, const struct bpf_insn *jmp, u32 jmp_op)
+{
+	bool same_size = (BPF_CLASS(alu->code) == BPF_ALU64) == (BPF_CLASS(jmp->code) == BPF_JMP);
+	u8 op = BPF_OP(alu->code);
+
+	if ((BPF_CLASS(alu->code) != BPF_ALU && BPF_CLASS(alu->code) != BPF_ALU64) ||
+	    (op != BPF_ADD && op != BPF_SUB && op != BPF_AND && op != BPF_OR && op != BPF_XOR) ||
+	    alu->dst_reg != jmp->dst_reg)
+		return false;
+	/* movzx, not */
+	if (BPF_SRC(alu->code) == BPF_K &&
+	    ((op == BPF_AND && (alu->imm == 0xff || alu->imm == 0xffff)) ||
+	     (op == BPF_XOR && alu->imm == -1)))
+		return false;
+	if (jmp_op == BPF_JEQ || jmp_op == BPF_JNE)
+		return same_size || clears_upper_half(alu);
+	return (jmp_op == BPF_JSLT || jmp_op == BPF_JSGE) && same_size;
+}
+
+/*
+ * One x86 insn for @insn and those behind it, when nothing jumps in between.
+ * Returns how many BPF insns it stands for, or 0.
+ */
+static int emit_fused(u8 **pprog, const struct bpf_insn *insn, int i, const struct jit_context *ctx)
+{
+	const struct bpf_insn *next = insn + 1;
+	u32 dst = insn->dst_reg, src = insn->src_reg, index;
+	u8 *prog = *pprog;
+	bool is64;
+
+	if (test_bit(i + 1, ctx->jmp_target) || test_bit(i + 1, ctx->whole_line) ||
+	    next->dst_reg != dst)
+		return 0;
+
+	if (IS_ENABLED(CONFIG_SMP) && insn->code == (BPF_ALU64 | BPF_MOV | BPF_K) &&
+	    insn_is_mov_percpu_addr(next) && next->src_reg == dst &&
+	    !test_bit(i + 2, ctx->jmp_target) && next[1].dst_reg == dst &&
+	    next[1].src_reg == dst && !next[1].off &&
+	    (next[1].code == (BPF_LDX | BPF_MEM | BPF_W) ||
+	     next[1].code == (BPF_LDX | BPF_MEM | BPF_DW))) {
+		/* mov dst, gs:[imm] */
+		EMIT1(0x65);
+		maybe_emit_mod(&prog, BPF_REG_0, dst, BPF_SIZE(next[1].code) == BPF_DW);
+		EMIT3_off32(0x8B, add_2reg(0x04, BPF_REG_0, dst), 0x25, insn->imm);
+		*pprog = prog;
+		return 3;
+	}
+
+	is64 = BPF_CLASS(next->code) == BPF_ALU64;
+	if (insn->off || dst == src || BPF_OP(next->code) != BPF_ADD ||
+	    (!is64 && BPF_CLASS(next->code) != BPF_ALU) ||
+	    (insn->code != (BPF_ALU64 | BPF_MOV | BPF_X) &&
+	     (insn->code != (BPF_ALU | BPF_MOV | BPF_X) || is64)))
+		return 0;
+
+	if (BPF_SRC(next->code) == BPF_K) {
+		/* lea dst, [src + imm] */
+		maybe_emit_mod(&prog, src, dst, is64);
+		EMIT1(0x8D);
+		emit_insn_suffix(&prog, src, dst, next->imm);
+	} else {
+		/* lea dst, [src + index] */
+		index = next->src_reg == dst ? src : next->src_reg;
+		if (base_needs_disp(src))
+			swap(src, index);
+		if (is64 || is_ereg(dst) || is_ereg(src) || is_ereg(index))
+			EMIT1(add_3mod(is64 ? 0x48 : 0x40, src, dst, index));
+		EMIT1(0x8D);
+		emit_insn_suffix_SIB(&prog, src, dst, index, 0, 0);
+	}
+	*pprog = prog;
+	return 2;
+}
+
 /* R11 as a temporary. The JIT fails if insn_preserves_r11() is true for the insn. */
 #define AUX_REG ({ r11_used = true; X86_REG_R11; })
 
@@ -2756,6 +2910,7 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 	bool arena_sp = bpf_prog->aux->arena_stack_size;
 	/* it has to be saved around calls of helpers and kfuncs */
 	bool arena_sp_save = arena_sp && calls_clobber_arena_sp(bpf_prog);
+	const struct bpf_insn *prev = NULL;
 	s32 arena_sp_off = 0;
 	/* the bytes emitted after the native call of the last call insn */
 	u8 after_call[sizeof_field(struct jit_landing, code)], *ret_addr;
@@ -2912,8 +3067,10 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 		u8 *func;
 		int nops;
 		u32 jmp_op = BPF_OP(insn->code);
+		bool has_flags = false;
 		u32 fixup_flags;
 		s32 cmp_imm;
+		int fused;
 
 		if (priv_frame_ptr) {
 			if (src_reg == BPF_REG_FP)
@@ -2941,6 +3098,18 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 		fixup_flags = bpf_insn_fault_unwinds(env, bpf_prog, i - 1) ?
 			      FIXUP_ARENA_UNWINDS : 0;
 
+		/* prev is what has run right before insn */
+		if (test_bit(i - 1, ctx->jmp_target))
+			prev = NULL;
+
+		fused = priv_frame_ptr ? 0 : emit_fused(&prog, insn, i - 1, ctx);
+		if (fused) {
+			for (; --fused; insn++)
+				addrs[i++] = proglen + (prog - temp);
+			prev = NULL;
+			goto emitted;
+		}
+
 		switch (insn->code) {
 			/* ALU */
 		case BPF_ALU | BPF_ADD | BPF_X:
@@ -2988,6 +3157,13 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 			}
 			fallthrough;
 		case BPF_ALU | BPF_MOV | BPF_X:
+			if (prev && is_zext(insn, prev->dst_reg) &&
+			    !test_bit(i - 1, ctx->whole_line) &&
+			    (clears_upper_half(prev) ||
+			     prev->code == (BPF_LDX | BPF_PROBE_MEM32 | BPF_DW))) {
+				prev = NULL;
+				goto emitted;
+			}
 			if (insn->off == 0)
 				emit_mov_reg(&prog,
 					     BPF_CLASS(insn->code) == BPF_ALU64,
@@ -3390,6 +3566,10 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 			if (BPF_CLASS(insn->code) == BPF_LDX) {
 				if (BPF_MODE(insn->code) == BPF_PROBE_MEM32SX)
 					emit_ldsx_r12(&prog, BPF_SIZE(insn->code), dst_reg, src_reg, insn->off);
+				else if (BPF_SIZE(insn->code) == BPF_DW &&
+					 !test_bit(i, ctx->jmp_target) &&
+					 is_zext(insn + 1, dst_reg))
+					emit_ldx_r12(&prog, BPF_W, dst_reg, src_reg, insn->off);
 				else
 					emit_ldx_r12(&prog, BPF_SIZE(insn->code), dst_reg, src_reg, insn->off);
 			} else {
@@ -4019,6 +4199,11 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 			cmp_imm = imm32;
 			adjust_cmp_imm(&jmp_op, &cmp_imm);
 
+			if (cmp_imm == 0 && prev && has_set_flags(prev, insn, jmp_op)) {
+				has_flags = true;
+				goto emit_cond_jmp;
+			}
+
 			/* test dst_reg, dst_reg to save one extra byte */
 			if (cmp_imm == 0) {
 				maybe_emit_mod(&prog, dst_reg, dst_reg,
@@ -4069,11 +4254,11 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 				break;
 			case BPF_JSLT:
 				/* Signed '<', LT in x86 */
-				jmp_cond = X86_JL;
+				jmp_cond = has_flags ? X86_JS : X86_JL;
 				break;
 			case BPF_JSGE:
 				/* Signed '>=', GE in x86 */
-				jmp_cond = X86_JGE;
+				jmp_cond = has_flags ? X86_JNS : X86_JGE;
 				break;
 			case BPF_JSLE:
 				/* Signed '<=', LE in x86 */
@@ -4228,7 +4413,8 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 			pr_err("bpf_jit: unknown opcode %02x\n", insn->code);
 			return -EINVAL;
 		}
-
+		prev = insn;
+emitted:
 		if (WARN_ON_ONCE(has_may_goto && r11_used &&
 				 insn_preserves_r11(bpf_prog, insn)))
 			return -EFAULT;
@@ -5363,7 +5549,8 @@ struct bpf_prog *bpf_int_jit_compile(struct bpf_verifier_env *env, struct bpf_pr
 	}
 
 	addrs = kvmalloc_objs(*addrs, prog->len + 1);
-	if (!addrs)
+	ctx.jmp_target = kvzalloc_objs(*ctx.jmp_target, 2 * BITS_TO_LONGS(prog->len + 1));
+	if (!addrs || !ctx.jmp_target)
 		goto out_addrs;
 	for (i = 0; i < prog->len; i++)
 		ctx.max_landings += bpf_is_pad_goto(&prog->insnsi[i]) ||
@@ -5373,6 +5560,9 @@ struct bpf_prog *bpf_int_jit_compile(struct bpf_verifier_env *env, struct bpf_pr
 		if (!ctx.landings)
 			goto out_addrs;
 	}
+	ctx.whole_line = ctx.jmp_target + BITS_TO_LONGS(prog->len + 1);
+	find_jmp_targets(env, prog, ctx.jmp_target);
+	find_whole_lines(prog, ctx.whole_line);
 
 	/*
 	 * Before first pass, make a rough estimation of addrs[]
@@ -5503,6 +5693,7 @@ struct bpf_prog *bpf_int_jit_compile(struct bpf_verifier_env *env, struct bpf_pr
 		if (image)
 			bpf_prog_fill_jited_linfo(prog, addrs + 1);
 out_addrs:
+		kvfree(ctx.jmp_target);
 		kvfree(addrs);
 		kvfree(ctx.landings);
 		if (!image && priv_stack_ptr) {
@@ -5608,6 +5799,7 @@ void bpf_jit_free(struct bpf_prog *prog)
 		if (jit_data) {
 			bpf_jit_binary_pack_finalize(jit_data->header,
 						     jit_data->rw_header);
+			kvfree(jit_data->ctx.jmp_target);
 			kvfree(jit_data->addrs);
 			kvfree(jit_data->ctx.landings);
 			kfree(jit_data);
diff --git a/tools/testing/selftests/bpf/prog_tests/verifier.c b/tools/testing/selftests/bpf/prog_tests/verifier.c
index f6bc573886b4..c9645cfb5a7f 100644
--- a/tools/testing/selftests/bpf/prog_tests/verifier.c
+++ b/tools/testing/selftests/bpf/prog_tests/verifier.c
@@ -1,5 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-only
 
+#include <sys/utsname.h>
 #include <test_progs.h>
 
 #include "arena_kfunc.skel.h"
@@ -293,6 +294,33 @@ void test_verifier_int_ptr(void)              { RUN(verifier_int_ptr); }
 void test_verifier_iterating_callbacks(void)  { RUN(verifier_iterating_callbacks); }
 void test_verifier_jeq_infer_not_null(void)   { RUN(verifier_jeq_infer_not_null); }
 void test_verifier_jit_convergence(void)      { RUN(verifier_jit_convergence); }
+/* Blinding changes the jited insns that the tests compare, and other tests set the sysctl */
+static void run_not_blinded(const char *skel_name, skel_elf_bytes_fn elf_bytes_factory)
+{
+	const char *harden = "/proc/sys/net/core/bpf_jit_harden";
+	char old[16] = {};
+
+	if (!is_jit_enabled()) {
+		test__skip();
+		return;
+	}
+	if (sysctl_set_or_fail(harden, old, "0"))
+		return;
+	run_tests_aux(skel_name, elf_bytes_factory, NULL);
+	sysctl_set_or_fail(harden, NULL, old);
+}
+
+void serial_test_verifier_jit_inline(void)
+{
+	struct utsname uts;
+
+	/* no per-cpu variables */
+	if (!uname(&uts) && !strstr(uts.version, "SMP"))
+		test__skip();
+	else
+		run_not_blinded("verifier_jit_inline", verifier_jit_inline__elf_bytes);
+}
+
 void test_verifier_jumps_ahead(void)          { RUN(verifier_jumps_ahead); }
 void test_verifier_kfunc_packet_access(void)  { RUN_TESTS(verifier_kfunc_packet_access); }
 void test_verifier_kfunc_uninit(void)         { RUN_TESTS(verifier_kfunc_uninit); }
@@ -401,7 +429,6 @@ void test_verifier_lsm(void)                  { RUN(verifier_lsm); }
 void test_verifier_lsm_init_xattr(void)       { RUN(verifier_lsm_init_xattr); }
 void test_irq(void)			      { RUN(irq); }
 void test_verifier_mtu(void)		      { RUN(verifier_mtu); }
-void test_verifier_jit_inline(void)               { RUN(verifier_jit_inline); }
 void test_verifier_ctx_ptr_param(void)       { RUN(verifier_ctx_ptr_param); }
 void test_verifier_zext(void)                 { RUN_TESTS(verifier_zext); }
 
diff --git a/tools/testing/selftests/bpf/progs/verifier_jit_inline.c b/tools/testing/selftests/bpf/progs/verifier_jit_inline.c
index 5b92da2ab75c..eed58e34c255 100644
--- a/tools/testing/selftests/bpf/progs/verifier_jit_inline.c
+++ b/tools/testing/selftests/bpf/progs/verifier_jit_inline.c
@@ -7,7 +7,7 @@
 SEC("fentry/bpf_fentry_test1")
 __success __retval(0)
 __arch_x86_64
-__jited("	addq	%gs:{{.*}}, %rax")
+__jited("	movq	%gs:{{.*}}, %rax")
 __arch_arm64
 __jited("	mrs	x8, SP_EL0")
 __arch_riscv64
@@ -23,6 +23,8 @@ int inline_bpf_get_current_task(void)
 
 SEC("fentry/bpf_fentry_test2")
 __success __retval(0)
+__arch_x86_64
+__jited("	movl	%gs:{{.*}}, %eax")
 __arch_loongarch
 __jited("	ld.wu	$a5, $tp, 16")
 int inline_bpf_get_smp_processor_id(void)

