Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59ABE606A680
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 15:01:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jijdQhDu;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hI15h5nW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:
	In-Reply-To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mPalRPVR3IJ4YJNNNq5eVaA5wlUUXCOH9z75IR7m3Ww=; b=jijdQhDuQSQ4eG616ndxVA2n+8
	C8tgF0WwuYn7XDZlQgKTH6QPGJcfRKgq/b0h265uY3qXJg7c/WWuJkFAdSuZq6yB1fn06XovF1527
	CbDMjYxEaf6yajpNerqOw2UG/pigzQ5sIl4f+ReZRGGRnk+AItVb8X7EmU9uFSpDyyQRy350bA/SC
	RzN8pYrA8e4vew16VdPWd7gy/1v9LM/N2Kei0OLMAceItrDS4dl0AZctrnUZOIDSE1yKasMGujPFD
	ptldrOga2SkeKrBGYFPzDng8Dpp3Qa3TB/XMtcYUiA2Dl3yTU5I/hbPtrRKipOnyCL+d3tH1A9BSV
	GlO+d7mQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPMI-00000008Sxx-1tAC;
	Tue, 01 Dec 2026 15:01:30 +0000
Received: from mail-ed1-x545.google.com ([2a00:1450:4864:20::545])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPMC-00000008Sw1-317C
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 15:01:29 +0000
Received: by mail-ed1-x545.google.com with SMTP id 4fb4d7f45d1cf-6a615ab0c06so13293485a12.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 07:01:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796137282; x=1796742082; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mPalRPVR3IJ4YJNNNq5eVaA5wlUUXCOH9z75IR7m3Ww=;
        b=hI15h5nWXM2IgGVS5+ai6YFV7xd0rBT0+qR5ea+LQD779YgdBSv8HWntoc5BdsJdi4
         iC1bDq9hD6nWT604gILNnL0etdl0u+1AatphNeVTD1aoxqSkF17KXiEzFVXyFvCzdDSw
         ppWg2skffmj7RNPIgHfpx2djRxrPC4bPqq5p9i07W83o5wDq+ZpQhuShedjbA3vWKfXe
         rhzBcq/YIbNFeTPboQ3VA81J78dSa9FznTvO06/oFMsT9z3WEtf3QH6otv9qJF9x/EUK
         z2tcLJe8eInyEmpP3gRjQYDCK4J5Xyl0Gl2A5EJ97RqPdjRdUCe0m9kg5hZb0bxP2Kor
         GvWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137282; x=1796742082;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mPalRPVR3IJ4YJNNNq5eVaA5wlUUXCOH9z75IR7m3Ww=;
        b=Vq+6KXme1MoI7kmOlp0Wq6avyi/X3VbOtqACck+i7R4UP2Yu9BHPolwymzV///XX1i
         TKKPHbuPZSMtXHUJXE5usWJnch2EtKn9taAbu/N+Qieyl3cax72dfK81nUmtfMYW7VF6
         +8KNGaN0vjMJvB2cFS3+lag92shzp3wYZ6e3caSvr4EA02uevoRFCBPs/U6iqwuk0rZf
         X5lOuk/Bd6csB7fQ6jbA2O0ESm13B6k2jXcyCBZYBwtTYRCf7S4zRtlbSPB9fmvPZE3B
         vya9aleTeWWnT6shdAKHU59fwCpgaIu1GzPgaGA0a/Lg5zWDbVOWuewLy86i/+30mQIJ
         4Vbg==
X-Forwarded-Encrypted: i=1; AL+hErHffycOLzzVyvAodnrKtJ00iDrtTLi276M3NKZg1DO6uXEns2uIkrWCeaZ6WdNah2YNwQRO4Mk5CJ/YrAFuTAxy@lists.infradead.org
X-Gm-Message-State: APuU4Z/ozYoamfeng6inH/cPX6lFz1LMvlJYyWQph8vJx8Gy1JYkEr6c
	MhoLTta8dbAF6ePY7ESxp8+SuM3SCry78zCYC78LF8DJbU+FabDcizZXHKg8+Pzfwtn+C3r6me5
	6OQ==
X-Received: from edsb2.prod.google.com ([2002:aa7:c6c2:0:b0:6ba:4c93:a304])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6402:1e92:b0:6b7:d55:87e4
 with SMTP id 4fb4d7f45d1cf-6ba37e831demr26886085a12.25.1796137272198; Tue, 01
 Dec 2026 07:01:12 -0800 (PST)
Date: Tue, 01 Dec 2026 16:00:52 +0100
In-Reply-To: <20261201-mte-page-optim-v1-0-322b9e4096c7@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261201-mte-page-optim-v1-0-322b9e4096c7@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261201-mte-page-optim-v1-1-322b9e4096c7@google.com>
Subject: [PATCH 1/5] arm64: Factor out macros in MTE assembly routines
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_070125_563830_F0CEA060 
X-CRM114-Status: GOOD (  11.47  )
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

Factor out extraction of DCZID_EL0.BS and jumping to a DZP=3D1 fallback
into a helper macro, dczid_bs.

Introduce blk_ops (and its blk_op abstraction) to centralize the single
instruction loop pattern used to implement each of the sub-routines.
This will allow future changes to be limited that macro.

No functional change intended.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 arch/arm64/lib/mte.S | 56 ++++++++++++++++++++++++++++++++++--------------=
----
 1 file changed, 37 insertions(+), 19 deletions(-)

diff --git a/arch/arm64/lib/mte.S b/arch/arm64/lib/mte.S
index 012577641b6b..1b1b76472f62 100644
--- a/arch/arm64/lib/mte.S
+++ b/arch/arm64/lib/mte.S
@@ -23,18 +23,45 @@
 	lsl	\reg, \tmp, \reg
 	.endm
=20
+/*
+ * dczid_bs - set \bs to DCZID_EL0.BS and branch to \dzp_label when DZP=3D=
1.
+ */
+	.macro	dczid_bs, bs, tmp, dczid, dzp_label
+	mrs	\dczid, dczid_el0
+	and	\bs, \dczid, #DCZID_EL0_BS_MASK
+	mov	\tmp, #4
+	lsl	\bs, \tmp, \bs
+	tbnz	\dczid, #DCZID_EL0_DZP_SHIFT, \dzp_label
+	.endm
+
+/*
+ * blk_ops - execute \insn \arg every \bs over the page at \addr.
+ */
+	.macro	blk_op, insn, arg, addr, step:vararg
+	.ifc	\insn, dc
+	dc	\arg, \addr
+	.else
+	\insn	\arg, [\addr]
+	.endif
+	add	\addr, \addr, \step
+	.endm
+
+	.macro	blk_ops, insn, arg, addr, bs
+.Lblk_loop_\@:
+	blk_op	\insn, \arg, \addr, \bs
+	tst	\addr, #(PAGE_SIZE - 1)
+	b.ne	.Lblk_loop_\@
+	ret
+	.endm
+
 /*
  * Tag a page.
  *	x0 - page address
  *	x1 - tags (pre-populated for every granule in a GMID_EL1.BS block)
  */
 SYM_FUNC_START(__mte_tag_page)
-	multitag_transfer_size x2, x3
-1:	stgm	x1, [x0]
-	add	x0, x0, x2
-	tst	x0, #(PAGE_SIZE - 1)
-	b.ne	1b
-	ret
+	multitag_transfer_size x5, x6
+	blk_ops	stgm, x1, x0, x5
 SYM_FUNC_END(__mte_tag_page)
=20
 /*
@@ -42,22 +69,13 @@ SYM_FUNC_END(__mte_tag_page)
  *	x0 - page address (pre-tagged)
  */
 SYM_FUNC_START(__mte_tag_clear_page)
-	mrs	x1, dczid_el0
-	tbnz	x1, #4, 2f	// Branch if DC GZVA is prohibited
-	and	w1, w1, #0xf
-	mov	x2, #4
-	lsl	x1, x2, x1
-
-1:	dc	gzva, x0
-	add	x0, x0, x1
+	dczid_bs x5, x6, x7, 1f
+	blk_ops	dc, gzva, x0, x5
+1:
+	stz2g	x0, [x0], #(MTE_GRANULE_SIZE * 2)
 	tst	x0, #(PAGE_SIZE - 1)
 	b.ne	1b
 	ret
-
-2:	stz2g	x0, [x0], #(MTE_GRANULE_SIZE * 2)
-	tst	x0, #(PAGE_SIZE - 1)
-	b.ne	2b
-	ret
 SYM_FUNC_END(__mte_tag_clear_page)
=20
 /*

--=20
2.56.1.839.g22a8290db9-goog


