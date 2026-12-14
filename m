Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 816CA606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 16:43:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fi+M6dxG;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=blsysGHn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=p4hI9ITDnSWdYctlJTNURO8mgtHYy68kWmoZjQ59Djo=; b=fi+M6dxG1JL6vF
	S0SV01+knRPzucD0GB5fCPXa8I9YeTukCIjqZcc5ngO8sKrpJmV3xfaPQlV1d1d8dTIR++8uXXF7v
	yOD11sD1CJX6B/eXdFzlHWV/udiHRLAcbv75oLl5OUCquuJrKhdxHaR3wxkn/7wsYLS4+wOZMGMKb
	D0NDVo2VOmQJWjJ56gPleeu4ZBTIINyeI5OfylOKSf9W+THJobunKvGp7ScWWRnAFLqT/b+hXhJgl
	7PXeYnIAwoogdZxQ5tBs4YOAFJ/8LftKrPw8Hc9SVl0sgifIePdgl+RAUYaidMaA2TdMZeYkRo9PO
	RwqBNgAbNWrUsyHrVDzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd98m-00000008F5m-0RCx;
	Mon, 14 Dec 2026 16:43:08 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd98S-00000008Ej3-3t9E
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 16:42:50 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C1FCE1476;
	Mon, 14 Dec 2026 08:42:45 -0800 (PST)
Received: from e144440.cambridge.arm.com (e144440.arm.com [10.2.199.104])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 0F5113F628;
	Mon, 14 Dec 2026 08:42:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797266568; bh=i2cltmateJWSW0NaoNqPzlOOtq3O8T/JzYtR8BfXnDo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=blsysGHnP8vJrz0PSXqcC1t6RUQxeoohdnTMVypprb26Vy2hAaZMHydXhzag36FGE
	 g6mOWIR+2UuzniR2zSaGHBzl5JptmW0ZXtsQnN0FHdY9yPvH0DmpbWwyB4Nf8xEB/J
	 MFzzZrzfFf5YXGWxMT2G6bZE3r8ZjQXYo8Q0bcTw=
From: Ryan Roberts <ryan.roberts@arm.com>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Nick Piggin <npiggin@gmail.com>,
	Peter Zijlstra <peterz@infradead.org>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Dev Jain <dev.jain@arm.com>,
	Linu Cherian <linu.cherian@arm.com>
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mm@kvack.org
Subject: [PATCH v1 13/14] mm: Document the TLB invalidation requirement for set_ptes()
Date: Mon, 14 Dec 2026 16:41:53 +0000
Message-ID: <20261214164156.176202-14-ryan.roberts@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214164156.176202-1-ryan.roberts@arm.com>
References: <20261214164156.176202-1-ryan.roberts@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_084249_041877_0997068D 
X-CRM114-Status: GOOD (  11.93  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Non-present entries can still have cached translations. Document the
caller's responsibility to complete the required TLB invalidation before
installing a replacement on architectures that require
break-before-make.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
---
 arch/arm64/mm/contpte.c | 5 ++---
 include/linux/pgtable.h | 4 +++-
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/mm/contpte.c b/arch/arm64/mm/contpte.c
index fc5ee8c0dd04..bf31c5a03b85 100644
--- a/arch/arm64/mm/contpte.c
+++ b/arch/arm64/mm/contpte.c
@@ -453,9 +453,8 @@ void contpte_set_ptes(struct mm_struct *mm, unsigned long addr,
 	pgprot_t prot;
 
 	/*
-	 * The set_ptes() spec guarantees that when nr > 1, the initial state of
-	 * all ptes is not-present. Therefore we never need to unfold or
-	 * otherwise invalidate a range before we set the new ptes.
+	 * The destination PTEs must be non-present. The caller handles any
+	 * TLB invalidation required before installing the new layout.
 	 *
 	 * For present-invalid PTEs, preserve PTE_CONT for whole blocks so later
 	 * updates can invalidate any stale contiguous TLB entries. Create new
diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
index 231567806650..7193790f4362 100644
--- a/include/linux/pgtable.h
+++ b/include/linux/pgtable.h
@@ -450,7 +450,9 @@ static inline pte_t pte_advance_pfn(pte_t pte, unsigned long nr)
  *
  * When nr==1, initial state of pte may be present or not present, and new state
  * may be present or not present. When nr>1, initial state of all ptes must be
- * not present, and new state must be present.
+ * not present, and new state must be present. On architectures that require
+ * break-before-make, the caller must ensure that any TLB invalidation required
+ * for the replacement has completed before calling set_ptes().
  *
  * May be overridden by the architecture, or the architecture can define
  * set_pte() and PFN_PTE_SHIFT.
-- 
2.43.0


