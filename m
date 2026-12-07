Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9FEA606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 03:05:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZERxmYNX;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vDsYUjGJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NU5KwcrZfKN7QzoMRGmgS1Prb8AEUIunxCSHVhLMdL4=; b=ZERxmYNX7OB4Ff
	cdvMTd6Iu780uicDB3hNZage+bSImdzoiY0gkZc+ixSS4OvdQGVku88zQk/U/JHsnksqsvSAKbPbS
	r6xshC93rL1KWBxCBU+J4+U5v7zAJpFopg00MB4cdJAZe0uJOhHMxQAZMuSF/Bnm1matmGVJQJqJx
	27u2BEIRqCWULNeznlfsDdWt4alU/7sUFel6xh46uKuO9JoCP/F2p/n1G92XJYBzd8q7MjqmL4BLC
	yopct/scfs16xUdSc+JujIgWvkkurcjpDrrkZWtdsVGFyNUtGEPigkHkpMEEbLYd2pQrU/kA/G6o7
	lo3rsiPNIeSOJcICJCsw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaP2V-00000004VX7-273Y;
	Mon, 07 Dec 2026 03:05:19 +0000
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaP2S-00000004VTx-0JLK
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 03:05:17 +0000
Received: by mail-pf1-x433.google.com with SMTP id d2e1a72fcca58-8e0fb8ca55aso318936b3a.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 19:05:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796612715; x=1797217515; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NU5KwcrZfKN7QzoMRGmgS1Prb8AEUIunxCSHVhLMdL4=;
        b=vDsYUjGJL+TjE6tyZEqD0vzftfZp6EY310qJL34fPho2SzsTdU9BgCIYV/fB7cAZn5
         W2Z/hZC1WX6APC4Axubs1URgPv9GYeZsDQqe2c7nfsbozzDIsOOXlVVOSb29JlqMggoW
         yXljVv4uhMuo33KrwPS+aicjOnEP+5obKb06cFDLUK+Zm7pGuMwzsk4AHxdCsoIooepo
         HBNNwXjaP6OhCupWpI0LfxGEtpdgNYv933WtOSsHaEUeQkLuua7rQRkrGXfNCFewhqv0
         iqpKG7eRDWBP+D19QDAu1GYTNywiIzuLEw7ruXw67Km2G1Ne9KwyqehSsAsfFSKpr+2h
         YtCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612715; x=1797217515;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NU5KwcrZfKN7QzoMRGmgS1Prb8AEUIunxCSHVhLMdL4=;
        b=XHFrtNT4dWs+b30YGcgIhR3Sb5Kppj9sf2KJQyz7SR+wyR1hgJJZVTbjBQ7RDiPDkv
         1j1FXFLoarEqyWRDLOeoNl61poevaNUME56NG+hg5pdjtZcRjibQcQt1ccemEmLG0W1J
         OZIFmGfVKxR3ME4JpIQen8ci+DToUAi/LK/oVJEyAU3XocJv5iAF67iwtW3gIzMoqw17
         sqOGtIGfLAvOyPqurUDld0Hl6+ydx+2Z02887Kzea+Dd4zQmXg0VsAljxNA8Y7dzraPU
         1xEiX/le7SmVGQfIYWgZ+ScVwGvp0FDFGgwI75NwMpHmcAejT5CN30s+F/2tJW9RpEIe
         ZFTg==
X-Forwarded-Encrypted: i=1; AL+hErFejzr+HJTy/M6LAHJbz3ebPBR5tpZY/7AusNnePT8wcViaqhulwTrFNmgWzlpml5C+Hy2gTy876souMVB/AG2b@lists.infradead.org
X-Gm-Message-State: APuU4Z93/ngjtU+Qft9uxMcSaMVDgPqEwyvDZk8rGlYsEFKi0tzNLv86
	YPGAPSKOKyq6F57kdZ0GVEKxGqg09VDYQm9fjxhffLTyZTjDAGj70F4W
X-Gm-Gg: AZFdTZeMPl62kky0uEdv8mSGRzxwGKozRv8ADoRoOfhARU5Espt8o74dsM0Uerh2mrS
	iZ8wimtKloMS5+F6i1wInBHlMUNVgjfCgvrZP3iCKVfYuzTaJeaOaETzP974QyV+yrOuNb1yG4i
	7aoLb/7RrjkcYx+g0m2BkSDbqMekxhndg6O6XoXIcX8knGwcWzf93Py3i6T83L1JeYO28jzm0BU
	857Ogeq0wB6sbYLiYxem3oPfbet0X7Jp4q1VWRfx6D482MIbR3MAz0rz9dkKjmWdJYzdQEhRqma
	v+wg1N19z2wHMvjVyFk8mfdpWld0qeEtnjqexmvUkkvLQ4aK5JbLKmQxUG0QpIfDjUMiJ89TPMP
	zDBk4cPw0IegZZBlHEV6sTpiiXojxA4LETYzxEAqf3vzaj8eDMW9qPZ65ckVqbUPPGCVyRzh6bk
	sU7uFiOR2Iz/UinQWAf6k/Qk/f13kkmzYYNaTdMuyh0L9cZiQS5v9yfbNpbZoBolVWMhxOOJti5
	kfxormiUSXuS+ctXWXwxUHFR4wuFqAatQeu5uD20jvP6kaZwAWGc5WL5BAe3YD5R2NnreoZPr50
	7kK4PYdx1LjuzOwBZ/rrSvVZf5WdaLH2V6/kU/LTnXySG88pyPgxtO79uKcNJijAF0r3h/tMd+k
	xoEapp02B+98m3H3ATjrZdnalAkvNxbfjGpIjZY2tMGkVwtm8alHQFwhGQvMsIzuMimb7OY1jxA
	==
X-Received: by 2002:a05:6a00:4199:b0:87c:9094:b72d with SMTP id d2e1a72fcca58-8de2a69a4f2mr7897496b3a.6.1796612714772;
        Sun, 06 Dec 2026 19:05:14 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.253])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de134963easm4898140b3a.48.2026.12.06.19.05.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:05:14 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	puranjay@kernel.org,
	xukuohai@huaweicloud.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH bpf-next 3/7] bpf, x86: Turn calls in tail position into jumps
Date: Mon,  7 Dec 2026 03:04:50 +0000
Message-ID: <20261207030454.1522917-4-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207030454.1522917-1-alexei.starovoitov@gmail.com>
References: <20261207030454.1522917-1-alexei.starovoitov@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_190516_148085_D7805F4B 
X-CRM114-Status: GOOD (  23.41  )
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

  static __noinline int foo(int x)
  {
          return bar(x + 1);
  }

foo() has nothing to do after bar() returns, but its frame stays on the
stack, and bar() returns through it. Do what compilers do and emit a
sibling call: run the epilogue of foo() and jump to bar(). Then bar()
returns to the caller of foo().

It's done when the frame of foo() is not needed by bar():

- foo() is direct_calls_only and cannot reach a tail call.
- foo() doesn't let the address of its stack escape.
- There are no stack arguments, no private stack, no stack in arena and
  no recursion check.
- bar() has no unwind_exit. It finds the landing pad by its return
  address, which would be the one of the caller of foo().
- bar() can be cancelled only if the landing pad of foo() is empty.
- The state of may_goto doesn't have to be reloaded after the call.

The main program keeps its calls, because streams look for its frame.
foo() is not in the stack trace of bar(), as in C.

A chain of calls on Icelake, in ns:

  calls    before   after
      8        15      11
     24        96      34
     40       224      56

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 arch/x86/net/bpf_jit_comp.c | 55 +++++++++++++++++++++++++++++++++++++
 include/linux/filter.h      | 10 +++++++
 2 files changed, 65 insertions(+)

diff --git a/arch/x86/net/bpf_jit_comp.c b/arch/x86/net/bpf_jit_comp.c
index 4dfdde673e54..d990abbc77be 100644
--- a/arch/x86/net/bpf_jit_comp.c
+++ b/arch/x86/net/bpf_jit_comp.c
@@ -2690,6 +2690,37 @@ static int emit_may_goto_slowpath(u8 *code, u8 *ip, u8 *next_ip)
 	return prog - code;
 }
 
+/*
+ * Can a function that is called get the address of something in the frame?
+ * The check of a recursive subprog has r10 as an operand too, see emit_stack_check().
+ */
+static bool frame_escapes(const struct bpf_prog *prog)
+{
+	const struct bpf_insn *insn = prog->insnsi;
+	int i;
+
+	for (i = 0; i < prog->len; i++, insn++)
+		if (insn->src_reg == BPF_REG_FP && BPF_CLASS(insn->code) != BPF_LDX)
+			return true;
+	return false;
+}
+
+/* Is exit all that is left to do at insn @i? A call that doesn't return can be the last insn. */
+static bool leads_to_exit(const struct bpf_prog *prog, int i)
+{
+	const struct bpf_insn *insn = &prog->insnsi[i];
+
+	if (i == prog->len)
+		return false;
+	if (bpf_is_cancel_goto(insn) && bpf_pad_is_empty(insn))
+		insn++;
+	if (insn->code == (BPF_JMP | BPF_JA))
+		insn += insn->off + 1;
+	else if (insn->code == (BPF_JMP32 | BPF_JA))
+		insn += insn->imm + 1;
+	return insn->code == (BPF_JMP | BPF_EXIT) && !insn->src_reg;
+}
+
 /* R11 as a temporary. The JIT fails if insn_preserves_r11() is true for the insn. */
 #define AUX_REG ({ r11_used = true; X86_REG_R11; })
 
@@ -2729,6 +2760,7 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 	int after_call_len = 0, after_call_cancel_len = 0;
 	/* the number of landings in this pass, and their size in bytes so far */
 	int nr_landings = 0, tail = 0;
+	bool sibling_calls;
 	int err;
 
 	stack_depth = bpf_prog->aux->stack_depth;
@@ -2851,6 +2883,10 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 	if (r11_off && !bpf_prog->aux->may_goto_in_reg)
 		emit_stx(&prog, BPF_DW, BPF_REG_FP, X86_REG_R11, r11_off);
 
+	/* Only callee-saved regs are below the frame, and the callee needs nothing from it */
+	sibling_calls = bpf_prog->aux->direct_calls_only && !tail_call_reachable && !arena_sp &&
+			!priv_frame_ptr && !outgoing_rsp && !frame_escapes(bpf_prog);
+
 	ilen = prog - temp;
 	if (rw_image)
 		memcpy(rw_image + proglen, temp, ilen);
@@ -3675,6 +3711,25 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 			if (err)
 				return err;
 			func = (u8 *)addr;
+			/* A mispredicted unwind_exit must not find the pad of our caller */
+			if (src_reg == BPF_PSEUDO_CALL && sibling_calls &&
+			    !env->subprog_info[imm32].can_unwind && leads_to_exit(bpf_prog, i) &&
+			    !call_needs_may_goto_fill(bpf_prog, insn)) {
+				u8 *start = prog;
+
+				/*
+				 * It returns to our caller. That is BPF code, rbp is its frame
+				 * at the jump: an unwinder misses nothing but its name.
+				 */
+				if (r11_off && !bpf_prog->aux->may_goto_in_reg)
+					emit_ldx(&prog, BPF_DW, X86_REG_R11, BPF_REG_FP, r11_off);
+				pop_callee_regs(&prog, callee_regs_used);
+				EMIT1(0xC9);         /* leave */
+				if (emit_jump(&prog, func, ip + (prog - start)))
+					return -EINVAL;
+				after_call_len = after_call_cancel_len = 0;
+				break;
+			}
 			if (src_reg == BPF_PSEUDO_CALL && tail_call_reachable) {
 				u8 *tcc_load = prog;
 
diff --git a/include/linux/filter.h b/include/linux/filter.h
index 05ddcb0b9391..e7395cf00e6f 100644
--- a/include/linux/filter.h
+++ b/include/linux/filter.h
@@ -405,6 +405,16 @@ static inline bool bpf_is_pad_goto(const struct bpf_insn *insn)
 	return bpf_is_unwind_goto(insn) || bpf_is_cancel_goto(insn);
 }
 
+/* The pad of @cancel_goto releases nothing, so the callee can leave to the pad of our caller */
+static inline bool bpf_pad_is_empty(const struct bpf_insn *cancel_goto)
+{
+	const struct bpf_insn *insn = cancel_goto + 1 + cancel_goto->imm;
+
+	while (insn->code == (BPF_ALU64 | BPF_MOV | BPF_K))
+		insn++;
+	return bpf_is_cancel_exit(insn);
+}
+
 /* The caller of the main prog cannot tell unwind_exit or cancel_exit from exit */
 static inline bool bpf_prog_can_unwind(const struct bpf_prog *prog)
 {

