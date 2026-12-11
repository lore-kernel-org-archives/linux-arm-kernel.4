Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A5D9606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 01:14:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lhqoCtBT;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VXxoTVqt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:Mime-Version:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ZUeHkVN/u3FWRm/OPh4Ft6vcMOs5uEauwUyzmeEzx64=; b=lhqoCtBTHCDfiZzxvXnlFGvXkV
	gRGEdTCJUeLFWmvt9DzA9sovI8ivhtiujx+46QQ/4RGCDVN8GCdtYFnbiMNyth5M+TvQ2AXkcqGL3
	CZyo8+kA7UklPGMa+2CQbZ/BRVcLwyxdbxeMjwRuuON4gtB2dAmmlXKO2dJUIe1f1IujY/hOhlx5W
	5Pts2HhK5Gx3Pw3BLUdttJXJnOCs36+f14aOUhvsPfOwo8meGDjYDV4FXTgt5WhioFkkmT9TDa1Pu
	9de784yBchE8R3QEQmIbE6NHMF8925Hqeax7LtCAdHRjFZW4hjBALD6XoYoYHxH+UvKOA+Tc/6miB
	AZ12QUqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpDO-0000000Gz9J-2D6v;
	Fri, 11 Dec 2026 01:14:26 +0000
Received: from mail-dy1-x1346.google.com ([2607:f8b0:4864:20::1346])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpDM-0000000Gz8y-28cj
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 01:14:25 +0000
Received: by mail-dy1-x1346.google.com with SMTP id 5a478bee46e88-30bcb065bfdso370337eec.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 17:14:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796951663; x=1797556463; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZUeHkVN/u3FWRm/OPh4Ft6vcMOs5uEauwUyzmeEzx64=;
        b=VXxoTVqtbFIAv+uSYIE6LDv/64D94QZktr2Pob1CjuOfuQbSUBvzHIw8VfFWPT5VKZ
         /CpIqQuI9JdRAkx4L2mu69RLTgtbHzOikITm8LT4Zk7CDAFKgkmgeKV5JxQRP9wrWGRT
         QY9WSRFrNTTouL/X1a8L1qMOsiOcz6Mw7lwkpKua9aoTFe5LXeP9hVzN4b1YCNVGWcDo
         dXeJmST6Hl1ZNEHxdPZhwSb73/Gc4M2bovvOhT2/hyjlavuYSzzZArikUoNEcw+T8omp
         xZ/dy5BbHWIi+kBc/Z8gOQcWNESCvBlTV8mVLa5SSqJG/xkhf+DYBPflw5bnRzkcGlQY
         Stig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951663; x=1797556463;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZUeHkVN/u3FWRm/OPh4Ft6vcMOs5uEauwUyzmeEzx64=;
        b=ookYzP/HemrpbPNfzDIDw2zjdtRdKlajcOdJQsGYiAObbVKdFJDfgcZ/93o0x0p3zQ
         RMQJb2pTHeOoiw22jDdZ431oSbk0wQFA40VrerZvmKYErAIm75AHQ6zdP5iiA69pp3Lh
         YifPPysJSOQjqeWOuRAwv1HxIFBeMFwvFTiq1ofaB9c0R2P4SzI9Uk4wBjRU92iCQ3XF
         nGwJkg3SkQiyTi3z3isHr/H4Avkk/iwD8Wq0p+NZHG/M52wnyd0DM+0OC3zBwTRX5Xx/
         sVvus4BhcPcNV98uWz9lxvzeUP+QH9vt3g98njre33zGk4l4hDsUqgztOg5knnQ0Yak8
         Kxvg==
X-Forwarded-Encrypted: i=1; AL+hErFXA7w+Q6TVtlIYGJRaS5V4C8kdwPiB+yKFRVT4xz5D68KmIw5I5GQjYX57e8mHsK7KRf+bBoC3EFVAHbqoPzNn@lists.infradead.org
X-Gm-Message-State: AB4q+uEZgRhzKlKEY8olkK5QhinFzMg2viEy3KXtgQEK+G+lCoTtXxJX
	O77CqMBkM6mJ3RlPhyldDGsY7WaNOZNSlF9VFrYNTgUCzz9AnKTj36yNdnw0v8/Zldu36nazyiy
	my9P05g==
X-Received: from dycag18.prod.google.com ([2002:a05:7300:fa12:b0:389:e648:bde3])
 (user=yuzhao job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:4587:b0:386:95e7:8497
 with SMTP id 5a478bee46e88-389e368c3d0mr903039eec.28.1796951662453; Thu, 10
 Dec 2026 17:14:22 -0800 (PST)
Date: Thu, 10 Dec 2026 18:14:19 -0700
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261211011419.3785272-1-yuzhao@google.com>
Subject: [PATCH] arm64: mm: Reserve unmapped sub-page gaps in map_mem()
From: Yu Zhao <yuzhao@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, Ard Biesheuvel <ardb@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, liulhong617 <liulhong617@gmail.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Yu Zhao <yuzhao@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_171424_550407_3FAC4890 
X-CRM114-Status: GOOD (  17.10  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-27.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 7ace06a01efa ("arm64: mm: fix accidental linear mapping of no-map
reserved memory") rounds each memblock range inward to page boundaries
in map_mem(), so that a no-map reserved-memory region that isn't page
aligned doesn't end up in the linear map.

However, the sub-page fragments that this leaves unmapped at either end
of a range are still free in memblock. An early memblock allocation can
then return memory that isn't in the linear map, and the kernel faults
on the first access to it. For example, a 128-byte no-map region at
0xffb87000 on a MediaTek MT8189 board leaves [0xffb87080, 0xffb88000)
unmapped but free, and the kernel crashed early in boot when it zeroed
memory that alloc_reserved_mem_array() got from there. The page
allocator isn't affected, as memblock_free_all() only frees whole pages.

Reserve the unmapped fragments in map_mem(), so that memblock doesn't
allocate from them.

Fixes: 7ace06a01efa ("arm64: mm: fix accidental linear mapping of no-map reserved memory")
Cc: stable@vger.kernel.org # v7.3+
Signed-off-by: Yu Zhao <yuzhao@google.com>
---
 arch/arm64/mm/mmu.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/mm/mmu.c b/arch/arm64/mm/mmu.c
index 19459a4a870a..bb00859bafcd 100644
--- a/arch/arm64/mm/mmu.c
+++ b/arch/arm64/mm/mmu.c
@@ -1227,6 +1227,8 @@ static void __init map_mem(void)
 
 	/* map all the memory banks */
 	for_each_mem_range(i, &start, &end) {
+		phys_addr_t orig_start = start, orig_end = end;
+
 		/*
 		 * for_each_mem_range may return sub-page-aligned boundaries
 		 * after memblock_mark_nomap() splits regions at byte precision.
@@ -1234,13 +1236,19 @@ static void __init map_mem(void)
 		 * which could accidentally map no-map memory on the boundary.
 		 * Round the mappable range inward: start UP, end DOWN, so
 		 * that the mapped area never overlaps with adjacent no-map
-		 * regions. The cost is at most one page of unmapped gap at
-		 * each boundary.
+		 * regions, and reserve any unmapped sub-page gaps so memblock
+		 * does not allocate unmapped memory from them.
 		 */
 		start = PAGE_ALIGN(start);
 		end = end & PAGE_MASK;
-		if (start >= end)
+		if (start >= end) {
+			memblock_reserve(orig_start, orig_end - orig_start);
 			continue;
+		}
+		if (orig_start < start)
+			memblock_reserve(orig_start, start - orig_start);
+		if (end < orig_end)
+			memblock_reserve(end, orig_end - end);
 		/*
 		 * The linear map must allow allocation tags reading/writing
 		 * if MTE is present. Otherwise, it has the same attributes as

base-commit: 17e6e84b2d0a9fe8d44fb3bf491cfea0729ebc19
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


