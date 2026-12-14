Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FA9A60A2618
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 16:42:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X1BQ/x/P;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=QZwI3a2O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bNwcsx9c2Nv92WhZDq2RR8lZpSxeAn5QegKi3rGWhOk=; b=X1BQ/x/P4DAgHp
	cKctShEyQRABsPuOGugLhQSO0Y9x2bPezJLB5wZpkvb1dJAXmaydIRS80NdLg7fvLOh8Oli96dWCr
	5KQNJrRZRqz3ev8L3ONCROUCaM5YuCVfvosWWSY/FQcOA/57naWOmwN5UlT9+QazrZ3dp3SQT+1ML
	SAD8JZw7tfgKOQEioyciWj6kcg8WDV8LeWHEs7zwsB9U/SmnZhVXGdwI9m5paq+iAKG97LjZlDsQL
	XkeKFDarx1lWBErnL2Dnm/Z7g0YLIo31FYkvKy2M5bRQcPlATBAf96zX5Xb4ZrjeWg9jggtNISWp4
	xG+XpjhmeW6PfKUREXQw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd985-00000008ERm-0wPu;
	Mon, 14 Dec 2026 16:42:25 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd97y-00000008EML-0JCT
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 16:42:19 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C8D7B176B;
	Mon, 14 Dec 2026 08:42:14 -0800 (PST)
Received: from e144440.cambridge.arm.com (e144440.arm.com [10.2.199.104])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id EDDD23F628;
	Mon, 14 Dec 2026 08:42:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797266537; bh=VWoax2HIkCLA+mrMKea8fbTWZ7nKrVEzKD/QveOKHA4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=QZwI3a2OyPX2rH+ddJ56yrH9/v6KzLAkwVKY8odH+KBZ98zPTfpiKMEDXYNC0x4SF
	 4SIsrWPENcdJG4G+cVUgP9S0cVlzBFLuGgMg6ReBO3YltxqefR36L4KIERLCH5g710
	 +kPWfsFKn/VqMjnwWpFcqflfKFWziz/9ePKkiKW0=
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
Subject: [PATCH v1 02/14] mm/userfaultfd: flush pending reclaim batch before filling private shmem PTEs
Date: Mon, 14 Dec 2026 16:41:42 +0000
Message-ID: <20261214164156.176202-3-ryan.roberts@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214164156.176202-1-ryan.roberts@arm.com>
References: <20261214164156.176202-1-ryan.roberts@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_084218_209829_913C2338 
X-CRM114-Status: GOOD (  14.01  )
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

Reclaim can clear a read-only PTE mapping that maps a shmem folio and
release the PTL while the TLB flush is still pending. For a MAP_PRIVATE
mapping, UFFDIO_COPY can fill that empty PTE with an anonymous page
containing data supplied by userspace. UFFDIO_ZEROPAGE can install the
zero page. Neither operation needs the old shmem folio's lock, so either
can complete before reclaim flushes the old translation.

On x86 and arm64, a thread can therefore read the old shmem data even
after the ioctl has returned and another thread sees the new contents.
On arm64, installing the replacement PTE before the old translation has
been invalidated can also violate break-before-make requirements.

CPU 0 (reclaim)          CPU 1 (UFFD handler)     CPU 2 (reader)
=======================  =======================  ======================
                                                  Cache VA -> A (RO).
Clear the PTE for A.
Batch the TLB flush.
Drop the PTL.
                         UFFDIO_COPY takes PTL.
                         Find the PTE empty.
                         Install VA -> B.
                         Drop PTL and return.
                                                  Load VA through the
                                                  cached mapping to A.
Flush the reclaim batch.

Call flush_tlb_batched_pending() under the destination PTL before
installing the anonymous copy or the zero page in a file-backed VMA.
Taking the same PTL that reclaim released makes its pending batch
visible, so the old translation is invalidated before the replacement
PTE is published.

Fixes: 5b51072e97d5 ("userfaultfd: shmem: allocate anonymous memory for MAP_PRIVATE shmem")
Cc: <stable@vger.kernel.org>
Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
---
 mm/userfaultfd.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/mm/userfaultfd.c b/mm/userfaultfd.c
index 24002aeb19c3..cad4af2e46eb 100644
--- a/mm/userfaultfd.c
+++ b/mm/userfaultfd.c
@@ -321,6 +321,18 @@ static bool mfill_file_over_size(struct vm_area_struct *dst_vma,
 	return offset >= max_off;
 }
 
+static void mfill_sync_tlb(struct vm_area_struct *vma, bool page_in_cache)
+{
+	/*
+	 * Reclaim can unmap a shmem folio and defer its TLB flush. A private
+	 * UFFDIO_COPY or UFFDIO_ZEROPAGE bypasses that folio's lock. Flush
+	 * before mapping the anonymous copy or the zero page so CPUs cannot
+	 * still read the old folio through a cached translation.
+	 */
+	if (!page_in_cache && vma->vm_file)
+		flush_tlb_batched_pending(vma->vm_mm);
+}
+
 /*
  * Install PTEs, to map dst_addr (within dst_vma) to page.
  *
@@ -395,12 +407,12 @@ static int mfill_atomic_install_pte(pmd_t *dst_pmd,
 	 */
 	inc_mm_counter(dst_mm, mm_counter(folio));
 
+	mfill_sync_tlb(dst_vma, page_in_cache);
 	set_pte_at(dst_mm, dst_addr, dst_pte, _dst_pte);
 
 	if (page_in_cache)
 		folio_unlock(folio);
 
-	/* No need to invalidate - it was non-present before */
 	update_mmu_cache(dst_vma, dst_addr, dst_pte);
 	ret = 0;
 out_unlock:
@@ -649,8 +661,9 @@ static int mfill_atomic_pte_zeropage(struct mfill_state *state)
 		ret = -EFAULT;
 		goto out_unlock;
 	}
+
+	mfill_sync_tlb(dst_vma, false);
 	set_pte_at(dst_vma->vm_mm, dst_addr, dst_pte, _dst_pte);
-	/* No need to invalidate - it was non-present before */
 	update_mmu_cache(dst_vma, dst_addr, dst_pte);
 	ret = 0;
 out_unlock:
-- 
2.43.0


