Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20BE5606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 17:51:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CeiMbZsf;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Bp+7CvgY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:Mime-Version:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=eAOABzB+o/NlsmKBey7ZWNapcW4iywkF5bKvbpMlmeQ=; b=CeiMbZsfqUJpYf3NmGwNDFPkUn
	n+N4Lf2OXwKt8LWIXx7P02X9RhHOrq3XQ7t+eQgeuqSpDaXfznr+/L7I3CsHRmZLjz4pmw4nkuT6k
	YqpNwuvPT+buSIHdf6QrdZ5cHY/4LWFnXtxkbhPwkyqgJCRua5Vw29zDa7R40bJaAmrIUaIobLp83
	84lGpWSTjca4pLxSF7fAUT/SBkKl/2nwJdxWGAZ5rjYY1iomN5cCRCG16klYHbkFwKHBARWWPWdeC
	UEwau7x7NVdoj8sji+x9V5Jz+EpVrZhsnmpnSMvWszFeM7/SYocf3ekdVddSdXXDLGzfjHRuh1P7b
	QS/bvxgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY5XR-00000005WhJ-3ouE;
	Mon, 30 Nov 2026 17:51:41 +0000
Received: from mail-wm1-x345.google.com ([2a00:1450:4864:20::345])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY5XP-00000005Wgc-1pFw
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 17:51:40 +0000
Received: by mail-wm1-x345.google.com with SMTP id 5b1f17b1804b1-4bb8ae35aeaso87187125e9.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 09:51:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796061097; x=1796665897; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eAOABzB+o/NlsmKBey7ZWNapcW4iywkF5bKvbpMlmeQ=;
        b=Bp+7CvgY2ZBBCcx8dsv1jssrEE2W8fgP1efFu9+ZMoyrSkMphB8RmdfGxc7rFlUyB7
         v7Hr/evyKkdkN9jpVOJQK5gDRSc8T/juM+Xf7ClzSHGMc+ptTj974LgqmriP5HrvRS7M
         40DBycu+9+4FgeI29rK/qhuS7mZ/XkapaUShCGNx4/zQHkFRQfU63aZcC6No8N43wf95
         fsTvW82EMLQ7n2JsoqNgtgo//WmoGemDJuyM1dnA9HsRETVREemv3DDI6PUX03fB7P9W
         mafM5ChUOMrSR2K8g87eDojlurp98smIf9xFFE+GeMznlj7K8EmodqriayG1qexIo8Wg
         /4uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796061097; x=1796665897;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eAOABzB+o/NlsmKBey7ZWNapcW4iywkF5bKvbpMlmeQ=;
        b=wE9/Z/O6OQmNq0QTOShVljn6sqxaFavbe8HxkRiSTJgnSxvQW20MiJqCPuX/i6tXrj
         z6PPbcAi+DL3zx3Tu+22E8wUg6X4FLD019qpvohy3vgFJVorCl/dpDFF4NZYEAJc4tWU
         W38dv2VYZxdvpaVkFsyqUwiEt5gBTmUXlpuOTuas/0S8g33QPgwdzzJpmtJlJX2fNn48
         6PgZTvcQ+M7AVhcLFfdAinX4wpzqOcvdg1LFwZzvs8j70n+CRby7fYdTT3XNgcvWkvvP
         rN7R5UJhG6aScFR7LQM86oFdPaSBHxubo4DLxjuaGPfdNjH+zjGd3nzu3EEl1mZkBuL6
         4D1g==
X-Gm-Message-State: APuU4Z9omFvDYGp5SdHPEC0nhnb49CqRGUhafDMj9KbnGoEqo9YZu8MX
	xHwlsPOlyIc7LkEYEk2Bkt4/tZkRyhkJ2h4yyBu63DbXTEDfiXQr9oEGTL/Q5Drh68/JRXJ4cz/
	2burktwegMRGionZRbxdCbFw4NpX3kGMxbCZrlZJ1iDKASH8nb5p7N5oolJJz8DNWIMALhsOXgJ
	Hy4x3S8WO2EiQfFSIw0eUUNE83YV8Di2hsu1dAKnvGwfXM
X-Received: from wmaw11.prod.google.com ([2002:a05:600c:6d4b:b0:4ae:7292:22a7])
 (user=ardb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:600c:3103:b0:4bb:69d8:3e92
 with SMTP id 5b1f17b1804b1-4bb8881f095mr715598975e9.29.1796061096907; Mon, 30
 Nov 2026 09:51:36 -0800 (PST)
Date: Mon, 30 Nov 2026 18:51:22 +0100
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Developer-Key: i=ardb@kernel.org; a=openpgp; fpr=F43D03328115A198C90016883D200E9CA6329909
X-Developer-Signature: v=1; a=openpgp-sha256; l=3882; i=ardb@kernel.org;
 h=from:subject; bh=Ejfj8eZRNQZ0LIezhb5Onm/F1OuErTk7yDNlyYI9HQI=;
 b=owGbwMvMwCVmkMcZplerG8N4Wi2JIZt3+6yU5TIXHrHJ+C+rnvD+INuKD0b3T17z5pwwbaulj
 n3M1+WRHaUsDGJcDLJiiiwCs/++23l6olSt8yxZmDmsTCBDGLg4BWAi6TcY/krvcJCTqDiw4fta
 6fTUueJ/Rb8f/LqjWO+VaXzAvA7n/10M/yukOEqbQuYvrd776Mcn6+Mz3m1fYJM7s0RC/9ZE06N er7kB
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130175121.1358891-2-ardb+git@google.com>
Subject: [PATCH] arm64: Fix transient negative image size observed by the linker
From: Ard Biesheuvel <ardb+git@google.com>
To: linux-arm-kernel@lists.infradead.org
Cc: catalin.marinas@arm.com, will@kernel.org, llvm@lists.linux.dev, 
	arnd@arndb.de, Ard Biesheuvel <ardb@kernel.org>, kernel test robot <lkp@intel.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_095139_493203_D19BA00F 
X-CRM114-Status: GOOD (  17.55  )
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
X-Spam-Status: No, score=-26.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ard Biesheuvel <ardb@kernel.org>

LLD occasionally errors out with a mysterious 'assignment to symbol foo
does not converge', usually with a 16k page size kernel config.

This turns out to be caused by the evaluation of the SPAN_NR_ENTRIES()
macro using a preliminary value for _end that is below KIMAGE_VADDR,
resulting in the difference to become negative. Subsequent passes
usually recover from this, but not always, hence the config-dependent
error.

So ensure that SPAN_NR_ENTRIES() returns 1 for spans where the end
address is smaller than or equal to the start address. This never
occurs on the linker passes that matter, but prevents the iterative
algorithm that LLD implements from diverging.

This reverts commit dc0a08394804 ("arm64: Work around convergence
issue with LLD linker"), which is superseded by this change.

Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261129124345.eiR8unSx-lkp@intel.com/
Signed-off-by: Ard Biesheuvel <ardb@kernel.org>
---
 arch/arm64/include/asm/kernel-pgtable.h | 13 +++++++++++--
 arch/arm64/kernel/image-vars.h          | 11 -----------
 2 files changed, 11 insertions(+), 13 deletions(-)

diff --git a/arch/arm64/include/asm/kernel-pgtable.h b/arch/arm64/include/asm/kernel-pgtable.h
index 229ee7976f69..929b5ac39981 100644
--- a/arch/arm64/include/asm/kernel-pgtable.h
+++ b/arch/arm64/include/asm/kernel-pgtable.h
@@ -42,8 +42,17 @@
  */
 #define EXTRA_PAGE	__is_defined(CONFIG_RELOCATABLE)
 
+/*
+ * LLD may evaluate SPAN_NR_ENTRIES() before _end has assumed its final value,
+ * and if the chosen preliminary value happens to be below KIMAGE_VADDR, the
+ * linker may go off into the weeds due to the negative result, ultimately
+ * leading to a 'assignment to symbol foo does not converge' error.
+ *
+ * Work around this by ensuring that SPAN_NR_ENTRIES() returns '1' in such
+ * transient cases. The final pass will observe the correct result.
+ */
 #define SPAN_NR_ENTRIES(vstart, vend, shift) \
-	((((vend) - 1) >> (shift)) - ((vstart) >> (shift)) + 1)
+	((vend) <= (vstart) ? 1 : (((vend) - 1) >> (shift)) - ((vstart) >> (shift)) + 1)
 
 #define EARLY_ENTRIES(lvl, vstart, vend) \
 	SPAN_NR_ENTRIES(vstart, vend, SWAPPER_BLOCK_SHIFT + lvl * PTDESC_TABLE_SHIFT)
@@ -58,7 +67,7 @@
 #define INIT_DIR_SIZE (PAGE_SIZE * (EARLY_PAGES(SWAPPER_PGTABLE_LEVELS, KIMAGE_VADDR, _end, EXTRA_PAGE) \
 				    + EARLY_SEGMENT_EXTRA_PAGES))
 
-#define INIT_IDMAP_DIR_PAGES	(EARLY_PAGES(INIT_IDMAP_PGTABLE_LEVELS, KIMAGE_VADDR, kimage_limit, 1))
+#define INIT_IDMAP_DIR_PAGES	(EARLY_PAGES(INIT_IDMAP_PGTABLE_LEVELS, KIMAGE_VADDR, _end, 1))
 #define INIT_IDMAP_DIR_SIZE	((INIT_IDMAP_DIR_PAGES + EARLY_IDMAP_EXTRA_PAGES) * PAGE_SIZE)
 
 #define INIT_IDMAP_FDT_PAGES	(EARLY_PAGES(INIT_IDMAP_PGTABLE_LEVELS, 0UL, UL(MAX_FDT_SIZE), 1) - 1)
diff --git a/arch/arm64/kernel/image-vars.h b/arch/arm64/kernel/image-vars.h
index 19d602e45523..7fc1417aab14 100644
--- a/arch/arm64/kernel/image-vars.h
+++ b/arch/arm64/kernel/image-vars.h
@@ -154,17 +154,6 @@ KVM_NVHE_ALIAS(kvm_protected_mode_initialized);
 _kernel_codesize = ABSOLUTE(__inittext_end - _text);
 #endif
 
-/*
- * LLD will occasionally error out with a '__init_end does not converge' error
- * if INIT_IDMAP_DIR_SIZE is defined in terms of _end, as this results in a
- * circular dependency. Counter this by dimensioning the initial IDMAP page
- * tables based on kimage_limit, which is defined such that its value should
- * not change as a result of the initdata segment being pushed over a 64k
- * segment boundary due to changes in INIT_IDMAP_DIR_SIZE, provided that its
- * value doesn't change by more than 2M between linker passes.
- */
-kimage_limit = ALIGN(ABSOLUTE(_end + SZ_64K), SZ_2M);
-
 #undef ASSERT
 
 #endif /* __ARM64_KERNEL_IMAGE_VARS_H */
-- 
2.56.1.839.g22a8290db9-goog


