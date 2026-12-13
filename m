Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDFE6606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 05:39:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QSM6qMNr;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dRAMvJzS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=MmsN44VkGsK//jKUr9uDsg37mrVVLgYy+Pct2lQfjbg=; b=QSM6qMNrMNykOCv32wCSSVU5+x
	wpxl/ev/aTAV67y3onEctvHhy/40OMcWNHMiL8R3cYaEK+jQHm/R5UcVNQNEiq/TMI35T3zcucS6e
	RytKiBAupHuEMzUPU/FxSbCJ67gODF9ICujkYDa75HZEHRmSiqvDC0zp7ixAF1BInr68wSxOMF0PT
	JFeZoM52rI/wVTftie85KAX3hMpVvnc+8CQsGzukbS4pjJPfarK2HpB+cbDCu7nQ8t4ttz2/A4QFH
	pj/WijdpBInFSDDk0cFvLjZvkHrBkYuudGFS8FAgtLLDcTxGKfbOIHZOHKgLsOGHI17lGQyacVYhR
	ysbogbfw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xccJ2-00000003zTH-10Ln;
	Sun, 13 Dec 2026 05:39:32 +0000
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xccJ0-00000003zSv-2E89
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 05:39:31 +0000
Received: by mail-dy1-x132c.google.com with SMTP id 5a478bee46e88-38431138772so3133143eec.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 12 Dec 2026 21:39:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797140369; x=1797745169; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MmsN44VkGsK//jKUr9uDsg37mrVVLgYy+Pct2lQfjbg=;
        b=dRAMvJzSXHo7FsKWBfCVyU1bkRhoTa8QzBt4WX5XiGV24K+B+Iy9J9JirId9Kn/V63
         LqJQPH1LydkUgOt6ja23YHblAVvXyqKaebF0ZFQHAI5qX+ScnvSsqodpQabkGMpONq1E
         eyoMdsERRfhz8DubKjAr9n1w5HfTHUAjabVu6W4S/jJ69t3hhx00Zk9fthUoIXX7LZUs
         EpMVYWXE1cELTak6Kb6LVCsBgmtVPoPHFc0AZPA5j4wUhIuqNJXM8fOMphgoczUgzjZv
         ReTVdwLB2Ota2wcqnfzLzl2WI4AFZuJK1X64XroT4xtBWZ459SYAISbrdKHChbjGaLKC
         SAOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797140369; x=1797745169;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MmsN44VkGsK//jKUr9uDsg37mrVVLgYy+Pct2lQfjbg=;
        b=xyfAituZLgVBh8swKS/lkHR5j16c9M6aQpPZmo2NiPfXnjvCkiIbH1ZyPkMqMSVfdr
         awmpqx8Px+wgiG3p0Juw3mp/sCxZ+/5Ue+gg0nzCWPAzFhvGBVlJLYx23v4EUzMyus0a
         uCGSkqPjFmHmkcrtdZiFmt0MLGiHyL2CURxjx6n5SNYaZA6qcHQfHjmngTtqz0OuPgDx
         mDP5w7t297KSHtbbWxdtNT3bkkmCZvfNphgRU06e6Iupi+7Z369mUXwcm4EXzjmX+TCc
         yZrLTJQ1pw6BvNn8NvRtbQY9VnPFiGRTR+O0M2b5CKriY8Lbs0BwyULRCZ4heyOTEYj0
         44+g==
X-Gm-Message-State: APuU4Z+q639LFqkK0uA6Tw6wQPYvCgv7e7HLZqSEHTa8sUoyv3E3oZLZ
	yOWMqiJFcBzXTaV8mzimBIeTzTINkUhWTpimD2GGHhWI/JuvJhB3lVFP
X-Gm-Gg: AZFdTZePEKpe9PZ1v8s9U6IlM5fqjaGrI+BdkgPgn3At3QhMoAyIqDTvCm7Sriy0Vtr
	5toBJUzx5Yw3D68WmsTf4AraM+vP/mf0h5Nl56shQUDB7X8eeyIk8BlvVUhssxoI+KJa8Qo/Tem
	qeswF8qa+gdWU1sdHNlEyuayZ72BmfYXP+AJwwTwyuwfaiQNryalhlnrJrdKC6dgF6gceX7g0Xr
	AevUGW3baz2Y5eEXLaw04g35aIQaX4XE29XVshpOz3ZbiiKvgpu6dRvfyBMtFqudYMGSiryp36k
	9HrA5htpAbVHLupCuxKj7tvQj1fdj7KtTS81bQysNQZcLOsEJ8yEM8XmGops29EBvTC30nTxBKH
	AhggBbhhs6oAEsw/0LZ3XWwB3LdEGjyOd2Th4ccvqMJyt6uc+T5ldgofTOo7ujzT0IqJJpgU8pd
	K0e7x+o5vg9EYrQwIi5BK+PO1Riak6fXpGUrFoc2aYGPGp762YIiHWyze/07vmvXnUeu54wa8bv
	H17qvhxWmsD57qIk+YcsMFytv/kpyU/DU9PlVgxFvBviVZuF2mvQW2rsxEU/2HLhpEqba3M8cf/
	BsVhQ7/nCerCfhHgcHFUb1zyAqH7qnOMkF3CrkCvqR/uUqB951apgQ==
X-Received: by 2002:a05:7300:3b08:b0:386:de41:be4e with SMTP id 5a478bee46e88-389f63fdf08mr4389667eec.27.1797140369151;
        Sat, 12 Dec 2026 21:39:29 -0800 (PST)
Received: from gentoo ([49.204.145.167])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm25574501eec.14.2026.12.12.21.39.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 21:39:28 -0800 (PST)
From: Shreesh Adiga <16567adigashreesh@gmail.com>
To: Eric Biggers <ebiggers@kernel.org>,
	Ard Biesheuvel <ardb@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-crypto@vger.kernel.org
Subject: [PATCH v2] lib/crc: Improve Barrett reduction for arm and arm64 CRC-T10DIF
Date: Sun, 13 Dec 2026 11:09:23 +0530
Message-ID: <20261213053924.408770-1-16567adigashreesh@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_213930_573118_8D7F32A5 
X-CRM114-Status: GOOD (  12.65  )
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

Use 64-bit polynomial structure to implement the Barrett reduction
sequence with 3 PMULL rather than 4. This is based on x86's
implementation and is described in the Intel Whitepaper for 64-bit CRC
reduction.

The fold constants are kept as 16-bit values, as they are shared with
the non-PMULL (p8) code path. So unlike x86 crc-pclmul-template.S logic,
x^128 mod G(x) can't be taken from the 16-byte fold constants, and is
kept as a separate final fold constant instead.

Also change the Byteshift table to be similar to the crc64_nvme one
and replace EOR with 0x80 by bitwise-not MVN which saves one
instruction.

Tested for correctness using KUnit for AArch32 and AArch64 using QEMU
for both p64 and p8 code paths.

Signed-off-by: Shreesh Adiga <16567adigashreesh@gmail.com>
---
Changes in v2:
 Incorporated the code comment changes suggested by Eric.

 lib/crc/arm/crc-t10dif-core.S   | 46 +++++++++++++--------------------
 lib/crc/arm64/crc-t10dif-core.S | 46 ++++++++++++++-------------------
 2 files changed, 37 insertions(+), 55 deletions(-)

diff --git a/lib/crc/arm/crc-t10dif-core.S b/lib/crc/arm/crc-t10dif-core.S
index 2bbf2df9c1e2..4e826774413a 100644
--- a/lib/crc/arm/crc-t10dif-core.S
+++ b/lib/crc/arm/crc-t10dif-core.S
@@ -332,8 +332,7 @@ CPU_LE(	vrev64.8	q0, q0	)
 	vtbl.8		q1h, {q7l-q7h}, q2h
 
 	// q3 = first chunk: q7 right-shifted by '16-len' bytes.
-	vmov.i8		q3, #0x80
-	veor.8		q2, q2, q3
+	vmvn		q2, q2
 	vtbl.8		q3l, {q7l-q7h}, q2l
 	vtbl.8		q3h, {q7l-q7h}, q2h
 
@@ -387,7 +386,7 @@ ENTRY(crc_t10dif_pmull64)
 
 	// Reduce the 128-bit value M(x), stored in q7, to the final 16-bit CRC.
 
-	// Load 'x^48 * (x^48 mod G(x))' and 'x^48 * (x^80 mod G(x))'.
+	// Load 'x^48 * (x^80 mod G(x))' into the high lane.
 	vld1.64		{FOLD_CONSTS}, [fold_consts_ptr, :128]!
 
 	// Fold the high 64 bits into the low 64 bits, while also multiplying by
@@ -396,26 +395,17 @@ ENTRY(crc_t10dif_pmull64)
 	vmull.p64	q0, q7h, FOLD_CONST_H	// high bits * x^48 * (x^80 mod G(x))
 	veor.8		q0h, q0h, q7l		// + low bits * x^64
 
-	// Fold the high 32 bits into the low 96 bits.  This produces a 96-bit
-	// value congruent to x^64 * M(x) and whose low 48 bits are 0.
-	vmov.i8		q1, #0
-	vmov		s4, s3			// extract high 32 bits
-	vmov		s3, s5			// zero high 32 bits
-	vmull.p64	q1, q1l, FOLD_CONST_L	// high 32 bits * x^48 * (x^48 mod G(x))
-	veor.8		q0, q0, q1		// + low bits
-
-	// Load G(x) and floor(x^48 / G(x)).
+	// Load '(floor(x^80 / G(x)) - x^64)' and '(G(x) - x^16) * x^48'.
 	vld1.64		{FOLD_CONSTS}, [fold_consts_ptr, :128]
 
 	// Use Barrett reduction to compute the final CRC value.
-	vmull.p64	q1, q0h, FOLD_CONST_H	// high 32 bits * floor(x^48 / G(x))
-	vshr.u64	q1l, q1l, #32		// /= x^32
-	vmull.p64	q1, q1l, FOLD_CONST_L	// *= G(x)
-	vshr.u64	q0l, q0l, #48
-	veor.8		q0l, q0l, q1l		// + low 16 nonzero bits
-	// Final CRC value (x^16 * M(x)) mod G(x) is in low 16 bits of q0.
-
-	vmov.u16	r0, q0l[0]
+	vmull.p64	q1, q0h, FOLD_CONST_L	// high 64 bits * (floor(x^80 / G(x)) - x^64)
+	veor.8		q1h, q1h, q0h		// + high 64 bits * x^64
+	vmull.p64	q1, q1h, FOLD_CONST_H	// high 64 bits * (G(x) - x^16) * x^48
+	veor.8		q0l, q0l, q1l		// + low 64 bits
+	// Final CRC value (x^16 * M(x)) mod G(x) is in upper 16 bits of q0l.
+
+	vmov.u16	r0, q0l[3]
 	bx		lr
 ENDPROC(crc_t10dif_pmull64)
 
@@ -449,20 +439,20 @@ ENDPROC(crc_t10dif_pmull8)
 	.quad		0x000000000000a010	// x^(1*128)	mod G(x)
 	.quad		0x0000000000001faa	// x^(1*128+64)	mod G(x)
 // .Lfinal_fold_consts:
-	.quad		0x1368000000000000	// x^48 * (x^48 mod G(x))
+	.quad		0x0000000000000000	// unused
 	.quad		0x2d56000000000000	// x^48 * (x^80 mod G(x))
 // .Lbarrett_reduction_consts:
-	.quad		0x0000000000018bb7	// G(x)
-	.quad		0x00000001f65a57f8	// floor(x^48 / G(x))
+	.quad		0xf65a57f81d33a48a	// floor(x^80 / G(x)) - x^64
+	.quad		0x8bb7000000000000	// (G(x) - x^16) * x^48
 
 // For 1 <= len <= 15, the 16-byte vector beginning at &byteshift_table[16 -
-// len] is the index vector to shift left by 'len' bytes, and is also {0x80,
-// ..., 0x80} XOR the index vector to shift right by '16 - len' bytes.
+// len] is the index vector to shift left by 'len' bytes, and its bitwise
+// NOT is the index vector to shift right by '16 - len' bytes.
 .Lbyteshift_table:
-	.byte		 0x0, 0x81, 0x82, 0x83, 0x84, 0x85, 0x86, 0x87
-	.byte		0x88, 0x89, 0x8a, 0x8b, 0x8c, 0x8d, 0x8e, 0x8f
+	.byte		0xff, 0xfe, 0xfd, 0xfc, 0xfb, 0xfa, 0xf9, 0xf8
+	.byte		0xf7, 0xf6, 0xf5, 0xf4, 0xf3, 0xf2, 0xf1, 0xf0
 	.byte		 0x0,  0x1,  0x2,  0x3,  0x4,  0x5,  0x6,  0x7
-	.byte		 0x8,  0x9,  0xa,  0xb,  0xc,  0xd,  0xe , 0x0
+	.byte		 0x8,  0x9,  0xa,  0xb,  0xc,  0xd,  0xe,  0xf
 
 .L16x64perm:
 	.quad		0x808080800000000, 0x909090901010101
diff --git a/lib/crc/arm64/crc-t10dif-core.S b/lib/crc/arm64/crc-t10dif-core.S
index 71388466825b..53c5b1a05443 100644
--- a/lib/crc/arm64/crc-t10dif-core.S
+++ b/lib/crc/arm64/crc-t10dif-core.S
@@ -320,8 +320,7 @@ SYM_FUNC_END(__pmull_p8_16x64)
 	tbl		v1.16b, {v7.16b}, v2.16b
 
 	// v3 = first chunk: v7 right-shifted by '16-len' bytes.
-	movi		v3.16b, #0x80
-	eor		v2.16b, v2.16b, v3.16b
+	mvn		v2.16b, v2.16b
 	tbl		v3.16b, {v7.16b}, v2.16b
 
 	// Convert to 8-bit masks: 'len' 0x00 bytes, then '16-len' 0xff bytes.
@@ -403,7 +402,7 @@ SYM_FUNC_START(crc_t10dif_pmull_p64)
 
 	movi		v2.16b, #0		// init zero register
 
-	// Load 'x^48 * (x^48 mod G(x))' and 'x^48 * (x^80 mod G(x))'.
+	// Load 'x^48 * (x^80 mod G(x))' into the high lane.
 	ld1		{fold_consts.2d}, [fold_consts_ptr], #16
 
 	// Fold the high 64 bits into the low 64 bits, while also multiplying by
@@ -413,25 +412,18 @@ SYM_FUNC_START(crc_t10dif_pmull_p64)
 	pmull2		v7.1q, v7.2d, fold_consts.2d	// high bits * x^48 * (x^80 mod G(x))
 	eor		v0.16b, v0.16b, v7.16b		// + low bits * x^64
 
-	// Fold the high 32 bits into the low 96 bits.  This produces a 96-bit
-	// value congruent to x^64 * M(x) and whose low 48 bits are 0.
-	ext		v1.16b, v0.16b, v2.16b, #12	// extract high 32 bits
-	mov		v0.s[3], v2.s[0]		// zero high 32 bits
-	pmull		v1.1q, v1.1d, fold_consts.1d	// high 32 bits * x^48 * (x^48 mod G(x))
-	eor		v0.16b, v0.16b, v1.16b		// + low bits
-
-	// Load G(x) and floor(x^48 / G(x)).
+	// Load '(floor(x^80 / G(x)) - x^64)' and '(G(x) - x^16) * x^48'.
 	ld1		{fold_consts.2d}, [fold_consts_ptr]
 
 	// Use Barrett reduction to compute the final CRC value.
-	pmull2		v1.1q, v0.2d, fold_consts.2d	// high 32 bits * floor(x^48 / G(x))
-	ushr		v1.2d, v1.2d, #32		// /= x^32
-	pmull		v1.1q, v1.1d, fold_consts.1d	// *= G(x)
-	ushr		v0.2d, v0.2d, #48
-	eor		v0.16b, v0.16b, v1.16b		// + low 16 nonzero bits
-	// Final CRC value (x^16 * M(x)) mod G(x) is in low 16 bits of v0.
-
-	umov		w0, v0.h[0]
+	ext		v1.16b, v0.16b, v0.16b, #8	// high 64-bits to lower lane
+	pmull		v1.1q, v1.1d, fold_consts.1d	// *= (floor(x^80 / G(x)) - x^64)
+	eor		v1.16b, v0.16b, v1.16b		// + high 64-bits * x^64
+	pmull2		v1.1q, v1.2d, fold_consts.2d	// high 64 bits * (G(x) - x^16) * x^48
+	eor		v0.16b, v0.16b, v1.16b		// + low 64-bits
+	// Final CRC value (x^16 * M(x)) mod G(x) is in upper 16 bits of v0.d[0].
+
+	umov		w0, v0.h[3]
 	ret
 SYM_FUNC_END(crc_t10dif_pmull_p64)
 
@@ -453,17 +445,17 @@ SYM_FUNC_END(crc_t10dif_pmull_p64)
 	.quad		0x000000000000a010	// x^(1*128)	mod G(x)
 	.quad		0x0000000000001faa	// x^(1*128+64)	mod G(x)
 // .Lfinal_fold_consts:
-	.quad		0x1368000000000000	// x^48 * (x^48 mod G(x))
+	.quad		0x0000000000000000	// unused
 	.quad		0x2d56000000000000	// x^48 * (x^80 mod G(x))
 // .Lbarrett_reduction_consts:
-	.quad		0x0000000000018bb7	// G(x)
-	.quad		0x00000001f65a57f8	// floor(x^48 / G(x))
+	.quad		0xf65a57f81d33a48a	// floor(x^80 / G(x)) - x^64
+	.quad		0x8bb7000000000000	// (G(x) - x^16) * x^48
 
 // For 1 <= len <= 15, the 16-byte vector beginning at &byteshift_table[16 -
-// len] is the index vector to shift left by 'len' bytes, and is also {0x80,
-// ..., 0x80} XOR the index vector to shift right by '16 - len' bytes.
+// len] is the index vector to shift left by 'len' bytes, and its bitwise
+// NOT is the index vector to shift right by '16 - len' bytes.
 .Lbyteshift_table:
-	.byte		 0x0, 0x81, 0x82, 0x83, 0x84, 0x85, 0x86, 0x87
-	.byte		0x88, 0x89, 0x8a, 0x8b, 0x8c, 0x8d, 0x8e, 0x8f
+	.byte		0xff, 0xfe, 0xfd, 0xfc, 0xfb, 0xfa, 0xf9, 0xf8
+	.byte		0xf7, 0xf6, 0xf5, 0xf4, 0xf3, 0xf2, 0xf1, 0xf0
 	.byte		 0x0,  0x1,  0x2,  0x3,  0x4,  0x5,  0x6,  0x7
-	.byte		 0x8,  0x9,  0xa,  0xb,  0xc,  0xd,  0xe , 0x0
+	.byte		 0x8,  0x9,  0xa,  0xb,  0xc,  0xd,  0xe,  0xf
-- 
2.56.1


