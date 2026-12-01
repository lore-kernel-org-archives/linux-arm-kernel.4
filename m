Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 910E3606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 01:54:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MaOESqZ4;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HOBqQ3W1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xJITRuqcR9zI2LF6FwyQoYOxV2rvq3E4ady+tbXhOhw=; b=MaOESqZ4fKnsmQ
	cHqbEh6d2moLIEOTu/FazFG+nmccDVK04HgrFhU/sgogUURzqpqDgOFLsRcaXu2Rlm96mT/arKqPT
	HGpKc8R0N29tJIqyJjrN25JAH4Y3gwkivWOvWxK6Qiswf+fdlLvEOU/h4UcY6o7VBHqG+b4q7SblV
	/uMTPrzv7YWrgom7Ig1CWCKE/XQc3InSbF3ZcWRQ7g6fwJ29T9Mfv5BsKexKNzpgX3e+TE/eu5npn
	mTGPmPbLG0NqmLAyBNRY3B9vIEsOjsjXtFv9f+DPojRlTFtNmzlJ9zd8X4t08UyupgHEY4tR8Nk22
	ktMC/e1b0YLv2KeH/p6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD4D-00000006EDX-2av6;
	Tue, 01 Dec 2026 01:54:01 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD3S-00000006DaN-2G8B
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 01:53:17 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so118106215e9.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 17:53:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796089992; x=1796694792; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xJITRuqcR9zI2LF6FwyQoYOxV2rvq3E4ady+tbXhOhw=;
        b=HOBqQ3W1qbGIQDGW94H8WbTxl4dCHS4FXsexVmTjOwKFVGY1eBzwjrafU+sU7KptfW
         XIHedOfTklvI+qX3qpfotjDGVlII4UzcB6XiwuEkTAik1o0ZV23b3ixTFnSrenZEx0Uo
         u2Z+/zYfvddoRwgVsrs2LSvZsg/ij1VRwTpWV8JCZtijJjS0o9DTfYPka4acdni7cW12
         Ni1I+tp/DxhEFjHlO8KNn7Bl4kLQcgCr1I658MkNGl/maZ5k/acRHYBBqtIWpUxseKMs
         zmd2xsqnb78u86hGwegoUbEwMVTqgmE/iG0ae6UBhCtm/hANozGqpSwH8lklKVwRB8Y0
         HD5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796089992; x=1796694792;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xJITRuqcR9zI2LF6FwyQoYOxV2rvq3E4ady+tbXhOhw=;
        b=vuwNHnQXl26OKPcpWfp+/bfB6UzuFJBmnA0vBWkus+7z8AkxCYXChl8K9oITeiZ9mA
         NvD3F/uW487Sq+1Bx4xSHtgk1tNs1MI8up560a2S+4dggMNqLiqadC53J5SYSn6aRrbi
         L4ITP5XIwKOsjt2Wn61xV0EVTlRCvMhNv4kj2xbwMX2wG06OdZ8xukOI/UGN/UrR16SR
         l1/pjEjhyYSYjvf3xDMQ/YFVPd5XdYcdWM1jTlYkoRHiqqm1mn3YLHMkPCcUWkul9Wxe
         +tpe9J6mxMrx15xu7PahhKXfDIh9yaK2EurV4fhB4TEgIFnMEig/E664qkpTz2UNY5+t
         pGwg==
X-Gm-Message-State: APuU4Z+9vlwgejIl61wcg0hhleJJYI3KFNGJtFk/y16n+XPWN5vQxiM0
	qMradjsFF5x68jkxcHXwPzkydoxHnIY2S5q0OG0epg6OK2yOW6/wkELz5W+HJZ8olUDFbEDI
X-Gm-Gg: AZFdTZfPAJRrkioahL++QmE4BRVH//NJTSg8SKMU6k6IhuhjnlDH7UxXpXMfLgIgVpd
	q4M0+wF8JA8TJY6Z/vIoPoAogOdclas1SQSdjpHsmgMPN/4Y7vs9QnqV9O7v79bRbmCv9vRWIdH
	O9rurKjMZfmAT2aMCiLiZlYcFY5DXJqHNRQabnO+S191cuRgKaKhBUGH1/NmHrGsjH0j1vsquH4
	RucOt4/3hyUhZ0W8r6PzWYie/C0w5mUI/Ed0l99q/9dWVimFC9Bxt6kkvBORhhUZTJqs5CeWEI0
	Q61Z+tvfdosn7XX9TMRr6VAGWRggGqLPMm/FV52apLRK5iEwxBJ6WDLFaJlzNSdcehYuWr04lf2
	B4TUR65u2QdK3xB55Be8Ot1vv8rs3KcGJQWNaPuZD2xMUZWVZz/YntdcgtNbSu27fiF5wI256pj
	dVJ0rh8ZSRaY3tVJGEPF9wt1gpuOstzqSiE1wfAaFMt9exRrPijYv0mrBB4oLuiTjFtWoGoM96q
	c9QW6FB+xCYYhn0JBv3PRWMBsHMvd3+b9p2iUaEpLBXDUIlkjKKvSUX/04rLrcNm+U6QKgT77nJ
	HMPHvjeVtFwMuuzZ0Mk0p+J59giTZNhqWdv7/zJ4FvCANkJ8lHCK79Hw/2M=
X-Received: by 2002:a05:600c:638f:b0:4bb:6752:8400 with SMTP id 5b1f17b1804b1-4bb8881a2bbmr658069855e9.17.1796089992390;
        Mon, 30 Nov 2026 17:53:12 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.53.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:53:11 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v2 16/43] arm64: Introduce macros required for boot-time page size selection
Date: Tue,  1 Dec 2026 01:51:48 +0000
Message-ID: <20261201015240.1017259-17-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_175314_647648_8D24E983 
X-CRM114-Status: GOOD (  17.92  )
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

Supporting a page size that is chosen at boot time needs the page and
page table geometry to be expressed in terms of values that can later
become variables, along with compile-time limits for code that needs a
constant.

Add asm/pgtable-geometry.h, which defines PAGE_SHIFT_MIN/MAX,
PAGE_SIZE_MIN/MAX and PAGE_MASK_MIN/MAX, together with ptg_*
definitions for the page, PMD, PUD, P4D and PGD shifts, the contiguous
PTE/PMD shifts and the number of page table levels. PAGE_SHIFT,
PMD_SHIFT, PUD_SHIFT, P4D_SHIFT, PGDIR_SHIFT, CONT_PTE_SHIFT and
CONT_PMD_SHIFT are now defined through them. Add MAX_PTRS_PER_PTE/PMD/
PUD/P4D for code that needs the largest possible table size as a
constant.

For now every ptg_* value is derived from the compile-time page size
configuration and both limits equal CONFIG_PAGE_SHIFT, so there is no
functional change. Later patches turn them into runtime values.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit 9c901bc468652489bb381b43d47fa122b9faa392)
---
 arch/arm64/include/asm/page-def.h         |  9 +++++++-
 arch/arm64/include/asm/pgtable-geometry.h | 28 +++++++++++++++++++++++
 arch/arm64/include/asm/pgtable-hwdef.h    | 16 ++++++++-----
 3 files changed, 46 insertions(+), 7 deletions(-)
 create mode 100644 arch/arm64/include/asm/pgtable-geometry.h

diff --git a/arch/arm64/include/asm/page-def.h b/arch/arm64/include/asm/page-def.h
index e0ef167519e6..dd9e164e1978 100644
--- a/arch/arm64/include/asm/page-def.h
+++ b/arch/arm64/include/asm/page-def.h
@@ -9,9 +9,16 @@
 #define __ASM_PAGE_DEF_H
 
 #include <linux/const.h>
+#include <asm/pgtable-geometry.h>
 
 #include <vdso/page.h>
 
-#include <asm-generic/pgtable-geometry.h>
+/* PAGE_SHIFT determines the page size */
+#undef PAGE_SHIFT
+#undef PAGE_SIZE
+#undef PAGE_MASK
+#define PAGE_SHIFT		ptg_page_shift
+#define PAGE_SIZE		(_AC(1, UL) << PAGE_SHIFT)
+#define PAGE_MASK		(~(PAGE_SIZE-1))
 
 #endif /* __ASM_PAGE_DEF_H */
diff --git a/arch/arm64/include/asm/pgtable-geometry.h b/arch/arm64/include/asm/pgtable-geometry.h
new file mode 100644
index 000000000000..62fe125909c0
--- /dev/null
+++ b/arch/arm64/include/asm/pgtable-geometry.h
@@ -0,0 +1,28 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef ASM_PGTABLE_GEOMETRY_H
+#define ASM_PGTABLE_GEOMETRY_H
+
+#define ARM64_PAGE_SHIFT_4K	12
+#define ARM64_PAGE_SHIFT_16K	14
+#define ARM64_PAGE_SHIFT_64K	16
+
+#define PAGE_SHIFT_MIN		CONFIG_PAGE_SHIFT
+#define PAGE_SIZE_MIN		(_AC(1, UL) << PAGE_SHIFT_MIN)
+#define PAGE_MASK_MIN		(~(PAGE_SIZE_MIN-1))
+
+#define PAGE_SHIFT_MAX		CONFIG_PAGE_SHIFT
+#define PAGE_SIZE_MAX		(_AC(1, UL) << PAGE_SHIFT_MAX)
+#define PAGE_MASK_MAX		(~(PAGE_SIZE_MAX-1))
+
+#include <asm-generic/pgtable-geometry.h>
+
+#define ptg_page_shift		CONFIG_PAGE_SHIFT
+#define ptg_pmd_shift		ARM64_HW_PGTABLE_LEVEL_SHIFT(2)
+#define ptg_pud_shift		ARM64_HW_PGTABLE_LEVEL_SHIFT(1)
+#define ptg_p4d_shift		ARM64_HW_PGTABLE_LEVEL_SHIFT(0)
+#define ptg_pgdir_shift		ARM64_HW_PGTABLE_LEVEL_SHIFT(4 - CONFIG_PGTABLE_LEVELS)
+#define ptg_cont_pte_shift	(CONFIG_ARM64_CONT_PTE_SHIFT + PAGE_SHIFT)
+#define ptg_cont_pmd_shift	(CONFIG_ARM64_CONT_PMD_SHIFT + PMD_SHIFT)
+#define ptg_pgtable_levels	CONFIG_PGTABLE_LEVELS
+
+#endif /* ASM_PGTABLE_GEOMETRY_H */
diff --git a/arch/arm64/include/asm/pgtable-hwdef.h b/arch/arm64/include/asm/pgtable-hwdef.h
index 72f31800c703..60e34018d5fa 100644
--- a/arch/arm64/include/asm/pgtable-hwdef.h
+++ b/arch/arm64/include/asm/pgtable-hwdef.h
@@ -47,39 +47,43 @@
 #define ARM64_HW_PGTABLE_LEVEL_SHIFT(n)	(PTDESC_TABLE_SHIFT * (4 - (n)) + PTDESC_ORDER)
 
 #define PTRS_PER_PTE		(1 << PTDESC_TABLE_SHIFT)
+#define MAX_PTRS_PER_PTE	(1 << (PAGE_SHIFT_MAX - PTDESC_ORDER))
 
 /*
  * PMD_SHIFT determines the size a level 2 page table entry can map.
  */
 #if CONFIG_PGTABLE_LEVELS > 2
-#define PMD_SHIFT		ARM64_HW_PGTABLE_LEVEL_SHIFT(2)
+#define PMD_SHIFT		ptg_pmd_shift
 #define PMD_SIZE		(_AC(1, UL) << PMD_SHIFT)
 #define PMD_MASK		(~(PMD_SIZE-1))
 #define PTRS_PER_PMD		(1 << PTDESC_TABLE_SHIFT)
+#define MAX_PTRS_PER_PMD	(1 << (PAGE_SHIFT_MAX - PTDESC_ORDER))
 #endif
 
 /*
  * PUD_SHIFT determines the size a level 1 page table entry can map.
  */
 #if CONFIG_PGTABLE_LEVELS > 3
-#define PUD_SHIFT		ARM64_HW_PGTABLE_LEVEL_SHIFT(1)
+#define PUD_SHIFT		ptg_pud_shift
 #define PUD_SIZE		(_AC(1, UL) << PUD_SHIFT)
 #define PUD_MASK		(~(PUD_SIZE-1))
 #define PTRS_PER_PUD		(1 << PTDESC_TABLE_SHIFT)
+#define MAX_PTRS_PER_PUD	(1 << (PAGE_SHIFT_MAX - PTDESC_ORDER))
 #endif
 
 #if CONFIG_PGTABLE_LEVELS > 4
-#define P4D_SHIFT		ARM64_HW_PGTABLE_LEVEL_SHIFT(0)
+#define P4D_SHIFT		ptg_p4d_shift
 #define P4D_SIZE		(_AC(1, UL) << P4D_SHIFT)
 #define P4D_MASK		(~(P4D_SIZE-1))
 #define PTRS_PER_P4D		(1 << PTDESC_TABLE_SHIFT)
+#define MAX_PTRS_PER_P4D	(1 << (PAGE_SHIFT_MAX - PTDESC_ORDER))
 #endif
 
 /*
  * PGDIR_SHIFT determines the size a top-level page table entry can map
  * (depending on the configuration, this level can be -1, 0, 1 or 2).
  */
-#define PGDIR_SHIFT		ARM64_HW_PGTABLE_LEVEL_SHIFT(4 - CONFIG_PGTABLE_LEVELS)
+#define PGDIR_SHIFT		ptg_pgdir_shift
 #define PGDIR_SIZE		(_AC(1, UL) << PGDIR_SHIFT)
 #define PGDIR_MASK		(~(PGDIR_SIZE-1))
 #define PTRS_PER_PGD		(1 << (VA_BITS - PGDIR_SHIFT))
@@ -87,12 +91,12 @@
 /*
  * Contiguous page definitions.
  */
-#define CONT_PTE_SHIFT		(CONFIG_ARM64_CONT_PTE_SHIFT + PAGE_SHIFT)
+#define CONT_PTE_SHIFT		ptg_cont_pte_shift
 #define CONT_PTES		(1 << (CONT_PTE_SHIFT - PAGE_SHIFT))
 #define CONT_PTE_SIZE		(CONT_PTES * PAGE_SIZE)
 #define CONT_PTE_MASK		(~(CONT_PTE_SIZE - 1))
 
-#define CONT_PMD_SHIFT		(CONFIG_ARM64_CONT_PMD_SHIFT + PMD_SHIFT)
+#define CONT_PMD_SHIFT		ptg_cont_pmd_shift
 #define CONT_PMDS		(1 << (CONT_PMD_SHIFT - PMD_SHIFT))
 #define CONT_PMD_SIZE		(CONT_PMDS * PMD_SIZE)
 #define CONT_PMD_MASK		(~(CONT_PMD_SIZE - 1))

