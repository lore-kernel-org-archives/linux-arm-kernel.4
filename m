Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D68F5606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 06:57:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e9WmKbHB;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Oz7EAgjp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=1Bj16xb1cFACCrZSB8l3qRJQ4v/ZekTcTJj0QAijPLg=; b=e9WmKbHBH/1h4R31LsSFRmN10K
	vT9fVu1tR99SgEufOSDee+Q/2nVMeqHwLKdVSRaakmsDpgp9SY5rw3yEVnrSKSKCrcRtb//6ySaG3
	LAw3QlrlXNb3XYpszDKvDhbFuAdQebsJC5wbquxmZQNB5L6vJo3kghkuEZhqpDCEuY/bsoCU8YWar
	B7t/w/KqAmSvx3Mv0VlxSgbDbi3BZWXX1uz2PDOcO6y049aSNhDKM9QS42LTt9ZPpTcMSfxLWLnCW
	g8ZXizheDF1HpvuKqTJp3jCWt7dg5rBXZ7SPLASwt6dbCdV1YD20I5Z0utZjJgnED7qKdGbntKb2Z
	NPAwVjJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdMT8-00000009kfX-3l7Z;
	Tue, 15 Dec 2026 06:57:02 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdMT6-00000009keO-0n7d
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 06:57:01 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B53111477;
	Mon, 14 Dec 2026 22:56:54 -0800 (PST)
Received: from a079125.blr.arm.com (a079125.arm.com [10.164.21.43])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 9E97B3F86F;
	Mon, 14 Dec 2026 22:56:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797317817; bh=mAJrTWh+KA6TIZlKJkqeg2Uvqb//ppCfWYcVassMmUA=;
	h=From:To:Cc:Subject:Date:From;
	b=Oz7EAgjp09ua8QMQSH5sgCeoLlTfEp8B9ctvXjM+zLl5Qgy16GBc/mk9qGeepNwwm
	 raFfr9wMsU5CJYtkX11AXGhJJiGw4X9WBvllRTDbvg2TmzvDy7JxQUbXBfGh/r7nXy
	 wKR4YjH96PqCCQbtEs7IyquHyBu9COKN7D0XxYVk=
From: Linu Cherian <linu.cherian@arm.com>
To: David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Kevin Brodsky <kevin.brodsky@arm.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
	Zi Yan <ziy@nvidia.com>,
	=?UTF-8?q?Cenk=20Y=C4=B1lmaz?= <cenk@deepfinresearch.com>,
	linux-mm@kvack.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Linu Cherian <linu.cherian@arm.com>
Subject: [PATCH 0/2] mm: Fix stale TLB entries during file faults
Date: Tue, 15 Dec 2026 12:26:34 +0530
Message-ID: <20261215065636.3559103-1-linu.cherian@arm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_225700_268584_F191E800 
X-CRM114-Status: UNSURE (   8.52  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  Hi,

  This series addresses two gaps in flushing stale TLB entries before
  installing mappings during file faults.

  The first patch fixes the arm64 CoW fault path. flush_tlb_page() uses
  a level-3 TTL hint, which may leave a stale level-2 block translation
  uninvalidated. Introduce flush_tlb_page_any_level(), using
  flush_tlb_range() on arm64 and retaining flush_tlb_page() elsewhere.

  The second patch extends pending-flush checks to non-CoW file-backed
  PTE and PMD installation. Overlapping invalidations can remove an
  already-unmapped folio from the page cache before the first
  invalidation's TLB flush completes. A subsequent fault can then
  install a different folio while stale translations remain.

  Testing on arm64 found no additional MM self-test failures and no
  performance regressions detected by our Fastpath performance system
  relative to the reference kernel.

Linu Cherian (2):
  mm/memory: Use a level-agnostic TLB flush for arm64 CoW faults
  mm/memory: Flush stale TLB entries before installing file folios

 arch/arm64/include/asm/tlbflush.h |  3 +++
 include/linux/pgtable.h           |  4 ++++
 mm/memory.c                       | 11 ++++++++++-
 3 files changed, 17 insertions(+), 1 deletion(-)

-- 
2.43.0


