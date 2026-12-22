Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD88D606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 04:44:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aHr6TTep;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=WWEL/ZAH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NvEQuTXY1zaSntp2q8++pDsnsNZo/0KC312YBE3HNao=; b=aHr6TTepLIoGvo
	4OBI/zaq5OBMvKzwMwNTtWjk+0w3MiwydDUjTu2j6LZ/DVHL5AgXxkn1Dm1SvvFeXb75s8EImuDZL
	hTeWeo2Mk9FauXpnZL2Ecwg7DAo/lJjBJAN7FSF863pE5ojV0rmDyoYVolrSOPDgPHTmopJ2geKDq
	AYtp7V91yFaV+GUocRhLgl1NPPkyPzne06u1jB6j+PVt0CaXhdRucG4lR3iNE5YLXe0ctNSleQBKZ
	ellveAAL/Ji11T2E+ezE9seMuc4UPLUWNo9R0HmGQ3lKOe6AhkCk+ovnFL7uIuZHB0XM9ltHRnvFD
	7clmjCBuNIh1QMIJV5CQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfrjv-00000009gWC-2bQo;
	Tue, 22 Dec 2026 04:44:43 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfrjs-00000009gVC-2kGH
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 04:44:42 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id CCD081650;
	Mon, 21 Dec 2026 20:44:36 -0800 (PST)
Received: from a079125.blr.arm.com (a079125.arm.com [10.164.21.43])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 5ED083F628;
	Mon, 21 Dec 2026 20:44:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797914679; bh=FxYrbQagD7tZlnq3qPy/MmpCvHirjVQG70/6yCuY/Xo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=WWEL/ZAHX9sYPuDXDT3EmsrvJk9ZYmOQ+fmX6TvwTZxPRN2l7xGn5XwHw0LxONYr5
	 zxZ+DNaSB/2dguaIZTYVlT5Nea5FvxSQay+ycHqtdyKeMHC6OMVYIbfploxakyIKKT
	 qD1QKf65E6Teaxfdsp9h+WXOynOBaJ2B25M+pE1s=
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
Subject: [PATCH 1/2] mm: Clarify size/leaf level assumptions for flush_tlb_page
Date: Tue, 22 Dec 2026 10:14:03 +0530
Message-ID: <20261222044404.275475-2-linu.cherian@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222044404.275475-1-linu.cherian@arm.com>
References: <20261222044404.275475-1-linu.cherian@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_204440_734274_C8F85DD5 
X-CRM114-Status: GOOD (  12.34  )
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

The existing wording describes a PAGE_SIZE-sized translation,
although the cached translation covering the requested page may
be larger.

Clarify that the flush_tlb_page API name does not imply
size or page table leaf level of the cached translation
on the TLB.

Signed-off-by: Linu Cherian <linu.cherian@arm.com>
---
 Documentation/core-api/cachetlb.rst | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/Documentation/core-api/cachetlb.rst b/Documentation/core-api/cachetlb.rst
index 889fc84ccd1b..835f596e1da0 100644
--- a/Documentation/core-api/cachetlb.rst
+++ b/Documentation/core-api/cachetlb.rst
@@ -72,13 +72,16 @@ changes occur:
 
 4) ``void flush_tlb_page(struct vm_area_struct *vma, unsigned long addr)``
 
-	This time we need to remove the PAGE_SIZE sized translation
-	from the TLB.  The 'vma' is the backing structure used by
+	This time we need to remove the cached translation from the
+	TLB covering [start, start + PAGE_SIZE - 1] where start is the
+	page aligned 'addr'. The 'vma' is the backing structure used by
 	Linux to keep track of mmap'd regions for a process, the
 	address space is available via vma->vm_mm.  Also, one may
 	test (vma->vm_flags & VM_EXEC) to see if this region is
 	executable (and thus could be in the 'instruction TLB' in
-	split-tlb type setups).
+	split-tlb type setups). Implementations should not make assumptions
+	about the size or page table leaf level of the cached translation
+	that covers the requested range.
 
 	After running, this interface must make sure that any previous
 	page table modification for address space 'vma->vm_mm' for
-- 
2.43.0


