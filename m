Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5027606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 15:08:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xaGRlt0S;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HdwRAu2Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+x8NoR7L20RJFFhnLzxtNAWfn3x0GPtP/yTLYw7gZyQ=; b=xaGRlt0SZEg6eUYAUs6kTLwbPo
	g6u0bQhBy+FYPfZkffKOiDlkUIdi/V1gn3P+2zFnQAqUeMCBFsqUy/RslArCdP7nTEN7pOaFXtRCU
	YIlPEGGx77i+Yau/hDQvu0JxYkXtIePxAv1ij/vEPGOFbBqmJftEP/TDFh77/eEsMYtm6ZBBxcP/n
	lYjtS21uDd8Rk//odoyhPu6tcUOwpJ+PsJwbN2faC2UYjoHZnM5NwdmrlRF4td2W1Ds10r6fooNOH
	kvwbImJsI41dh/yLK5eVSJRwhlosRAYlStX+/HWtxn37JC+dENjRPBB8NzGYHzEC84RcLuWc58mRs
	bZ3NB1cg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPSp-00000008U4T-0c94;
	Tue, 01 Dec 2026 15:08:15 +0000
Received: from mail-pj1-x1048.google.com ([2607:f8b0:4864:20::1048])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPSm-00000008U1M-3JsJ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 15:08:14 +0000
Received: by mail-pj1-x1048.google.com with SMTP id 98e67ed59e1d1-3b4092b645aso10466233a91.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 07:08:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796137690; x=1796742490; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+x8NoR7L20RJFFhnLzxtNAWfn3x0GPtP/yTLYw7gZyQ=;
        b=HdwRAu2YfHNpf9HUz4eN7xHzFKgEfXIh6PDoN+6LAAjZcCyTetB3IJn3+aSbxDUNGZ
         kwM0qMVdQ5L9qsXNXaAR4EysdKejfGXwO6ujaAmfblibOuRzJnsFQNtdDwPc1nE/dopw
         Y3PoP3xU1eAoZx/XE2a0P/MxN1NR6ZdGoA3TgWUy5BrLOQlTHKdIGMyiP7/yMPjV4GF1
         o87mBr+2e8S9cQOFlffZat+9a/2iYwv/P33aS8vmvT3W2yB7aHkjRsAYWuLWkNdO632n
         7HtfXrQu2P+Alh5lEZrEtX2RdpsMeLtzW0oTWhpSZb0Kg0Xi+CpNxWYZYPBmaSxSsKaz
         08xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137690; x=1796742490;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+x8NoR7L20RJFFhnLzxtNAWfn3x0GPtP/yTLYw7gZyQ=;
        b=gaKX2adFQSBkdNqcxR7lsZedeEK/KryeKtkqpb9utuH3+XjQkCzcteKJzphWjBFigH
         /Cb0JTOUS56JriYoz3EhhLmTyaMWunNqk4wChBYtsJs14dcj5VlKJxOgUEJL56mcm59R
         Luhk96gXpBnosYDEZlfWvNU9b8kDAeBhfms4gU47JoP5qaIm+ZDQty4G0BCizz7jsYKj
         ojlrFKnXZw6hV72kAon4zuugfFufikbMo4qY61eb8W38Xy0hu1eQ+/uyB3+1LMI7oeZz
         /txEmtwoyi8/lxFJDCwFC7RDzD643dPi4F3xrLAj80ygri5GYZhkmtku7bJIX39RF1Qo
         1Y7Q==
X-Forwarded-Encrypted: i=1; AL+hErEf5QwspNEBElaqBoG27xwrTl/rf/8o3cWh7Sjt38bIgeMnj9KQ4emg7IIxyFDFivrxeHBSxtfRQr1cWJgYBH0X@lists.infradead.org
X-Gm-Message-State: APuU4Z+9+L6jjU7WMFfJcyzProy/HxB16pI9mffu31UmN31GeNFFppf5
	+awxwNRPLWADNHtOeWghntBX5CKN6xv1e8Z+0yo9InZdi32QS875lEQN+uBEtPImqTY1s7WLAKM
	4GOSSR+y29dQQTWrye6uFYQ==
X-Received: from pgca16-n2.prod.google.com ([2002:a05:6a02:6390:20b0:cd6:1fc4:6199])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:50:b0:3b0:b35e:b373 with SMTP id 98e67ed59e1d1-3b41c7c2378mr37821322a91.4.1796137689855;
 Tue, 01 Dec 2026 07:08:09 -0800 (PST)
Date: Tue,  1 Dec 2026 15:07:44 +0000
In-Reply-To: <20261201150801.2239894-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261201150801.2239894-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201150801.2239894-3-jthoughton@google.com>
Subject: [PATCH v4 02/18] hugetlb_vmemmap: Always flush TLB if needed upon PTE remapping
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
X-CRM114-CacheID: sfid-20261201_070812_828914_44E84246 
X-CRM114-Status: GOOD (  13.51  )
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

vmemmap_remap_range() can potentially leave the vmemmap in a partially
optimized state. In this case, a TLB flush should be done if the walk
caller asked for it, even if the optimization was not fully applied.

A follow-up patch will more completely deal with partially-optimized
folios.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 mm/hugetlb_vmemmap.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index 09b9fd83c198..a4727558cc57 100644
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
+	    !(walk->flags & VMEMMAP_DEFER_TLB_FLUSH))
+		flush_tlb_kernel_range(start,
+				       start + walk->nr_walked * PAGE_SIZE);
 
-	return 0;
+	return ret;
 }
 
 /*
-- 
2.56.1.839.g22a8290db9-goog


