Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B26AA606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 17:53:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KXSwDT7d;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=msoOc676
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cSpsiyLrWAD0ZkqaV3cN0JRFdtx3zD+VgX5t3HrZKBw=; b=KXSwDT7db8UntlOm9YK3HKg9xh
	AqR8YDsusEHcjLdZpk7eYuv4H5hHdQI1U5lbtLticIBQj7MUfy0DAunNOF39TzX8xilFqO0aJY2yX
	fzZGqEbsfc0Cuyp9hkqqR4lUY+33PbxukiLySaHyl2fyMNBGaRNXA9PLQ0WX2moLTIlxxv/2XUXtd
	VEL2Lf9RqsNOi+niR0YkW1Wh1apaf+FdiGwH+Xb2DXIAnMEJ7gzDtXmEQKnmf1YOFC6Cg5EUFP8+m
	Ja8LSeZl6TthFP9/o2QkQd89EPxn6IpP9b+SNS5ayeYuxI5DExYuaLYcDtBGHG5UZt/Uyyu1sPsIw
	LOtMl16w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiJp-0000000GB1Q-2Eg7;
	Thu, 10 Dec 2026 17:52:37 +0000
Received: from mail-wr1-x448.google.com ([2a00:1450:4864:20::448])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiJg-0000000GAuW-1fjz
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 17:52:29 +0000
Received: by mail-wr1-x448.google.com with SMTP id ffacd0b85a97d-4a68703d177so8981f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 09:52:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796925146; x=1797529946; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cSpsiyLrWAD0ZkqaV3cN0JRFdtx3zD+VgX5t3HrZKBw=;
        b=msoOc676t8bNTU/L2Nf7wxbIWtPj/faICZtuid0g/BqeSOUHjCei7D3PzhV57uvcOy
         vlViSBKZK6Fi2Ar2osz2MGfx3ZRVfftjXA3T42+NN5gJGqNdrFYOD5X0NpIC5PXrVpcb
         bceu3s2cImd0HCXEUkRvHQ0BZUEwdCxbkGdhmzII25v5dPpgDSkQSqKH8MwfyLCCgD8G
         4bn4FgbMBvSJn6CdFJ5XmZHzxFcOEB/RYXtwmaP+/IjUaLOEnSHptrgob9y6nRwoqKHU
         OJyOYJwcs31xTkg/VxowrSA939iCZnOxhYf73Am0aA+QLj2lt947TIMGWsX1Olm4fb0u
         zyfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925146; x=1797529946;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cSpsiyLrWAD0ZkqaV3cN0JRFdtx3zD+VgX5t3HrZKBw=;
        b=SCEsBMH46nVEtBYYNVYlH0dtV/gmUzGizEM+w9N0pftL30Fq1OABT0Avi/ej+o544u
         WggFWv0DhVr1ayq0QkWwSEwOhAA8RmDBK80fKUmrKA3sqGP055Id2co6x3C8qtJnl6iz
         tbc22xd/D/995SmNT01hQsRXUo4D0JyXLgMehGh+Jd4UCMT2COZWDN1/0BYW4j3XCWq7
         gS0Sww48G7MjoHT6R2GZ3FZFTzDLpqU67kb1NImU6gty6DB4f5Q4Ej+/yF2qFoolFKX7
         4n7gOUkf1JAw4ViKNgXoH88HyOBSOe79ncJTX1MZd1FI3qXYx5UTn0zPKGKRjK3A74Uo
         yANg==
X-Forwarded-Encrypted: i=1; AL+hErGG3oc3gkTD1rt4KgtWTMYt4y3wUv1UMQk8j0v0M5t9CfOVZxfz5NY1uUHMPLdubovovUIUfx8pnAuEhNxT1d31@lists.infradead.org
X-Gm-Message-State: AB4q+uGbmfpZfzNcO+weBDufs74ppIrSdFLofxgZ6jYPP/HBLbQRkqME
	Du0TlC900zkokRbdLn/0EnR1JtES76ePx46w4oB/0G8RJCRcBOa8DIIUaT9PnYxTCOc2zb/gr4E
	3XtLjQQ3hajVNBYEg7VEJ/g==
X-Received: from wrfa15.prod.google.com ([2002:a05:6000:50f:b0:4db:dde9:b914])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:4504:b0:4b4:510c:51da with SMTP id ffacd0b85a97d-4e04879959dmr8821689f8f.11.1796925145356;
 Thu, 10 Dec 2026 09:52:25 -0800 (PST)
Date: Thu, 10 Dec 2026 17:52:02 +0000
In-Reply-To: <20261210175209.224169-1-vdonnefort@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210175209.224169-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210175209.224169-3-vdonnefort@google.com>
Subject: [PATCH v4 2/9] arm64: Add support for MEMBLOCK_PTEMAP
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
X-CRM114-CacheID: sfid-20261210_095228_463696_9621652C 
X-CRM114-Status: GOOD (  13.69  )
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
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Force a PTE-level mapping for memblock regions with the MEMBLOCK_PTEMAP
flag set. This also disables contiguous PTEs to make sure any page from
the memblock region can be safely unmapped from the linear map.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 arch/arm64/mm/mmu.c | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/mm/mmu.c b/arch/arm64/mm/mmu.c
index 19459a4a870a..f90138dcfcc2 100644
--- a/arch/arm64/mm/mmu.c
+++ b/arch/arm64/mm/mmu.c
@@ -1184,9 +1184,8 @@ static void __init map_mem(void)
 	phys_addr_t init_begin = __pa_symbol(__init_begin);
 	phys_addr_t init_end = __pa_symbol(__init_end);
 	phys_addr_t kernel_end = __pa_symbol(__bss_stop);
-	phys_addr_t start, end;
 	int flags = NO_EXEC_MAPPINGS;
-	u64 i;
+	struct memblock_region *r;
 
 	/*
 	 * Setting hierarchical PXNTable attributes on table entries covering
@@ -1226,9 +1225,14 @@ static void __init map_mem(void)
 		       flags);
 
 	/* map all the memory banks */
-	for_each_mem_range(i, &start, &end) {
+	for_each_mem_region(r) {
+		phys_addr_t start, end;
+		int rflags = flags;
+
+		if (memblock_is_nomap(r))
+			continue;
 		/*
-		 * for_each_mem_range may return sub-page-aligned boundaries
+		 * for_each_mem_region may return sub-page-aligned boundaries
 		 * after memblock_mark_nomap() splits regions at byte precision.
 		 * __create_pgd_mapping_locked aligns phys down to PAGE_MASK,
 		 * which could accidentally map no-map memory on the boundary.
@@ -1237,17 +1241,21 @@ static void __init map_mem(void)
 		 * regions. The cost is at most one page of unmapped gap at
 		 * each boundary.
 		 */
-		start = PAGE_ALIGN(start);
-		end = end & PAGE_MASK;
+		start = PAGE_ALIGN(r->base);
+		end = PAGE_ALIGN_DOWN(r->base + r->size);
 		if (start >= end)
 			continue;
+
+		if (memblock_is_ptemap(r))
+			rflags |= NO_BLOCK_MAPPINGS | NO_CONT_MAPPINGS;
+
 		/*
 		 * The linear map must allow allocation tags reading/writing
 		 * if MTE is present. Otherwise, it has the same attributes as
 		 * PAGE_KERNEL.
 		 */
 		__map_memblock(start, end, pgprot_tagged(PAGE_KERNEL),
-			       flags);
+			       rflags);
 	}
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog


