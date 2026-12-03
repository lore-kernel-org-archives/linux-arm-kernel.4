Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AF61606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 13:25:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wRcmQYoE;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Zo9NQPhD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=835yNwGM86WqkR3S671K4f3d5Kys/8CW3lx6gMxxtM0=; b=wRcmQYoE0FrHcV
	54KBSKzmoOcG64ylEm4HqTpjQbWwa11jXye3lzblAKE/nh+JbNlRl/YpCjA46qHJKk+Q5hP55wKQz
	5R+1IT4zkiG4cjH07Q+0IoSHRXb0sqHmyJTlqqeJxGI3E9oJdNo819XsiraxOP1iRc9XKUOEA/7zL
	KMJFUSsS/BKeXqAJ7mZqBuPGeP/yd9HisRj0dIR29gqNFMCIO+WS7Rfz4fHid9VFuSVeDhV4y4ei5
	KLlbJw0J1nlUhJcOooPjKRY4iwYW3X718Rt84YGvQhbCmb5hsfBNyucrNwJuYJUxAFazSIabtimdw
	FbOf/oKWBS8hxnCu8ecg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ6oX-0000000EiRh-1dqc;
	Thu, 03 Dec 2026 13:25:35 +0000
Received: from out-173.mta1.migadu.com ([2001:41d0:203:375::ad] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ6oU-0000000EiPc-4BJk
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 13:25:32 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=SGXzDCFsiMN7eBiCVY4H4MPwc6Q+FgvETLfaHrBkybg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796304329; v=1; x=1796909129;
 b=Zo9NQPhDgEI0Z2Z1Ny9MgBjEf7FijsSieXdipVPin9BbQlCphNAyDV7TBIzAOGoWvPBHgb5u
 bt8CSJCQ0MAT/auU30pk3zXtEK6Cr//Bn2ePKmrhOubgvA3dvbsJv1fF3SF03UEYYSifO65jDz0
 ltcV7jtkgmwHGo1cNbMM9Ruo=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id d18c99f83662b8ce;
	Thu, 03 Dec 2026 13:25:25 +0000
X-Mizu-Trace-ID: d18c99f83662b8ce
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	Kevin Brodsky <kevin.brodsky@arm.com>,
	Vladimir Murzin <vladimir.murzin@arm.com>,
	Carl Worth <carl@os.amperecomputing.com>,
	Linu Cherian <linu.cherian@arm.com>,
	Yeoreum Yun <yeoreum.yun@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Fuad Tabba <tabba@google.com>
Subject: [PATCH 2/2] arm64: mm: Convert the temporary KPTI pgd address for TTBR1_EL1
Date: Thu,  3 Dec 2026 13:25:17 +0000
Message-ID: <20261203132517.428942-3-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203132517.428942-1-fuad.tabba@linux.dev>
References: <20261203132517.428942-1-fuad.tabba@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_052531_174583_561E7217 
X-CRM114-Status: GOOD (  10.63  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit 47546a1912fc4 ("arm64: mm: install KPTI nG mappings with
MMU enabled"), idmap_kpti_install_ng_mappings() writes the address of
the temporary pgd to TTBR1_EL1 without the phys_to_ttbr conversion. For
a pgd above 2^48 with CONFIG_ARM64_PA_BITS_52, the CPU walks from the
wrong table and the boot hangs.

The kernel image is kept below 2^48, but this pgd comes from the page
allocator. Systems aren't known to have RAM that high.

Use load_ttbr1, which does the conversion.

Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
---
 arch/arm64/mm/proc.S | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/arch/arm64/mm/proc.S b/arch/arm64/mm/proc.S
index e122622838ff3..5b95489152a78 100644
--- a/arch/arm64/mm/proc.S
+++ b/arch/arm64/mm/proc.S
@@ -313,9 +313,7 @@ SYM_TYPED_FUNC_START(idmap_kpti_install_ng_mappings)
 
 	/* Switch to the temporary page tables on this CPU only */
 	__idmap_cpu_set_reserved_ttbr1 x8, x9
-	offset_ttbr1 temp_pgd_phys, x8
-	msr	ttbr1_el1, temp_pgd_phys
-	isb
+	load_ttbr1 temp_pgd_phys, x8, x9
 
 	mov	temp_pte, x5
 	mov_q	pte_flags, KPTI_NG_PTE_FLAGS
-- 
2.47.3


