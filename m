Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38100606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 01:55:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Mwp8cnq4;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HrOX95ov
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GTuw5FhnfKgITCbE36ctRGJXrOPJ+LwCHenJyn+0b6I=; b=Mwp8cnq4CNtzuN
	Rh7uoDQklEhD38aUnLil3jVYl2U0iuP3GmsjHN4W4DTTb+JP3vjX3QEXDVh66/ofnFRo7qsLR3o1P
	3DhUdefQAnh8goC9cfRiFSrGfJpgvqTmfZrjfZnI5Q1wlXkRAj2fEibXMcmEOKqbwKkt1fyaRjmYS
	wdt2BJEAhYyuztdStUwv4X/FCOxkAhosSTNawdvKv4mFiSi9hSqKvhaXRjfmk5UMtO+TdouPSsgut
	RdwyFj2+igQ8fwJ/ui9Qgx/HsoBam9ZaKQiEafJjXnxVZPUt/792puvUrvs6sDKVCdOqaKnLdC1M1
	iH3l7dJA5agM7aBCCXhw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD4U-00000006EpJ-1yvt;
	Tue, 01 Dec 2026 01:54:18 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD3v-00000006Dyb-0UrT
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 01:53:56 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso80086165e9.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 17:53:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090021; x=1796694821; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GTuw5FhnfKgITCbE36ctRGJXrOPJ+LwCHenJyn+0b6I=;
        b=HrOX95ovmSvS3dlyujdkOVV6WdzQKUB0VwxDhzJxQziKwyvNBNLcGUSm6At9M2Jtse
         uI8g/olbRyAvcUsd/11jhEuGopDe48PCIVQILSRbDrkn8c2zuHyA8wA0BYezQ2QVGVSr
         az2MvFpihjuI2tA6aHNYZ9HpYvSdw/EzkUi0O5/AhK3p0idZxC+Eqe1daUKDWc7vyl7V
         14EU9sgRsUcGPh4asOiTYBt3gOu2bSDRLcgzFYSqlvEOga9+bzpnkOxS13Cymu/Xu0FP
         WCi3oxjahYETEZOKA5gAMH7iqA9MxvqYn9k0HAUcIdSqataiRXEWgvUxIFPqaMrAn5/i
         GvgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090021; x=1796694821;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GTuw5FhnfKgITCbE36ctRGJXrOPJ+LwCHenJyn+0b6I=;
        b=M1tzBjud18M7HnFdDW3Jh8+syqvaVNY63NbVGQdmn97Q6SoTI+O+eG54edgxND/mGM
         9hXZMwlV4IZV3kPJr3EAc9L325G9lb1G1xenE25yV2lxZw+tZb7s2mNJkJsJ4Oud0JXN
         Zhs4VQqoJtNk+W3BD1VD1qqXSlgpQtofcjW6p61pgS3eJkbsGJSs/zAlrSqigGVblWSn
         pXhxmbVOBgcbwiewRk1bus7Wb80WaKV+cJQ7bX3CNY0IkbRIb3cQTl9nr7cJBwjgkr8Z
         bHwhFe0yKC2uKhrsffs/i1+8qciCVtkK+9diMdLXY314CQpYkjV2ywYa/l3BwE4vOZ3g
         lgXg==
X-Gm-Message-State: APuU4Z8ZmlYHdqg9P+jLzqX7IT5a2fU0cUDZplR5u7Kj6Lagc87tMazY
	mmkSNye5noYeL08jMPW6jmAlc5GxkiUXHYPs7tIchYfamqfB6lWec6ZvlRdYWxfLKUjcDXdg
X-Gm-Gg: AZFdTZc6v6aiQnkQ0LL7XO6JScbTf8c+cnEMl0fbJcFHYKx7pp+v6O7g7UDhDxmJT12
	VYE6M8c1o7oqziZBuW0vKIIRE5sTVBtEVuHEPByqE+yaFL5J5YsC/jS6cxMCBagvvrl1nUdhC0h
	8mYyaJqIVDQ3crEkhj764PvODZodatQvNPCltulhgnZvP87vW4fGF59UwIN+aB26XNNVvlpPYg+
	OPBD1zrK/K6Guf7tEPi+PamHez0Tqc56PAkfEe9J/S26oJJFuv2geooEAOVTr/VkpvFN//dGmbn
	Vxzmwrt54LoJBYbdR2A+sJw2Nfbn6tbaO6MUFlS4TwbtNsRYuh/uWZSxouur+j1YeW1SyDqGVqv
	N2rS7gmM1o9guxzGIjPbPI/ewwctwGzpindcu7Q7LB/WnG6QFUl8lUjJKsfyHcLGTtV3OyRalOD
	moFMCN1tShQr6CwSBvm9piJJVUBNZbR2zWSt7EjNoGwdztFmac1wQCPrfJ2P1sgJIsac3gnul6+
	SKnHtqlg6fm5xtuO1QOkcYtqI1saj9reOrwl4Ly+RuBdsR3xTIK2aGyJX9B/1uIRP0T/vYzZzFB
	rYP8Bv/JjrRXOj/nLRhrRBoeCmrcJbvPtOcPMys=
X-Received: by 2002:a05:600c:4e0d:b0:4bb:69b2:d3b3 with SMTP id 5b1f17b1804b1-4bb8881eea5mr697423585e9.27.1796090021418;
        Mon, 30 Nov 2026 17:53:41 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.53.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:53:40 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	linux-efi@vger.kernel.org,
	kvmarm@lists.linux.dev
Subject: [RFC PATCH v2 33/43] arm64: Determine THREAD_SIZE at boot time
Date: Tue,  1 Dec 2026 01:52:05 +0000
Message-ID: <20261201015240.1017259-34-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_175343_214552_F56AC684 
X-CRM114-Status: GOOD (  18.26  )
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

With vmapped stacks THREAD_SIZE depends on PAGE_SIZE, because stacks are
allocated at page granularity, so the decision cannot be made until the
page size has been selected at boot.

Define THREAD_SHIFT in terms of the runtime PAGE_SHIFT, and add
THREAD_SHIFT_MIN/MAX, THREAD_SIZE_MIN/MAX and THREAD_ALIGN_MAX for code
that needs constants. Also add per page size THREAD_SHIFT_4K/16K/64K for
assembly. The linker script and EFI_KIMG_ALIGN use THREAD_ALIGN_MAX,
IRQ_STACK_SIZE uses THREAD_SIZE_MIN and the EFI runtime stack assertion
checks THREAD_SIZE_MIN.

entry.S needs THREAD_SHIFT as an immediate to check for stack overflow
before any register has been clobbered. With
CONFIG_ARM64_BOOT_TIME_PAGE_SIZE it uses one alternative per page size,
all of which are NOPs until alternatives are patched, so overflow
checking is skipped until the boot CPU has been patched. head.S obtains
the stack size with the new get_task_size macro.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit e8bcfb01d50df36bc8cb0083dae7633fd208b5cd)
---
 arch/arm64/include/asm/assembler.h |  5 ++++
 arch/arm64/include/asm/efi.h       |  2 +-
 arch/arm64/include/asm/memory.h    | 40 ++++++++++++++++++++++++------
 arch/arm64/kernel/efi.c            |  2 +-
 arch/arm64/kernel/entry.S          | 14 ++++++++++-
 arch/arm64/kernel/head.S           |  3 ++-
 arch/arm64/kernel/vmlinux.lds.S    |  4 +--
 arch/arm64/kvm/hyp/nvhe/hyp.lds.S  |  2 +-
 8 files changed, 57 insertions(+), 15 deletions(-)

diff --git a/arch/arm64/include/asm/assembler.h b/arch/arm64/include/asm/assembler.h
index e55c4094a2a5..eac670152123 100644
--- a/arch/arm64/include/asm/assembler.h
+++ b/arch/arm64/include/asm/assembler.h
@@ -902,4 +902,9 @@ alternative_cb_end
 	get_tg0 \val
 	value_for_page_size \val, \val, (~(SZ_4K-1)), (~(SZ_16K-1)), (~(SZ_64K-1))
 	.endm
+
+	.macro	get_task_size, val
+	get_tg0 \val
+	value_for_page_size \val, \val, (1 << THREAD_SHIFT_4K), (1 << THREAD_SHIFT_16K), (1 << THREAD_SHIFT_64K)
+	.endm
 #endif	/* __ASM_ASSEMBLER_H */
diff --git a/arch/arm64/include/asm/efi.h b/arch/arm64/include/asm/efi.h
index e8a9783235cb..3ac0d8fb0677 100644
--- a/arch/arm64/include/asm/efi.h
+++ b/arch/arm64/include/asm/efi.h
@@ -68,7 +68,7 @@ void arch_efi_call_virt_teardown(void);
  * kernel need greater alignment than we require the segments to be padded to.
  */
 #define EFI_KIMG_ALIGN	\
-	(SEGMENT_ALIGN > THREAD_ALIGN ? SEGMENT_ALIGN : THREAD_ALIGN)
+	(SEGMENT_ALIGN > THREAD_ALIGN_MAX ? SEGMENT_ALIGN : THREAD_ALIGN_MAX)
 
 /*
  * On arm64, we have to ensure that the initrd ends up in the linear region,
diff --git a/arch/arm64/include/asm/memory.h b/arch/arm64/include/asm/memory.h
index 05a8efc6810d..716f346bd618 100644
--- a/arch/arm64/include/asm/memory.h
+++ b/arch/arm64/include/asm/memory.h
@@ -112,23 +112,46 @@
 
 #define DIRECT_MAP_PHYSMEM_END	__pa(PAGE_END - 1)
 
-#define MIN_THREAD_SHIFT	(14 + KASAN_THREAD_SHIFT)
+#define IDEAL_THREAD_SHIFT	(14 + KASAN_THREAD_SHIFT)
 
 /*
  * VMAP'd stacks are allocated at page granularity, so we must ensure that such
  * stacks are a multiple of page size.
  */
-#if (MIN_THREAD_SHIFT < PAGE_SHIFT)
-#define THREAD_SHIFT		PAGE_SHIFT
+#define THREAD_SHIFT							\
+	(IDEAL_THREAD_SHIFT < PAGE_SHIFT ? PAGE_SHIFT : IDEAL_THREAD_SHIFT)
+#if (IDEAL_THREAD_SHIFT < PAGE_SHIFT_MIN)
+#define THREAD_SHIFT_MIN	PAGE_SHIFT_MIN
 #else
-#define THREAD_SHIFT		MIN_THREAD_SHIFT
+#define THREAD_SHIFT_MIN	IDEAL_THREAD_SHIFT
 #endif
-
-#if THREAD_SHIFT >= PAGE_SHIFT
-#define THREAD_SIZE_ORDER	(THREAD_SHIFT - PAGE_SHIFT)
+#if (IDEAL_THREAD_SHIFT < PAGE_SHIFT_MAX)
+#define THREAD_SHIFT_MAX	PAGE_SHIFT_MAX
+#else
+#define THREAD_SHIFT_MAX	IDEAL_THREAD_SHIFT
 #endif
+#if (IDEAL_THREAD_SHIFT < ARM64_PAGE_SHIFT_4K)
+#define THREAD_SHIFT_4K		ARM64_PAGE_SHIFT_4K
+#else
+#define THREAD_SHIFT_4K		IDEAL_THREAD_SHIFT
+#endif
+#if (IDEAL_THREAD_SHIFT < ARM64_PAGE_SHIFT_16K)
+#define THREAD_SHIFT_16K	ARM64_PAGE_SHIFT_16K
+#else
+#define THREAD_SHIFT_16K	IDEAL_THREAD_SHIFT
+#endif
+#if (IDEAL_THREAD_SHIFT < ARM64_PAGE_SHIFT_64K)
+#define THREAD_SHIFT_64K	ARM64_PAGE_SHIFT_64K
+#else
+#define THREAD_SHIFT_64K	IDEAL_THREAD_SHIFT
+#endif
+
+#define THREAD_SIZE_ORDER						\
+	(PAGE_SHIFT < THREAD_SHIFT ? THREAD_SHIFT - PAGE_SHIFT : 0)
 
 #define THREAD_SIZE		(UL(1) << THREAD_SHIFT)
+#define THREAD_SIZE_MIN		(UL(1) << THREAD_SHIFT_MIN)
+#define THREAD_SIZE_MAX		(UL(1) << THREAD_SHIFT_MAX)
 
 /*
  * By aligning VMAP'd stacks to 2 * THREAD_SIZE, we can detect overflow by
@@ -136,8 +159,9 @@
  * assembly.
  */
 #define THREAD_ALIGN		(2 * THREAD_SIZE)
+#define THREAD_ALIGN_MAX	(2 * THREAD_SIZE_MAX)
 
-#define IRQ_STACK_SIZE		THREAD_SIZE
+#define IRQ_STACK_SIZE		THREAD_SIZE_MIN
 
 #define OVERFLOW_STACK_SIZE	SZ_4K
 
diff --git a/arch/arm64/kernel/efi.c b/arch/arm64/kernel/efi.c
index 6f34aef3d04e..70967fe828ef 100644
--- a/arch/arm64/kernel/efi.c
+++ b/arch/arm64/kernel/efi.c
@@ -246,7 +246,7 @@ bool efi_runtime_fixup_exception(struct pt_regs *regs, const char *msg)
 }
 
 /* EFI requires 8 KiB of stack space for runtime services */
-static_assert(THREAD_SIZE >= SZ_8K);
+static_assert(THREAD_SIZE_MIN >= SZ_8K);
 
 static int __init arm64_efi_rt_init(void)
 {
diff --git a/arch/arm64/kernel/entry.S b/arch/arm64/kernel/entry.S
index 6c03468ae0dd..4f13e48cb497 100644
--- a/arch/arm64/kernel/entry.S
+++ b/arch/arm64/kernel/entry.S
@@ -62,7 +62,19 @@
 	 */
 	add	sp, sp, x0			// sp' = sp + x0
 	sub	x0, sp, x0			// x0' = sp' - x0 = (sp + x0) - x0 = sp
-	tbnz	x0, #THREAD_SHIFT, 0f
+#ifdef CONFIG_ARM64_BOOT_TIME_PAGE_SIZE
+alternative_if ARM64_USE_PAGE_SIZE_4K
+	tbnz	x0, #THREAD_SHIFT_4K, 0f
+alternative_else_nop_endif
+alternative_if ARM64_USE_PAGE_SIZE_16K
+	tbnz	x0, #THREAD_SHIFT_16K, 0f
+alternative_else_nop_endif
+alternative_if ARM64_USE_PAGE_SIZE_64K
+	tbnz	x0, #THREAD_SHIFT_64K, 0f
+alternative_else_nop_endif
+#else
+	tbnz	x0, #THREAD_SHIFT_MAX, 0f	// THREAD_SHIFT in asm
+#endif
 	sub	x0, sp, x0			// x0'' = sp' - x0' = (sp + x0) - sp = x0
 	sub	sp, sp, x0			// sp'' = sp' - x0 = (sp + x0) - x0 = sp
 	b	el\el\ht\()_\regsize\()_\label
diff --git a/arch/arm64/kernel/head.S b/arch/arm64/kernel/head.S
index 3641e638b31e..6bccecb1be91 100644
--- a/arch/arm64/kernel/head.S
+++ b/arch/arm64/kernel/head.S
@@ -198,7 +198,8 @@ SYM_CODE_END(preserve_boot_args)
 	msr	sp_el0, \tsk
 
 	ldr	\tmp1, [\tsk, #TSK_STACK]
-	add	sp, \tmp1, #THREAD_SIZE
+	get_task_size \tmp2
+	add	sp, \tmp1, \tmp2
 	sub	sp, sp, #PT_REGS_SIZE
 
 	stp	xzr, xzr, [sp, #S_STACKFRAME]
diff --git a/arch/arm64/kernel/vmlinux.lds.S b/arch/arm64/kernel/vmlinux.lds.S
index 31e398bdc983..89a60e07dc52 100644
--- a/arch/arm64/kernel/vmlinux.lds.S
+++ b/arch/arm64/kernel/vmlinux.lds.S
@@ -81,11 +81,11 @@
 #define RO_EXCEPTION_TABLE_ALIGN	4
 #define RUNTIME_DISCARD_EXIT
 
+#include <asm/memory.h>
 #include <asm-generic/vmlinux.lds.h>
 #include <asm/cache.h>
 #include <asm/kernel-pgtable.h>
 #include <asm/kexec.h>
-#include <asm/memory.h>
 #include <asm/page.h>
 
 #include "image.h"
@@ -325,7 +325,7 @@ SECTIONS
 
 	_data = .;
 	_sdata = .;
-	RW_DATA(L1_CACHE_BYTES, PAGE_SIZE_MAX, THREAD_ALIGN)
+	RW_DATA(L1_CACHE_BYTES, PAGE_SIZE_MAX, THREAD_ALIGN_MAX)
 
 	HYPERVISOR_DATA_SECTION
 
diff --git a/arch/arm64/kvm/hyp/nvhe/hyp.lds.S b/arch/arm64/kvm/hyp/nvhe/hyp.lds.S
index 69b8fdbc977e..fc0f543ba76d 100644
--- a/arch/arm64/kvm/hyp/nvhe/hyp.lds.S
+++ b/arch/arm64/kvm/hyp/nvhe/hyp.lds.S
@@ -7,9 +7,9 @@
  */
 
 #include <asm/hyp_image.h>
+#include <asm/memory.h>
 #include <asm-generic/vmlinux.lds.h>
 #include <asm/cache.h>
-#include <asm/memory.h>
 
 SECTIONS {
 	HYP_SECTION(.idmap.text)

