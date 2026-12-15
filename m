Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65744606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 10:48:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hkQ3RfNU;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y3gMNzl4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=7vdDufq0rc5+zQXAeoezTqPNXTioNez0esBLGaR6TgY=; b=hkQ3RfNUg/g2FMFnMDwY+ttnWz
	KO+WpjBObXvbyePxfMxq1vRqDsnKMJdKHox/LD8C2RPinzdd7XMdV4M/sSQYDiAmhEO+joeB6cdbK
	Vu17bXDA/2sSzM+sDFdvJ1u7GsmukawEXexnE8i+PdPD+Gu4e+MYv9UjneO1KfZ5CWrM/6SUqddhB
	LhpsDkbDfsTDAgwAKQxmGKDzRPULe+lpzF+lS3Qa7hMBeadu1emW4xxcTMJXHawRNA6NnipcvPV1I
	sI2Fuw0EdXj47T6hel/rodvQNH/iW2Z25HkoXyxXBvnlW3M4qB9hBVe2M8hI4oexKEOVGPTSo+8f7
	IODjtA8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ5K-0000000AFja-09mX;
	Tue, 15 Dec 2026 10:48:42 +0000
Received: from mail-lf1-x12f.google.com ([2a00:1450:4864:20::12f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ5G-0000000AFiR-3B2h
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 10:48:40 +0000
Received: by mail-lf1-x12f.google.com with SMTP id 2adb3069b0e04-5c39dfe8f97so480565e87.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 02:48:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331716; x=1797936516; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7vdDufq0rc5+zQXAeoezTqPNXTioNez0esBLGaR6TgY=;
        b=y3gMNzl4NJo4H82Fdbh/oTJPwtlYZuoCqOxJZA0+49hwWKjDX5WTkPKDzF5YGR7XWm
         bGkv5i2CPLelQhcu/pppiztxErT/NbiyvTJCBnIMGgOTdSLB0FphrGZahCptXRTwoJiL
         Un1/jg1I8DAPI4pGK1lvUEd+MJsovnQZD3dXZy5tmXlGPvpDa/ZqkGsBiEsR/6b5Rky2
         RqqVsquaUD9yUBk/WhF/1QVRzq8fe71tQxL+BKAdWlS7rccD6U4hpZTUeNMdLuiH6UCC
         u+7/HMVm6oBpF3PL+oUEJuRO38Oa6XmuiTb3ESLjZ0/iGnfwS4tpTyjmzErkherqhckI
         x7dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331717; x=1797936517;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7vdDufq0rc5+zQXAeoezTqPNXTioNez0esBLGaR6TgY=;
        b=zBDR564nx8R8EeBT2SC8oHNGt1j6Bjx4tjsYswMAGo7SgOOXUPyrarevIa+PxwXiYS
         kmUOlH+lnGvTgxV0Amcgd+cMS3p9HKAlb/O/arcuJJ3R2RrfXywyUHyXPJ7EjNmHjsYl
         gyK5AFQGT683CEQ/ZmwGDKw9EMkOopUWujUnuBBjZRqzeVoOvplW5JU0ehl+Z3CCugn5
         7DcTxMz5r3i+DWR8vRDXnxvD3p/dzkTYBYniUU1xNRrF0SiRwyWNZeVYmzrAoVAhJGYD
         gb85922orz6Xnu8/EJlhAanbDfJwJhXyLsVxOg3bCVtLGhRxen8hrZhrxtG/lnThxmTD
         QYjA==
X-Forwarded-Encrypted: i=1; AL+hErF4YudhmD27+l0kTVSyrAlps8nyWaTl12s0jWQwmCpWXAeEw+xWw+rR5O8yWfRx8Pb+NNCXz/TgLlqPb0hAVTo6@lists.infradead.org
X-Gm-Message-State: AB4q+uFv5fqq13T/tPv6k/ekfFW+gIMJxJDq1KgaVnrzCdpaw9duY+9M
	ngUeGvCIgWzVPP3UtdqW4/ZBA0pqHEUJ0GOHxY76CXVzrSdTyEmXp1cM
X-Gm-Gg: AZFdTZdu3tV3wnyYM/SHs87y/dKJCAUWjR8xuNkX9EpUk2WIZ0sZnfp6e23lZHs9VBK
	klEKzOcpGa4FLP3xtVyOQDrKjD6PfAXvuK+hi0825/CGasxyxsccdfBAgfRsBSDnxs5c8YgHF9j
	JcJ/00rqylmbekD6+jkEPP4kIuE+Isy/A7MoSGIYV/iUsSyspfDpLfRDjGqv5RnYICwf3kXSOG2
	ReD/iJaerGnjziLJu+I1E/zJBenj9USBRzyXfVB+I5fiUL9V8gv56a8OTdKjUDfuoS67dDxprAr
	7DRlxp2X9FB8+OO8Rjm8GtccdKTXRrewNFYRSfiQn11te8oc4abWUL7TEDeyk9LlRUk0Bv+gqw5
	u+bnDw+HCRrnX8O4upZHHbYtKP+gBQidgjdTjhXafS5Qrr/K8Gs6W0fvvqdk7vjlVyLlbTwwoGb
	gPEEoZkrMGP/DEf5FoHCbW6ONwJT5OXLZcDYJQfSkCPxvT7uFTz75QdSPm+lbbWTLskTtyApCQU
	77iYzp1Y4aL7w/wc1+dqjGzW2eENIV6X31Fz4jN5s47YaH2kwQAGjDbXjD+SBHbxh45vl7gbBu0
	H9scqeWqT7f+fhXgR5QXyT0lImzxsjU7CDKXwqzYcbjn2b7X2i9E/8n+ZinpQv5sLD1WTxW+WT4
	jVeE8g2uOCCfU0WLeN0EwXw==
X-Received: by 2002:a05:6512:3b1e:b0:5c5:4010:1233 with SMTP id 2adb3069b0e04-5c540101372mr553320e87.64.1797331716364;
        Tue, 15 Dec 2026 02:48:36 -0800 (PST)
Received: from localhost.localdomain (nat-239-161.ksat.no. [192.146.239.161])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f2a07sm372237e87.28.2026.12.15.02.48.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 02:48:36 -0800 (PST)
From: Odin Bjerke <od.bjerke@gmail.com>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Odin Bjerke <od.bjerke@gmail.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Mark Brown <broonie@kernel.org>,
	Dave Martin <Dave.Martin@arm.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] arm64: probes: Reset BTYPE when simulating an instruction
Date: Tue, 15 Dec 2026 11:47:25 +0100
Message-ID: <20261215104727.74721-1-od.bjerke@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_024838_826335_499A1E9D 
X-CRM114-Status: GOOD (  15.61  )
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

A simulated instruction leaves PSTATE.BTYPE unchanged. If it was
reached by an indirect branch and passes control to a guarded page at
an instruction that isn't a landing pad, the task gets SIGILL. For
example, a uprobe on an empty atexit() handler in a program built
without BTI kills it in exit() if libc is built with BTI.

Reset BTYPE where the simulate_*() handlers set the PC, as
arm64_skip_faulting_instruction() has done since commit 0537c4cd71e3
("arm64: BTI: Reset BTYPE when skipping emulated instructions").
kprobes shares the handlers, but has no known trigger: with
CONFIG_ARM64_BTI_KERNEL, every indirect branch target is a BTI or
PACIxSP, which kprobes steps.

Fixes: 8ef8f360cf30 ("arm64: Basic Branch Target Identification support")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/all/20261214184053.7427-1-od.bjerke@gmail.com/
Signed-off-by: Odin Bjerke <od.bjerke@gmail.com>
---
Changes in v2 (v1 was the report, at the Link: above):
- Reset BTYPE in the handlers, not in arch_uprobe_skip_sstep(), so a
  failed GCS check leaves it (Sashiko).

Sashiko also asked [1] whether the BRK is taken instead of a Branch
Target exception. It is, as BRK is compatible with any BTYPE, so a
uprobe hides the exception whether the instruction is stepped (the XOL
slot isn't guarded) or simulated. Without this patch, the next
instruction raises it instead, also after legal branches.

[1] https://sashiko.dev/#/patchset/20261214184053.7427-1-od.bjerke@gmail.com?part=1

 arch/arm64/kernel/probes/simulate-insn.c | 29 ++++++++++++++++--------
 1 file changed, 20 insertions(+), 9 deletions(-)

diff --git a/arch/arm64/kernel/probes/simulate-insn.c b/arch/arm64/kernel/probes/simulate-insn.c
index 89fbeb32107e..8375c04d36e9 100644
--- a/arch/arm64/kernel/probes/simulate-insn.c
+++ b/arch/arm64/kernel/probes/simulate-insn.c
@@ -65,6 +65,17 @@ static inline int update_lr(struct pt_regs *regs, long addr)
 	return err;
 }
 
+/*
+ * Set the PC once the simulated instruction has completed, and reset
+ * PSTATE.BTYPE as executing it would have (BR and BLR would set it, which
+ * is not emulated).
+ */
+static inline void update_pc(struct pt_regs *regs, unsigned long pc)
+{
+	instruction_pointer_set(regs, pc);
+	regs->pstate &= ~PSR_BTYPE_MASK;
+}
+
 static bool __kprobes check_cbz(u32 opcode, struct pt_regs *regs)
 {
 	int xn = opcode & 0x1f;
@@ -115,7 +126,7 @@ simulate_adr_adrp(u32 opcode, long addr, struct pt_regs *regs)
 
 	set_x_reg(regs, xn, val);
 
-	instruction_pointer_set(regs, instruction_pointer(regs) + 4);
+	update_pc(regs, instruction_pointer(regs) + 4);
 }
 
 void __kprobes
@@ -127,7 +138,7 @@ simulate_b_bl(u32 opcode, long addr, struct pt_regs *regs)
 		if (update_lr(regs, addr + 4))
 			return;
 
-	instruction_pointer_set(regs, addr + disp);
+	update_pc(regs, addr + disp);
 }
 
 void __kprobes
@@ -138,7 +149,7 @@ simulate_b_cond(u32 opcode, long addr, struct pt_regs *regs)
 	if (aarch32_opcode_cond_checks[opcode & 0xf](regs->pstate & 0xffffffff))
 		disp = bcond_displacement(opcode);
 
-	instruction_pointer_set(regs, addr + disp);
+	update_pc(regs, addr + disp);
 }
 
 void __kprobes
@@ -151,7 +162,7 @@ simulate_br_blr(u32 opcode, long addr, struct pt_regs *regs)
 		if (update_lr(regs, addr + 4))
 			return;
 
-	instruction_pointer_set(regs, b_target);
+	update_pc(regs, b_target);
 }
 
 void __kprobes
@@ -169,7 +180,7 @@ simulate_ret(u32 opcode, long addr, struct pt_regs *regs)
 			return;
 		}
 	}
-	instruction_pointer_set(regs, r_target);
+	update_pc(regs, r_target);
 }
 
 void __kprobes
@@ -184,7 +195,7 @@ simulate_cbz_cbnz(u32 opcode, long addr, struct pt_regs *regs)
 		if (check_cbz(opcode, regs))
 			disp = cbz_displacement(opcode);
 	}
-	instruction_pointer_set(regs, addr + disp);
+	update_pc(regs, addr + disp);
 }
 
 void __kprobes
@@ -199,7 +210,7 @@ simulate_tbz_tbnz(u32 opcode, long addr, struct pt_regs *regs)
 		if (check_tbz(opcode, regs))
 			disp = tbz_displacement(opcode);
 	}
-	instruction_pointer_set(regs, addr + disp);
+	update_pc(regs, addr + disp);
 }
 
 void __kprobes
@@ -215,7 +226,7 @@ simulate_ldr_literal(u32 opcode, long addr, struct pt_regs *regs)
 	else			/* w0-w30 */
 		set_w_reg(regs, xn, READ_ONCE(*(u32 *)load_addr));
 
-	instruction_pointer_set(regs, instruction_pointer(regs) + 4);
+	update_pc(regs, instruction_pointer(regs) + 4);
 }
 
 void __kprobes
@@ -228,7 +239,7 @@ simulate_ldrsw_literal(u32 opcode, long addr, struct pt_regs *regs)
 
 	set_x_reg(regs, xn, READ_ONCE(*(s32 *)load_addr));
 
-	instruction_pointer_set(regs, instruction_pointer(regs) + 4);
+	update_pc(regs, instruction_pointer(regs) + 4);
 }
 
 void __kprobes

