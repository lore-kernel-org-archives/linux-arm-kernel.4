Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBB34606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 03:16:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XfBoZZhU;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=S88zVmXl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MeJ3yzsGDEJriEps+XqdpP3v4xpy8HB+inF1Wc4wzO0=; b=XfBoZZhUsUf/S8
	B2fOLHQlC9u6tkvJ5vqBRsz6LLVLbK8PGeOgiVx1XwLGYVdrdCV6TV5FDM8izENlXzfJawU1fyPS2
	V0LUIvgDZ/nGdjHT3dS6VGeyCGxtE1b9zDGIS/y6zQi2qgrVRXco7KrEGCoLTzRRxHpJK2yvCZVhI
	XF92c87zKBFz7bmUJaLb1UbuSsam2YGEtyq3XBwMo5m5UPLSlRevvm66l0VqmZMg1M4qXK6/Wdjre
	pf+nK/4BEoQOeJCZEzztpufJjrFqxTxdLo7Q/3lcUQZxlmJP5HClBho51ogg1PJjnrSgiwt7nocjn
	3+1Nrxguw4YefN9d6pHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcDau-00000002NXY-292G;
	Sat, 12 Dec 2026 03:16:21 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcDao-00000002NWf-2mf7
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 03:16:16 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 78AB415A1;
	Fri, 11 Dec 2026 19:16:11 -0800 (PST)
Received: from a079125.blr.arm.com (a079125.arm.com [10.164.21.43])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 4A6743F7B4;
	Fri, 11 Dec 2026 19:16:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797045374; bh=ub/3YpnFGmutn+gUlkDoIExbPvzzTFmUB0HdN52jiEo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=S88zVmXlaa2Q/a4PBKgDNlkw9SDj7Oqfae7JAAH8lAs/gyW7x9+VFgHi8Qz2X4Klr
	 eDbKKj960Hyvg9Czajk9rGqP+bl/HmctZdp8IMo7cMJGUuKA1U6E9ctuZ/hiVE6+pG
	 41rD+ymIkdQuXxgnmwaA69z9I3ZoH34klmrdRXCw=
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
Subject: [PATCH 1/2] mm: Allow __set_fixmap_offset to take dynamic indices
Date: Sat, 12 Dec 2026 08:45:50 +0530
Message-ID: <20261212031551.3120295-2-linu.cherian@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212031551.3120295-1-linu.cherian@arm.com>
References: <20261212031551.3120295-1-linu.cherian@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_191614_878320_4ADF9C92 
X-CRM114-Status: UNSURE (   9.25  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

arm64 needs to use multiple fixmap PTE slots in order to
optimize the unmapping of PTE fixmap slots by batching them.

__set_fixmap_offset() currently uses fix_to_virt(), whose BUILD_BUG_ON()
prevents its use with runtime-selected indices.

Rework __set_fixmap_offset() to use __fix_to_virt() and retain the
compile time checks by adding a conditional BUILD_BUG_ON, so that
constant index callers retain the existing behaviour.

Signed-off-by: Linu Cherian <linu.cherian@arm.com>
---
 include/asm-generic/fixmap.h | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/include/asm-generic/fixmap.h b/include/asm-generic/fixmap.h
index 3ff832ebcea5..348a258fb6c8 100644
--- a/include/asm-generic/fixmap.h
+++ b/include/asm-generic/fixmap.h
@@ -74,8 +74,10 @@ static inline unsigned long virt_to_fix(const unsigned long vaddr)
 #define __set_fixmap_offset(idx, phys, flags)				\
 ({									\
 	unsigned long ________addr;					\
+	if (__builtin_constant_p(idx))					\
+		BUILD_BUG_ON(idx >= __end_of_fixed_addresses);		\
 	__set_fixmap(idx, phys, flags);					\
-	________addr = fix_to_virt(idx) + ((phys) & (PAGE_SIZE - 1));	\
+	________addr = __fix_to_virt(idx) + ((phys) & (PAGE_SIZE - 1));	\
 	________addr;							\
 })
 
-- 
2.43.0


