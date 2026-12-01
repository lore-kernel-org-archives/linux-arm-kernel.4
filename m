Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58B48606A329
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 01:55:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KwjYNq3O;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yyso/0rd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ViN+9BdKAaTePfX33ImIT9iNy1zcNGVXTX4BeO+X0zA=; b=KwjYNq3OtD8ZE4
	ipmF/ISN94YUz/8BbenTjvNoaVCujMmW8Q1GxQe9XqC3HwKV0wgZDfaqohHyGKJr31X5As7fWwwMY
	Yb1hg+NJacqJKOVOwREYgeGv4ueS5eAI6VwPcx0eiAqncjfMMgY+lZDyp2AU/PDg2Ik8tZosA7Dg5
	b5pMvBoJETvIDM1ZkUo3kWtErWlYE+sipyiWg9RAQ6h547wxJnPvf0fbaV7LfSCVLUdwh8c/LlVQF
	Diqw6VZan3jDRQA+yKxku48wJjtJLgnPQ+rslbZekTPrRMmDgGO6+YqSWQwvAcGgUf9JQmTaGcd/2
	BjBMg7L/Nc2jx0IXuo+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD5j-00000006GKR-1AHV;
	Tue, 01 Dec 2026 01:55:35 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD46-00000006E5P-1tta
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 01:54:05 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso104720645e9.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 17:53:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090032; x=1796694832; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ViN+9BdKAaTePfX33ImIT9iNy1zcNGVXTX4BeO+X0zA=;
        b=yyso/0rdZ4joXzRICU92/XklYaE7yj2irdPmUv8qc8SrZ6MIQwlCqNqS8k+6np05Xg
         411BUrz5wpaIES/OgtE74taLUb7lVZ5fxQvFQNBPeoRrBS8wuaxgS89pEB8cQhDFeCy/
         rrP5R6z8WDLq4VqYRak1xvt9OqQyiPFQ5xx/zqqPc2PLWJ18vr1QPm/DL/EkE3ohCjcs
         RM6ZtEJHPm9cwe5dHei0k2g78LHYvYKiSOKyUR6uPajQFtRgSb74yYqmjZq7i4Y6vW1X
         VhB5lDP2QxErs4gKt5oLAzmPT428n0G3lHKgCFPaELbkQOKsFQ8X2weR8XfC0uryrIV7
         oMVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090032; x=1796694832;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ViN+9BdKAaTePfX33ImIT9iNy1zcNGVXTX4BeO+X0zA=;
        b=1IwyOxQdoJuMuera5jMkoRlJAMgCkoc/yPBLjtOENFSNvi38RcXU9TW+5Sycq3/zjZ
         iIyhfCcS+PdNtflWyLLNBkKb80FUCz6tx3qeFxJfxWVf95yI0rlJAutqvIhHZOLWXKmg
         ZXZ9WDzQbgfxDslC2wbwolKcl1jwSw2C8GnDfMudVZ67RpASxejYCcITGZjPFhhtsvns
         BhnNFNeRRZW/CG81F1exdFeLvSXPfGrNxAKkFXyxDAX/Vc+JDp3k0Tq/0vlIn3ZgWucS
         AEKvttHJrhfy/Dwx6FRYyY6vKmv701kJIkgAs2vzl2BfRxiEw9bjRt8NIIyN68TLYSls
         v25w==
X-Gm-Message-State: APuU4Z9PgsqjqvULm5aqDthKBUcRA8D5asO5DzlkxODMB7FwcjGcLFF3
	VeZNsHPXEg8EsVVM2hhYwpUU9OzsZ39dEtXzKc82Cec3ITzMlPzKJY8XbNtv8P8eRckZQhHj
X-Gm-Gg: AZFdTZdcZTLih/Uur2ckuYDPTb/uMa6w2RwxWLZjeZia/Qi2YPX2ClwE0XdozSo+yTV
	H/1DBmTkqtuNqwolnDqfbQ3F89gf7kNQ7xGb5RC7BFMy4ohlpjfWKq95uZgJplAoU5XI2WuySnX
	haLVB6dKLXhMP96+wCNoYcw8lkyhdE87iQp/BInvYZhVtkvwiQF5vsfqxGmgM3l0lM2cDG6jJyP
	CseqVV8SXuxvAmqONGX4MwVf8zuz3OtQRyx05EJnuTyUQfV6pWpt9gpS1nCpRJlfoVAbJDh/km2
	+ZJim0/ZN21QgVOOhZu1d48JSVo1DAyVZSgnHBQRmLyz4fSMFjTPgoFP09eTPMiI9nNHjKVtniN
	b1urcRVsYd2ALdkkt7kD3E3ZdGsKXpH74oLntd0y8662hoXWqU+Wuxps2dyM/B4HSXOwVMilRNw
	lOlxF3d6N0FWifKiRFDmpA3cNOofLSx2giMQy6pJxuetPOanjQWO9L5Qapvaa47nhJck2ZS8hIQ
	yaBpERwKbWZwsbWCJ3rJurXcvMtfTHXcw6jF6RSBLnj/5u7Ysww5eeATr7G4EElWUUkulQ7I0Fb
	T5NlerxlF1arXtC6KhuO2c3XZS2JF1mR3T547NglCcZsw7cgbTfAI3ZzvB35
X-Received: by 2002:a05:600c:1d09:b0:4bb:66fd:ad68 with SMTP id 5b1f17b1804b1-4bb888160cdmr760082695e9.14.1796090032395;
        Mon, 30 Nov 2026 17:53:52 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.53.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:53:51 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Andrey Ryabinin <ryabinin.a.a@gmail.com>,
	Alexander Potapenko <glider@google.com>,
	Andrey Konovalov <andreyknvl@gmail.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	kvmarm@lists.linux.dev,
	kasan-dev@googlegroups.com
Subject: [RFC PATCH v2 40/43] arm64: Size kasan and pKVM stacktrace arrays for PAGE_SIZE_MAX
Date: Tue,  1 Dec 2026 01:52:12 +0000
Message-ID: <20261201015240.1017259-41-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_175356_384360_3C23FA7B 
X-CRM114-Status: GOOD (  18.66  )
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

From: Eric Curtin <eric.curtin@docker.com>

With boot-time page size selection, PAGE_SIZE and the page table
geometry derived from it are not compile-time constants, so they cannot
size static objects or appear in preprocessor conditionals.

Size the static page tables used by KASAN early init (tmp_pg_dir, the
early pte table and pud[2]) with the MAX_PTRS_PER_*() limits and align
them to PAGE_SIZE_MAX. Size the pKVM stacktrace per-CPU buffer from the
new NVHE_STACK_SIZE_MAX and NVHE_STACKTRACE_SIZE_MAX, which are based on
PAGE_SHIFT_MAX; the old NVHE_STACKTRACE_SIZE has no remaining user and
is replaced. The BUILD_BUG_ON()s in kasan_early_init() that depend on
the page size become BUILD_BUG_ON_FIXED_PAGE_SIZE(), which stays a
build-time check when the page size is fixed and is a run-time check
otherwise.

Also build arm64 with -Werror=undef when boot-time page size selection
is enabled. A page size that is a variable and is used in #if silently
evaluates to 0, so turn such uses into build errors.

No functional change for compile-time page sizes.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit 262118da104c7ff1a670fc0f51e7e37237cdaa75)
---
 arch/arm64/Makefile                      |  5 +++++
 arch/arm64/include/asm/memory.h          |  4 +++-
 arch/arm64/include/asm/stacktrace/nvhe.h |  2 +-
 arch/arm64/kvm/hyp/nvhe/stacktrace.c     |  3 ++-
 arch/arm64/mm/kasan_init.c               | 17 +++++++++++------
 5 files changed, 22 insertions(+), 9 deletions(-)

diff --git a/arch/arm64/Makefile b/arch/arm64/Makefile
index ed28f94be428..d1be87f08fbd 100644
--- a/arch/arm64/Makefile
+++ b/arch/arm64/Makefile
@@ -57,6 +57,11 @@ endif
 KBUILD_CFLAGS	+= $(call cc-option,-mabi=lp64)
 KBUILD_AFLAGS	+= $(call cc-option,-mabi=lp64)
 
+# PAGE_SIZE and friends are variables; in #if they would silently evaluate to 0
+ifeq ($(CONFIG_ARM64_BOOT_TIME_PAGE_SIZE),y)
+KBUILD_CFLAGS	+= -Werror=undef
+endif
+
 # Avoid generating .eh_frame* sections.
 ifneq ($(CONFIG_UNWIND_TABLES),y)
 KBUILD_CFLAGS	+= -fno-asynchronous-unwind-tables -fno-unwind-tables
diff --git a/arch/arm64/include/asm/memory.h b/arch/arm64/include/asm/memory.h
index 716f346bd618..476ee4addfc2 100644
--- a/arch/arm64/include/asm/memory.h
+++ b/arch/arm64/include/asm/memory.h
@@ -167,6 +167,7 @@
 
 #define NVHE_STACK_SHIFT       PAGE_SHIFT
 #define NVHE_STACK_SIZE        (UL(1) << NVHE_STACK_SHIFT)
+#define NVHE_STACK_SIZE_MAX    (UL(1) << PAGE_SHIFT_MAX)
 
 /*
  * With the minimum frame size of [x29, x30], exactly half the combined
@@ -174,7 +175,8 @@
  * save the unwinded stacktrace; plus an additional entry to delimit the
  * end.
  */
-#define NVHE_STACKTRACE_SIZE	((OVERFLOW_STACK_SIZE + NVHE_STACK_SIZE) / 2 + sizeof(long))
+#define NVHE_STACKTRACE_SIZE_MAX \
+	((OVERFLOW_STACK_SIZE + NVHE_STACK_SIZE_MAX) / 2 + sizeof(long))
 
 /*
  * Alignment of kernel segments (e.g. .text, .data).
diff --git a/arch/arm64/include/asm/stacktrace/nvhe.h b/arch/arm64/include/asm/stacktrace/nvhe.h
index a631a577cbe5..5aa035707481 100644
--- a/arch/arm64/include/asm/stacktrace/nvhe.h
+++ b/arch/arm64/include/asm/stacktrace/nvhe.h
@@ -41,7 +41,7 @@ DECLARE_KVM_NVHE_PER_CPU(unsigned long [OVERFLOW_STACK_SIZE/sizeof(long)], overf
 DECLARE_KVM_NVHE_PER_CPU(struct kvm_nvhe_stacktrace_info, kvm_stacktrace_info);
 
 #ifdef CONFIG_PKVM_STACKTRACE
-DECLARE_KVM_NVHE_PER_CPU(unsigned long [NVHE_STACKTRACE_SIZE/sizeof(long)],
+DECLARE_KVM_NVHE_PER_CPU(unsigned long [NVHE_STACKTRACE_SIZE_MAX/sizeof(long)],
 			 pkvm_stacktrace);
 #endif
 
diff --git a/arch/arm64/kvm/hyp/nvhe/stacktrace.c b/arch/arm64/kvm/hyp/nvhe/stacktrace.c
index 11fadbebbf1d..dff23678e48c 100644
--- a/arch/arm64/kvm/hyp/nvhe/stacktrace.c
+++ b/arch/arm64/kvm/hyp/nvhe/stacktrace.c
@@ -36,7 +36,8 @@ static void hyp_prepare_backtrace(unsigned long fp, unsigned long pc)
 }
 
 #ifdef CONFIG_PKVM_STACKTRACE
-DEFINE_PER_CPU(unsigned long [NVHE_STACKTRACE_SIZE/sizeof(long)], pkvm_stacktrace);
+DEFINE_PER_CPU(unsigned long [NVHE_STACKTRACE_SIZE_MAX/sizeof(long)],
+	       pkvm_stacktrace);
 
 static struct stack_info stackinfo_get_overflow(void)
 {
diff --git a/arch/arm64/mm/kasan_init.c b/arch/arm64/mm/kasan_init.c
index 638882f90ad5..1390884c71bf 100644
--- a/arch/arm64/mm/kasan_init.c
+++ b/arch/arm64/mm/kasan_init.c
@@ -23,7 +23,8 @@
 
 #if defined(CONFIG_KASAN_GENERIC) || defined(CONFIG_KASAN_SW_TAGS)
 
-static pgd_t tmp_pg_dir[PTRS_PER_PTE] __initdata __aligned(PAGE_SIZE);
+static pgd_t tmp_pg_dir[MAX_PTRS_PER_PTE] __initdata
+	__aligned(PAGE_SIZE_MAX);
 
 /*
  * The p*d_populate functions call virt_to_phys implicitly so they can't be used
@@ -200,9 +201,12 @@ asmlinkage void __init kasan_early_init(void)
 {
 	BUILD_BUG_ON(KASAN_SHADOW_OFFSET !=
 		KASAN_SHADOW_END - (1UL << (64 - KASAN_SHADOW_SCALE_SHIFT)));
-	BUILD_BUG_ON(!IS_ALIGNED(_KASAN_SHADOW_START(VA_BITS), SHADOW_ALIGN));
-	BUILD_BUG_ON(!IS_ALIGNED(_KASAN_SHADOW_START(VA_BITS_MIN), SHADOW_ALIGN));
-	BUILD_BUG_ON(!IS_ALIGNED(KASAN_SHADOW_END, SHADOW_ALIGN));
+	BUILD_BUG_ON_FIXED_PAGE_SIZE(
+		!IS_ALIGNED(_KASAN_SHADOW_START(VA_BITS), SHADOW_ALIGN));
+	BUILD_BUG_ON_FIXED_PAGE_SIZE(
+		!IS_ALIGNED(_KASAN_SHADOW_START(VA_BITS_MIN), SHADOW_ALIGN));
+	BUILD_BUG_ON_FIXED_PAGE_SIZE(
+		!IS_ALIGNED(KASAN_SHADOW_END, SHADOW_ALIGN));
 
 	if (!root_level_aligned(KASAN_SHADOW_START)) {
 		/*
@@ -214,7 +218,7 @@ asmlinkage void __init kasan_early_init(void)
 		 * shadow pud_t[]/p4d_t[], which could end up getting corrupted
 		 * when the linear region is mapped.
 		 */
-		static pte_t tbl[PTRS_PER_PTE] __bss_pgtbl;
+		static pte_t tbl[MAX_PTRS_PER_PTE] __bss_pgtbl;
 		pgd_t *pgdp = pgd_offset_k(KASAN_SHADOW_START);
 
 		set_pgd(pgdp, __pgd(__pa_symbol(tbl) | PGD_TYPE_TABLE));
@@ -299,7 +303,8 @@ static void __init clear_shadow(u64 start, u64 end)
 
 static void __init kasan_init_shadow(void)
 {
-	static pud_t pud[2][PTRS_PER_PUD] __initdata __aligned(PAGE_SIZE);
+	static pud_t pud[2][MAX_PTRS_PER_PUD] __initdata
+		__aligned(PAGE_SIZE_MAX);
 	u64 kimg_shadow_start, kimg_shadow_end;
 	u64 mod_shadow_start;
 	u64 vmalloc_shadow_end;

