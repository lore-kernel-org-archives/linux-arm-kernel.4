Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE3A4606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 04:45:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mDSIFcHu;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=l89rKIrY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DI5TwSgoSB4nBGGUuFfUpD4lQgXEOlpRFSkuaLgWA3A=; b=mDSIFcHuiiR5E3
	crNSvObek77jtbx0bdyFfSiDg9mO1eBuYJ7CDUtIN3ElW+PZ0H+I9YbejlrITHFFPTXnPGXyHEUHD
	xUx57tEYtZrjbJSdHeDCT26X1Ew9ztATF+COcT6hjcfATdBiWSr1+d6AGfKNwXFwNxLLo/+p6DRua
	vE0UuN7ofttCrgvdod/W4B3s/pZ0SRY7ltJ+spk8KjU7Gd4DwYBQYXU+iyYmXDdu2zmyOmMJ+e0O9
	O0jS1TRNyyUNSd45b4SOW53b1s7QzhufcT6h4an7Ajkx1Y9g4Nfhm6VSB0oN/Hx36T8yDjMd+hjuu
	ZIVewb9khHgZyKD/sn5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfrk8-00000009gbV-3V2m;
	Tue, 22 Dec 2026 04:44:56 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfrjy-00000009gXE-08zg
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 04:44:47 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id BB6251576;
	Mon, 21 Dec 2026 20:44:42 -0800 (PST)
Received: from a079125.blr.arm.com (a079125.arm.com [10.164.21.43])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 12A873F628;
	Mon, 21 Dec 2026 20:44:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797914685; bh=ptoBBSPHiss4Y8xYrNI/EOLTM5ofNHIGMTUokMGGAmI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=l89rKIrY09oAZVXAWXPtEk8tdj00r01NCF/Tia1m1zZ2LDJCLCzGblPjYlUEw79yj
	 G0LEFYD1Pf95+V0kb90W0RQadz4JmhoOFzYN4p/jmVNgQhKHg8ssHRak9+67BPilZy
	 hK4Ngw//36TXfn5cudMw0wkrPlLbfZOk2UXBkTXI=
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
	Linu Cherian <linu.cherian@arm.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] arm64: Remove level 3 TTL hint from flush_tlb_page
Date: Tue, 22 Dec 2026 10:14:04 +0530
Message-ID: <20261222044404.275475-3-linu.cherian@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222044404.275475-1-linu.cherian@arm.com>
References: <20261222044404.275475-1-linu.cherian@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_204446_120729_4B85219F 
X-CRM114-Status: GOOD (  12.20  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

flush_tlb_page API callers do not guarantee the cached translation
to be always present in level 3 of the page table.

Fix this by partially reverting commit 752a0d1d483e
("arm64: mm: Provide level hint for flush_tlb_page()")
to remove the level 3 TTL hint from __flush_tlb_page().

Fixes: 752a0d1d483e ("arm64: mm: Provide level hint for flush_tlb_page()")
Cc: stable@vger.kernel.org
Signed-off-by: Linu Cherian <linu.cherian@arm.com>
---
 arch/arm64/include/asm/tlbflush.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/include/asm/tlbflush.h b/arch/arm64/include/asm/tlbflush.h
index a05520d3a013..618ec7480242 100644
--- a/arch/arm64/include/asm/tlbflush.h
+++ b/arch/arm64/include/asm/tlbflush.h
@@ -347,7 +347,7 @@ static inline void __tlbi_sync_s1ish_hyp(void)
  *	__flush_tlb_page(vma, addr, flags)
  *		Invalidate a single user mapping for address 'addr' in the
  *		address space corresponding to 'vma->mm'.  Note that this
- *		operation only invalidates a single level 3 page-table entry
+ *		operation only invalidates a single last level page-table entry
  *		and therefore does not affect any walk-caches. flags may contain
  *		any combination of TLBF_NONOTIFY (don't call mmu notifiers),
  *		TLBF_NOSYNC (don't issue trailing dsb) and TLBF_NOBROADCAST
@@ -647,7 +647,7 @@ static inline void __flush_tlb_page(struct vm_area_struct *vma,
 	unsigned long start = round_down(uaddr, PAGE_SIZE);
 	unsigned long end = start + PAGE_SIZE;
 
-	__do_flush_tlb_range(vma, start, end, PAGE_SIZE, 3,
+	__do_flush_tlb_range(vma, start, end, PAGE_SIZE, TLBI_TTL_UNKNOWN,
 			     TLBF_NOWALKCACHE | flags);
 }
 
-- 
2.43.0


