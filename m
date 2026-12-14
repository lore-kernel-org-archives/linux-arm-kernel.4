Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12C4A606A329
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 16:43:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G313Q+ck;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=SmHTgrsd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0qqKE+E5NXPYb+HEImumfAQyvIrgQb4oy4HO9UuqPjM=; b=G313Q+ckF8peWM
	RStKvVYca+/p46qstAC3BJJUfdBgt089ydCrrJNcvUqrr3bw3API6VzgmamGxXuEup4/cVaX+78g/
	GXkDAotWySqtTwPwYEIPz9x4nvvrch5oz2Bhp1/iqJx99iH4BzyTzrGoAvQW6zUweCXGVoT9jHl0/
	MZ533Bpyx1tM5P7yxAaIUsY+z9RKx+l2uWMVLvIdOl29n/dFFkHxbE8WVEzwYijoi1wa9lbUJJoeE
	7OlBJwtwMs+LTesPb/XY18sGPamMh/qckAubHE7PtlBAOeFAm+U6HL2SODKAZa9VVrYE7Y+Pf45mM
	2VAqJi69Vw0W1Kjqvegw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd98l-00000008F4W-2Ug7;
	Mon, 14 Dec 2026 16:43:07 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd98K-00000008Efc-3kSv
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 16:42:45 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 63847143D;
	Mon, 14 Dec 2026 08:42:37 -0800 (PST)
Received: from e144440.cambridge.arm.com (e144440.arm.com [10.2.199.104])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 869DE3F628;
	Mon, 14 Dec 2026 08:42:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797266560; bh=p+HqxHPa+9VpbuHPw9QVVLp8nARIwAjlGbYq5UELna0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=SmHTgrsdMk56WeuSuLxyxNqTWSE+hGA+Ygarh9BcVPV91nzrDVyv2h28798/q8kYh
	 gWVZhjxlMCVkD0XODOyl7M74OHcx8RLvnSu9u7Ee+QKJbUxWIN1ufSxwcy+ialPhW/
	 Qc/ED5Mg6LnzJodV0j0f+aAeja24E8VdUKn70C78=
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
Subject: [PATCH v1 10/14] mm: Introduce restore_ptes() for reclaim rollback
Date: Mon, 14 Dec 2026 16:41:50 +0000
Message-ID: <20261214164156.176202-11-ryan.roberts@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214164156.176202-1-ryan.roberts@arm.com>
References: <20261214164156.176202-1-ryan.roberts@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_084241_042318_F45EBAF9 
X-CRM114-Status: GOOD (  14.05  )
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

Reclaim can clear present PTEs and then restore them under the same page
table lock if unmapping fails. This rollback can leave old translations
in the TLB, so give architectures a way to restore the original layout
if the architecture supports multiple layouts (e.g. page vs contpte
mappings for arm64).

Require restore_ptes() to match the preceding clear and take its
unmodified return value. Default to set_ptes() and use the new helper
for present PTEs in the anonymous reclaim rollback path.

arm64 will override this new helper in the next commit.

Fixes: 354dffd29575c ("mm: support batched unmap for lazyfree large folios during reclamation")
Cc: <stable@vger.kernel.org>
Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
---
 include/linux/pgtable.h | 27 +++++++++++++++++++++++++++
 mm/rmap.c               |  7 ++++++-
 2 files changed, 33 insertions(+), 1 deletion(-)

diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
index 8ea9c4b8395c..231567806650 100644
--- a/include/linux/pgtable.h
+++ b/include/linux/pgtable.h
@@ -930,6 +930,33 @@ static inline pte_t get_and_clear_ptes(struct mm_struct *mm, unsigned long addr,
 	return get_and_clear_full_ptes(mm, addr, ptep, nr, 0);
 }
 
+#ifndef restore_ptes
+/**
+ * restore_ptes - Restore a batch of PTEs after clearing them.
+ * @mm: Address space the pages are mapped into.
+ * @addr: Address of the first page in the range.
+ * @ptep: Page table pointer for the first entry.
+ * @pte: Unmodified PTE returned by the matching clear.
+ * @nr: Number of entries to restore.
+ *
+ * Restore the exact range cleared by get_and_clear_ptes() or by
+ * get_and_clear_full_ptes() with full set to 0. Pass the same @mm, @addr,
+ * @ptep and @nr as for the clear. All entries must still be non-present.
+ * Before the clear, the entries must have been identical apart from their
+ * PFNs and young and dirty bits.
+ *
+ * May be overridden by the architecture.
+ *
+ * Context: The caller holds the same page table lock continuously from the
+ * clear through the restore.
+ */
+static inline void restore_ptes(struct mm_struct *mm, unsigned long addr,
+		pte_t *ptep, pte_t pte, unsigned int nr)
+{
+	set_ptes(mm, addr, ptep, pte, nr);
+}
+#endif
+
 #ifndef clear_full_ptes
 /**
  * clear_full_ptes - Clear present PTEs that map consecutive pages of the same
diff --git a/mm/rmap.c b/mm/rmap.c
index 7fb38703faa2..aff7ab59ebc7 100644
--- a/mm/rmap.c
+++ b/mm/rmap.c
@@ -2390,7 +2390,12 @@ static bool try_to_unmap_one(struct folio *folio, struct vm_area_struct *vma,
 		} else if (folio_test_anon(folio)) {
 			if (!ttu_anon_folio(vma, folio, page, address,
 					    pvmw.pte, pteval, nr_pages)) {
-				set_ptes(mm, address, pvmw.pte, pteval, nr_pages);
+				if (pte_present(pteval))
+					restore_ptes(mm, address, pvmw.pte,
+						     pteval, nr_pages);
+				else
+					set_ptes(mm, address, pvmw.pte, pteval,
+						 nr_pages);
 				goto walk_abort;
 			}
 
-- 
2.43.0


