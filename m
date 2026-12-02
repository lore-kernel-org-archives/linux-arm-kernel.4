Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DBBC606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 09:29:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2H4+F7qt;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DjV177aN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=C16s4ej7Fh7kpzAsYWTPdagUyQ2ddZCLomyS2sGhoIY=; b=2H4+F7qtVzaocx
	ZtJKO5DVGD0ZhqZXviwbaZ+0vUlsbk6NGC1m5fyvrqDSOaoWgk6VsxiJy8XSnvqe/XdZzMVjtqVxp
	7NyfhLk5DN+D/rGbREJ90Qju4EugeTpCQZXH3JzMMEO9k33Mt7c9CoPjxcIa7P+7/sXev1Au8kUTX
	O/+J8EUGtLLLZ5IO9zswrrA7JKmNdiO8sFqhM7ao5u0UPorvKSa3BrZPximU8I8RTLd5JV6Q90Iww
	q5NDKYHyW99df7hDwK3wJqQK/yQ0IgxwYPowD7glhQrOXILqMU9f0BLFOYPET0ULisgZkA6SiSvBr
	7NeuF6JvzHsNqfWVoS6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgOg-0000000AmL3-0k86;
	Wed, 02 Dec 2026 09:13:06 +0000
Received: from mail-pg1-x52a.google.com ([2607:f8b0:4864:20::52a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgOc-0000000AmIw-0Me4
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 09:13:04 +0000
Received: by mail-pg1-x52a.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso7559347a12.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 01:13:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796202781; x=1796807581; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C16s4ej7Fh7kpzAsYWTPdagUyQ2ddZCLomyS2sGhoIY=;
        b=DjV177aNdLMG0BwGDZSOsg5U0lZ2T1FijhJOu+qMzsKpGKPn4+fZ1AL7BiPob7tALc
         gStSZbbOUb3AUH0PrTJZDvPuD3ULy3vL0qM5624NMWDQ5WeIuSYmZTfdzRwkEjRPeNqy
         8WUiwYeOVFK8WERJ63OaqnrLNxOs3dtIp0vUs4b5IymUU4fxmVdIzxxcNnxMSa6BgnYW
         reraC1t5jz/YY9ecn9rXh07zpuWhBsPE/va8p04VWHyuDozy2hrUxrKxildjl2nKSaKk
         TcaiTCt2kuScUfyJb98RMFwb8NozTIMEAQJaA/HNqt0spNBzyhQ+N51eMroJW3+/6SrR
         GKLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796202781; x=1796807581;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C16s4ej7Fh7kpzAsYWTPdagUyQ2ddZCLomyS2sGhoIY=;
        b=Q7QlWKi2FT0Mp9Gip68/k7TDaoLNBmeNR5U228E2upyTdbHBz8pIoUzkOENSfc3WuH
         bARNW/qHFPTYIeetPsejIVWGFPtiB7BBgE4EpJYs+JpRT4RpGyXMImFsk1653cDxihqj
         TcljmmaLcWwL1U76rtXymeGRWSNxFi0Gfu35BOy42LIcTVDZoqoEdH2M5GEJWHfX4FZ1
         4Aj8syFznMhdPeKN4tRbHg4gTVyqnKZD3VG6O6YMKc4/rhC/r6qb+HociljMYPYJbNbj
         io6gKFTwUvCv6UJcYeMztdDSh5nRDdMqTuSaExepgDhVI2btNUzCJnPd62c4UjmlO2NY
         2ikg==
X-Forwarded-Encrypted: i=1; AL+hErHYnQK8Z4pDbwZVEgJGGkhmFbJwoxb2KAkACS5nonFfKltdb6f1WXKpIsyHKFOuEMI8NyP6yJIwCd8xeBROoCDx@lists.infradead.org
X-Gm-Message-State: APuU4Z/8Ewb31S0+mAFJGwE8S27QMG40WwLGchMl3IQIThX+V4MJ8bnd
	bjols7D94zaM2bkRA8dzakOF7HPZnlDGDHeYdFT4UHrEDw2LRPLTzBiK
X-Gm-Gg: AZFdTZcIFguEFqv55rra18GqnE/MZi7HQvlI1bW65IFfzo0gSPBGjxptBLTpV8qdUgm
	l2LknIoaeowSIQDfQLAlJSKVZzB8I0Uxa64Re7BgS0CHTBe0L+E0biZWNDuBp3IAVLx3GIEZbxM
	8bL1GsSPyxkjKu0v3ZeM7d4JWNKvjeH3sB0S8tYPOkv8dpcu2oOHzY4hoWjNuT8HZ4WjnRJsj+L
	4VD6PGot9kwkPiRE26frr2qjokTMchLRrr6legCD6WRE5JUt82y3WMQqxk/Y3EidltB/e8A5rzY
	Zl3gd9z9Mu+XuB7cug5QggnDVT5wFe/gUi55PY0Gw5ZuarV9qAe3G+ufYCn83zoM3gX7ezJtiMX
	5Gwb4HZBv6Q9Qcn9PCOggu/GHM5u4osrcnXeTqtXZSyehbY+PHD6mheCK8BcXrq111Uj5SIlHrT
	bLWI9SbISOTDb99Woh0MLR+41+69o/qZkoASw4dYPETbae0BXwDl47ecp1/naLa0UrWeAucQVU3
	atsnw/Iz3xz3PK95DLfuW4+M25A1XRutnjpU+pNcuw6ioZDwfZ3hXhXVJS6zpQPb6azpvS3aM4L
	t0YL5guf/ZYGh3eJQTjVa0fsRlY/Ep6TLQq2Qzs8Tkt24EuvrrjGwAbmvQ==
X-Received: by 2002:a17:90a:d444:b0:3b4:15e3:3a53 with SMTP id 98e67ed59e1d1-3b41cb53acbmr40857818a91.66.1796202781144;
        Wed, 02 Dec 2026 01:13:01 -0800 (PST)
Received: from mi-OptiPlex-7060.mioffice.cn ([43.224.245.234])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41adcafe0sm65347467a91.16.2026.12.02.01.12.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:13:00 -0800 (PST)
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
Subject: [RFC PATCH 1/4] mm/vmalloc: extract vmalloc_area_map_range()
Date: Wed,  2 Dec 2026 17:12:09 +0800
Message-Id: <20261202091212.363755-2-jiangwenxiaomi@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202091212.363755-1-jiangwenxiaomi@gmail.com>
References: <20261202091212.363755-1-jiangwenxiaomi@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_011302_140535_3606DE75 
X-CRM114-Status: GOOD (  18.63  )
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

Move the mapping of a vmalloc area's pages, including the gfp scope,
the __GFP_NOFAIL retry loop and the failure warning, out of
__vmalloc_area_node() into vmalloc_area_map_range(). It maps the pages
[start, end) of the area, where start and end are indices into the page
array, with the given shift.

The warning for a failed mapping reports the size of the mapped range
instead of area->nr_pages. Both are the same at the only call site,
which maps the whole area.

__vmalloc_area_node() still maps the whole area in one go. A follow-up
change will map an area in several runs with different shifts.

No functional change.

Suggested-by: Barry Song <baohua@kernel.org>
Assisted-by: LLM
Signed-off-by: Wen Jiang <jiangwen6@xiaomi.com>
---
 mm/vmalloc.c | 64 +++++++++++++++++++++++++++++++---------------------
 1 file changed, 38 insertions(+), 26 deletions(-)

diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index aeb1cd4a53850..eb28dbd29c2e1 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -4005,6 +4005,42 @@ vm_area_alloc_pages(gfp_t gfp, int nid,
 	return nr_allocated;
 }
 
+static int vmalloc_area_map_range(struct vm_struct *area,
+		unsigned long start, unsigned long end, unsigned int shift,
+		pgprot_t prot, gfp_t gfp)
+{
+	const gfp_t nested_gfp = (gfp & GFP_RECLAIM_MASK) | __GFP_ZERO;
+	unsigned long addr = (unsigned long)area->addr;
+	bool nofail = gfp & __GFP_NOFAIL;
+	unsigned int flags;
+	int ret;
+
+	/* __GFP_NOFAIL and "noblock" flags are mutually exclusive. */
+	if (!gfpflags_allow_blocking(gfp))
+		nofail = false;
+
+	/*
+	 * page tables allocations ignore external gfp mask, enforce it
+	 * by the scope API
+	 */
+	flags = memalloc_apply_gfp_scope(gfp);
+	do {
+		ret = __vmap_pages_range(addr + (start << PAGE_SHIFT),
+				addr + (end << PAGE_SHIFT), prot,
+				area->pages + start, shift, nested_gfp);
+		if (nofail && (ret < 0))
+			schedule_timeout_uninterruptible(1);
+	} while (nofail && (ret < 0));
+	memalloc_restore_scope(flags);
+
+	if (ret < 0)
+		warn_alloc(gfp, NULL,
+			"vmalloc error: size %lu, failed to map pages",
+			(end - start) << PAGE_SHIFT);
+
+	return ret;
+}
+
 static LLIST_HEAD(pending_vm_area_cleanup);
 static void cleanup_vm_area_work(struct work_struct *work)
 {
@@ -4078,21 +4114,13 @@ static void *__vmalloc_area_node(struct vm_struct *area, gfp_t gfp_mask,
 				 int node)
 {
 	const gfp_t nested_gfp = (gfp_mask & GFP_RECLAIM_MASK) | __GFP_ZERO;
-	bool nofail = gfp_mask & __GFP_NOFAIL;
-	unsigned long addr = (unsigned long)area->addr;
 	unsigned long size = get_vm_area_size(area);
 	unsigned long array_size;
 	unsigned long nr_small_pages = size >> PAGE_SHIFT;
 	unsigned int page_order = page_shift - PAGE_SHIFT;
-	unsigned int flags;
-	int ret;
 
 	array_size = nr_small_pages * sizeof(struct page *);
 
-	/* __GFP_NOFAIL and "noblock" flags are mutually exclusive. */
-	if (!gfpflags_allow_blocking(gfp_mask))
-		nofail = false;
-
 	if (!(gfp_mask & (GFP_DMA | GFP_DMA32)))
 		gfp_mask |= __GFP_HIGHMEM;
 
@@ -4145,25 +4173,9 @@ static void *__vmalloc_area_node(struct vm_struct *area, gfp_t gfp_mask,
 		goto fail;
 	}
 
-	/*
-	 * page tables allocations ignore external gfp mask, enforce it
-	 * by the scope API
-	 */
-	flags = memalloc_apply_gfp_scope(gfp_mask);
-	do {
-		ret = __vmap_pages_range(addr, addr + size, prot, area->pages,
-				page_shift, nested_gfp);
-		if (nofail && (ret < 0))
-			schedule_timeout_uninterruptible(1);
-	} while (nofail && (ret < 0));
-	memalloc_restore_scope(flags);
-
-	if (ret < 0) {
-		warn_alloc(gfp_mask, NULL,
-			"vmalloc error: size %lu, failed to map pages",
-			area->nr_pages * PAGE_SIZE);
+	if (vmalloc_area_map_range(area, 0, nr_small_pages, page_shift, prot,
+				   gfp_mask))
 		goto fail;
-	}
 
 	set_vm_area_page_order(area, page_order);
 	return area->addr;
-- 
2.34.1


