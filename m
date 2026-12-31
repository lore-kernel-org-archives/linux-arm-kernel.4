Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93D01606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 17:44:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p2xvyOvp;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MLqjSof9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=UF4KhMns+Hzwb7s74sexCf7P7So4qGW4vAq9ukqjHFI=; b=p2xvyOvpmHCJu+yQCEihgMfPT8
	rq0HUT5Me9Leec5R39kuCPnzSIvBzT7Q1gi5z+VHOMP6sszik2n09/19fzpa2utVHShP9Jh4emHLI
	Lf06kOQLphiqaq4MLhakfZKaYqspVYfqK1bSXRQwPTodf6y8NqrP5gweXXCtxbHydwcEqSSvBmhKG
	0iBSNt5XKmzthFJhbZyZDG5z+JFv3D8B3IFGLfZZU25RlZx4nFeWbs3xMt9gnJCCX+Vb8I8h3+43C
	uGRDiFEBIqT23N/2b5w5AQ8QoCKZevVfAzFerUPUc810IrbpQi22akKvlcz58NgvqzkEsUqrYr/JN
	QmYIIHBg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjKCD-00000000MVf-2DTa;
	Thu, 31 Dec 2026 17:44:13 +0000
Received: from mail-dl1-x122a.google.com ([2607:f8b0:4864:20::122a])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjKCB-00000000MUl-19Vs
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 17:44:12 +0000
Received: by mail-dl1-x122a.google.com with SMTP id a92af1059eb24-1a2761c69fbso16559045c88.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 31 Dec 2026 09:44:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798739050; x=1799343850; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UF4KhMns+Hzwb7s74sexCf7P7So4qGW4vAq9ukqjHFI=;
        b=MLqjSof9zv9Seh/dZuhGF1qIRPSTE80QXiXl6KibaT4vj70DqbwQOL2kwekwNR3Gm4
         17DC50pTjx5rME4t9V7TVwrtgfnaPU1axMy8GWzDj3qtH8bbRm769wAm2pGM8Jh9gbRU
         yPELHEDlZMVhiDOgUCLiKaPTHW02dW32MPPiavg/GU1yIml32wdcELKJyo8d8IGy9vUd
         BjJdkt4NEp9Uc2iguaNt4Cl4Zg2j+Os8cWt4RfR5btUUcxJL+7+lxnhi619RycDOwzOi
         PL9RO4dOjJe8TSglesHghdFGVasTkmGdlU8/PF+4LVOSALFih9LR0wxw55Ha2sBkZi53
         04Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798739050; x=1799343850;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UF4KhMns+Hzwb7s74sexCf7P7So4qGW4vAq9ukqjHFI=;
        b=MSVL+x4U4QBQe0o1A7IYfwl+Ciyl2Jwg/rVIVHw35iRWeFP1auPr8bVt9JIq9hK/Ay
         QXOZju7pZIO7fFfcEIptLrU43YNY1xKQTwOFN0UgnhJF4A2lFvxP1wVRd0d/ZeE7HAX5
         faS5UGm0mgxut0VhdrtkNWNphyl7JibFOnf/o9Fb6N9z1sJrb3/8jyys22Updc91adiO
         hIUSUUwMIoWonn1mwnR2PbJ/00+XkHAxxoY+2y/TQc3cctfoQY8C7sVkuiEiKTjVUG5y
         7ICKnBZ2UkLgQyNSLqTopr1o/sTo1y6lIzivPtsRIJ58l64pV3hxhxJc+l5I2LzoXR/t
         OYJg==
X-Gm-Message-State: AB4q+uGjM1vfKXiZyECZZdvUybCARp/UqYGEB1t7ve7OalXo4UJaT2sk
	sv3otqKQOVw9rIHi0fEblg34uU9lHyS8sC6DwSw8kN7d0F8jtec68eh8O0P+uQ==
X-Gm-Gg: AZFdTZeD7HAKKRBGvLEa47ECOB8nVuABAFdCAi+IdpG9ThBZb1z1N9ecBq8BtQb7v+q
	BXXtwbHGx+V3nle+L7cd2Wf4hJgRUCDk1PWE8xNFKml8JVBQB/QAU+40+bDeDUGF1CLCpfv7TE2
	HqxOO2tSp8vCZ1GK1P5kky4W+rAqGPHl4n9c7JjlBq1I1JyoJ6Zsi6TBjcR2BWoDnD9GEQbmnFN
	OMRPCOjI23o1Sf1hdBIcMiwKoGEY/fQZd9sbhUbnppQM8Xsf/7qy1PhSFX5bQzYEDPYPkZWHw7l
	mU6XsmO5427bFFWSo/aAQo/MK2OsQ2HK3Tfb7x5ZEDCbM8CnwlSl04Yl95UtB7/L+1zxXXsowgy
	p827ojL874RqPhYNcR6MEVQFTQE0a6e9X93GqG2yFFOxWp4FCSzo/OORg3ufPddBQdXtC/6QFX9
	ZgdtjOlJT6iKe5jrnGTzOpA8TxlV9sPiQ0XmIXL2DtmKfX/HL61uzidx1KLafdArqtsikvH4pWN
	pf6Mwk06DBzzDRYLoe/MECVOsG5IMLE/jx3U2dZhK6xW0PObENJAV40rqDQLjque4JYqvkK6f/w
	kLzMwksU7u8RigxelPrqpoWhK/Hsx2Jdw1F/4N8P5oA38n8dtqPzVWrYWC2rSgwSUnHbuNIiQqM
	=
X-Received: by 2002:a05:701a:814d:10b0:1b6:2b65:a574 with SMTP id a92af1059eb24-1c9b7bc8367mr30311654c88.19.1798739049903;
        Thu, 31 Dec 2026 09:44:09 -0800 (PST)
Received: from gentoo ([49.204.144.207])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm114372040c88.0.2026.12.31.09.44.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 09:44:09 -0800 (PST)
From: Shreesh Adiga <16567adigashreesh@gmail.com>
To: Eric Biggers <ebiggers@kernel.org>,
	Ard Biesheuvel <ardb@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-crypto@vger.kernel.org
Subject: [PATCH v2] lib/crc: arm64: Replace rev64+ext with tbl for reversing bytes
Date: Thu, 31 Dec 2026 23:14:04 +0530
Message-ID: <20261231174404.1332456-1-16567adigashreesh@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_094411_313238_0B055983 
X-CRM114-Status: GOOD (  11.38  )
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
Changes in v2:
 Use dedicated storage for bswap_mask instead of deriving it from
 byteshift_table and place it infront of byteshift_table.

 lib/crc/arm64/crc-t10dif-core.S | 61 ++++++++++++++++-----------------
 1 file changed, 30 insertions(+), 31 deletions(-)

diff --git a/lib/crc/arm64/crc-t10dif-core.S b/lib/crc/arm64/crc-t10dif-core.S
index 878c1c50d0c6..b5a477d58f59 100644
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
@@ -207,6 +207,11 @@ SYM_FUNC_END(__pmull_p8_16x64)
 
 	.macro		crc_t10dif_pmull, p
 
+	adr_l		byteshift_ptr, .Lbyteshift_table
+	// Load bswap_mask reg with .Lbswap_mask contents, which immediately
+	// precedes .Lbyteshift_table.
+	ldr		q28, [byteshift_ptr, #-16]
+
 	// For sizes less than 256 bytes, we can't fold 128 bytes at a time.
 	cmp		len, #256
 	b.lt		.Lless_than_256_bytes_\@
@@ -220,22 +225,14 @@ SYM_FUNC_END(__pmull_p8_16x64)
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
@@ -288,8 +285,7 @@ SYM_FUNC_END(__pmull_p8_16x64)
 	pmull16x64_\p	fold_consts, v7, v8
 	eor		v7.16b, v7.16b, v8.16b
 	ldr		q0, [buf], #16
-	rev64		v0.16b, v0.16b
-	ext		v0.16b, v0.16b, v0.16b, #8
+	tbl		v0.16b, {v0.16b}, bswap_mask.16b
 	eor		v7.16b, v7.16b, v0.16b
 	subs		len, len, #16
 	b.ge		.Lfold_16_bytes_loop_\@
@@ -310,13 +306,11 @@ SYM_FUNC_END(__pmull_p8_16x64)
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
@@ -343,8 +337,7 @@ SYM_FUNC_END(__pmull_p8_16x64)
 
 	// Load the first 16 data bytes.
 	ldr		q7, [buf], #0x10
-	rev64		v7.16b, v7.16b
-	ext		v7.16b, v7.16b, v7.16b, #8
+	tbl		v7.16b, {v7.16b}, bswap_mask.16b
 
 	// XOR the first 16 data *bits* with the initial CRC value.
 	movi		v0.16b, #0
@@ -381,8 +374,7 @@ SYM_FUNC_START(crc_t10dif_pmull_p8)
 
 	crc_t10dif_pmull p8
 
-	rev64		v7.16b, v7.16b
-	ext		v7.16b, v7.16b, v7.16b, #8
+	tbl		v7.16b, {v7.16b}, bswap_mask.16b
 	str		q7, [x3]
 
 	frame_pop
@@ -449,6 +441,13 @@ SYM_FUNC_END(crc_t10dif_pmull_p64)
 	.quad		0xf65a57f81d33a48a	// floor(x^80 / G(x)) - x^64
 	.quad		0x8bb7000000000000	// (G(x) - x^16) * x^48
 
+// bswap_mask = {0xf, 0xe, ... 0x1, 0x0}, the tbl indices for reversing
+// the bytes within a vector. It is loaded relative to .Lbyteshift_table,
+// so it must immediately precede .Lbyteshift_table.
+.Lbswap_mask:
+	.byte		 0xf,  0xe,  0xd,  0xc,  0xb,  0xa,  0x9,  0x8
+	.byte		 0x7,  0x6,  0x5,  0x4,  0x3,  0x2,  0x1,  0x0
+
 // For 1 <= len <= 15, the 16-byte vector beginning at &byteshift_table[16 -
 // len] is the index vector to shift left by 'len' bytes, and its bitwise
 // NOT is the index vector to shift right by '16 - len' bytes.
-- 
2.56.1


