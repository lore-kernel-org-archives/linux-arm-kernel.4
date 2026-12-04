Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0353606A69F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 23:02:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Vd8a6SHW;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=qEIg5I89
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Unsubscribe-Post:
	List-Owner; bh=IiWlitGM8x3fC0dL5r5yW/u3j+W9YOTh5HDoBCNhYYg=; b=Vd8a6SHW3suUwk
	v3jd1c3SygSK2NU81iAb10tlI/jufXLpxPjdXyDXqynjVOFV0rzq2+cgEEruIrzi7+pNhlv94kk/Z
	R9SQpERdMrFHw0Ubfru+21qtUaMu+uIHwGjtahts+R2IJQXs403A7paOw47BVSaZwSlGN0jA4hmZK
	BHMeeXpbh2+DaXGkA5SIlwsxhch4e1OfffrKFMlQFQMx8czre8UiQw9NOc+ktXn8CbtDygcR5E9gg
	zen3Gs+lE20ZgCspMyvsDOJ0Q8IMDuRLnysUsAiVNLVHeL3vC9JdU9uEIIBXR8euIqYcWQIhks4Tf
	ZF0sPMvIoHVLTfKGcTfQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZcHz-00000001ig5-2Phx;
	Fri, 04 Dec 2026 23:02:03 +0000
Received: from mailout1.w1.samsung.com ([210.118.77.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZcHh-00000001ic2-264e
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 23:02:01 +0000
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261204230140euoutp010a81607aa1e7e8eb119a3ffa1c228145~uL0rvPqh51064710647euoutp01L
	for <linux-arm-kernel@lists.infradead.org>; Fri,  4 Dec 2026 23:01:40 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261204230140euoutp010a81607aa1e7e8eb119a3ffa1c228145~uL0rvPqh51064710647euoutp01L
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796425300;
	bh=IiWlitGM8x3fC0dL5r5yW/u3j+W9YOTh5HDoBCNhYYg=;
	h=From:To:Cc:Subject:Date:References:From;
	b=qEIg5I89gfQMopcVhm88sXmzsIByE7hdBYXI37s3JHs5OVu9LcpRRnT3xgzg3+sCo
	 aDunb2Qp3IcspkshubxJWSygmuq+zX/ca2ApsHc7u5czttKxTe6d7DoXUMYni4ePba
	 C30YJUqtqoUtczpMVhBohwRbpEvx71SgdJ7GvwB0=
Received: from eusmtip1.samsung.com (unknown [203.254.199.221]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261204230139eucas1p1550c4b3854578554f5378c46fb69aee5~uL0rb33rw0122101221eucas1p18;
	Fri,  4 Dec 2026 23:01:39 +0000 (GMT)
Received: from AMDC4653.digital.local (unknown [106.120.51.32]) by
	eusmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261204230139eusmtip1c57ade31e530efd1bc900d886de39595~uL0rIG8XJ1304013040eusmtip1T;
	Fri,  4 Dec 2026 23:01:39 +0000 (GMT)
From: Marek Szyprowski <m.szyprowski@samsung.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, Russell King
	<linux@armlinux.org.uk>, Rob Herring <robh@kernel.org>, Stefan Agner
	<stefan@agner.ch>, "Padhi, Beleswar" <b-padhi@ti.com>
Subject: [PATCH v2] ARM: mm: update fixmap PMD in LPAE physical address
 switch code
Date: Sat,  5 Dec 2026 00:01:26 +0100
Message-ID: <20261204230127.2818813-1-m.szyprowski@samsung.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261204230139eucas1p1550c4b3854578554f5378c46fb69aee5
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261204230139eucas1p1550c4b3854578554f5378c46fb69aee5
X-EPHeader: CA
X-CMS-RootMailID: 20261204230139eucas1p1550c4b3854578554f5378c46fb69aee5
References: <CGME20261204230139eucas1p1550c4b3854578554f5378c46fb69aee5@eucas1p1.samsung.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_150149_924871_50A64B11 
X-CRM114-Status: GOOD (  17.01  )
X-Spam-Score: -4.5 (----)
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

early_fixmap_init() populates the fixmap PMD entry with the physical
address of bm_pte. On platforms using early_paging_init() to switch to
a different physical address space (like Keystone 2), the remap code
doesn't update that entry, so after the switch it points to the old,
no longer valid physical address. Any early_ioremap()/early_memremap()
use after early_mm_init() then hangs the boot.

This went unnoticed because nothing used the early fixmap after the
switch. Commit aa05faf81583 ("of: reserved_mem: allocate and map the
reserved_mem array early") started using early_memremap() from
arm_memblock_init() and exposed it, breaking boot on TI K2G.

Fix this by adding the physical address offset to the fixmap PMD entry
in lpae_pgtables_remap_asm, together with the other page table entries.
To make it possible, make asm/fixmap.h usable from assembly code.

Reported-by: Padhi, Beleswar <b-padhi@ti.com>
Closes: https://lore.kernel.org/all/b6c27681-f4c5-491a-82c0-7475e256f881@ti.com/
Fixes: d8dc7fbd53ee ("ARM: re-implement physical address space switching")
Fixes: a5f4c561b3b1 ("ARM: 8415/1: early fixmap support for earlycon")
Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
---
This patch has been developed with the help of an LLM-based coding
assistant under author's supervision.

Best regards
Marek Szyprowski


Changelog:
v2:
- replaced __ASSEMBLY__ with __ASSEMBLER__ as required since commit
 625b37748a14 ("treewide: Stop defining __ASSEMBLY__ for assembler files")
 as pointed by sashiko.dev

v1: https://lore.kernel.org/all/20261204223725.2775648-1-m.szyprowski@samsung.com/
---
 arch/arm/include/asm/fixmap.h | 10 ++++++++--
 arch/arm/mm/pv-fixup-asm.S    | 10 ++++++++++
 2 files changed, 18 insertions(+), 2 deletions(-)

diff --git a/arch/arm/include/asm/fixmap.h b/arch/arm/include/asm/fixmap.h
index 707068f852c2..27ff10ff4d2e 100644
--- a/arch/arm/include/asm/fixmap.h
+++ b/arch/arm/include/asm/fixmap.h
@@ -2,10 +2,14 @@
 #ifndef _ASM_FIXMAP_H
 #define _ASM_FIXMAP_H
 
-#define FIXADDR_START		0xffc80000UL
-#define FIXADDR_END		0xfff00000UL
+#include <linux/const.h>
+
+#define FIXADDR_START		UL(0xffc80000)
+#define FIXADDR_END		UL(0xfff00000)
 #define FIXADDR_TOP		(FIXADDR_END - PAGE_SIZE)
 
+#ifndef __ASSEMBLER__
+
 #include <linux/pgtable.h>
 #include <asm/kmap_size.h>
 
@@ -63,4 +67,6 @@ void __init early_fixmap_init(void);
 static inline void early_fixmap_init(void) { }
 
 #endif
+
+#endif /* !__ASSEMBLER__ */
 #endif
diff --git a/arch/arm/mm/pv-fixup-asm.S b/arch/arm/mm/pv-fixup-asm.S
index 1d9f52c71ad0..4894dff3a0fe 100644
--- a/arch/arm/mm/pv-fixup-asm.S
+++ b/arch/arm/mm/pv-fixup-asm.S
@@ -9,6 +9,7 @@
 #include <linux/pgtable.h>
 #include <asm/asm-offsets.h>
 #include <asm/cp15.h>
+#include <asm/fixmap.h>
 #include <asm/page.h>
 
 	.section ".idmap.text", "ax"
@@ -50,6 +51,15 @@ ENTRY(lpae_pgtables_remap_asm)
 	adc	r5, r5, r1
 	strd	r4, r5, [r7]
 
+	/* Update level 2 entry for the early fixmap (points to bm_pte) */
+	add	r7, r2, #0x1000
+	movw	r3, #((FIXADDR_TOP >> SECTION_SHIFT) << L2_ORDER)
+	add	r7, r7, r3
+	ldrd	r4, r5, [r7]
+	adds	r4, r4, r0
+	adc	r5, r5, r1
+	strd	r4, r5, [r7]
+
 	/* Update level 1 entries */
 	mov	r6, #4
 	mov	r7, r2
-- 
2.43.0


