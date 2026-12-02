Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60B33606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 09:13:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nMzcDCUU;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KCq0Gg1w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=s1j68ZDl9icq4D4Zj7VsWlR4J4avZgt3U9RzjuyIwWo=; b=nMzcDCUUqRCJLI
	+X12A0VhisnsI/i77x0GTmqHLlpmZAM1pw8XHhYDLkEC1NSWJ/YCpU90/qokT6qRT9iDjEMnxMX4k
	K2fbmWIr1NoHxJ5FKm1VleGyppzxxgXHi6Pqz2ON2lQcbaPHR6T1CrlZEpHxKuAEBGj+iLKL7tHHO
	RrifTtGtWthfEB8sLh9/OFfVcUVTMncm4zX7y916cRldiOU4ME1QIaQVesVogFI6s1k7TZwVOUVRa
	nFgTMftCQUBGQihiqlJEafvQ8G6jMcEiDQKtLxKRnEFu/xwuB7WhlGTTNmnjZNI/OKfV4U7UPtIvs
	cvice100JcjRSiqBXjGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgOl-0000000AmOq-3A9i;
	Wed, 02 Dec 2026 09:13:11 +0000
Received: from mail-pj1-x1034.google.com ([2607:f8b0:4864:20::1034])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgOi-0000000AmMl-48O2
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 09:13:11 +0000
Received: by mail-pj1-x1034.google.com with SMTP id 98e67ed59e1d1-3b413997581so8742876a91.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 01:13:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796202788; x=1796807588; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s1j68ZDl9icq4D4Zj7VsWlR4J4avZgt3U9RzjuyIwWo=;
        b=KCq0Gg1wncz3MSQ6dmoUHDLR08UdftZCp8ybUUHySapFxYf0Dzxa6RsTfxWDZNRLQQ
         AEUsTafnAn2wnb3+s9EZrwuIHkRokXUluan18CX8oxIs5jAqu9RTP1Ll+Ok0FhEqC3QR
         v1iXNRp80Ptl7xkWYocIE4gw8uF80I2SVE/UgZlzuyT25D8uNhmEQbkKM0dah5LGvEow
         kPApE2KzM8ihB/Aw/6ZDflx2iV0YkXtq9vp0npomgg0b0bz2rzoFoDtlPztmCPF7yACk
         74HqdLTbah+TgibCzPjLG6iSdWy8yWOvehRQUU55WPvCNROVgWALBgCNLTa3Kg3fu7Jh
         pjRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796202788; x=1796807588;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s1j68ZDl9icq4D4Zj7VsWlR4J4avZgt3U9RzjuyIwWo=;
        b=oRuukxxLDyXbFr9dllSw8tfPMH1veDmjXpvqU5z4/ArFrWMGbJR09LVl5OzOqo5YHA
         HN/u4Um2E3vEFeSkaajFJbi6T7wxf2ue0CjaooTPNtSBR66mZOVw44p0y4DWiTyeJvzf
         MTmw7oYiku8gkT1HTmS9KWa5lR0QMpciV3j8nn67TNEJRU4Q8rLd1gIOdBLo1JC5dLss
         JhPOXFLBL1NtqOQe09CTDRWH9jZ0dN7skKm653qr9Cd/YXOnHXPWQmPsvEE+agoSyy5Q
         h6yUc6+Lg4vP1JkDzvnnaGxgERR5BpINDDATpy0J2PfaWCGD49DGTTwpLmucUd6ZfqWp
         LC+A==
X-Forwarded-Encrypted: i=1; AL+hErGDikkkMVfZKVsdb08IX5vdQZrMzYdv/4nNXci9UsO4BNqIUJ3glUps9bd8CszZ0Or1Z3b2Ly/RTv99fMbxXc2l@lists.infradead.org
X-Gm-Message-State: APuU4Z/AW3GtL/u10dUbd5cK5JyYWHJIuSIRtKtwXxZju9URChHbuyXD
	TafEHdmmswRUMw+uvRMV5OFPCdEBof8zhtjP4A7Gc0AbCw7dqkGHhCSi
X-Gm-Gg: AZFdTZe4ijF4ZzX/SZJRNoXJLf/4/GkWZP0Zb5ZvUDArePK6rtcPnQba8jKT7zS8lmC
	L6MANDV3fwcYClZzdts1f+BLlyS/RMPmd0I/kwa5mC9uT2A2O4gmzfGe9M2jz53Zo16wyKSylul
	eguj04IqGRveGaK8XkNJdigmx3lqCcg75CWwdal1gSeZdnzSK+QCZXZwVEoK5eO0a/c0YDVuTJG
	5zJzxe+ZfYnK5PAqn7JAg0F/iMQn8/FkEdmaTPyxQHkIK1yl0CFVYA0aT7e8ugphFVcYNHs3GUL
	b1ZDDDir7R9fBvVSvXEEZWBmuyOCRFznaPaZ6f2Aoqiy+nzGi5uWOUwZaPv9PafVzML+AaoaqY3
	c3wN/8cw9I9Bya7w0TRThz631A00IVTVEOhn4VUefNco+orGBEwdC6PlvZl2AvUmfP/aIguMzd0
	yQEwH219Xr0hYsvNwvtemEBW8h7UMWQctYqqM8+RxEIO8JcLqTwSYsrnRbmMPwxFj+j/MT5H6Yj
	qUGeXuENau7jv911rvzRPFCN1igHJ6p5sC60dQ31wXDA/XDD01+ACimp2FXbX2n6p8WbEmMsSuj
	dRMDrGVJTqaKnOCso3h6LXiDelXUKE60i/zXBcDs9+u2vlI8FLdHYKrAkuTe8WAeqt8BA1noulq
	Mq3w=
X-Received: by 2002:a17:90b:2f8f:b0:3b0:ad59:7199 with SMTP id 98e67ed59e1d1-3b41c942629mr36193228a91.32.1796202787786;
        Wed, 02 Dec 2026 01:13:07 -0800 (PST)
Received: from mi-OptiPlex-7060.mioffice.cn ([43.224.245.234])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41adcafe0sm65347467a91.16.2026.12.02.01.13.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:13:07 -0800 (PST)
From: Wen Jiang <jiangwenxiaomi@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	linux-mm@kvack.org
Cc: Barry Song <baohua@kernel.org>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Dev Jain <dev.jain@arm.com>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	David Hildenbrand <david@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Leo Yan <leo.yan@arm.com>,
	Xueyuan Chen <xueyuan.chen21@gmail.com>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>,
	kexec@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wen Jiang <jiangwen6@xiaomi.com>
Subject: [RFC PATCH 2/4] mm/vmalloc: add VM_HAS_HUGE_VMAP
Date: Wed,  2 Dec 2026 17:12:10 +0800
Message-Id: <20261202091212.363755-3-jiangwenxiaomi@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202091212.363755-1-jiangwenxiaomi@gmail.com>
References: <20261202091212.363755-1-jiangwenxiaomi@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_011309_034666_BEBED833 
X-CRM114-Status: GOOD (  23.01  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wen Jiang <jiangwen6@xiaomi.com>

vrealloc() frees the tail pages of a shrinking area unless its
page_order is non-zero, as partial freeing would require splitting a
huge mapping, and is_vm_area_hugepages() reports huge mappings from
page_order as well. Both rely on a huge vmalloc area being mapped
either entirely with blocks of 1 << page_order pages or entirely with
base pages.

A follow-up change lets a huge vmalloc area fall back to smaller block
sizes for part of the area. page_order then has to be the smallest
order used, so that the page array can still be walked in steps of
1 << page_order. It can be 0 for an area that still contains PMD or
contiguous PTE mappings.

Add an internal VM_HAS_HUGE_VMAP flag, set when at least part of an
area is mapped with entries larger than PAGE_SIZE, and use it in
vrealloc() and is_vm_area_hugepages() instead of page_order. Together
with page_order it describes the layout:

  !VM_HAS_HUGE_VMAP                  base pages only
  VM_HAS_HUGE_VMAP, page_order == 0  huge mappings plus base pages
  VM_HAS_HUGE_VMAP, page_order > 0   huge mappings only

For vrealloc() and the powerpc set_memory_*() guard, any huge mapping
is reason enough to back off. alloc_large_system_hash() only uses the
result for its boot message.

set_vm_area_page_order() sets the flag for a non-zero order, so for
now the flag is set exactly when page_order is non-zero and there is no
functional change.

Like page_order, the flag is only set by the vmalloc allocation path.
Huge mappings created by vmap() or ioremap() are tracked by neither.

Let kho_preserve_vmalloc() accept the new flag, as it rejects any flag
it does not know about.

Suggested-by: Barry Song <baohua@kernel.org>
Assisted-by: LLM
Signed-off-by: Wen Jiang <jiangwen6@xiaomi.com>
---
 include/linux/vmalloc.h            | 7 ++++---
 kernel/liveupdate/kexec_handover.c | 3 ++-
 mm/vmalloc.c                       | 9 ++++++---
 3 files changed, 12 insertions(+), 7 deletions(-)

diff --git a/include/linux/vmalloc.h b/include/linux/vmalloc.h
index 034a693777ca0..31be61ad88550 100644
--- a/include/linux/vmalloc.h
+++ b/include/linux/vmalloc.h
@@ -40,6 +40,7 @@ struct iov_iter;		/* in uio.h */
 #endif
 #define VM_SPARSE		0x00001000	/* sparse vm_area. not all pages are present. */
 #define VM_REQUIRE_HUGE_VMAP	0x00002000	/* huge page mapping or nothing */
+#define VM_HAS_HUGE_VMAP	0x00004000	/* part of the area has huge mappings */
 
 /* bits [20..32] reserved for arch specific ioremap internals */
 
@@ -265,13 +266,13 @@ static inline bool is_vm_area_hugepages(const void *addr)
 	 * This may not 100% tell if the area is mapped with > PAGE_SIZE
 	 * page table entries, if for some reason the architecture indicates
 	 * larger sizes are available but decides not to use them, nothing
-	 * prevents that. This only indicates the size of the physical page
-	 * allocated in the vmalloc layer.
+	 * prevents that. This only indicates that the vmalloc layer mapped
+	 * at least part of the area with such entries.
 	 */
 #ifdef CONFIG_HAVE_ARCH_HUGE_VMALLOC
 	struct vm_struct *area = find_vm_area(addr);
 
-	return area && area->page_order > 0;
+	return area && (area->flags & VM_HAS_HUGE_VMAP);
 #else
 	return false;
 #endif
diff --git a/kernel/liveupdate/kexec_handover.c b/kernel/liveupdate/kexec_handover.c
index 42c6609a1766a..c2d5823b498a3 100644
--- a/kernel/liveupdate/kexec_handover.c
+++ b/kernel/liveupdate/kexec_handover.c
@@ -1288,7 +1288,8 @@ void kho_unpreserve_pages(struct page *page, unsigned long nr_pages)
 EXPORT_SYMBOL_GPL(kho_unpreserve_pages);
 
 /* vmalloc flags KHO supports */
-#define KHO_VMALLOC_SUPPORTED_FLAGS	(VM_ALLOC | VM_ALLOW_HUGE_VMAP)
+#define KHO_VMALLOC_SUPPORTED_FLAGS	(VM_ALLOC | VM_ALLOW_HUGE_VMAP | \
+					 VM_HAS_HUGE_VMAP)
 
 /* KHO internal flags for vmalloc preservations */
 #define KHO_VMALLOC_ALLOC	0x0001
diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index eb28dbd29c2e1..595b07a6cc3d1 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -3222,6 +3222,8 @@ static inline void set_vm_area_page_order(struct vm_struct *vm, unsigned int ord
 {
 #ifdef CONFIG_HAVE_ARCH_HUGE_VMALLOC
 	vm->page_order = order;
+	if (order)
+		vm->flags |= VM_HAS_HUGE_VMAP;
 #else
 	BUG_ON(order != 0);
 #endif
@@ -4613,7 +4615,7 @@ void *vrealloc_node_align_noprof(const void *p, size_t size, unsigned long align
 		/*
 		 * Free tail pages when shrink crosses a page boundary.
 		 *
-		 * Skip huge page allocations (page_order > 0) as partial
+		 * Skip areas with huge mappings (VM_HAS_HUGE_VMAP) as partial
 		 * freeing would require splitting.
 		 *
 		 * Skip VM_FLUSH_RESET_PERMS, as direct-map permissions must
@@ -4629,8 +4631,9 @@ void *vrealloc_node_align_noprof(const void *p, size_t size, unsigned long align
 		 * GFP_KERNEL, which could trigger a recursive deadlock
 		 * if we are under filesystem or I/O reclaim.
 		 */
-		if (new_nr_pages < vm->nr_pages && !vm_area_page_order(vm) &&
-		    !(vm->flags & (VM_FLUSH_RESET_PERMS | VM_USERMAP)) &&
+		if (new_nr_pages < vm->nr_pages &&
+		    !(vm->flags & (VM_HAS_HUGE_VMAP | VM_FLUSH_RESET_PERMS |
+				   VM_USERMAP)) &&
 		    gfp_has_io_fs(flags)) {
 			unsigned long addr = (unsigned long)kasan_reset_tag(p);
 			unsigned long old_nr_pages = vm->nr_pages;
-- 
2.34.1


