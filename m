Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 736A3606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 01:54:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u4VFfPGQ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ztW0ppuS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Lx9f2CleS/7v5Rk3MLc675DLdTd+cbTCOy4fgU+zgmw=; b=u4VFfPGQhfTfxD
	0m91N11OVFcrm19tav2adWLrSDb1MfRdHus3XgcZH9Ws4pcD9sSI1QOZhblptWUQ/ek+kmwS5dcJq
	Hk6DJK2vpQXPloafE+JkAxuLstQaiFGokvsmDjhPIw7grPZvXDe45gNCnoa1r1hJ8+EE4tmG7pgOg
	blwugMKh9TQeUiP/3oNCrAHZeUGZ89779y3Pokg+yUuX6EF7q6uudkS2m/1Lsai2uCTyfdERxAX54
	SHyXXw5/SdtaFB/Y/uWH+guOU62G6zLmn4WgG8QcY7IRXCN6JouEnlRBDMy+EDv/bGAl5Ac9fwCPL
	9xUosLnp+7xT+6u7UmJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD4I-00000006ENs-1OET;
	Tue, 01 Dec 2026 01:54:06 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD3f-00000006DmS-20N6
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 01:53:36 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4ac95761c85so86912455e9.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 17:53:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090005; x=1796694805; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lx9f2CleS/7v5Rk3MLc675DLdTd+cbTCOy4fgU+zgmw=;
        b=ztW0ppuSzK03Sacsi8q0uUwnH6Ot2ThfEGU1AWqRuATWV9GyuePY8wTg1v9vLyGDAN
         JbAzv48J6lsnFjuFM1mSkOGHXTXfHGq3zNzxxyX5GeVgBKPv0Z1o/VObK6psxFUfWdKX
         yOzRbvgH2t2BMBgZig4YlxVT9e027E98WwTniabeyYzK7IWowD3uRghkcIVi6PpfX52f
         ru26xhUpmvCUHx9Vq1nIV6NiD1A2+cGdjw8ICdWKAosgIcJPV++O1GAQmzl6N+ePIdrs
         qzxejN/hO+mdgEiGPKRDRPqtgOMwX5uIxU22jdGzz7TQiqxc2K2xgg/PqZobMwM2UAMN
         VeFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090005; x=1796694805;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lx9f2CleS/7v5Rk3MLc675DLdTd+cbTCOy4fgU+zgmw=;
        b=atV7Y91+Rvv9sPDXexUxoz+qKZ+bSwP11JJoNnmTFG2y3sb9IUw2dDdZqrvzXJOsAx
         LtFZ7oygVJ58oB1jSwJWpaXi9ZDNiuF0s4APFb+/tJkYZJvVvchUeG5m2NP/TMBesSbb
         NeC6TFbTudEl5c6ZKfpWks3viHARw7I6I/PjnFW5vjHTbr1O1b+3UrXmEuvtSh039SHm
         TtnWphSjvFvps3QEPKZY40XT6BziokMBNfdzuAiNGx/0XgYc9j44f5vRLrQ0utBRFbFV
         cphqw2qGCmgZdQm5BIegwK/MjrhZJZs1BjpHcPZrqmnOQJwCcg5WPMcidPIkxjqf7wzT
         IuKw==
X-Gm-Message-State: APuU4Z/alP3pT1sok57s0GeSv6MAhubzHY6Y+YI4FROd+ndHAKTtGGOE
	qULWIxiS6sj8TDXXCH9+Ide5t2ZwKAvbQ42McK0XtiF+dDG6vbNZI6WHaZxsY3oDOSR3JnQe
X-Gm-Gg: AZFdTZc/HCllba8+HQidaO2EgkWBb0foGDt7RzX9Ms76tGyLqgEkytutYLtIRfqQcNA
	CIXPXlwnrOcrBif05SgQs4OGvQ+pkKkezg9NXcj4PNmnXVK6jK8hpERkKQeg/co5YvCUBByzHMZ
	+awEjViPCN+5C9M98qoI9K3KDBPlTUHFSBFqe4BDxXjjcZZJvsZjlS1sm33ex30kdTkzQ3pq1pa
	f2UQ/UJd8zvLRCcJdK7KnU0eIGKkpUswpxRQMi1mPM+bNzBQXuid2csqnr8buxS0WqnWpgHiNhF
	xSmjUqZBzFR6x+JfcRgsThFhFNhPebEM/CNnpr5Bh76b3prVkz/Fh5s7shKu0Ybo/MaVPO6sPx4
	xYpU3zA5Dfo4NYtktTkoEjpROrjyR3hQ/HV5lnMMGAFxpfukF81zCYcx4wBQ+A3KF60j/Qhra0v
	dmvX6Q7kN0saiN6iqJY9uc1mTSow3gZBVutOL+iCUSg3VMPk4krvqAlPLIgz4feAL+wIiXwLbh6
	U4T+IpkCjNNgbnSetib/bQmMZZWvjg2rTX+KDXdP9SHy8WR3HYXLfYmy4j+xhn8Syr0lAK14RLo
	Iz+lAi+iCv1/RfXj+swSRNjiwbgF/iN18JHA7Q==
X-Received: by 2002:a05:600c:1115:b0:4bb:abcd:4233 with SMTP id 5b1f17b1804b1-4bbabcd428bmr242053645e9.19.1796090005440;
        Mon, 30 Nov 2026 17:53:25 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.53.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:53:25 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Subject: [RFC PATCH v2 23/43] arm64: Map the trampoline rodata at its aligned offset
Date: Tue,  1 Dec 2026 01:51:55 +0000
Message-ID: <20261201015240.1017259-24-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_175327_558497_8A00876B 
X-CRM114-Status: GOOD (  20.90  )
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

The trampoline rodata is now aligned to the next PAGE_SIZE_MAX boundary
after the trampoline text. map_entry_trampoline() still assumed that it
sits in the page immediately following the text, which only holds while
PAGE_SIZE equals PAGE_SIZE_MAX. With a smaller boot-time page size the
rodata would be mapped in the wrong fixmap slot.

Reserve enough fixmap slots to cover the text, the data page and the
alignment padding in the worst case (PAGE_SIZE equal to PAGE_SIZE_MIN),
replacing the FIX_ENTRY_TRAMP_TEXT1..4 slots with FIX_ENTRY_TRAMP_BEGIN
and FIX_ENTRY_TRAMP_END. Export __entry_tramp_rodata_start/end from the
linker script, and have map_entry_trampoline() compute the slot of the
rodata from the physical distance between the end of the text and the
start of the rodata. idmap_ptes and kpti_bbml3_ptes are sized and
aligned for PAGE_SIZE_MAX at the same time.

No functional change for compile-time page sizes.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit 073b8743136dc4a2b2fbe13673437eb0b065134d)
---
 arch/arm64/include/asm/fixmap.h   | 16 +++++++++++-----
 arch/arm64/include/asm/sections.h |  1 +
 arch/arm64/kernel/vmlinux.lds.S   |  4 +++-
 arch/arm64/mm/mmu.c               | 26 ++++++++++++++++----------
 4 files changed, 31 insertions(+), 16 deletions(-)

diff --git a/arch/arm64/include/asm/fixmap.h b/arch/arm64/include/asm/fixmap.h
index 170c3502d723..5ec75d6daf36 100644
--- a/arch/arm64/include/asm/fixmap.h
+++ b/arch/arm64/include/asm/fixmap.h
@@ -65,13 +65,19 @@ enum fixed_addresses {
 #endif /* CONFIG_ACPI_APEI_GHES */
 
 #ifdef CONFIG_UNMAP_KERNEL_AT_EL0
+#define TRAMP_TEXT_SIZE	(PAGE_SIZE_MIN * 3)
 #ifdef CONFIG_RELOCATABLE
-	FIX_ENTRY_TRAMP_TEXT4,	/* one extra slot for the data page */
+#define TRAMP_DATA_SIZE	PAGE_SIZE_MIN
+#define TRAMP_PAD_SIZE	(PAGE_SIZE_MAX - PAGE_SIZE_MIN)
+#else
+#define TRAMP_DATA_SIZE	0
+#define TRAMP_PAD_SIZE	0
 #endif
-	FIX_ENTRY_TRAMP_TEXT3,
-	FIX_ENTRY_TRAMP_TEXT2,
-	FIX_ENTRY_TRAMP_TEXT1,
-#define TRAMP_VALIAS		(__fix_to_virt(FIX_ENTRY_TRAMP_TEXT1))
+#define TRAMP_SIZE	(TRAMP_TEXT_SIZE + TRAMP_DATA_SIZE + TRAMP_PAD_SIZE)
+	FIX_ENTRY_TRAMP_END,
+	FIX_ENTRY_TRAMP_BEGIN = FIX_ENTRY_TRAMP_END +
+				DIV_ROUND_UP(TRAMP_SIZE, PAGE_SIZE_MIN) - 1,
+#define TRAMP_VALIAS		(__fix_to_virt(FIX_ENTRY_TRAMP_BEGIN))
 #endif /* CONFIG_UNMAP_KERNEL_AT_EL0 */
 	__end_of_permanent_fixed_addresses,
 
diff --git a/arch/arm64/include/asm/sections.h b/arch/arm64/include/asm/sections.h
index 51b0d594239e..f61cd8d9d4b1 100644
--- a/arch/arm64/include/asm/sections.h
+++ b/arch/arm64/include/asm/sections.h
@@ -22,6 +22,7 @@ extern char __exittext_begin[], __exittext_end[];
 extern char __irqentry_text_start[], __irqentry_text_end[];
 extern char __mmuoff_data_start[], __mmuoff_data_end[];
 extern char __entry_tramp_text_start[], __entry_tramp_text_end[];
+extern char __entry_tramp_rodata_start[], __entry_tramp_rodata_end[];
 extern char __relocate_new_kernel_start[], __relocate_new_kernel_end[];
 
 static inline size_t entry_tramp_text_size(void)
diff --git a/arch/arm64/kernel/vmlinux.lds.S b/arch/arm64/kernel/vmlinux.lds.S
index eb253341711c..31e398bdc983 100644
--- a/arch/arm64/kernel/vmlinux.lds.S
+++ b/arch/arm64/kernel/vmlinux.lds.S
@@ -139,7 +139,9 @@ jiffies = jiffies_64;
 	*(.entry.tramp.text)				\
 	__entry_tramp_text_end = .;			\
 	. = ALIGN(PAGE_SIZE_MAX);			\
-	*(.entry.tramp.rodata)
+	__entry_tramp_rodata_start = .;			\
+	*(.entry.tramp.rodata)				\
+	__entry_tramp_rodata_end = .;
 #else
 #define TRAMP_TEXT
 #endif
diff --git a/arch/arm64/mm/mmu.c b/arch/arm64/mm/mmu.c
index 8cb8234cc24a..96fc6d843d34 100644
--- a/arch/arm64/mm/mmu.c
+++ b/arch/arm64/mm/mmu.c
@@ -1398,25 +1398,31 @@ static int __init map_entry_trampoline(void)
 		return 0;
 
 	pgprot_t prot = kernel_exec_prot();
-	phys_addr_t pa_start = __pa_symbol(__entry_tramp_text_start);
+	phys_addr_t pa_text = __pa_symbol(__entry_tramp_text_start);
+	phys_addr_t pa_data = __pa_symbol(__entry_tramp_rodata_start);
+	int slot = FIX_ENTRY_TRAMP_BEGIN;
 
 	/* The trampoline is always mapped and can therefore be global */
 	pgprot_val(prot) &= ~PTE_NG;
 
 	/* Map only the text into the trampoline page table */
 	memset(tramp_pg_dir, 0, PGD_SIZE);
-	early_create_pgd_mapping(tramp_pg_dir, pa_start, TRAMP_VALIAS,
+	early_create_pgd_mapping(tramp_pg_dir, pa_text, TRAMP_VALIAS,
 				 entry_tramp_text_size(), prot,
 				 pgd_pgtable_alloc_init_mm, NO_BLOCK_MAPPINGS);
 
 	/* Map both the text and data into the kernel page table */
-	for (i = 0; i < DIV_ROUND_UP(entry_tramp_text_size(), PAGE_SIZE); i++)
-		__set_fixmap(FIX_ENTRY_TRAMP_TEXT1 - i,
-			     pa_start + i * PAGE_SIZE, prot);
+	for (i = 0; i < DIV_ROUND_UP(entry_tramp_text_size(), PAGE_SIZE); i++) {
+		__set_fixmap(slot, pa_text, prot);
+		pa_text += PAGE_SIZE;
+		slot--;
+	}
 
-	if (IS_ENABLED(CONFIG_RELOCATABLE))
-		__set_fixmap(FIX_ENTRY_TRAMP_TEXT1 - i,
-			     pa_start + i * PAGE_SIZE, PAGE_KERNEL_RO);
+	if (IS_ENABLED(CONFIG_RELOCATABLE)) {
+		slot -= (pa_data - pa_text) / PAGE_SIZE;
+		VM_BUG_ON(slot < FIX_ENTRY_TRAMP_END);
+		__set_fixmap(slot, pa_data, PAGE_KERNEL_RO);
+	}
 
 	return 0;
 }
@@ -1442,8 +1448,8 @@ void __pi_map_range(phys_addr_t *pte, u64 limit, u64 start, u64 end,
 		    pgprot_t prot, int level, pte_t *tbl, bool may_use_cont,
 		    u64 va_offset);
 
-static u8 idmap_ptes[IDMAP_LEVELS_MAX - 1][PAGE_SIZE] __aligned(PAGE_SIZE) __ro_after_init,
-	  kpti_bbml3_ptes[IDMAP_LEVELS_MAX - 1][PAGE_SIZE] __aligned(PAGE_SIZE) __ro_after_init;
+static u8 idmap_ptes[IDMAP_LEVELS_MAX - 1][PAGE_SIZE_MAX] __aligned(PAGE_SIZE_MAX) __ro_after_init,
+	  kpti_bbml3_ptes[IDMAP_LEVELS_MAX - 1][PAGE_SIZE_MAX] __aligned(PAGE_SIZE_MAX) __ro_after_init;
 
 static void __init create_idmap(void)
 {

