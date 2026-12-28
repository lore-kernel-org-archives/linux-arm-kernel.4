Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE4B5606A683
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 22:23:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XBwTVoei;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=khYkYhSr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UNqz4NuxsCygPavxuz+HgCCckd5arBtDeNzngu/ppOY=; b=XBwTVoeit3N0E3
	AUL12bm76VfTZpHXJP5/poPcqPd1+na2aWsmr3BQ99GP7wz9bn3MywnfNNNZB3izxM5VqcdlXQwTq
	da45gyCXG/RW6+6cua0lFgtxLsEHLrspJI7Jp0T3VwxdGtHvKnALBt6Z+KYHf4uVBoBLxQRDC7P7e
	cxDWVnlKRwe4/bwVyRRQUNeF/iepOrHDPa59HQrsBfLdyvZeDsE60wULbsI0I5I/ZKo3zsapiL5QS
	+eouAivFvKh/mXoChJqyUXmzz/4oI6gX7UzVnktbHICKQfm0YEscLHCn4UM72sJznP44NY+f662X4
	0XG3qjAokVl8YLkGrBFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiJ75-000000030qy-1mnU;
	Mon, 28 Dec 2026 22:22:43 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiJ6o-000000030Py-2UDs
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 22:22:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 59E13444D0;
	Mon, 28 Dec 2026 22:22:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9C131F000D9;
	Mon, 28 Dec 2026 22:22:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496546;
	bh=UNqz4NuxsCygPavxuz+HgCCckd5arBtDeNzngu/ppOY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=khYkYhSrX0ZTPylq666nBvyeR10NB+DJhlc4Nu9GM/mLBhucIutbBDBwhoUHYLGlw
	 XPQ0pUMHpXmvEIjJOCBBCRbk5oQ0jjkGjYDEsVFylIjSE22YeRqkPyN6S1AH1HLSq3
	 lZ0+CqqjMLmuEp9t1C94YhFpmkVY6gWaDOBDnjUPagTBvyF555qZMRRT+2B5Ip+O/B
	 FBefjXCLOT5rFbyO88G9XRgynINmxdRvfxsmBtVHRHAKIivTxfE5/o28HdFbfrXnAr
	 y7OsSJQUaloDCtHVGnroyQT/FF2FuSVdvv8GN8Ncl3XeIcVa/LWl1CCrrOPX1WWHuW
	 ihMFQ5bb1f4dw==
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
Subject: [PATCH 25/40] lib/crypto: arm/gf128hash: Add 64-bit PMULL accelerated GHASH
Date: Mon, 28 Dec 2026 14:21:28 -0800
Message-ID: <20261228222145.1157409-26-ebiggers@kernel.org>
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

Previously, libgf128hash on 32-bit ARM only used the 8-bit NEON vmull.p8
GHASH implementation in ghash-neon-core.S, while the 4-way 64-bit
vmull.p64 GHASH routine lived in arch/arm/crypto/ghash-ce-core.S
alongside the AES-GCM assembly code.

Copy that routine into lib/crypto/arm/ghash-ce-core.S as
pmull_ghash_blocks_p64(), avoiding loading H^2..H^4 when fewer than 4
blocks are processed so ghash_preparekey_arch() can reuse it to compute
H^2..H^4 and short inputs such as AAD do not pay for unused loads.
Extend struct ghash_key's h_powers[4] layout to 32-bit ARM, store
precomputed key powers H^1..H^4 when PMULL is available (zeroing the
unused entries otherwise), and dispatch ghash_blocks_arch() to
pmull_ghash_blocks_p64() when PMULL is available.

In pmull_ghash_blocks_p64(), load and store struct polyval_elem values
with vld1.8 and vst1.8 rather than vld1.64 and vst1.64 so their __le64
limbs stay in little-endian byte order on big-endian kernels without
runtime byte swaps.

This speeds up standalone GHASH as well as AES-GCM associated data
processing, and prepares for migrating the 32-bit ARM AES-GCM code into
libaes.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 include/crypto/gf128hash.h     |   3 +-
 lib/crypto/Makefile            |   3 +-
 lib/crypto/arm/gf128hash.h     |  71 ++++++++++--
 lib/crypto/arm/ghash-ce-core.S | 202 +++++++++++++++++++++++++++++++++
 4 files changed, 270 insertions(+), 9 deletions(-)
 create mode 100644 lib/crypto/arm/ghash-ce-core.S

diff --git a/include/crypto/gf128hash.h b/include/crypto/gf128hash.h
index e2c0fe1091d01..0d974f4a580a7 100644
--- a/include/crypto/gf128hash.h
+++ b/include/crypto/gf128hash.h
@@ -80,7 +80,8 @@ struct ghash_key {
 #if defined(CONFIG_CRYPTO_LIB_GF128HASH_ARCH) && defined(CONFIG_X86_64)
 	/** @k: Prepared key in x86_64 format */
 	struct gf128hash_key_x86 k;
-#elif defined(CONFIG_CRYPTO_LIB_GF128HASH_ARCH) && defined(CONFIG_ARM64)
+#elif defined(CONFIG_CRYPTO_LIB_GF128HASH_ARCH) && \
+	(defined(CONFIG_ARM64) || defined(CONFIG_ARM))
 	/**
 	 * @h_powers: Powers of the hash key H^1 through H^4, in POLYVAL format
 	 */
diff --git a/lib/crypto/Makefile b/lib/crypto/Makefile
index d328cadb6389c..4b1f169b20253 100644
--- a/lib/crypto/Makefile
+++ b/lib/crypto/Makefile
@@ -27,7 +27,8 @@ obj-$(CONFIG_CRYPTO_LIB_GF128HASH) += libgf128hash.o
 libgf128hash-y := gf128hash.o
 ifeq ($(CONFIG_CRYPTO_LIB_GF128HASH_ARCH),y)
 CFLAGS_gf128hash.o += -I$(src)/$(SRCARCH)
-libgf128hash-$(CONFIG_ARM) += arm/ghash-neon-core.o
+libgf128hash-$(CONFIG_ARM) += arm/ghash-ce-core.o \
+			      arm/ghash-neon-core.o
 libgf128hash-$(CONFIG_ARM64) += arm64/ghash-ce-core.o \
 				arm64/ghash-neon-core.o \
 				arm64/polyval-ce-core.o
diff --git a/lib/crypto/arm/gf128hash.h b/lib/crypto/arm/gf128hash.h
index c33c8cbe51fe8..786a72e5894f9 100644
--- a/lib/crypto/arm/gf128hash.h
+++ b/lib/crypto/arm/gf128hash.h
@@ -6,13 +6,60 @@
  */
 
 #include <asm/hwcap.h>
-#include <asm/neon.h>
 #include <asm/simd.h>
 
+#define GHASH_NUM_H_POWERS 4
+
 static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_neon);
+static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_pmull);
+
+asmlinkage void pmull_ghash_update_p8(size_t blocks, struct polyval_elem *dg,
+				      const u8 *src,
+				      const struct polyval_elem *h);
+asmlinkage void
+pmull_ghash_blocks_p64(size_t blocks, struct polyval_elem *dg, const u8 *src,
+		       const struct polyval_elem h[GHASH_NUM_H_POWERS]);
+
+#define ghash_preparekey_arch ghash_preparekey_arch
+static void ghash_preparekey_arch(struct ghash_key *key,
+				  const u8 raw_key[GHASH_BLOCK_SIZE])
+{
+	struct polyval_elem *h = &key->h_powers[0];
+
+	static_assert(ARRAY_SIZE(key->h_powers) == GHASH_NUM_H_POWERS);
+	ghash_key_to_polyval(raw_key, h);
+	/*
+	 * Check CPU features directly so that the key format doesn't depend on
+	 * whether gf128hash_mod_init() has run yet.
+	 */
+	if (!(elf_hwcap & HWCAP_NEON) || !(elf_hwcap2 & HWCAP2_PMULL)) {
+		memset(&key->h_powers[1], 0,
+		       (GHASH_NUM_H_POWERS - 1) * sizeof(key->h_powers[0]));
+		return;
+	}
+	if (static_branch_likely(&have_pmull) && may_use_simd()) {
+		static const u8 zeroes[GHASH_BLOCK_SIZE];
 
-void pmull_ghash_update_p8(size_t blocks, struct polyval_elem *dg,
-			   const u8 *src, const struct polyval_elem *h);
+		scoped_ksimd() {
+			for (int i = 1; i < GHASH_NUM_H_POWERS; i++) {
+				key->h_powers[i] = key->h_powers[i - 1];
+				/*
+				 * With a zero block,
+				 * pmull_ghash_blocks_p64(1, ...) computes a
+				 * POLYVAL multiply by H^1 and only accesses
+				 * key->h_powers[0].
+				 */
+				pmull_ghash_blocks_p64(1, &key->h_powers[i],
+						       zeroes, key->h_powers);
+			}
+		}
+	} else {
+		for (int i = 1; i < GHASH_NUM_H_POWERS; i++) {
+			key->h_powers[i] = key->h_powers[i - 1];
+			polyval_mul_generic(&key->h_powers[i], h);
+		}
+	}
+}
 
 #define ghash_blocks_arch ghash_blocks_arch
 static void ghash_blocks_arch(struct polyval_elem *acc,
@@ -25,19 +72,29 @@ static void ghash_blocks_arch(struct polyval_elem *acc,
 			size_t n =
 				min_t(size_t, nblocks, 4096 / GHASH_BLOCK_SIZE);
 
-			scoped_ksimd()
-				pmull_ghash_update_p8(n, acc, data, &key->h);
+			scoped_ksimd() {
+				if (static_branch_likely(&have_pmull))
+					pmull_ghash_blocks_p64(n, acc, data,
+							       key->h_powers);
+				else
+					pmull_ghash_update_p8(
+						n, acc, data,
+						&key->h_powers[0]);
+			}
 			data += n * GHASH_BLOCK_SIZE;
 			nblocks -= n;
 		} while (nblocks);
 	} else {
-		ghash_blocks_generic(acc, &key->h, data, nblocks);
+		ghash_blocks_generic(acc, &key->h_powers[0], data, nblocks);
 	}
 }
 
 #define gf128hash_mod_init_arch gf128hash_mod_init_arch
 static void gf128hash_mod_init_arch(void)
 {
-	if (elf_hwcap & HWCAP_NEON)
+	if (elf_hwcap & HWCAP_NEON) {
 		static_branch_enable(&have_neon);
+		if (elf_hwcap2 & HWCAP2_PMULL)
+			static_branch_enable(&have_pmull);
+	}
 }
diff --git a/lib/crypto/arm/ghash-ce-core.S b/lib/crypto/arm/ghash-ce-core.S
new file mode 100644
index 0000000000000..edc1db9d75ccb
--- /dev/null
+++ b/lib/crypto/arm/ghash-ce-core.S
@@ -0,0 +1,202 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Accelerated GHASH implementation with ARMv8 vmull.p64 instructions.
+ *
+ * Copyright (C) 2015 - 2017 Linaro Ltd.
+ * Copyright (C) 2023 Google LLC. <ardb@google.com>
+ * Copyright 2026 Google LLC
+ */
+
+#include <linux/linkage.h>
+#include <asm/assembler.h>
+
+	.arch		armv8-a
+	.fpu		crypto-neon-fp-armv8
+
+	SHASH		.req	q0
+	T1		.req	q1
+	XL		.req	q2
+	XM		.req	q3
+	XH		.req	q4
+	IN1		.req	q4
+
+	SHASH_L		.req	d0
+	SHASH_H		.req	d1
+	T1_L		.req	d2
+	T1_H		.req	d3
+	XL_L		.req	d4
+	XL_H		.req	d5
+	XM_L		.req	d6
+	XM_H		.req	d7
+	XH_L		.req	d8
+
+	XH2		.req	q9
+
+	MASK		.req	d28
+
+	SHASH2_p64	.req	d31
+
+	HH		.req	q10
+	HH3		.req	q11
+	HH4		.req	q12
+
+	HH_L		.req	d20
+	HH_H		.req	d21
+	HH3_L		.req	d22
+	HH3_H		.req	d23
+	HH4_L		.req	d24
+	HH4_H		.req	d25
+	HH34_L		.req	d26
+	HH34_H		.req	d27
+	SHASH2_H	.req	d29
+
+	XL2		.req	q5
+	XM2		.req	q6
+	T2		.req	q7
+	T3		.req	q8
+
+	XL2_H		.req	d11
+	XM2_L		.req	d12
+	XM2_H		.req	d13
+	T3_L		.req	d16
+	T3_H		.req	d17
+
+	.text
+
+	.macro		__pmull_reduce_p64
+	vmull.p64	T1, XL_L, MASK
+
+	veor		XH_L, XH_L, XM_H
+	vext.8		T1, T1, T1, #8
+	veor		XL_H, XL_H, XM_L
+	veor		T1, T1, XL
+
+	vmull.p64	XL, T1_H, MASK
+	.endm
+
+	/*
+	 * void pmull_ghash_blocks_p64(size_t blocks, struct polyval_elem *dg,
+	 *			       const u8 *src,
+	 *			       const struct polyval_elem h[4]);
+	 *
+	 * Requires blocks > 0.
+	 */
+ENTRY(pmull_ghash_blocks_p64)
+	/*
+	 * Use vld1.8 and vst1.8 for struct polyval_elem so its __le64 limbs
+	 * are loaded and stored in little-endian byte order regardless of CPU
+	 * endianness.
+	 */
+	vld1.8		{SHASH}, [r3]!
+	vld1.8		{XL}, [r1]
+
+	vmov.i8		MASK, #0xe1
+	vshl.u64	MASK, MASK, #57
+	veor		SHASH2_p64, SHASH_L, SHASH_H
+
+	/* Process leading blocks one by one until blocks is a multiple of 4. */
+	tst		r0, #3
+	beq		.L4blocks_setup
+
+.L1block_loop:
+	vld1.8		{T1}, [r2]!
+	subs		r0, r0, #1
+
+	/* compute XL = (XL ^ T1) * SHASH in GF(2^128) */
+	vrev64.8	T1, T1
+
+	vext.8		IN1, T1, T1, #8
+	veor		T1_L, T1_L, XL_H
+	veor		XL, XL, IN1
+
+	vmull.p64	XH, XL_H, SHASH_H		// a1 * b1
+	veor		T1, T1, XL
+	vmull.p64	XL, XL_L, SHASH_L		// a0 * b0
+	vmull.p64	XM, T1_L, SHASH2_p64		// (a1 + a0)(b1 + b0)
+
+	veor		T1, XL, XH
+	veor		XM, XM, T1
+
+	__pmull_reduce_p64
+
+	veor		T1, T1, XH
+	veor		XL, XL, T1
+
+	beq		.Ldone
+	tst		r0, #3
+	bne		.L1block_loop
+
+.L4blocks_setup:
+	vld1.8		{HH}, [r3]!
+	vld1.8		{HH3-HH4}, [r3]
+
+	veor		SHASH2_H, HH_L, HH_H
+	veor		HH34_L, HH3_L, HH3_H
+	veor		HH34_H, HH4_L, HH4_H
+
+	vld1.8		{XL2-XM2}, [r2]!
+.L4blocks_loop:
+	vld1.8		{T2-T3}, [r2]!
+
+	vrev64.8	XL2, XL2
+	vrev64.8	XM2, XM2
+
+	subs		r0, r0, #4
+
+	vext.8		T1, XL2, XL2, #8
+	veor		XL2_H, XL2_H, XL_L
+	veor		XL, XL, T1
+
+	vrev64.8	T1, T3
+	vrev64.8	T3, T2
+
+	vmull.p64	XH, HH4_H, XL_H			// a1 * b1
+	veor		XL2_H, XL2_H, XL_H
+	vmull.p64	XL, HH4_L, XL_L			// a0 * b0
+	vmull.p64	XM, HH34_H, XL2_H		// (a1 + a0)(b1 + b0)
+
+	vmull.p64	XH2, HH3_H, XM2_L		// a1 * b1
+	veor		XM2_L, XM2_L, XM2_H
+	vmull.p64	XL2, HH3_L, XM2_H		// a0 * b0
+	vmull.p64	XM2, HH34_L, XM2_L		// (a1 + a0)(b1 + b0)
+
+	veor		XH, XH, XH2
+	veor		XL, XL, XL2
+	veor		XM, XM, XM2
+
+	vmull.p64	XH2, HH_H, T3_L			// a1 * b1
+	veor		T3_L, T3_L, T3_H
+	vmull.p64	XL2, HH_L, T3_H			// a0 * b0
+	vmull.p64	XM2, SHASH2_H, T3_L		// (a1 + a0)(b1 + b0)
+
+	veor		XH, XH, XH2
+	veor		XL, XL, XL2
+	veor		XM, XM, XM2
+
+	vmull.p64	XH2, SHASH_H, T1_L		// a1 * b1
+	veor		T1_L, T1_L, T1_H
+	vmull.p64	XL2, SHASH_L, T1_H		// a0 * b0
+	vmull.p64	XM2, SHASH2_p64, T1_L		// (a1 + a0)(b1 + b0)
+
+	veor		XH, XH, XH2
+	veor		XL, XL, XL2
+	veor		XM, XM, XM2
+
+	beq		.L4blocks_reduce
+	vld1.8		{XL2-XM2}, [r2]!
+
+.L4blocks_reduce:
+	veor		T1, XL, XH
+	veor		XM, XM, T1
+
+	__pmull_reduce_p64
+
+	veor		T1, T1, XH
+	veor		XL, XL, T1
+
+	bne		.L4blocks_loop
+
+.Ldone:
+	vst1.8		{XL}, [r1]
+	bx		lr
+ENDPROC(pmull_ghash_blocks_p64)
-- 
2.98.0


