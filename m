Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E67F360A382D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 16:42:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wEUdPT43;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=fIpciO7Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=5Pg71PXyOuBv6TDJlTwIe1GhI+NYLJtCPC4EY902Je0=; b=wEUdPT43wXR73KnN5JfWTH6DWr
	k2+WYoDWmTP2KdHirl93Mwdk8YizXARjDrDeCgyH2c3DCo5BEelrMenm2wwnYk3WPTiUdWIuP22yi
	+MDS6ntJxGqj6kYSaJlTOje90pJQUMaWVpkYmMoNiQwatOuRbKGtOkOO4IwKtYCEdSDanvMBwZDhE
	D3R01W1/SPG+IrB7hlAAwXPQBQfhgSF/l6a9ynzIzvTIcTNSext/gPDyoODRO0HJY0trNXs14T2oF
	e1tecoNTbv6mXFNVs+qLzh6f9Ew8pHv2IyITR72Xea2KevY+llUHpln7HufOGUbvwhfh65ihQDs3j
	RKttmaRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd97x-00000008EM6-2G6x;
	Mon, 14 Dec 2026 16:42:17 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd97u-00000008EKi-337e
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 16:42:16 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 23AA51476;
	Mon, 14 Dec 2026 08:42:09 -0800 (PST)
Received: from e144440.cambridge.arm.com (e144440.arm.com [10.2.199.104])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 649B83F628;
	Mon, 14 Dec 2026 08:42:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797266531; bh=kSqs0Mf2uJQzHnSx6nrecdxev56AJOS7rzfTzT/fyM0=;
	h=From:To:Cc:Subject:Date:From;
	b=fIpciO7Z5Fqyf1RIsOsihJnPgQsDhQvrvBCWMg5tzKr3nqZ908YtZlhwhcdazEYwR
	 OYJNUc9Yq6rtxuYk51FB4fsWeQko9mJPLXCkEA1ouyoUVoQa1lmeSpiwAOZEF8eT4s
	 wYw4SJ3K3u1d4Y0Z7hDZ7FgTPtG4miKtnJPpx3K4=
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
Subject: [PATCH v1 00/14] arm64 BBM Violation Fixes
Date: Mon, 14 Dec 2026 16:41:40 +0000
Message-ID: <20261214164156.176202-1-ryan.roberts@arm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_084215_049705_8769CA21 
X-CRM114-Status: GOOD (  20.57  )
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi All,

This series fixes some races where arm64 break-before-make requirements could be
violated. The first 2 patches are also relevant for other architectures.

Patches 1-2:
  Fix races that could lead to different CPUs concurrently having a translation
  for a VA to different PAs for a transient period. This could cause writes to
  "get lost" if an older write in program order goes to the new address, and a
  newer write goes to the old address. I expect all arches are affected.

Patches 3-9:
  Due to mmu_gather, a TLB invalidation may be deferred until after the
  corresponding PTL has been released. This enables various races where a PTE
  can be repopulated before the old translation was invalidated. But arm64
  requires break-before-make (BBM) if the OA of the old and new mappings differ
  - even when the old and new mappings are the same size. (see R_WHZWS, Arm ARM
  DDI 0487 M.c, D8.17.1). These patches defeat these various races by
  synchronizing against pending flushes at opportune points, if the architecture
  requires it.

  I initially tried burying this in arm64's set_ptes(), but it introduces
  circular dependencies since there are a number of cases where set_ptes() is
  called while inside a mmu_gather section. I tried working around that but
  didn't manage to resolve all the performance regressions.

  So I ended up introducing sync_tlb_flush_for_bbm[_range](). The upside is that
  it removes the circular dependencies, we only do the check (and conditional
  flush) on paths where it really is needed, and since it takes a vma, we can
  optimize by tracking pending flushes per-vma. The downside is that the calls
  need to be sprinkled through the core-mm.

Patches 10-14:
  Fix races that could lead to both a page translation and a contpte translation
  being present in the TLB at the same time, which is not allowed for HW that
  does not support BBML3.

I've tried to make the actual fixes as small as I could to ease backporting,
then I'm introducing extra patches for upstream only, to reduce performance
impact.

mm kselftests all run and pass. I've run it through our Fastpath performance
system and I don't see any regressions.

Applies on top of today's MM integration tree's for-next branch.

Thanks,
Ryan


Ryan Roberts (14):
  mm/migrate_device: flush the TLB before dropping the PTL to split a
    folio
  mm/userfaultfd: flush pending reclaim batch before filling private
    shmem PTEs
  mm: synchronize pending TLB flushes before installing page tables
  mm: synchronize pending TLB flushes before installing fault mappings
  mm/hugetlb: synchronize pending TLB flushes before filling huge PTEs
  mm/userfaultfd: synchronize pending TLB flushes at fill and move
    destinations
  mm/migrate_device: synchronize pending TLB flushes before filling an
    empty entry
  arm64: enable TLB flush synchronization for break-before-make
  mm: Track pending mmu_gather flushes per-VMA for break-before-make
  mm: Introduce restore_ptes() for reclaim rollback
  arm64/mm: Preserve contiguous PTE layout on reclaim rollback
  arm64/mm: Preserve contiguous PTE layout across protection changes
  mm: Document the TLB invalidation requirement for set_ptes()
  arm64: Skip redundant BBM flushes for full-range protection commits

 arch/Kconfig                      | 11 ++++++
 arch/arm64/Kconfig                |  1 +
 arch/arm64/include/asm/pgtable.h  | 38 +++++++++++++++-----
 arch/arm64/mm/contpte.c           | 34 +++++++++++++-----
 arch/arm64/mm/mmu.c               | 40 +++++++++++++++++++--
 include/asm-generic/tlb.h         | 25 +++++++++++++
 include/linux/mm_inline.h         | 60 +++++++++++++++++++++++++++++++
 include/linux/mm_types.h          |  3 ++
 include/linux/pgtable.h           | 34 ++++++++++++++++--
 mm/huge_memory.c                  |  5 +++
 mm/hugetlb.c                      |  4 ++-
 mm/internal.h                     |  5 +--
 mm/memory.c                       | 19 ++++++----
 mm/migrate_device.c               | 31 ++++++++--------
 mm/mmu_gather.c                   | 11 ++++++
 mm/mprotect.c                     | 18 ++++++----
 mm/rmap.c                         | 13 +++++--
 mm/userfaultfd.c                  | 25 +++++++++++--
 mm/vma_exec.c                     |  2 +-
 mm/vma_init.c                     |  3 ++
 tools/testing/vma/include/stubs.h |  4 +++
 21 files changed, 325 insertions(+), 61 deletions(-)

--
2.43.0


