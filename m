Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82C58606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 03:16:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dGVRkdkw;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Uwh8s9vd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=vBAVLP6s/a6mpmWtKUfnBCIXgoo2fZ5BcD2dJ8lcGjY=; b=dGVRkdkwYIW1NHWS4vP/GRCUYm
	nGfjdueN0VmhMdWw390ikliUZbOc4ShtsxWGSKKwoWj6oSQoLzSxF5HxeBflTR87YWiJhqFyNBZmf
	apU5ia8NBMeai/AXsOcArdxWVJS61/JbiY/iB6Gfg6+wMwbYc6O9ItMeMvszvYMQOvp+SzOYInEvr
	7zpaD0JpeRdEfELTjNxTYgE7AsL3RhnJH/UocvWGuxo1YyBam6cAau3SeXoThGh5NsKl5sZrRo97r
	qw/tjNEdK9XEME6uc5+qHwg8sY7qvdQyxpemqgRozbmKWd2YWrOBPQgluojQ7bECv1/6hCCRjY2Zl
	3tglViLA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcDb2-00000002Na5-38zP;
	Sat, 12 Dec 2026 03:16:28 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcDao-00000002NWN-27Vl
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 03:16:22 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 0ED1D1476;
	Fri, 11 Dec 2026 19:16:08 -0800 (PST)
Received: from a079125.blr.arm.com (a079125.arm.com [10.164.21.43])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id DCDB13F7B4;
	Fri, 11 Dec 2026 19:16:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797045370; bh=Rwc8fGcLosl5dmbknbm2hV67U8xrqc/P9FuiI2yJc6o=;
	h=From:To:Cc:Subject:Date:From;
	b=Uwh8s9vdV1g7fXC1gqwKD+8ecc1cFcnKJYDuQ4VwcJGPiVYUtAApS3YLBa76vMX3t
	 iBIjJCajTLynYd++aM6cgBRtocaZ3F0jlbWJlXxT7pMqP70K0kHX7IkXl2cZxd3qow
	 vM/DErSkplGIBJV0NfXUFPJDJKZIxuStZ2lz/9ak=
From: Linu Cherian <linu.cherian@arm.com>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Kevin Brodsky <kevin.brodsky@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-arch@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Linu Cherian <linu.cherian@arm.com>
Subject: [PATCH 0/2] arm64: mm: Batch TLB invalidations for PTE fixmap mappings 
Date: Sat, 12 Dec 2026 08:45:49 +0530
Message-ID: <20261212031551.3120295-1-linu.cherian@arm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_191614_882808_87F59D66 
X-CRM114-Status: UNSURE (   7.88  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series revisits the early-PTE fixmap batching proposed by Ryan
Roberts [1], which was dropped from v3 of his linear-map creation
optimizations while simplifying the implementation [2].

The implementation here keeps batching within the existing
pte_set_fixmap() and pte_clear_fixmap() helpers, avoiding the earlier
pgtable_ops abstraction. Successive mappings use different fixmap slots.
Each slot's PTE is cleared after use, while TLB invalidation is deferred
until the slots must be reused. Any pending invalidations are also
flushed at the end of the mapping operation.

The first patch allows __set_fixmap_offset() to accept dynamic indices.
The second uses this support to batch TLB invalidations for PTE-table
fixmap mappings on arm64.

The series was tested on an arm64 host using a Firecracker-based VM
lifecycle benchmark. Each worker repeatedly boots a fresh VM with a
minimal initramfs, verifies a console response, requests poweroff, and
waits for the VMM to exit.

Both guest kernels(baseline and patched) used identical configurations
with rodata=on, exercising PTE-mapped linear-map creation.
Mean completed VM lifecycles per second improved by 19.22% at the
highest tested concurrency. Gains varied with concurrency and were
small at low concurrency.

[1] https://lore.kernel.org/all/20240404143308.2224141-5-ryan.roberts@arm.com/
[2] https://lore.kernel.org/all/20240412131908.433043-1-ryan.roberts@arm.com/

Linu Cherian (2):
  mm: Allow __set_fixmap_offset to take dynamic indices
  arm64: mm: Batch TLB invalidations for PTE fixmap mappings

 arch/arm64/include/asm/fixmap.h  |  6 +++++-
 arch/arm64/include/asm/pgtable.h |  3 ---
 arch/arm64/mm/fixmap.c           | 11 ++++++++++
 arch/arm64/mm/mmu.c              | 37 ++++++++++++++++++++++++++++++--
 include/asm-generic/fixmap.h     |  4 +++-
 5 files changed, 54 insertions(+), 7 deletions(-)

-- 
2.43.0


