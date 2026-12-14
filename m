Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3994606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 16:42:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gcnH39uL;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=fpBk3E90
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wv03ffUKZAyuRP7Ygl/4AJcw3PhtY0aKi5xaDD7RRvY=; b=gcnH39uLPxrvxp
	g5QHuK1zZkhgANjPsyvC7zsk6QAXqNlJ5v9rT+qG1pqKpTKmk1jFbaaRhvfd4Q4IsfAfGRDN3z3cO
	8kX13/CDBA8hbg+Jyyan3GTVA+KNqnHmC1AgIzySn8nRWRcDo2bJTBkyCQdYml/4F1oqgikq6qSIi
	Eftb+85DVgPNrbhBYYMBLT2qESPjv63GVCXmAX65iR1HBPSgXajxcIvnFrrKaavM3BXQohLLDupKl
	7yHIS45huB4klHCV9KkxwvWkgJ3SVJplE8HqGHPJLvSCrERHrP22qqlIP5pNqd37SHS/sFTB3mOTL
	SQW3PtNep+JwXk22qUqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd98H-00000008EbI-2g7T;
	Mon, 14 Dec 2026 16:42:37 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd98C-00000008EWb-2cNq
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 16:42:33 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 01B801758;
	Mon, 14 Dec 2026 08:42:29 -0800 (PST)
Received: from e144440.cambridge.arm.com (e144440.arm.com [10.2.199.104])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 26A2B3F628;
	Mon, 14 Dec 2026 08:42:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797266551; bh=TpjTeHIlhChGlzoo/Qx8evbN6f/eLmu4HKP3q244Y7Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=fpBk3E902UUGc733G9tK2pcSSoX3dqEvKDLPD6zVvfGZP7wp4yJbUxIyb+avYrvWj
	 M27CJPE//PPzj0NDqlrvNv8HwKTwhphxFiiwBIIHA/J+0375Q5X9xTqKQMT9sNGUKn
	 8qpB13G0k+pXH753XzVwKolY3vtb5o1IHDTO5DVA=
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
Subject: [PATCH v1 07/14] mm/migrate_device: synchronize pending TLB flushes before filling an empty entry
Date: Mon, 14 Dec 2026 16:41:47 +0000
Message-ID: <20261214164156.176202-8-ryan.roberts@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214164156.176202-1-ryan.roberts@arm.com>
References: <20261214164156.176202-1-ryan.roberts@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_084232_710354_D03CBB41 
X-CRM114-Status: GOOD (  14.26  )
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

Device migration can install a page at an anonymous address even if it
finds the PTE or PMD empty. For example, MADV_DONTNEED may have cleared
the entry and released the PTL while its TLB flush is still pending. A
CPU may therefore still use the old mapping.

The replacement can be a device-private entry. A CPU that walks the page
table will fault on that entry, but a CPU with the old translation
cached can still access the previous page. If the device page later
migrates back to RAM, the kernel can install a present entry for a
different page without flushing the old translation.

These races can violate arm64's BBM requirement (see R_WHZWS, Arm ARM
DDI 0487 M.c, D8.17.1). It is understood that other architectures are
immune.

Call sync_tlb_flush_for_bbm_range() in these paths. If the arch opts in,
flush the extent if the VMA has any pending tlb flushes.

Fixes: 8315ada7f095 ("mm/migrate: allow migrate_vma() to alloc new page on empty entry")
Cc: <stable@vger.kernel.org>
Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
---
 mm/migrate_device.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/migrate_device.c b/mm/migrate_device.c
index dd03f6a6f667..45964cf680e1 100644
--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -935,6 +935,7 @@ static int migrate_vma_insert_huge_pmd_page(struct migrate_vma *migrate,
 	} else {
 		pgtable_trans_huge_deposit(vma->vm_mm, pmdp, pgtable);
 		mm_inc_nr_ptes(vma->vm_mm);
+		sync_tlb_flush_for_bbm_range(vma, addr, HPAGE_PMD_SIZE);
 	}
 	set_pmd_at(vma->vm_mm, addr, pmdp, entry);
 	update_mmu_cache_pmd(vma, addr, pmdp);
@@ -1138,6 +1139,8 @@ static void migrate_vma_insert_page(struct migrate_vma *migrate,
 	if (flush) {
 		flush_cache_page(vma, addr, pte_pfn(orig_pte));
 		ptep_clear_flush(vma, addr, ptep);
+	} else {
+		sync_tlb_flush_for_bbm_range(vma, addr, PAGE_SIZE);
 	}
 	set_pte_at(mm, addr, ptep, entry);
 	update_mmu_cache(vma, addr, ptep);
-- 
2.43.0


