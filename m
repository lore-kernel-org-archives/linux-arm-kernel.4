Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3576606A33A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 03:24:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QbLfQM4m;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Mk0+wzyH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6v7ak8IyVruM1wV7qRiTXMr0eOffp0Zrw4lmLT+Ry8k=; b=QbLfQM4mYNPF6OO19UoEPHQVuO
	7OD76Io3bM7JkO+WQPwTz+FhflcnzmC/5P6sbXZWzC9nqbMH0ffLByj1bWMnOPG6OpUJVY+NhYQyB
	GImlCM0Z8qExwO+YdRJ5Jfg7rE2FKiUHHBH2/1lit2rT5o0yKme4GMIPuOJAt5gmZmyCziiM3sk0Y
	NvUyF7UBqsGaNDnDrvRm+oa2J3RFE+Ztgwp0c3McBThYoqrbYio1+Bv58MCYdvMVJsKVQ6aqgNy7d
	lvmZeEtZLhuLMBcgnC/97cgsHhN6NPE+VVR2rtXRLYkCRG58c9KAp1VtZFbyPUjGue86w3fmlO3Fc
	/PKYlvtw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbUlt-0000000Dl4d-2qj4;
	Thu, 10 Dec 2026 03:24:41 +0000
Received: from mail-pj1-x1045.google.com ([2607:f8b0:4864:20::1045])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbUlr-0000000Dl2p-1DGI
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 03:24:40 +0000
Received: by mail-pj1-x1045.google.com with SMTP id 98e67ed59e1d1-3b44bcdb096so189404a91.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 19:24:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796873078; x=1797477878; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6v7ak8IyVruM1wV7qRiTXMr0eOffp0Zrw4lmLT+Ry8k=;
        b=Mk0+wzyHblt5o8AiCa5QvENVdQljp9vz4FP7DbVhfYPXd8neLfPjT6c7Cj4HEoR0iM
         exzm5SiTDCKNvMB3EkjZi7Ve3sx/KKJoStFJ79z0a8joVOlwMKDfQZrd6oTdSlXotud2
         HjQxpzadcaEeF1DAHzB/93o5EVJWO0BSWq8Z27hA7jWMtSK4kBUATc+SoO1Anj80mJQr
         /1K7tDOKVeirrSMMGrTYu42zCi6LWxA6M2J0TEAZBCdv6af0r75r+DflgZjPjz78Vw5Y
         VO87l7kzYCe0SeUhiKJ6fxd7PfE/O7Fwa2FjK03+ae2HGFTZP2t/QgzjT4QfYAvOLiOM
         k24A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873078; x=1797477878;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6v7ak8IyVruM1wV7qRiTXMr0eOffp0Zrw4lmLT+Ry8k=;
        b=pOxP8A6OVQ8Z/F9LALrr1pM3LrXtXA3nuXzZZVZgx9X1oF6niLjnkfkwrNrCcQNCEP
         /6vRmRmqtCaVjVDbIwWh2obxMISFYWxpfEazx2F6ptxMyc290/2Tb/icFg6oFcOF5fuu
         RPuW7YF6qmVl4XnBNEJhIP1dr3pXK2HN6fpuRqSrjR0Kmgd1e7qX2532CErFx8zTcmGM
         2HPHFVhUiCIfOhVK3p/Dq4fc2QNVCutCIqI6AjD7B8JV7ceL770co2S62TXwNsSAF9te
         J9hjyxSvsDyP/MylQ8E/pV8ST8yRqEqaZz1uRbv8mey5yd3nQPT9RmLzfBowpNE1fpSm
         2JJA==
X-Forwarded-Encrypted: i=1; AL+hErHSk3GkqQVwLIBJ0C+EioXc388+zz8PquHrtLHzHAIko45QdweaAYoPr2mDiMrO38AqGYttK+F/XhrRmSFdAHjy@lists.infradead.org
X-Gm-Message-State: AB4q+uEJ1VK7gNT6xqII6JbwQVCU//SI5g42gW+pdBiQeXYRtQSGGyTQ
	XtB2oWXYwGX1ALCRIxkRxKBzktQNeOR+xUmrnjwg365agytrknDKBC5UzyVfftuSEjqq3rzfPCg
	frLybiDGCYDWIB6Aqy6BmPA==
X-Received: from pjui1.prod.google.com ([2002:a17:90a:cf81:b0:3b7:d30f:9cb])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90a:c2c5:b0:3b4:1926:9e96 with SMTP id 98e67ed59e1d1-3b86f32e18emr4802854a91.35.1796873077483;
 Wed, 09 Dec 2026 19:24:37 -0800 (PST)
Date: Thu, 10 Dec 2026 03:24:10 +0000
In-Reply-To: <20261210032427.1373164-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210032427.1373164-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210032427.1373164-3-jthoughton@google.com>
Subject: [PATCH v5 02/18] hugetlb_vmemmap: Always flush TLB if needed upon PTE remapping
From: James Houghton <jthoughton@google.com>
To: Will Deacon <will@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Andrew Morton <akpm@linux-foundation.org>
Cc: Kefeng Wang <wangkefeng.wang@huawei.com>, Nikos Nikoleris <nikos.nikoleris@arm.com>, 
	Linu Cherian <linu.cherian@arm.com>, Mark Rutland <mark.rutland@arm.com>, 
	David Hildenbrand <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, 
	Nanyong Sun <sunnanyong@huawei.com>, Yu Zhao <yuzhao@google.com>, 
	Frank van der Linden <fvdl@google.com>, David Rientjes <rientjes@google.com>, 
	James Houghton <jthoughton@google.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_192439_325739_0E6B058A 
X-CRM114-Status: GOOD (  12.86  )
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

vmemmap_remap_range() can potentially leave the vmemmap in a partially
remapped state. In this case, flush the TLB for the PTEs that were
actually remapped, even when VMEMMAP_DEFER_TLB_FLUSH is set, so callers
do not have to flush on error paths where nothing may have been remapped.

A follow-up patch will more completely deal with partially-optimized
folios.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 mm/hugetlb_vmemmap.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index 336b1405cd6a..15c87c001f40 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -163,13 +163,13 @@ static int vmemmap_remap_range(unsigned long start, unsigned long end,
 
 	ret = walk_kernel_page_table_range_lockless(start, end, &vmemmap_remap_ops,
 						    NULL, walk);
-	if (ret)
-		return ret;
 
-	if (walk->remap_pte && !(walk->flags & VMEMMAP_DEFER_TLB_FLUSH))
-		flush_tlb_kernel_range(start, end);
+	if (walk->remap_pte && walk->nr_walked &&
+	    (ret || !(walk->flags & VMEMMAP_DEFER_TLB_FLUSH)))
+		flush_tlb_kernel_range(start,
+				       start + walk->nr_walked * PAGE_SIZE);
 
-	return 0;
+	return ret;
 }
 
 static void free_vmemmap_page_list(struct list_head *list)
-- 
2.56.1.987.g2ec0ab4260-goog


