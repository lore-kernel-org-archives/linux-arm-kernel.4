Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0E9A606A334
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 04:44:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Gx4toGny;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=MkkKu7JB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=mUfF4nrOQk6BAiLf/ityeM8J3skFsAjdgClGv5NUwZg=; b=Gx4toGnyYl5U5cG0nNMmC9tLLm
	rJWi/TKCTIeiWFlbuKSe4XjoG6aF6FASjmVxymW8IB6ZVBcloIzPMVS7OfWwHweVqNa5LKO5VXa7a
	7wUi76HTpnCdXDzKL+tZuD70RrTpugTzrnD1tShpvzYn82Q0HIJ0ukec8EzjJK5dEmcDTdeE2dnhh
	H31UXeceog3tkdrqq7+yqvPGO9Di3E0H0tSXsfNAf1ndtA75nvEtxGjFUb9xE4tdV+wd8nncnDTu5
	iUM3RvmdQ1jDOphUfc6+LjGVTSfgXxIeu5zfsGAnpqelip4pkwZ1YRu4bBYQC4O5+xQ39dlXcfVJM
	o4Mky1aw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfrjv-00000009gWT-30qh;
	Tue, 22 Dec 2026 04:44:43 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfrjs-00000009gV7-2ioY
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 04:44:42 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 03AAE1576;
	Mon, 21 Dec 2026 20:44:26 -0800 (PST)
Received: from a079125.blr.arm.com (a079125.arm.com [10.164.21.43])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 7EB043F628;
	Mon, 21 Dec 2026 20:44:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797914668; bh=FFjcIs5/YkgEBh+H7QgLrAMSgOMq/F13Sl9m6YdVrDI=;
	h=From:To:Cc:Subject:Date:From;
	b=MkkKu7JBf9Y8cKZmzVQlMlZGdpVKdaleIEdrCRUHM/8V9ZHX39bxQtjnDOZ5wjLCH
	 teZvo/hOhlpYW8xcyTt4MQ5sJ1B+t19hIQnIlkNtXplFBHfQ5FUcyDyV8AdBp+8O5D
	 aDNWRkPkYdikVqauf5vcfxkepVudvHxpCe5kjPIk=
From: Linu Cherian <linu.cherian@arm.com>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	David Hildenbrand <david@kernel.org>,
	Dev Jain <dev.jain@arm.com>,
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>,
	Nick Piggin <npiggin@gmail.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-mm@kvack.org,
	linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Linu Cherian <linu.cherian@arm.com>
Subject: [PATCH 0/2] mm, arm64: Clarify flush_tlb_page() and fix its level hint
Date: Tue, 22 Dec 2026 10:14:02 +0530
Message-ID: <20261222044404.275475-1-linu.cherian@arm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_204440_725885_53AFD009 
X-CRM114-Status: UNSURE (   8.88  )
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,
This series follows up on the discussion of my earlier fix [1],
"mm/memory: Use a level-agnostic TLB flush for arm64 CoW faults".
That discussion highlighted the need to clarify the flush_tlb_page()
API contract.

The cached translation covering an address passed to flush_tlb_page()
may be a block translation. The API therefore does not guarantee a
level 3 page-table entry.

This series clarifies the API documentation and removes the level 3
TTL hint from the arm64 implementation.

[1] https://lore.kernel.org/r/20261215065636.3559103-2-linu.cherian@arm.com/

LLM assistance was used for message drafting and sanity testing.

Linu Cherian (2):
  mm: Clarify size/leaf level assumptions for flush_tlb_page
  arm64: Remove level 3 TTL hint from flush_tlb_page

 Documentation/core-api/cachetlb.rst | 9 ++++++---
 arch/arm64/include/asm/tlbflush.h   | 4 ++--
 2 files changed, 8 insertions(+), 5 deletions(-)

Thanks,
Linu Cherian.

-- 
2.43.0


