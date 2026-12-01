Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FB53606A337
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 15:02:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=19ETQZpF;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f9O2gmIB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:
	In-Reply-To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+TH4LOBRKff5sRpuWFehDTZQmtCbKFcj7wLQc2HHBqU=; b=19ETQZpFU3ZG7hEQIZNEsn8PP7
	Bd4j6NraFwIJ/wRr6Kw8RaIo8sksQaef3zIfOhLPI01zQy0FjfAQSBOWRZbLJtYdJmLcQU8Ya9exX
	mmFwQVCZsrkWgD7DTBTM31rNwddAxigXaoAnXUuVq9cXfnVqx+yGJfHUpa4myJRYJhkA4kNAc3t4f
	jkBO1Osd3BNfrPTl6jIX799IwfQoQp2/76qaSx3Udw/2JWxST180HXP/GobogGSLtWBUyXGTqw8dg
	t01fHERZEt/dG+6jrwegm6rvKtDCuK6dYEGh+51e9TKrCKxTn7MYwiI1wTMnpekmkPWRAheY5yIuo
	Ms8luS6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPMU-00000008T1L-39DI;
	Tue, 01 Dec 2026 15:01:43 +0000
Received: from mail-ej1-x648.google.com ([2a00:1450:4864:20::648])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPMQ-00000008SzR-3T8d
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 15:01:41 +0000
Received: by mail-ej1-x648.google.com with SMTP id a640c23a62f3a-c50a8e37286so1162615966b.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 07:01:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796137295; x=1796742095; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+TH4LOBRKff5sRpuWFehDTZQmtCbKFcj7wLQc2HHBqU=;
        b=f9O2gmIB+H04qhTml1k10AM3kF2SyKwOsP4eIyK7ReqJ+6FYZGqK22klenRUejDyue
         izadsWNlQU1Erv67G3DYOqJYBdZce+r0LSnVOItMxQR/YDLkPFw+sU3PrKDOoN2BjYCN
         NUJMwASa2cqhsVUvUyuf8wkTM//vsVkYtMcEiwn2VhryFNqp9QHVWLEHxRDy1QVnDl4Z
         pfXgSvPT00oq5luYGFSHTxsoi040l9zzXrm2iX8a9QgeHUFUZum5yNsv9KfGmTU8PrCv
         Gh0XRh88W0CVxYHNa4N1eGPCpVYZ1ZDD3kC8bP5HbxDDAF3yFL+oytPbqXi/ly4ppNDr
         olqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137295; x=1796742095;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+TH4LOBRKff5sRpuWFehDTZQmtCbKFcj7wLQc2HHBqU=;
        b=KBhj9hubHGMW+BVbtPwD/WbzoN58jCNlfmgck6t51wRyBF/p7Evci1chteJFjoPG6Q
         Iad000rSHZ3HQOrT6iP1FaEfTaBQI94oDramxtQwYBU+rRI9u/lPtm1kG/3ouB8J12Sv
         QO73G6UREyPV7a8G+eJr+8Vt7S3ru1PmUCILD4OEk0yZBoGoGfarvcqfohN86LlNEdOe
         +WCs136ON8Sualp2JZoipWguQxPLyfziDoXgejyNxYYd+S/gRCNKhhTVzdcjkXRigrlR
         f1LqOi8Aez+P0f3VesmDV5gasKmMTb22T5rCaSSYzQl08FprobaHI+SGg8uGA3F8JuOf
         KT0g==
X-Forwarded-Encrypted: i=1; AL+hErEl6rQUUC9f3ZOv5bsAlpynith7qac4v/8cCMiIbIyAeSuOp5073jhZlAs8GUaOfc8jzRmzBxQjhT80mVuStKWJ@lists.infradead.org
X-Gm-Message-State: APuU4Z/o8BxmCtUG6vTJ+oyYQy8kBDrz3YVRWTnv93w4O9VlEBbxogtA
	PVKxmdkvtEuxhCt9T85nfoBkia4gkB6qQBlBiq9QisCvFL01e1IoRxAJf3B3K3ROcHW943zPtjp
	Rww==
X-Received: from ejek12.prod.google.com ([2002:a17:906:2a4c:b0:c51:38cf:eb0a])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:2d0e:b0:c51:e820:661b
 with SMTP id a640c23a62f3a-c51e8209357mr869863266b.27.1796137290180; Tue, 01
 Dec 2026 07:01:30 -0800 (PST)
Date: Tue, 01 Dec 2026 16:00:54 +0100
In-Reply-To: <20261201-mte-page-optim-v1-0-322b9e4096c7@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261201-mte-page-optim-v1-0-322b9e4096c7@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261201-mte-page-optim-v1-3-322b9e4096c7@google.com>
Subject: [PATCH 3/5] arm64: Unroll 2x and align mte_tag_*pages() loops
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_070139_165586_24CD2194 
X-CRM114-Status: GOOD (  14.12  )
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
X-Spam-Status: No, score=-26.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Move the outer loop to assembly, to keep it tightly coupled with the
inner one, and align the result to L1_CACHE_SHIFT since every routine
fits in a single I-cache line. Keep 2 loops instead of a single larger
one so that trained branch predictors always guess correctly the
PAGE_SIZEd inner one (4 KiB page at BS=3D64 means 32 iterations).

Unroll the inner loop 2x using interleaved GRP accesses to minimize
register-level dependencies and maximize writeback buffer load but
preserve ascending address order to avoid disturbing write-streaming
mode (e.g. C1-Ultra). Even with the largest block size (2 KiB) on the
smallest PAGE_SIZE (4 KiB), a 2x unrolled loop can't overshoot.

Note that 4x unrolling was attempted but regressed on Cortex-A7xx with a
notable increase in STALL_BACKEND_{BUSY,CPUBOUND}. Unrolling 2x keeps
the gains on Cortex-A5xx, Cortex-X and C1-Ultra.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 arch/arm64/include/asm/mte-tagging.h | 15 ++++---------
 arch/arm64/lib/mte.S                 | 41 ++++++++++++++++++++++----------=
----
 2 files changed, 29 insertions(+), 27 deletions(-)

diff --git a/arch/arm64/include/asm/mte-tagging.h b/arch/arm64/include/asm/=
mte-tagging.h
index 9c8b39d2dd97..944636ef3559 100644
--- a/arch/arm64/include/asm/mte-tagging.h
+++ b/arch/arm64/include/asm/mte-tagging.h
@@ -12,27 +12,20 @@
=20
 #ifdef CONFIG_ARM64_MTE
=20
-void __mte_tag_page(void *p, u64 t);
+void __mte_tag_pages(void *p, unsigned long n, u64 t);
 static __always_inline void mte_tag_pages(void *addr, unsigned long npages=
,
 					  u8 tag)
 {
 	u64 tags =3D 0x1111111111111111ULL * tag;
=20
-	do {
-		__mte_tag_page(addr, tags);
-		addr +=3D PAGE_SIZE;
-	} while (--npages);
+	__mte_tag_pages(addr, npages, tags);
 }
=20
-void __mte_tag_clear_page(void *p, u64 t);
+void __mte_tag_clear_pages(void *p, unsigned long n, u64 t);
 static __always_inline void mte_tag_clear_pages(void *addr,
 						unsigned long npages, u8 tag)
 {
-	addr =3D mte_tagged(addr, tag);
-	do {
-		__mte_tag_clear_page(addr, tag);
-		addr +=3D PAGE_SIZE;
-	} while (--npages);
+	__mte_tag_clear_pages(mte_tagged(addr, tag), npages, tag);
 }
=20
 #else /* CONFIG_ARM64_MTE */
diff --git a/arch/arm64/lib/mte.S b/arch/arm64/lib/mte.S
index 0b753db99114..7d971dd1a36e 100644
--- a/arch/arm64/lib/mte.S
+++ b/arch/arm64/lib/mte.S
@@ -6,6 +6,7 @@
=20
 #include <asm/asm-uaccess.h>
 #include <asm/assembler.h>
+#include <asm/cache.h>
 #include <asm/mte.h>
 #include <asm/page.h>
 #include <asm/sysreg.h>
@@ -35,7 +36,7 @@
 	.endm
=20
 /*
- * blk_ops - execute \insn \arg every \bs over the page at \addr.
+ * blk_ops - execute \insn \arg every \bs over \npages pages at \addr.
  */
 	.macro	blk_op, insn, arg, addr, step:vararg
 	.ifc	\insn, dc
@@ -46,35 +47,43 @@
 	add	\addr, \addr, \step
 	.endm
=20
-	.macro	blk_ops, insn, arg, addr, bs
+	.macro	blk_ops, insn, arg, addr, npages, bs, tmp
+	add	\tmp, \addr, \bs
 .Lblk_loop_\@:
-	blk_op	\insn, \arg, \addr, \bs
+	blk_op	\insn, \arg, \addr, \bs, lsl #1
+	blk_op	\insn, \arg, \tmp, \bs, lsl #1
 	tst	\addr, #(PAGE_SIZE - 1)
 	b.ne	.Lblk_loop_\@
+	subs	\npages, \npages, #1
+	b.ne	.Lblk_loop_\@
 	ret
 	.endm
=20
 /*
- * Tag a page.
- *	x0 - page address
- *	x1 - tags (pre-populated for every granule in a GMID_EL1.BS block)
+ * Tag a page-aligned region.
+ *	x0 - region start
+ *	x1 - number of pages
+ *	x2 - tags (pre-populated for every granule in a GMID_EL1.BS block)
  */
-SYM_FUNC_START(__mte_tag_page)
+	.p2align L1_CACHE_SHIFT
+SYM_FUNC_START(__mte_tag_pages)
 	multitag_transfer_size x5, x6
-	blk_ops	stgm, x1, x0, x5
-SYM_FUNC_END(__mte_tag_page)
+	blk_ops	stgm, x2, x0, x1, x5, x6
+SYM_FUNC_END(__mte_tag_pages)
=20
 /*
- * Tag a page and clear its data.
- *	x0 - page address (pre-tagged)
- *	x1 - tag
+ * Tag a page-aligned region and clear its data.
+ *	x0 - region start (pre-tagged)
+ *	x1 - number of pages
+ *	x2 - tag
  */
-SYM_FUNC_START(__mte_tag_clear_page)
+	.p2align L1_CACHE_SHIFT
+SYM_FUNC_START(__mte_tag_clear_pages)
 	dczid_bs x5, x6, x7, 1f
-	blk_ops	dc, gzva, x0, x5
+	blk_ops	dc, gzva, x0, x1, x5, x6
 1:
-	blk_ops	stzgm, x1, x0, x5
-SYM_FUNC_END(__mte_tag_clear_page)
+	blk_ops	stzgm, x2, x0, x1, x5, x6
+SYM_FUNC_END(__mte_tag_clear_pages)
=20
 /*
  * Copy the tags from the source page to the destination one

--=20
2.56.1.839.g22a8290db9-goog


