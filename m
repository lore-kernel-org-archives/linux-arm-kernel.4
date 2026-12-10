Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39ED5606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 17:53:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=faLebeye;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AjKh1N+k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ljYCPSRrTW6JHjkFrt3VMW2OJr7J8El52lsI/jso89s=; b=faLebeyeLj8EPl3sjzpXH2SgiD
	owCNdde7sCwwJXQ3RkixMSrASuDuAQZx5LF2avH5TWwIY/lpsLYYKO/Zvvnppn9CjbB+L5MO2jTYH
	AnW/WYuEto38m3W69tNOl0nrwtER0duMClAKhxGKb3aLDGsib3JrmR7YwAvxylXHrOTXzINHAuYAy
	eFIfMdo9wbx1RAXP76NXGWYZxsR9D6FSpeSzdCsQN0Vwlzsqu0K4likO9O3SlSKXHup3vbcUu58cj
	ex45uHkrGnVMjP6uNo2C4D4vEuhIZTwRijX0LS+my6v826P1324eHNxrG7uVMXH5p4ZfADIBjyFBO
	R46BM+YA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiJq-0000000GB4N-2mxV;
	Thu, 10 Dec 2026 17:52:38 +0000
Received: from mail-wm1-x348.google.com ([2a00:1450:4864:20::348])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiJl-0000000GAxZ-2wQ5
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 17:52:35 +0000
Received: by mail-wm1-x348.google.com with SMTP id 5b1f17b1804b1-4a359c7f47bso582095e9.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 09:52:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796925151; x=1797529951; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ljYCPSRrTW6JHjkFrt3VMW2OJr7J8El52lsI/jso89s=;
        b=AjKh1N+k1A4CXV/YlUEGrE7imTvLopw0bwbGxUkNSOtXvHcXCQdJgLBdLdsIB4rHOI
         FVzeTY5MRsL0e8FneEc2hHECbbgekTEAcIIG13XNk5velBCZRTW/hO7IBbjmopj2ku/W
         OnJZXJflBR3a/W4hm2XWC/Q78fSPaI5RKAYdOQBIysD0K+CvRLJJ6ALpz6zzcPB4eEL5
         JkgYc+VZP+WCL24DBF3LwaqqfuL1lMMZN6saG6f30r6nEo774cU7mMJpwpQHEVH0rviZ
         mhpQPw0Z70glTsMYZLiCNGQm57zZQxEqlEnu+K2QFwEFAaLtPEvHdCCf7/PAUP94WsYB
         L/nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925151; x=1797529951;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ljYCPSRrTW6JHjkFrt3VMW2OJr7J8El52lsI/jso89s=;
        b=szeQe5OI1OjjDkcdWoTk6S/y5UEYrHpX917f+U7/68b4XF2PMDmlRRDv5OBqQsEq+i
         AkM1dBlY09+WsdH8fR2dv+mIZqqRwrtcpxvyvA9NRWqHHtydouF0Jp5sFQs+8MfIuidr
         TIv/go7GDprYuzusfIqDX8fEPFKLt2jWk3DPNDUrKY8csrkpI3iV+dYfpfK+gYMRkoVn
         muFAcmVU8UO7eKHASDdoplxjOrJrNqw7lEkgowF9NtjJGTEXEqh1YPNG4oAAXvvLjxCQ
         FY19SOjlOUgqtLMSMfgv/pxilGEDw9dKAD29ZHQwLATl0p47Trf8ZF24CMF1IHd/8eIu
         Hvrw==
X-Forwarded-Encrypted: i=1; AL+hErEV7ERTf2jscXotRLWOiS+aA3OPYChb8yAkfcZ77N9nWhROOoTQpt1F3DW1n2AXCRdLdX9aiEHfPPq3iUhYvvv4@lists.infradead.org
X-Gm-Message-State: APuU4Z89K/PL2Qd0pxmnEzCltf6SEjrQE7YNGEIVRjUZXESWRFp/XhXh
	V/QD5liDI2u5eePfYkkqBox7xtFICKaXZjzcSPO1T+/Lh8KL3yb7YNnIk/Srd5T7dodAWaVSm4T
	/iyEk/PqMh6tzF/3Pp+aWMQ==
X-Received: from wmbz15.prod.google.com ([2002:a05:600c:c08f:b0:4ae:362d:4d6c])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:c087:b0:4a3:5aee:2c25 with SMTP id 5b1f17b1804b1-4bc27a34044mr1514815e9.31.1796925150787;
 Thu, 10 Dec 2026 09:52:30 -0800 (PST)
Date: Thu, 10 Dec 2026 17:52:08 +0000
In-Reply-To: <20261210175209.224169-1-vdonnefort@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210175209.224169-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210175209.224169-9-vdonnefort@google.com>
Subject: [PATCH v4 8/9] arm64: Introduce zap_direct_map() and restore_direct_map()
From: Vincent Donnefort <vdonnefort@google.com>
To: catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org, 
	akpm@linux-foundation.org, m.szyprowski@samsung.com, jenswi@kernel.org, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: mark.rutland@arm.com, robin.murphy@arm.com, ryan.roberts@arm.com, 
	sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org, 
	thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, 
	iommu@lists.linux.dev, op-tee@lists.trustedfirmware.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_095233_938931_8A194A17 
X-CRM114-Status: GOOD (  24.77  )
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
X-Spam-Status: No, score=-27.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When memory is lent to secure world (e.g. via Arm FF-A), fatal CPU
speculative reads can still occur while it retains a cacheable direct
mapping. Add zap_direct_map() and restore_direct_map() to allow modules
to unmap and remap lent memory. To zap the direct map, either the entire
direct map is at PTE-level (e.g. rodata=on) or the range lies in a
MEMBLOCK_PTEMAP region (e.g. "lendable-dma-pool").

zap_direct_map() guarantees no CPU access from non-secure is possible by
invalidating the lent memory and the TLB. It also protects against
hibernation until all pages are accessible again.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 arch/Kconfig               |   5 +
 arch/arm64/Kconfig         |   1 +
 arch/arm64/mm/pageattr.c   | 232 +++++++++++++++++++++++++++++++++++++
 include/linux/set_memory.h |  18 +++
 4 files changed, 256 insertions(+)

diff --git a/arch/Kconfig b/arch/Kconfig
index 1163736de1f9..b466ae33e569 100644
--- a/arch/Kconfig
+++ b/arch/Kconfig
@@ -359,6 +359,11 @@ config ARCH_HAS_SET_MEMORY
 config ARCH_HAS_SET_DIRECT_MAP
 	bool
 
+# Select if arch provides zap_direct_map() and restore_direct_map()
+config ARCH_HAS_ZAP_DIRECT_MAP
+	bool
+	depends on ARCH_HAS_SET_DIRECT_MAP
+
 #
 # Select if the architecture provides the arch_dma_set_uncached symbol to
 # either provide an uncached segment alias for a DMA allocation, or
diff --git a/arch/arm64/Kconfig b/arch/arm64/Kconfig
index 9b08b2457a55..b551c8d5effa 100644
--- a/arch/arm64/Kconfig
+++ b/arch/arm64/Kconfig
@@ -47,6 +47,7 @@ config ARM64
 	select ARCH_HAS_HW_PTE_YOUNG
 	select ARCH_HAS_SETUP_DMA_OPS
 	select ARCH_HAS_SET_DIRECT_MAP
+	select ARCH_HAS_ZAP_DIRECT_MAP
 	select ARCH_HAS_SET_MEMORY
 	select ARCH_HAS_FORCE_DMA_UNENCRYPTED
 	select ARCH_STACKWALK
diff --git a/arch/arm64/mm/pageattr.c b/arch/arm64/mm/pageattr.c
index 07d3dd932459..697e77cbb2bf 100644
--- a/arch/arm64/mm/pageattr.c
+++ b/arch/arm64/mm/pageattr.c
@@ -2,11 +2,17 @@
 /*
  * Copyright (c) 2014, The Linux Foundation. All rights reserved.
  */
+#include <linux/atomic.h>
+#include <linux/bsearch.h>
 #include <linux/kernel.h>
+#include <linux/memblock.h>
 #include <linux/mm.h>
 #include <linux/module.h>
 #include <linux/mem_encrypt.h>
 #include <linux/sched.h>
+#include <linux/set_memory.h>
+#include <linux/slab.h>
+#include <linux/suspend.h>
 #include <linux/vmalloc.h>
 #include <linux/pagewalk.h>
 
@@ -374,6 +380,232 @@ int set_direct_map_default_noflush(struct page *page, unsigned int numpages)
 	return __set_direct_map_default_noflush(page, numpages);
 }
 
+#define DIRECT_MAP_ZAP_DISABLED	-1
+
+struct ptemap_range {
+	phys_addr_t start;
+	phys_addr_t end;
+};
+
+static struct ptemap_range *ptemap_ranges __ro_after_init;
+static unsigned int nr_ptemap_ranges __ro_after_init;
+static atomic_t direct_map_zapped;
+
+static int ptemap_range_cmp(const void *key, const void *elem)
+{
+	const struct ptemap_range *req = key;
+	const struct ptemap_range *r = elem;
+
+	if (req->start < r->start)
+		return -1;
+	if (req->start >= r->end)
+		return 1;
+	return 0;
+}
+
+static bool is_ptemap_range(struct page *page, unsigned int nr)
+{
+	phys_addr_t start = page_to_phys(page);
+	phys_addr_t end = start + ((phys_addr_t)nr << PAGE_SHIFT);
+	struct ptemap_range key = { .start = start, .end = end };
+	const struct ptemap_range *r;
+
+	r = bsearch(&key, ptemap_ranges, nr_ptemap_ranges,
+		    sizeof(*ptemap_ranges), ptemap_range_cmp);
+	return r && end <= r->end;
+}
+
+/**
+ * zap_direct_map() - Remove a page range from the kernel direct map
+ * @page:	First page of the memory region
+ * @nr:		Number of pages
+ *
+ * Cleans and invalidates caches and removes the memory range from the kernel
+ * direct map to prevent speculative CPU accesses. Must be paired with
+ * restore_direct_map().
+ *
+ * Context: Process context. May sleep.
+ * Return:
+ * * 0		- Success.
+ * * -EINVAL	- Invalid @page or @nr is 0.
+ * * -ENODEV	- Direct map cannot be modified and no MEMBLOCK_PTEMAP regions.
+ * * -EFAULT	- MEMBLOCK_PTEMAP regions exist, but [@page, @page + @nr) is
+ *		  outside them.
+ * * -EBUSY	- Direct map zapping is temporarily disabled (hibernation).
+ */
+int zap_direct_map(struct page *page, unsigned int nr)
+{
+	unsigned long start, end;
+	bool in_ptemap;
+	int ret;
+
+	might_sleep();
+
+	if (!page || !nr)
+		return -EINVAL;
+
+	in_ptemap = is_ptemap_range(page, nr);
+	if (!in_ptemap && !can_set_direct_map())
+		return nr_ptemap_ranges ? -EFAULT : -ENODEV;
+
+	/* Provides full ordering */
+	if (!atomic_add_unless(&direct_map_zapped, 1, DIRECT_MAP_ZAP_DISABLED))
+		return -EBUSY;
+
+	start = (unsigned long)page_address(page);
+	end = start + ((unsigned long)nr << PAGE_SHIFT);
+
+	/* Flush any lazy vmap TLB aliases left from a previous use */
+	vm_unmap_aliases();
+
+	dcache_clean_inval_poc(start, end);
+
+	if (in_ptemap)
+		ret = __set_direct_map_invalid_noflush(page, nr);
+	else
+		ret = set_direct_map_invalid_noflush(page, nr);
+
+	if (ret) {
+		atomic_dec(&direct_map_zapped);
+		return ret;
+	}
+
+	flush_tlb_kernel_range(start, end);
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(zap_direct_map);
+
+/**
+ * restore_direct_map() - Restore a zapped page range in the direct map
+ * @page:	First page of the memory region
+ * @nr:		Number of pages
+ *
+ * Restores the default kernel direct mapping and invalidates caches for a range
+ * previously zapped with zap_direct_map().
+ *
+ * Context: Any context.
+ */
+void restore_direct_map(struct page *page, unsigned int nr)
+{
+	unsigned long start, end;
+
+	if (WARN_ON_ONCE(!page || !nr))
+		return;
+
+	if (WARN_ON_ONCE(!is_ptemap_range(page, nr) && !can_set_direct_map()))
+		return;
+
+	if (WARN_ON_ONCE(__set_direct_map_default_noflush(page, nr)))
+		return;
+
+	start = (unsigned long)page_address(page);
+	end = start + ((unsigned long)nr << PAGE_SHIFT);
+
+	/*
+	 * In zap_direct_map(), between dcache_clean_inval_poc() and the TLBI,
+	 * CPUs still have valid cacheable mappings and can speculatively
+	 * allocate clean cache lines. Invalidate them before the memory is
+	 * reused.
+	 */
+	dcache_inval_poc(start, end);
+
+	WARN_ON_ONCE(atomic_dec_return_release(&direct_map_zapped) < 0);
+}
+EXPORT_SYMBOL_GPL(restore_direct_map);
+
+static int direct_map_pm_notify(struct notifier_block *nb,
+				unsigned long mode, void *data)
+{
+	/* Prevent hibernation while unmapped pages may be inaccessible */
+	switch (mode) {
+	case PM_HIBERNATION_PREPARE:
+	case PM_RESTORE_PREPARE:
+		if (atomic_cmpxchg_acquire(&direct_map_zapped, 0,
+					   DIRECT_MAP_ZAP_DISABLED))
+			return notifier_from_errno(-EBUSY);
+		break;
+	case PM_POST_HIBERNATION:
+	case PM_POST_RESTORE:
+		atomic_cmpxchg(&direct_map_zapped, DIRECT_MAP_ZAP_DISABLED, 0);
+		break;
+	}
+
+	return NOTIFY_DONE;
+}
+
+static struct notifier_block direct_map_pm_nb = {
+	.notifier_call	= direct_map_pm_notify,
+};
+
+static int __init zap_direct_map_init_ranges(void)
+{
+	struct memblock_region *r;
+	unsigned int nr = 0;
+
+	for_each_mem_region(r) {
+		if (memblock_is_ptemap(r))
+			nr++;
+	}
+
+	if (!nr)
+		return 0;
+
+	ptemap_ranges = kzalloc_objs(*ptemap_ranges, nr);
+	if (!ptemap_ranges)
+		return -ENOMEM;
+
+	for_each_mem_region(r) {
+		phys_addr_t start, end;
+
+		if (!memblock_is_ptemap(r))
+			continue;
+
+		start = PAGE_ALIGN(r->base);
+		end = PAGE_ALIGN_DOWN(r->base + r->size);
+		if (start >= end)
+			continue;
+
+		if (!direct_map_is_ptemap(phys_to_page(start),
+					  (end - start) >> PAGE_SHIFT)) {
+			pr_warn("direct_map: ignoring %pa..%pa: not PTE-mapped\n",
+				&start, &end);
+			continue;
+		}
+
+		if (nr_ptemap_ranges &&
+		    ptemap_ranges[nr_ptemap_ranges - 1].end == start) {
+			ptemap_ranges[nr_ptemap_ranges - 1].end = end;
+		} else {
+			ptemap_ranges[nr_ptemap_ranges].start = start;
+			ptemap_ranges[nr_ptemap_ranges].end = end;
+			nr_ptemap_ranges++;
+		}
+	}
+
+	if (!nr_ptemap_ranges) {
+		kfree(ptemap_ranges);
+		ptemap_ranges = NULL;
+	}
+
+	return 0;
+}
+
+static int __init zap_direct_map_init(void)
+{
+	int ret;
+
+	ret = zap_direct_map_init_ranges();
+	if (ret)
+		pr_warn("direct_map: failed to initialize PTEMAP ranges: %d\n",
+			ret);
+
+	register_pm_notifier(&direct_map_pm_nb);
+
+	return 0;
+}
+early_initcall(zap_direct_map_init);
+
 int __set_memory_enc_dec(unsigned long addr, int numpages, bool encrypt)
 {
 	unsigned long set_prot = 0, clear_prot = 0;
diff --git a/include/linux/set_memory.h b/include/linux/set_memory.h
index 27c32fbabfec..202d90115864 100644
--- a/include/linux/set_memory.h
+++ b/include/linux/set_memory.h
@@ -5,6 +5,10 @@
 #ifndef _LINUX_SET_MEMORY_H_
 #define _LINUX_SET_MEMORY_H_
 
+#include <linux/errno.h>
+
+struct page;
+
 /**
  * DOC: Kernel page table permissions
  *
@@ -164,6 +168,20 @@ static inline bool can_set_direct_map(void)
 #endif
 #endif /* CONFIG_ARCH_HAS_SET_DIRECT_MAP */
 
+#ifdef CONFIG_ARCH_HAS_ZAP_DIRECT_MAP
+int zap_direct_map(struct page *page, unsigned int nr);
+void restore_direct_map(struct page *page, unsigned int nr);
+#else
+static inline int zap_direct_map(struct page *page, unsigned int nr)
+{
+	return -ENODEV;
+}
+
+static inline void restore_direct_map(struct page *page, unsigned int nr)
+{
+}
+#endif /* CONFIG_ARCH_HAS_ZAP_DIRECT_MAP */
+
 #ifdef CONFIG_X86_64
 int set_mce_nospec(unsigned long pfn);
 int clear_mce_nospec(unsigned long pfn);
-- 
2.56.1.987.g2ec0ab4260-goog


