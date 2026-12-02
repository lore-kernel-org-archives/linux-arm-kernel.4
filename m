Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06B35606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 00:20:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bcZ5WmJD;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZnMQVo7v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=s2fOAdrtVYvagjfkHMsyc9kLqHnKU5hBzdExalqpdFg=; b=bcZ5WmJDuHbqyJFPKEvUehcvwk
	OiIZstzGLDAF9P1S4Tceu/o7th+YCK5qjdLa3JpWN1X+WEHqiI/hEjOOuQsdUA7B0KPcv5vI1ebcT
	r8n+kvPEYijx1PpxaPDLaWGh0bn1J4BSiGumGo4yKRoC8X7eHtoN/TiS6LrijrwzejbiyqjxR95EP
	NnKhUB6cJSFrx86C223wfzUDACGg/BNRj/Sak+vslvwwi25+NRBUGunRaHD/gBO4PQ9BEAmtul+le
	3y80AXfXdPwlTrUc8nOFJiwhEV5LfzCIMAe+XwP8FsMhqIJ9AEZK8tWRdnCmLwHP1KtTgj0c9oXRH
	Ti1tGNtQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYY53-00000009jK8-3bkQ;
	Wed, 02 Dec 2026 00:20:17 +0000
Received: from mail-pf1-x448.google.com ([2607:f8b0:4864:20::448])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYY50-00000009jDu-1faH
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 00:20:15 +0000
Received: by mail-pf1-x448.google.com with SMTP id d2e1a72fcca58-8b647bbf87aso9558108b3a.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 16:20:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796170813; x=1796775613; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s2fOAdrtVYvagjfkHMsyc9kLqHnKU5hBzdExalqpdFg=;
        b=ZnMQVo7vqi61cXUAdeCaZrULiore/K1l76+AvFlHPFH4/Otg5soJ41IE1p0Wp0Bb3F
         vkG0JyApjF5bSq4K0FyLkgxLsSJnDvjM6f3wW3QecnEK+jzNf1SjHi/jVKQrgluVOve0
         uYh366VohBAqPe6y2yHyzRSUWV4edVebTGxqy4+QZFj/Lo7BZePUSPpjYtCK2lOKaRQW
         Bms48r39p5b50TBLuPMq3hyxIxnwED0X4cKEO/X/+3e6JsA9PFPNuSzkBja5T01tq6oI
         Tzg24Pajf/mJAmMTFnrYq8uKRICBSk3osXP1rPG8d0p6KCHbKg9tf0du95hcQEeWCpnj
         OGfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170813; x=1796775613;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s2fOAdrtVYvagjfkHMsyc9kLqHnKU5hBzdExalqpdFg=;
        b=OCLiJ2K9tHngc1i3HMgdXH7w9MYGdyIU+xTrtChqfPTE+Uh15mKDeEfLLtaREuP/D8
         0HfsThShYfMPuYVVq5NwIJfm+DbYh5JU8H657eWai1NWVD6+tPzh8xa/cd1nBBxCuIFw
         AZyzBkV02qZ7ChyhhcNSTvBsNIRxPYhWhMml2ijpxtl2kfq5XRPArPgodmAckXSWGh9e
         BtwnJ26mfF1yWj9wf6Pgbj1Hd5KI1VqhoZO2oRCrHQNVMHtLYp/Id1ISivfS/R/A/+Ph
         XOhDaIHsxGlhnUblA3nzGzO3hbtXp0670HRO28+Z2PsDizUStnvPRtXYSZGiRp5G3qh/
         sg0Q==
X-Forwarded-Encrypted: i=1; AL+hErGrhpJoN8VaEhOuhSJGFQWNkFmJZqogvRdLOeiQjYcrl5WkNhp2PO/krjn6yv6aswD2a5kcqFFU5/9cqqZh6TvB@lists.infradead.org
X-Gm-Message-State: APuU4Z+Edr2IL1as8MxPu240Zg40W/gXNP9t39SfByeIJSrCMsGsT8mv
	jGT4vB3ycu2f0qbjDpNjbYnS9t2ydi9cfEZ2tDrcb2c7BZQQDo68yMdOqick/NI1fzhZiaQtP/V
	NnBqHEP+wa2ZeUwIXQ1eVZXIAJg==
X-Received: from pfbmy11-n2.prod.google.com ([2002:a05:6a00:6d4b:20b0:8be:87fe:7950])
 (user=suseendranb job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:4405:b0:880:e4a7:b1aa with SMTP id d2e1a72fcca58-8c87daf2130mr38481456b3a.55.1796170812514;
 Tue, 01 Dec 2026 16:20:12 -0800 (PST)
Date: Wed,  2 Dec 2026 00:19:39 +0000
In-Reply-To: <20261202001946.1226273-1-suseendranb@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202001946.1226273-1-suseendranb@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202001946.1226273-5-suseendranb@google.com>
Subject: [RFC PATCH 04/11] arm64/mm: support unmapping boot carveouts from the
 linear map
From: Suseendran Bhaskaran <suseendranb@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
	Dan Williams <djbw@kernel.org>, David Hildenbrand <david@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Alison Schofield <alison.schofield@intel.com>, 
	Andy Lutomirski <luto@kernel.org>, Borislav Petkov <bp@alien8.de>, 
	Catalin Marinas <catalin.marinas@arm.com>, Changyuan Lyu <changyuanl@google.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Dave Jiang <dave.jiang@intel.com>, 
	David Rientjes <rientjes@google.com>, Frank van der Linden <fvdl@google.com>, "H. Peter Anvin" <hpa@zytor.com>, 
	Ingo Molnar <mingo@redhat.com>, Ira Weiny <iweiny@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	"Liam R. Howlett" <liam@infradead.org>, Mark Rutland <mark.rutland@arm.com>, 
	Michal Hocko <mhocko@suse.com>, Oscar Salvador <osalvador@suse.de>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Peter Zijlstra <peterz@infradead.org>, 
	Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Thomas Gleixner <tglx@kernel.org>, 
	Vishal Verma <vishal.l.verma@intel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Will Deacon <will@kernel.org>, kexec@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-cxl@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	nvdimm@lists.linux.dev, x86@kernel.org, 
	Suseendran Bhaskaran <suseendranb@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_162014_527090_06322B87 
X-CRM114-Status: GOOD (  19.83  )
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
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

paging_init() maps all initial mappable memblock RAM into swapper_pg_dir
before NUMA setup. If memory carved out after NUMA discovery stays mapped
in the linear map, __create_pgd_mapping() hits BUG_ON() when a driver
later calls arch_add_memory() across an existing block or contiguous leaf
(on FEAT_BBML3 CPUs or under rodata != full) or with incompatible
attributes (such as pgprot_noncached(), or pgprot_decrypted() in CCA
Realm guests).

Implement the boot carveout unmap hooks for arm64:

 - Use PTE mappings in map_mem() when boot carveout unmapping is active
   on a !FEAT_BBML3 boot CPU, leaving runtime arch_add_memory() block
   mappings intact.
 - Split straddling boundary leaves via split_kernel_leaf_mapping_locked()
   when !force_pte_mapping() && cpu_supports_bbml3() (otherwise guarding
   against unsplit leaves) and unmap carved ranges via
   __remove_pgd_mapping() before SMP bringup.
 - Free PG_reserved early page tables via free_reserved_page() in
   free_hotplug_pgtable_page().

Signed-off-by: Suseendran Bhaskaran <suseendranb@google.com>
---
 arch/arm64/mm/mmu.c | 54 +++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 52 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/mm/mmu.c b/arch/arm64/mm/mmu.c
index a61464cf7367..e99c8b21f603 100644
--- a/arch/arm64/mm/mmu.c
+++ b/arch/arm64/mm/mmu.c
@@ -19,6 +19,7 @@
 #include <linux/memblock.h>
 #include <linux/memremap.h>
 #include <linux/memory.h>
+#include <linux/overflow.h>
 #include <linux/fs.h>
 #include <linux/io.h>
 #include <linux/mm.h>
@@ -776,6 +777,8 @@ static int split_kernel_leaf_mapping_locked(unsigned long addr)
 	return ret;
 }
 
+static bool linear_map_boot_unmap __initdata;
+
 static inline bool force_pte_mapping(void)
 {
 	const bool bbml3 = system_capabilities_finalized() ?
@@ -1205,7 +1208,8 @@ static void __init map_mem(void)
 
 	linear_map_requires_bbml3 = !force_pte_mapping() && can_set_direct_map();
 
-	if (force_pte_mapping())
+	if (force_pte_mapping() ||
+	    (linear_map_boot_unmap && !cpu_supports_bbml3()))
 		flags |= NO_BLOCK_MAPPINGS | NO_CONT_MAPPINGS;
 
 	/*
@@ -1495,7 +1499,10 @@ static void free_hotplug_page_range(struct page *page, size_t size,
 
 static void free_hotplug_pgtable_page(struct page *page)
 {
-	pagetable_free(page_ptdesc(page));
+	if (PageReserved(page))
+		free_reserved_page(page);
+	else
+		pagetable_free(page_ptdesc(page));
 }
 
 static bool pgtable_range_aligned(unsigned long start, unsigned long end,
@@ -2147,6 +2154,49 @@ static bool addr_splits_kernel_leaf(unsigned long addr)
 	return !IS_ALIGNED(addr, PAGE_SIZE);
 }
 
+void __init arch_boot_carveout_enable(void)
+{
+	linear_map_boot_unmap = true;
+}
+
+void __init arch_boot_carveout_early(phys_addr_t start, phys_addr_t size)
+{
+}
+
+int __init arch_boot_carveout_unmap(phys_addr_t start, phys_addr_t size)
+{
+	unsigned long vstart, vend;
+	phys_addr_t end;
+	int err = 0;
+
+	if (!size || check_add_overflow(start, size, &end) ||
+	    !PAGE_ALIGNED(start | size))
+		return -EINVAL;
+	if (WARN_ON_ONCE(!page_alloc_available || num_online_cpus() > 1))
+		return -EBUSY;
+
+	vstart = __phys_to_virt(start);
+	vend = __phys_to_virt(end);
+
+	if (!force_pte_mapping() && cpu_supports_bbml3()) {
+		mutex_lock(&pgtable_split_lock);
+		lazy_mmu_mode_enable();
+		err = split_kernel_leaf_mapping_locked(vstart);
+		if (!err)
+			err = split_kernel_leaf_mapping_locked(vend);
+		lazy_mmu_mode_disable();
+		mutex_unlock(&pgtable_split_lock);
+		if (err)
+			return err;
+	} else if (WARN_ON_ONCE(addr_splits_kernel_leaf(vstart) ||
+				addr_splits_kernel_leaf(vend))) {
+		return -EBUSY;
+	}
+
+	__remove_pgd_mapping(swapper_pg_dir, vstart, size);
+	return 0;
+}
+
 static bool can_unmap_without_split(unsigned long pfn, unsigned long nr_pages)
 {
 	unsigned long phys_start, phys_end, start, end;

