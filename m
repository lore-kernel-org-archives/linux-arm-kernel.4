Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C718606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 01:54:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VIuDv+qX;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CQHxpv3J
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=c98xlx32r2d4/k8GZanYfk3pcfrg9PtV5eMOU02dA88=; b=VIuDv+qXQXom23
	Hn62Q3M32kwHDoaJH4Ij4zQ/IxW4vvcjyuVZy7YbSOYvMT5NwlGwgevDV2ORTQn2jWXba5VYECuW6
	JiDIgpkrYWVlvqIH3ITGZ2XgcJUW0LwTFCN/ZKORMvvQxn3kPx1dFcK1SXsW3VtS4+y3qb5XdTGet
	P/hP1ton0TiVBdTj8yMNDdfaa+qlbaqmY1DKNgyh0Z3qLWyJStgD/tUxhqAdsawyqkoyAl7NQyY8e
	1Jdb1gTK0rrVXb7iIVD/LrP+0fAijJ4nRR5Iv28pQwyCPYiSrNa/MazRKYQkM+TIO5XP6JqiiIanU
	gPr098F098kPgpqNTn1Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD4Q-00000006EgB-2pn8;
	Tue, 01 Dec 2026 01:54:14 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD3t-00000006DxV-0QBg
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 01:53:49 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso100154985e9.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 17:53:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090019; x=1796694819; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c98xlx32r2d4/k8GZanYfk3pcfrg9PtV5eMOU02dA88=;
        b=CQHxpv3JH5Lri0ZH54vBfjBX4oPgqdIFymuNC8DFz1pNIbzHbZd7lPWv88KcGY7RGm
         kGO0F0jWKcA1hDKxPYLF/fk82maD2hyBAgme7WHfEOwv0GpzwXgUcPUqoT8RcwOzONBx
         HwoLNHny1n1+fsQ7DyO/HslDiIJRax2qyOTl4vAnFfgXnCjMGP24UhWXFHvxZJvGzcnV
         Vqtwvn4GyaDtHMZ76DdUOSWgv725L1m7753qfqENUZWChi7hz1ib8bvu7GejfUdoHkmD
         a2JzMNMDjNB732JoiA5BOOa4WvHJ2ZduYCM4D2orCpbVFaHM64Wj8XCLMhZTnJ26jIoc
         j1JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090019; x=1796694819;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c98xlx32r2d4/k8GZanYfk3pcfrg9PtV5eMOU02dA88=;
        b=UkP3v5SLaAAbm+4xJroO9NWYIGskhdbBE/0fPJuuXx34V+TNx0HcyQh5f146XfqMPV
         8qV0IjQ47ATPr9x0Ov7oGFTcNGGqMHRMnl7FFoW/RiFYs/DSaiPMhEyIwudiLtLy4kaG
         3sTJsmaObyeJkYN7cV8cCC8I/clXs+eWeaxZGJ/EukLIourma7iW9kqd36a72AvlRXt3
         W5sguh5LLYV5SynsKQtBItbvL1kXexi1N6aNjpgTdKyizM7osw9yWyqZPntTESgoN50t
         MW9cLX4u+N4vidweP84mgZPOlM0x9Aye1v+fA1O/fE7Skhn/JW4CdV2Itsn13/rTAsuU
         3VTQ==
X-Gm-Message-State: APuU4Z8qSEsASFXBdnilA+KA9K8eW7TWWqyVhgSGBKmaOVASNYCHQJaP
	vfmDcbTqTV4qw90bLkbBuUK0qlnomO7A5nB71x0+42Ov4FGAd5irLLJelsz2vIdnoS06zlxW
X-Gm-Gg: AZFdTZegL/QbKFVic9cANJLr3yuCqPihamL23rbgzgXOS8USHDLlHbUghjpqpngC5R9
	KhPvdSsR4+vDBgI/Wb2iEjhZNNemdYg8BtpZSVn3GPYZLUma0cNnsP2OAOxPIjZt8sLS12ftOt7
	p5ue8ZyheyRFOLnsQhSOkTPb3aDsVGfWzJbcKEL4smRCEOeNLiBP/Jite6mzxlTL6IW189+CjHS
	Nc+7iygYf0kaTrt4G7d/SaT6/OgxkhrdDYzrseYw1I1QmPMxPpCGr4RrWI6WIG1XwPjwd244kYn
	pf6yG3VXATkdHEv41ws+VW53kTUDNGOOsIEkBeNw9VngyKoOgyyhfqjGzIAltndgGpjZx93/MnV
	wDGSJNG0bDLU5AwgtjDrPRwxtf7Qoc0q4z05ypV0+LbNNA/+m5Gs8zPjotn1iMZshSJEFMQgdY3
	9bsOT5N5hnPiMSqLqVCzFzIrOSl52hzrQlTfe/pY19rJbLJa2FUHomCQvLHdMt6B4Blc8H0xFxt
	Xl/lu3jVDgVNx9LLcKULmRvm8s50Z2/pk1/8IcoUAgwlszfURfkQa/P+OfHlV4nWiFOucmzOHPM
	yfoEckmZGF1AW3dNssKYFmPJBH0acVpeD9X6qb8yYsKugjSsEwLioSzBA7g=
X-Received: by 2002:a05:600c:45d4:b0:4bb:6994:abf0 with SMTP id 5b1f17b1804b1-4bb88817d91mr736008455e9.23.1796090019304;
        Mon, 30 Nov 2026 17:53:39 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.53.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:53:38 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Subject: [RFC PATCH v2 32/43] arm64: Patch TRAMP_VALIAS into instructions at boot
Date: Tue,  1 Dec 2026 01:52:04 +0000
Message-ID: <20261201015240.1017259-33-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_175341_210727_C222EB5F 
X-CRM114-Status: GOOD (  22.71  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ryan Roberts <ryan.roberts@arm.com>

TRAMP_VALIAS is the fixmap address of the entry trampoline, and with
boot-time page size selection it depends on PAGE_SIZE and so is not a
compile-time constant. The tramp_alias macro in entry.S and the Falkor
erratum 1003 TLB invalidation in the trampoline both encode it as
immediates in movz/movk instructions.

With CONFIG_ARM64_BOOT_TIME_PAGE_SIZE, wrap these instruction sequences
in alternative_cb and patch in the final value once the page size is
known. tramp_alias initially encodes the offset of the symbol within the
trampoline text; kpti_patch_tramp_alias() recovers that offset, adds
TRAMP_VALIAS and rewrites the two instructions as a movn/movk pair, as
the fixmap lies in the top 2GiB. qcom_erratum_1003_patch_tramp_tlbi()
fills in the three movk instructions that hold the address bits for the
TLBI. TRAMP_VALIAS is no longer exported through asm-offsets in this
configuration.

Builds without boot-time page size are unchanged.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit 30e1b94283a4ebe3ef362fd5a7befcc1cfe4ee9a)
---
 arch/arm64/kernel/asm-offsets.c |  2 +-
 arch/arm64/kernel/cpu_errata.c  | 53 +++++++++++++++++++++++++++++++++
 arch/arm64/kernel/entry.S       | 34 +++++++++++++++++++++
 arch/arm64/mm/mmu.c             | 50 +++++++++++++++++++++++++++++++
 4 files changed, 138 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kernel/asm-offsets.c b/arch/arm64/kernel/asm-offsets.c
index 9d603317eeb9..c7490746d760 100644
--- a/arch/arm64/kernel/asm-offsets.c
+++ b/arch/arm64/kernel/asm-offsets.c
@@ -153,7 +153,7 @@ int main(void)
   DEFINE(HIBERN_PBE_NEXT,	offsetof(struct pbe, next));
   DEFINE(ARM64_FTR_SYSVAL,	offsetof(struct arm64_ftr_reg, sys_val));
   BLANK();
-#ifdef CONFIG_UNMAP_KERNEL_AT_EL0
+#if defined(CONFIG_UNMAP_KERNEL_AT_EL0) && !defined(CONFIG_ARM64_BOOT_TIME_PAGE_SIZE)
   DEFINE(TRAMP_VALIAS,		TRAMP_VALIAS);
 #endif
 #ifdef CONFIG_ARM_SDE_INTERFACE
diff --git a/arch/arm64/kernel/cpu_errata.c b/arch/arm64/kernel/cpu_errata.c
index 0ded97d7cbec..6a7ae41c7147 100644
--- a/arch/arm64/kernel/cpu_errata.c
+++ b/arch/arm64/kernel/cpu_errata.c
@@ -507,6 +507,59 @@ static const struct arm64_cpu_capabilities qcom_erratum_1003_list[] = {
 	},
 	{},
 };
+
+#ifdef CONFIG_ARM64_BOOT_TIME_PAGE_SIZE
+/* Only called from assembly, silence sparse */
+void __init qcom_erratum_1003_patch_tramp_tlbi(struct alt_instr *alt,
+					       __le32 *origptr, __le32 *updptr,
+					       int nr_inst);
+
+void __init qcom_erratum_1003_patch_tramp_tlbi(struct alt_instr *alt,
+					       __le32 *origptr, __le32 *updptr,
+					       int nr_inst)
+{
+	u32 insn, rd;
+	u64 val;
+
+	/*
+	 * ASID already in rd[63:48]. Bottom 48 bits, vaddr for TRAMP_VALIAS,
+	 * are different per page size, so are patched in at boot. Need 3 movk
+	 * instructions to do that.
+	 */
+	BUG_ON(nr_inst != 3);
+
+	/* 2MB boundary containing the vectors, so we nobble the walk cache */
+	val = (TRAMP_VALIAS & ~(SZ_2M - 1)) >> 12;
+
+	/* Compute target register */
+	insn = le32_to_cpu(*origptr);
+	rd = aarch64_insn_decode_register(AARCH64_INSN_REGTYPE_RD, insn);
+
+	/* movk rd, #(val & 0xffff) */
+	insn = aarch64_insn_gen_movewide(rd,
+					 (u16)val,
+					 0,
+					 AARCH64_INSN_VARIANT_64BIT,
+					 AARCH64_INSN_MOVEWIDE_KEEP);
+	*updptr++ = cpu_to_le32(insn);
+
+	/* movk rd, #((val >> 16) & 0xffff), lsl #16 */
+	insn = aarch64_insn_gen_movewide(rd,
+					 (u16)(val >> 16),
+					 16,
+					 AARCH64_INSN_VARIANT_64BIT,
+					 AARCH64_INSN_MOVEWIDE_KEEP);
+	*updptr++ = cpu_to_le32(insn);
+
+	/* movk rd, #((val >> 32) & 0xffff), lsl #32 */
+	insn = aarch64_insn_gen_movewide(rd,
+					 (u16)(val >> 32),
+					 32,
+					 AARCH64_INSN_VARIANT_64BIT,
+					 AARCH64_INSN_MOVEWIDE_KEEP);
+	*updptr++ = cpu_to_le32(insn);
+}
+#endif /* CONFIG_ARM64_BOOT_TIME_PAGE_SIZE */
 #endif
 
 #ifdef CONFIG_ARM64_WORKAROUND_CLEAN_CACHE
diff --git a/arch/arm64/kernel/entry.S b/arch/arm64/kernel/entry.S
index 8d17f61d1b5b..6c03468ae0dd 100644
--- a/arch/arm64/kernel/entry.S
+++ b/arch/arm64/kernel/entry.S
@@ -101,10 +101,25 @@
 	.endm
 
 	.macro	tramp_alias, dst, sym
+#ifdef CONFIG_ARM64_BOOT_TIME_PAGE_SIZE
+	/*
+	 * TRAMP_VALIAS depends on page size, so let's initially stuff these
+	 * instructions with the offset of the symbol within the tramp text
+	 * section. Then at boot time, kpti_patch_tramp_alias() recovers the
+	 * offset, adds TRAMP_VALIAS and patches the final value back into the
+	 * instructions.
+	 */
+	.set	.Lsymoff\@, \sym - .entry.tramp.text
+alternative_cb ARM64_ALWAYS_BOOT, kpti_patch_tramp_alias
+	movz	\dst, :abs_g0_nc:.Lsymoff\@
+	movk	\dst, :abs_g1_nc:.Lsymoff\@
+alternative_cb_end
+#else
 	.set	.Lalias\@, TRAMP_VALIAS + \sym - .entry.tramp.text
 	movz	\dst, :abs_g2_s:.Lalias\@
 	movk	\dst, :abs_g1_nc:.Lalias\@
 	movk	\dst, :abs_g0_nc:.Lalias\@
+#endif
 	.endm
 
 	/*
@@ -635,6 +650,24 @@ SYM_CODE_END(ret_to_user)
 	bic	\tmp, \tmp, #USER_ASID_FLAG
 	msr	ttbr1_el1, \tmp
 #ifdef CONFIG_QCOM_FALKOR_ERRATUM_1003
+#ifdef CONFIG_ARM64_BOOT_TIME_PAGE_SIZE
+alternative_if_not ARM64_WORKAROUND_QCOM_FALKOR_E1003
+	b	.Lskip_falkor_e1003\@
+alternative_else_nop_endif
+	/*
+	 * ASID already in \tmp[63:48]. Bottom 48 bits, vaddr for TRAMP_VALIAS,
+	 * are different per page size, so are patched in at boot.
+	 */
+alternative_cb ARM64_ALWAYS_BOOT, qcom_erratum_1003_patch_tramp_tlbi
+	movk	\tmp, #0
+	movk	\tmp, #0, lsl #16
+	movk	\tmp, #0, lsl #32
+alternative_cb_end
+	isb
+	tlbi	vae1, \tmp
+	dsb	nsh
+.Lskip_falkor_e1003\@:
+#else
 alternative_if ARM64_WORKAROUND_QCOM_FALKOR_E1003
 	/* ASID already in \tmp[63:48] */
 	movk	\tmp, #:abs_g2_nc:(TRAMP_VALIAS >> 12)
@@ -645,6 +678,7 @@ alternative_if ARM64_WORKAROUND_QCOM_FALKOR_E1003
 	tlbi	vae1, \tmp
 	dsb	nsh
 alternative_else_nop_endif
+#endif
 #endif /* CONFIG_QCOM_FALKOR_ERRATUM_1003 */
 	.endm
 
diff --git a/arch/arm64/mm/mmu.c b/arch/arm64/mm/mmu.c
index e1f06f622f32..0cc8c8f27e0a 100644
--- a/arch/arm64/mm/mmu.c
+++ b/arch/arm64/mm/mmu.c
@@ -34,6 +34,7 @@
 #include <asm/barrier.h>
 #include <asm/cputype.h>
 #include <asm/fixmap.h>
+#include <asm/insn.h>
 #include <asm/kasan.h>
 #include <asm/kernel-pgtable.h>
 #include <asm/sections.h>
@@ -1406,6 +1407,55 @@ void __init kpti_install_ng_mappings(void)
 	stop_machine(__kpti_install_ng_mappings, NULL, cpu_online_mask);
 }
 
+#ifdef CONFIG_ARM64_BOOT_TIME_PAGE_SIZE
+/* Only called from assembly, silence sparse */
+void __init kpti_patch_tramp_alias(struct alt_instr *alt, __le32 *origptr,
+				   __le32 *updptr, int nr_inst);
+
+void __init kpti_patch_tramp_alias(struct alt_instr *alt, __le32 *origptr,
+				   __le32 *updptr, int nr_inst)
+{
+	u64 imm, val = 0;
+	u32 insn, rd;
+	int i;
+
+	BUG_ON(nr_inst != 2);
+
+	/* The fixmap is in the top 2GiB, so VA bits [63:32] are all ones */
+	BUILD_BUG_ON(__FIXADDR_TOT_START(PAGE_SHIFT_MAX) < -UL(SZ_2G));
+
+	/* Compute target register */
+	insn = le32_to_cpu(*origptr);
+	rd = aarch64_insn_decode_register(AARCH64_INSN_REGTYPE_RD, insn);
+
+	/* Recover symbol offset; 16 bits per instruction, stored low to high */
+	for (i = 0; i < 2; i++, origptr++) {
+		insn = le32_to_cpu(*origptr);
+		imm = aarch64_insn_decode_immediate(AARCH64_INSN_IMM_16, insn);
+		val |= imm << (i * 16);
+	}
+
+	/* Calculate final address in fixmap */
+	val += TRAMP_VALIAS;
+
+	/* movn rd, #(~(val >> 16) & 0xffff), lsl #16 */
+	insn = aarch64_insn_gen_movewide(rd,
+					 (u16)~(val >> 16),
+					 16,
+					 AARCH64_INSN_VARIANT_64BIT,
+					 AARCH64_INSN_MOVEWIDE_INVERSE);
+	*updptr++ = cpu_to_le32(insn);
+
+	/* movk rd, #(val & 0xffff) */
+	insn = aarch64_insn_gen_movewide(rd,
+					 (u16)val,
+					 0,
+					 AARCH64_INSN_VARIANT_64BIT,
+					 AARCH64_INSN_MOVEWIDE_KEEP);
+	*updptr++ = cpu_to_le32(insn);
+}
+#endif /* CONFIG_ARM64_BOOT_TIME_PAGE_SIZE */
+
 static pgprot_t __init kernel_exec_prot(void)
 {
 	return rodata_enabled ? PAGE_KERNEL_ROX : PAGE_KERNEL_EXEC;

