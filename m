Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F40B606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 16:43:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PdhQzmqx;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=WNTE1Lg6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3ajeXWyCVjoziwpcFb+7SU5Dyljk9Ww+IXVBvdKdopU=; b=PdhQzmqx4oq5J/
	DBdW8Qsc3bOrlV7PhN0+YfUJCkBDJCOtEzccAzuSE28DYvGRqid9Pz6bpAk0PbrFsbRt0+at2v1+9
	MN8PQltHfsoyBC1orTHl70hY8xCM0wn6RhG0AZYe+gikUXk5S6yzREvafj6uzpe1PerT98foyYrE9
	yQ9ktdkQIluAIj7lecVS1MS01+hE7C+WGAs7ngH6ejwuixJZ0PHYZYEPrbro/6FGTZWjx5tGZqT54
	idLsKsZC/iTeRktTgtctYUmNWnuScfeTQA4g0RURTLLVToAhbxb7HNn7BH5qixFYEH19VGcf1ad7d
	AOT/YdQTcRlbmkzTdymA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd98l-00000008F3z-1bWp;
	Mon, 14 Dec 2026 16:43:07 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd98F-00000008EYW-0vhx
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 16:42:36 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id CCCDE1764;
	Mon, 14 Dec 2026 08:42:31 -0800 (PST)
Received: from e144440.cambridge.arm.com (e144440.arm.com [10.2.199.104])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id F2AD53F628;
	Mon, 14 Dec 2026 08:42:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797266554; bh=Hln7CKD/j7+Qy42hW9okXOtDKtnGAykib4Jw82/34u4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=WNTE1Lg6YLvKGdVJ7DDhhLoB1xWALNYhs3E9gdEtuqerh+iJGzu38sACb3nZAs6b2
	 Si8uity84hRbzZS9gumeXJ6kghmxyFDXiUqeHDblfNPn/TN7Y6+PCkflmgnHL+koaq
	 Bomzms74sTuA1KtAqGm5Hf6IQFuEK0+sOvpk5Thk=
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
Subject: [PATCH v1 08/14] arm64: enable TLB flush synchronization for break-before-make
Date: Mon, 14 Dec 2026 16:41:48 +0000
Message-ID: <20261214164156.176202-9-ryan.roberts@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214164156.176202-1-ryan.roberts@arm.com>
References: <20261214164156.176202-1-ryan.roberts@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_084235_306740_AEBF30D0 
X-CRM114-Status: UNSURE (   9.19  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A PTL serializes updates to a PTE (or PMD/PUD/...), but an mmu_gather
can drop that lock after clearing the entry and before completing the
TLB invalidation. A racing operation that sets a present entry pointing
to different physical memory can leave translations for the old and new
mappings visible together, violating the architecture's
break-before-make (BBM) requirements. (see R_WHZWS, Arm ARM DDI 0487
M.c, D8.17.1).

Select ARCH_NEEDS_TLB_FLUSH_FOR_BBM to request the core-mm checks for
pending flushes in paths that can install present PTEs in a way that
races with mmu_gather TLB invalidations.

For stable backports, apply the preceding MM fixes for all affected
paths present in the target tree before enabling
ARCH_NEEDS_TLB_FLUSH_FOR_BBM on arm64.

Fixes: 58d0ba578bc3 ("arm64: TLB maintenance functionality")
Cc: <stable@vger.kernel.org>
Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
---
 arch/arm64/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/Kconfig b/arch/arm64/Kconfig
index dc4292f29a7f..b025fed8abab 100644
--- a/arch/arm64/Kconfig
+++ b/arch/arm64/Kconfig
@@ -63,6 +63,7 @@ config ARM64
 	select ARCH_HAVE_TRACE_MMIO_ACCESS
 	select ARCH_KEEP_MEMBLOCK
 	select ARCH_MHP_MEMMAP_ON_MEMORY_ENABLE
+	select ARCH_NEEDS_TLB_FLUSH_FOR_BBM
 	select ARCH_USE_CMPXCHG_LOCKREF
 	select ARCH_USE_GNU_PROPERTY
 	select ARCH_USE_MEMTEST
-- 
2.43.0


