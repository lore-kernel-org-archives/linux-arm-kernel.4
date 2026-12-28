Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64986606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 22:22:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mjLBIJWM;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PWY4uT3w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BDJHGAirZlaCap8N9dBecfS4tz+BKcFOonCqDPvISR4=; b=mjLBIJWMFcA6PJ
	mV2kfybG/HPsJOvFYL3MOm0EVn4zscm+P9XgXy1KKaWliJyC7yJS2aWTnAnFpwMviDQoOWM6YHlaw
	IsGsYkpB3KdSXjDxoHuI6Nol5C0WQVvzWT4ktn2y3zcm05iaV31/wiWbMH8KuampprUlCIem3XbbR
	BMhL75avtdQs5h05RU2QdvXIdQLF1exai1yhJIG5Uq/KT+X/bQodHe+goHE2CGNVOlArchX5BFSIl
	z6y5w5mME7iWzF+ct0CJis2H1LJq/zhzJeMOtgldeH/dn6kwJT2gFPa363gTu3ZGpNQu5BO6EODY2
	ScRQx0ziLV1AqRRIgOAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiJ6w-000000030Xj-3Yag;
	Mon, 28 Dec 2026 22:22:34 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiJ6g-000000030LF-38C1
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 22:22:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 30F1C611DD;
	Mon, 28 Dec 2026 22:22:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F7A91F000DA;
	Mon, 28 Dec 2026 22:22:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496538;
	bh=BDJHGAirZlaCap8N9dBecfS4tz+BKcFOonCqDPvISR4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PWY4uT3wt8hUWv7L1tigaSR3pB9s+xExKx4c/iOCnYlrBVUAjoFjTC65vzHBnfOmD
	 jBmAT0QysWXJF+DcVwZ6h0Sox4gSco01ivjvgXXPYpstZWoaHC+ebt2EFerzThO1BK
	 B/yMnrOZlAClb6IrDjn9nJDxmsvLHGm10V80IrkS75F88N3f5cAwfJRRiRfyF6sv4U
	 L1EMwef7gBV0yRR0pdnkwI9m0mS+fmXsEVtqWTlw2j7P+5fVo+mYy1B5vxNvroyBtg
	 fy/s93OYTP72SQtK9Ut2Bs2pS4WR8W8HO7SDRhDPP5mL6ScVz1k1mF/x9DIz4RkVGv
	 SQrTjaBGu0gwg==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	linux-arm-kernel@lists.infradead.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-s390@vger.kernel.org,
	=?UTF-8?q?Breno=20Leit=C3=A3o?= <leitao@debian.org>,
	Nayna Jain <nayna@linux.ibm.com>,
	Paulo Flabiano Smorigo <pfsmorigo@gmail.com>,
	Harald Freudenberger <freude@linux.ibm.com>,
	Holger Dengler <dengler@linux.ibm.com>,
	Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH 09/40] crypto: arm64/ghash-ce - Use 32-bit register for 'int rounds'
Date: Mon, 28 Dec 2026 14:21:12 -0800
Message-ID: <20261228222145.1157409-10-ebiggers@kernel.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228222145.1157409-1-ebiggers@kernel.org>
References: <20261228222145.1157409-1-ebiggers@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Per AAPCS64, the upper 32 bits of registers holding 32-bit integer
arguments are unspecified.  Zero-extend 'int rounds' in load_round_keys
rather than relying on the upper 32 bits of x7 being zero, and use w7
consistently in enc_block and pmull_gcm_enc_4x.

In practice, this bug was very unlikely to be hit with the existing
callers in ghash-ce-glue.c.  On arm64, 32-bit loads zero the upper 32
bits of the destination register.  'rounds' is always loaded directly
from the u32 field ctx->aes_key.nrounds, with no adjacent field accessed
that a compiler might coalesce into a 64-bit load.  Still, the assembly
should comply with the ABI.

'bytes' has the same bug.  A later commit will fix that separately.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 arch/arm64/crypto/ghash-ce-core.S | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/arch/arm64/crypto/ghash-ce-core.S b/arch/arm64/crypto/ghash-ce-core.S
index ba350d57fc766..68b2de8009e75 100644
--- a/arch/arm64/crypto/ghash-ce-core.S
+++ b/arch/arm64/crypto/ghash-ce-core.S
@@ -203,7 +203,7 @@ SYM_FUNC_END(pmull_ghash_update_p64)
 	add		\tmp, \rk, #64
 	ld1		{K0.4s-K3.4s}, [\rk]
 	ld1		{K4.4s-K5.4s}, [\tmp]
-	add		\tmp, \rk, \rounds, lsl #4
+	add		\tmp, \rk, \rounds, uxtw #4
 	sub		\tmp, \tmp, #32
 	ld1		{KK.4s-KM.4s}, [\tmp]
 	.endm
@@ -254,7 +254,7 @@ SYM_FUNC_END(pmull_ghash_update_p64)
 	.macro		pmull_gcm_do_crypt, enc
 	frame_push	1
 
-	load_round_keys	x7, x6, x8
+	load_round_keys	w7, x6, x8
 
 	ld1		{SHASH.2d}, [x3], #16
 	ld1		{HH.2d-HH4.2d}, [x3]
@@ -354,7 +354,7 @@ SYM_FUNC_END(pmull_ghash_update_p64)
 	ld1		{KS0.16b}, [x5]
 	mov		KS0.s[3], w11
 
-	enc_block	KS0, x7, x6, x12
+	enc_block	KS0, w7, x6, x12
 
 	ext		XL.16b, XL.16b, XL.16b, #8
 	rev64		XL.16b, XL.16b
@@ -538,7 +538,7 @@ SYM_FUNC_START_LOCAL(pmull_gcm_enc_4x)
 	enc_qround	KS0, KS1, KS2, KS3, \key
 	.endr
 
-	tbnz		x7, #2, .Lnot128
+	tbnz		w7, #2, .Lnot128
 	.subsection	1
 .Lnot128:
 	ld1		{K8.4s-K9.4s}, [x10], #32
@@ -549,7 +549,7 @@ SYM_FUNC_START_LOCAL(pmull_gcm_enc_4x)
 	.irp		key, K8, K9
 	enc_qround	KS0, KS1, KS2, KS3, \key
 	.endr
-	tbz		x7, #1, .Lout192
+	tbz		w7, #1, .Lout192
 	b		.Lout256
 	.previous
 
-- 
2.98.0


