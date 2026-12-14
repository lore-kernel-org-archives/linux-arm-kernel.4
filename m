Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34340606A6BC
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 16:42:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KIigH42y;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=rNN209ra
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ojL8LSyHYx7n2q3bS/hbZOHQU+Dnk/48be9Qesur2YA=; b=KIigH42yYonaOd
	yA7SQOckdzZELaMmvHFvT9TRs/zQ0BYr81QufyfIoOIfrvKTVdDrEABBfCF343vMtVBjsMu0znbQj
	QqaFLN+KP5NXPKZD2Iq7GOeUUoWF2o976YmS/px2vWdFwWaplsuto47+pMQteK0XNppeFYFeLVRse
	dt/sEHOmINUnhF/vNRy6CyCI65Vkb3W8sfokJQzZ5FLDu+dGwLWT7YfQzeV3kJiICSQ5dTwFFMyHB
	H27Aegtqe93IE+QMyUjs8KWe1kHCEMl13ccoI6juIWfb2EPNkU9Yu3faCK3Vz8KfdoRN4bbb1bK6J
	NYMOyAQkugBAC3bxOJjg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd985-00000008ERP-02Lj;
	Mon, 14 Dec 2026 16:42:25 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd97v-00000008ELU-2gpG
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 16:42:17 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id F2D951758;
	Mon, 14 Dec 2026 08:42:11 -0800 (PST)
Received: from e144440.cambridge.arm.com (e144440.arm.com [10.2.199.104])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 20FCF3F628;
	Mon, 14 Dec 2026 08:42:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797266534; bh=dBB7XLPTeGaBAz/IN4MzX46ZwvB0IgYJZX2MyjnbgxY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=rNN209raOvBH+ZvBqPfnW+GQ86hhiiAjlGZBLFFLx38zKdRM8BG+1zpw+GKXSxJil
	 Sb3f4B8zU7RtQGwDav0+KeoFISjPIS7fMqzGHmGf0xaDjAJ4P+9IPfpqj5UJ9OsR+8
	 pGvKqG91hz9V8lc/phGdccsO+xH8zi0nFl/PzNoM=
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
	linux-mm@kvack.org,
	stable@vger.kernel.org
Subject: [PATCH v1 01/14] mm/migrate_device: flush the TLB before dropping the PTL to split a folio
Date: Mon, 14 Dec 2026 16:41:41 +0000
Message-ID: <20261214164156.176202-2-ryan.roberts@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214164156.176202-1-ryan.roberts@arm.com>
References: <20261214164156.176202-1-ryan.roberts@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_084215_772612_3C302E79 
X-CRM114-Status: GOOD (  17.85  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

migrate_vma_collect_pmd() replaces present PTEs with migration entries
and batches the TLB flush across the PTEs it collects. Normally it
flushes before releasing the page-table lock. If the walk encounters a
large folio, however, it drops the lock to split that folio while a
flush for earlier PTEs can still be outstanding.

A concurrent zap can clear one of those migration entries without
waiting for the locked source folio. Since the entry is non-present,
clearing it does not itself require a TLB flush. A subsequent fault can
then map a different page at the same address while another CPU can
still read from the old page through its cached translation. This
effectively breaks coherency and applies to at least x86 and arm64,
(presumably all architectures are affected). Additionally, on arm64,
installing the new mapping can also violate the architecture's
break-before-make requirements.

Flush the collected range under the PTL before dropping it in either
split path, as the normal exit already does. This ensures that a zap
taking the same lock can remove a migration entry only after the old
translation has been invalidated. On retry, start a new batch at the
address of the folio that required splitting.

CPU 0 (device migration)   CPU 1 (same mm)          CPU 2 (same mm)
========================   ======================   ====================
                                                    VA -> A cached
migrate_vma_collect_pmd()
  Replace PTE for A with
  a migration entry.
  Drop PTL to split a
  later folio. TLB flush
  for VA still pending.
                           madvise(MADV_DONTNEED)
                             zap_nonpresent_ptes()
                             Clear migration entry.
                           Subsequent access faults:
                             do_anonymous_page()
                             Map VA -> B.
                                                    Load VA using stale
                                                    translation VA -> A.
  Flush collected range.

Fixes: 022a12deda53 ("mm/migrate_device: handle partially mapped folios during collection")
Cc: <stable@vger.kernel.org>
Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
---
 mm/migrate_device.c | 28 ++++++++++++----------------
 1 file changed, 12 insertions(+), 16 deletions(-)

diff --git a/mm/migrate_device.c b/mm/migrate_device.c
index c2c5dbe603d8..dd03f6a6f667 100644
--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -256,18 +256,16 @@ static int migrate_vma_collect_pmd(pmd_t *pmdp,
 
 		if (ret == -EAGAIN)
 			goto again;
-		if (ret == 0) {
-			if (unmapped)
-				flush_tlb_range(walk->vma, start, end);
+		if (ret == 0)
 			return 0;
-		}
 	}
 
-	ptep = pte_offset_map_lock(mm, pmdp, start, &ptl);
+	ptep = pte_offset_map_lock(mm, pmdp, addr, &ptl);
 	if (!ptep)
 		goto again;
 	lazy_mmu_mode_enable();
-	ptep += (addr - start) / PAGE_SIZE;
+	start = addr;
+	unmapped = 0;
 
 	for (; addr < end; addr += PAGE_SIZE, ptep++) {
 		struct dev_pagemap *pgmap;
@@ -312,16 +310,15 @@ static int migrate_vma_collect_pmd(pmd_t *pmdp,
 				if (folio != fault_folio)
 					folio_get(folio);
 				lazy_mmu_mode_disable();
+				/* A zap and refault can replace our entries after unlock. */
+				if (unmapped)
+					flush_tlb_range(vma, start, addr);
 				pte_unmap_unlock(ptep, ptl);
 				ret = migrate_vma_split_folio(folio,
 							  migrate->fault_page);
 
-				if (ret) {
-					if (unmapped)
-						flush_tlb_range(walk->vma, start, end);
-
+				if (ret)
 					return migrate_vma_collect_skip(addr, end, walk);
-				}
 
 				goto again;
 			}
@@ -361,16 +358,15 @@ static int migrate_vma_collect_pmd(pmd_t *pmdp,
 				if (folio != fault_folio)
 					folio_get(folio);
 				lazy_mmu_mode_disable();
+				/* A zap and refault can replace our entries after unlock. */
+				if (unmapped)
+					flush_tlb_range(vma, start, addr);
 				pte_unmap_unlock(ptep, ptl);
 				ret = migrate_vma_split_folio(folio,
 							  migrate->fault_page);
 
-				if (ret) {
-					if (unmapped)
-						flush_tlb_range(walk->vma, start, end);
-
+				if (ret)
 					return migrate_vma_collect_skip(addr, end, walk);
-				}
 
 				goto again;
 			}
-- 
2.43.0


