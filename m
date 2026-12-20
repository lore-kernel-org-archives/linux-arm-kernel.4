Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80DD5606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 13:39:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=spDYHvaJ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n//n5S/y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=UxUNtkjDv6GR2tyroP8eVUy7271eUTzV3SsMha9E2Ok=; b=spDYHvaJFPGxBwwmIt9ly69FP9
	gPuwZ49YwE4A5OWUawHE22dINNA2kSbz+JcCEjF1KYp0XgIbm4etnfAc5jjrFGUoYwPu/xZBg4fGD
	JLFqzpl8LHWGVdvow8cV4KtsH21q8NIGeR+bcaH8kQmmQlnvZIqm65hgj+75SFo8X+LDNhphXuppi
	x1gR2ns6Gi1mrg1s0aNyMtPUPcHRM3rxBXGLU86n9RdgOwQjJMYNnjBc1gLvKgmwMzEVb4WSPA+mp
	6aAlqB3xI0089tAwuT8mvQlOWz+tY1RCpl6uB04aWhaYJh+j2FuGwUr1mXuLBOR4kGSeiZAKu6VVh
	hntWWtHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfH8j-00000006GZW-1jEq;
	Sun, 20 Dec 2026 13:39:53 +0000
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfH8g-00000006GYa-19aN
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 13:39:51 +0000
Received: by mail-dy1-x132d.google.com with SMTP id 5a478bee46e88-38ab58f2d41so699722eec.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 05:39:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797773989; x=1798378789; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UxUNtkjDv6GR2tyroP8eVUy7271eUTzV3SsMha9E2Ok=;
        b=n//n5S/y7sIlXRjpNse3NqNUQxrrjVcJir+D1Z229LMn2+JZQMd/zra3UG1tsOhAzp
         qTJ0X7rHInIg63ewibSlh2mYwfwjglWLvTfYmapdehgEeHdHvNYJyK++sV9Z5IHbylIP
         pe75lZGw62XKzVW94C0tW50NQcNUMBA7UugVqe/4Leefg336og4Etp+nwMwanS2CztsF
         yVgY3JpX2OWaaO7u++pjoP/kZABFlTGwQVvc5fKvYkKjmr5vKVBdgS6Ff6/QA7A1Vga1
         rVwc5K0zBo2Ys1FAqxMdhZKgoVFCBcb674EOCsOlwpZiUSV60BFLmvl0o1cJ8G+K3fq6
         CstQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797773989; x=1798378789;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UxUNtkjDv6GR2tyroP8eVUy7271eUTzV3SsMha9E2Ok=;
        b=TStE0U8VTxyxUoyh6P1XIeoVxAjTFCPnJTRzZ/NO7bO1WQ/UoiUm3P796VrnMLKkgr
         h5m0+LnQGthJOvrvNPAzyaZN7OrkPNrYCmlHKIP+Ahf0rR1iTgP3DssggtsKvV5I/xll
         2h+1OCyYGdAKeu3GV0702VDjyP7zCFhaUjNo0yJAJZgrBff1rfy3Nl2Sr7ZO6anASkGf
         /qJoJXXDGhp0SIUM0EjElXahdF4mQj+qKnZMt5jFuIK2706ZSHDE/ywnzc/LuthcrPto
         AlcavensjKWf0zZySvnYKggp1KPrBmVIEbBp2LmBNP/XZs7U0pIefXv2Oea76MahMOjd
         QgnA==
X-Gm-Message-State: AB4q+uH2n4A+8Ov3Bf4JFcaxD4XrM7G/pM5hFetrAQGhSONAbOx3CbsY
	MFOPhbhEcudN1zfvP08ufdqhXmxueH6sfSWmREvHl3TPEFM7P/ErvEPa
X-Gm-Gg: AZFdTZc6pH2xmKP0wGrXPRg10LxYJLeOjnCk9wiXsXReDlXTzgjL0XT3OU4UVCzSHEH
	jwJrs3Dps19YZC7fIXX29DkefLPz/a7CMXRetFLu46r0ZUWPRVswl954vUNpLZbA8cSIZBaTdeF
	0Naq/ixLBdxgNVUlhzXOlPDOUT9XWWzKf2kZNDZAbSWxwvli4a/gGdD/FQN8qCCPS0jeCwzDi05
	yH/GSW5KEtElr08KjfCwHxgO3hMStuVCYkP9Xq554fYEFNbwf7c03xCV82hHflsL/tDSsE5Xab3
	yMFNRAvtnJnzCtsX1h1IkfStdH35LlFZHrnrKJJKr84eXADPYxDCnsSYZKXub8Dd+5Dngcwfhfe
	cDLuWFy/hw+Y1uB1zslfH4l0J+CgNzkhDvogoS+A16T5+XhyC3Rb03Tiq7V9obPVFEXTYDNjTlG
	Qs6OghYVxm51X+Ge0fh6NeVH0LB1wDlD7RenbfbjlXfaewknKpEGpWXKwctpWDX0lJjeDh/1PpT
	nH/EcJNLcAoveLuz7U4Hs/V+uouLf9jZoeeqMq6nMMcl71wwrFK4XulRZ5IqhIBPmYiiO5K65fX
	Pqa4e6LhCuNJj06NmmWB0b4ib+w+UroxzENWWhiqCpXlibCPJmeG3Q==
X-Received: by 2002:a05:693c:2d89:b0:36c:a154:db1d with SMTP id 5a478bee46e88-38a99ff0246mr5983416eec.4.1797773988787;
        Sun, 20 Dec 2026 05:39:48 -0800 (PST)
Received: from gentoo ([49.204.144.242])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36374fsm15021048eec.16.2026.12.20.05.39.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:39:48 -0800 (PST)
From: Shreesh Adiga <16567adigashreesh@gmail.com>
To: Eric Biggers <ebiggers@kernel.org>,
	Ard Biesheuvel <ardb@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-crypto@vger.kernel.org
Subject: [PATCH] lib/crc: arm64: Replace rev64+ext with tbl for reversing bytes
Date: Sun, 20 Dec 2026 19:09:42 +0530
Message-ID: <20261220133943.1347593-1-16567adigashreesh@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_053950_347118_85A4271F 
X-CRM114-Status: UNSURE (   9.88  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.4 (-)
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,FROM_STARTS_WITH_NUMS,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Load the bswap_mask vector with contents [0xf, 0xe, ... 1, 0] and use
tbl with bswap_mask like x86 does with pshufb for reversing the bytes
of a vector to perform equivalent of rev64+ext.

This improves performance for 4kB input size and observed around 15-20%
speedup on Cortex-X925, X4, A720 cores using userspace benchmark
for the same logic.

Tested for correctness using KUnit for AArch64 using QEMU for both p64
and p8 code paths.

Signed-off-by: Shreesh Adiga <16567adigashreesh@gmail.com>
---
 lib/crc/arm64/crc-t10dif-core.S | 57 +++++++++++++++------------------
 1 file changed, 26 insertions(+), 31 deletions(-)

diff --git a/lib/crc/arm64/crc-t10dif-core.S b/lib/crc/arm64/crc-t10dif-core.S
index 878c1c50d0c6..df9466dee061 100644
--- a/lib/crc/arm64/crc-t10dif-core.S
+++ b/lib/crc/arm64/crc-t10dif-core.S
@@ -74,6 +74,7 @@
 	init_crc	.req	w0
 	buf		.req	x1
 	len		.req	x2
+	byteshift_ptr	.req	x4
 	fold_consts_ptr	.req	x5
 
 	fold_consts	.req	v10
@@ -86,6 +87,7 @@
 	t8		.req	v22
 
 	perm		.req	v27
+	bswap_mask	.req	v28
 
 	.macro		pmull16x64_p64, a16, b64, c64
 	pmull2		\c64\().1q, \a16\().2d, \b64\().2d
@@ -181,13 +183,11 @@ SYM_FUNC_END(__pmull_p8_16x64)
 
 	pmull16x64_\p	fold_consts, \reg1, v8
 
-	rev64		v11.16b, v11.16b
-	rev64		v12.16b, v12.16b
+	tbl		v11.16b, {v11.16b}, bswap_mask.16b
 
 	pmull16x64_\p	fold_consts, \reg2, v9
 
-	ext		v11.16b, v11.16b, v11.16b, #8
-	ext		v12.16b, v12.16b, v12.16b, #8
+	tbl		v12.16b, {v12.16b}, bswap_mask.16b
 
 	eor		\reg1\().16b, \reg1\().16b, v8.16b
 	eor		\reg2\().16b, \reg2\().16b, v9.16b
@@ -207,6 +207,14 @@ SYM_FUNC_END(__pmull_p8_16x64)
 
 	.macro		crc_t10dif_pmull, p
 
+	// bswap_mask = {0xf, 0xe, ..., 0x0}, the tbl indices for reversing
+	// the bytes of a vector. The first 16 bytes of .Lbyteshift_table are
+	// {0xff, 0xfe, ..., 0xf0}, so load from that and clear high nibble.
+	adr_l		byteshift_ptr, .Lbyteshift_table
+	movi		v8.16b, #0xf
+	ld1		{bswap_mask.16b}, [byteshift_ptr]
+	and		bswap_mask.16b, bswap_mask.16b, v8.16b
+
 	// For sizes less than 256 bytes, we can't fold 128 bytes at a time.
 	cmp		len, #256
 	b.lt		.Lless_than_256_bytes_\@
@@ -220,22 +228,14 @@ SYM_FUNC_END(__pmull_p8_16x64)
 	ldp		q4, q5, [buf, #0x40]
 	ldp		q6, q7, [buf, #0x60]
 	add		buf, buf, #0x80
-	rev64		v0.16b, v0.16b
-	rev64		v1.16b, v1.16b
-	rev64		v2.16b, v2.16b
-	rev64		v3.16b, v3.16b
-	rev64		v4.16b, v4.16b
-	rev64		v5.16b, v5.16b
-	rev64		v6.16b, v6.16b
-	rev64		v7.16b, v7.16b
-	ext		v0.16b, v0.16b, v0.16b, #8
-	ext		v1.16b, v1.16b, v1.16b, #8
-	ext		v2.16b, v2.16b, v2.16b, #8
-	ext		v3.16b, v3.16b, v3.16b, #8
-	ext		v4.16b, v4.16b, v4.16b, #8
-	ext		v5.16b, v5.16b, v5.16b, #8
-	ext		v6.16b, v6.16b, v6.16b, #8
-	ext		v7.16b, v7.16b, v7.16b, #8
+	tbl		v0.16b, {v0.16b}, bswap_mask.16b
+	tbl		v1.16b, {v1.16b}, bswap_mask.16b
+	tbl		v2.16b, {v2.16b}, bswap_mask.16b
+	tbl		v3.16b, {v3.16b}, bswap_mask.16b
+	tbl		v4.16b, {v4.16b}, bswap_mask.16b
+	tbl		v5.16b, {v5.16b}, bswap_mask.16b
+	tbl		v6.16b, {v6.16b}, bswap_mask.16b
+	tbl		v7.16b, {v7.16b}, bswap_mask.16b
 
 	// XOR the first 16 data *bits* with the initial CRC value.
 	movi		v8.16b, #0
@@ -288,8 +288,7 @@ SYM_FUNC_END(__pmull_p8_16x64)
 	pmull16x64_\p	fold_consts, v7, v8
 	eor		v7.16b, v7.16b, v8.16b
 	ldr		q0, [buf], #16
-	rev64		v0.16b, v0.16b
-	ext		v0.16b, v0.16b, v0.16b, #8
+	tbl		v0.16b, {v0.16b}, bswap_mask.16b
 	eor		v7.16b, v7.16b, v0.16b
 	subs		len, len, #16
 	b.ge		.Lfold_16_bytes_loop_\@
@@ -310,13 +309,11 @@ SYM_FUNC_END(__pmull_p8_16x64)
 	// v0 = last 16 original data bytes
 	add		buf, buf, len
 	ldr		q0, [buf, #-16]
-	rev64		v0.16b, v0.16b
-	ext		v0.16b, v0.16b, v0.16b, #8
+	tbl		v0.16b, {v0.16b}, bswap_mask.16b
 
 	// v1 = high order part of second chunk: v7 left-shifted by 'len' bytes.
-	adr_l		x4, .Lbyteshift_table + 16
-	sub		x4, x4, len
-	ld1		{v2.16b}, [x4]
+	sub		byteshift_ptr, byteshift_ptr, len
+	ldr		q2, [byteshift_ptr, #16]
 	tbl		v1.16b, {v7.16b}, v2.16b
 
 	// v3 = first chunk: v7 right-shifted by '16-len' bytes.
@@ -343,8 +340,7 @@ SYM_FUNC_END(__pmull_p8_16x64)
 
 	// Load the first 16 data bytes.
 	ldr		q7, [buf], #0x10
-	rev64		v7.16b, v7.16b
-	ext		v7.16b, v7.16b, v7.16b, #8
+	tbl		v7.16b, {v7.16b}, bswap_mask.16b
 
 	// XOR the first 16 data *bits* with the initial CRC value.
 	movi		v0.16b, #0
@@ -381,8 +377,7 @@ SYM_FUNC_START(crc_t10dif_pmull_p8)
 
 	crc_t10dif_pmull p8
 
-	rev64		v7.16b, v7.16b
-	ext		v7.16b, v7.16b, v7.16b, #8
+	tbl		v7.16b, {v7.16b}, bswap_mask.16b
 	str		q7, [x3]
 
 	frame_pop
-- 
2.56.1


