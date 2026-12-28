Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F915606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 22:22:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Xo0qBvDk;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O1iikxcB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5rxSqjqzuvNSg2PgFnIpn4Xi70JVPFqJEnxUpXC5xq8=; b=Xo0qBvDkLGUAKi
	GzcmE+/Ra1FFs6wMvJrpli6eekSRDHFJBcM+8/BqDRrhT0mMKTcu+18RhO3E6Bgr6EJ78BjCW/GeK
	OfSZCVoBwAAIo/HYjnS/IwF3SUnLIFCTi9Ph3FZJVDFllTbMYBvLe4HdE4TTc/6qvXol6ocuWqRap
	8zdmrKtJi1CbujyP62XFWDV/3vzV0zN8IPBIOci6yTJzajj8DIYTaJ+KTdcAD95NAOaxc94lbqevR
	PJf7C0xii0jfiOkXTDyispWTPIP/mFt7A9x5F64AcTIdpxNcZdk9U/ITGdIDyRIETc5mSJdBoVfQ/
	3pO+SuzQlBc+uLLwyblw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiJ6y-000000030ZT-0OxR;
	Mon, 28 Dec 2026 22:22:36 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiJ6h-000000030Le-1lVl
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 22:22:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2910640670;
	Mon, 28 Dec 2026 22:22:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A670A1F000DA;
	Mon, 28 Dec 2026 22:22:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496539;
	bh=5rxSqjqzuvNSg2PgFnIpn4Xi70JVPFqJEnxUpXC5xq8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=O1iikxcB4nGbpV5JhxpuCImjiJLxFL5EixygiYpJxVPES13ZIhjk0rZCLqkKFvMXI
	 sK3qgBFoWy63XjiZvw59Fyk3eTYZH3instMCUJcv5yKM6Vv98QrMp63V0eQrIOvfaR
	 Uqa/EeY5maIsaXbXE1W7hATpE6QSt3PsTLWFzc2B24mU3Un7JGsbzqejQjevOURzta
	 B4C2k6cLHef9V/WXtJ9jwujMrmSaQBgIMI5S2Nh6QifjxSKiu58Q2Bwn9s4Bqt2aNB
	 ln9rl+Hgv7ZTApIQTwu3rgddSuhLT0RVWuSQ6pWb6j3M78BF8rHWDCXK2+LWTcQb4u
	 kRcoAx94/KCKQ==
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
Subject: [PATCH 11/40] lib/crypto: arm64/aes: Move aes-neonbs-core.S into library
Date: Mon, 28 Dec 2026 14:21:14 -0800
Message-ID: <20261228222145.1157409-12-ebiggers@kernel.org>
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

Move aes-neonbs-core.S into lib/crypto/arm64/ (and thus into libaes) in
preparation for optimizing the AES mode library functions on arm64.

Declare and export the aesbs_* assembly functions so
arch/arm64/crypto/aes-neonbs-glue.c continues to work until each mode is
migrated.

To avoid a CONFIG_CFI link failure in intermediate commits when
CONFIG_CRYPTO_AES_ARM64_BS=n, guard the indirectly called functions (the
ones that use SYM_TYPED_FUNC_START) by
IS_ENABLED(CONFIG_CRYPTO_AES_ARM64_BS).

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 arch/arm64/crypto/Makefile                     |  2 +-
 arch/arm64/crypto/aes-neonbs-glue.c            | 18 ------------------
 include/crypto/aes.h                           | 14 ++++++++++++++
 lib/crypto/Makefile                            |  3 ++-
 .../crypto/arm64}/aes-neonbs-core.S            |  4 ++++
 lib/crypto/arm64/aes.h                         | 10 ++++++++++
 6 files changed, 31 insertions(+), 20 deletions(-)
 rename {arch/arm64/crypto => lib/crypto/arm64}/aes-neonbs-core.S (99%)

diff --git a/arch/arm64/crypto/Makefile b/arch/arm64/crypto/Makefile
index a169f9033401c..551dff414f59f 100644
--- a/arch/arm64/crypto/Makefile
+++ b/arch/arm64/crypto/Makefile
@@ -33,4 +33,4 @@ obj-$(CONFIG_CRYPTO_AES_ARM64_NEON_BLK) += aes-neon-blk.o
 aes-neon-blk-y := aes-glue-neon.o
 
 obj-$(CONFIG_CRYPTO_AES_ARM64_BS) += aes-neon-bs.o
-aes-neon-bs-y := aes-neonbs-core.o aes-neonbs-glue.o
+aes-neon-bs-y := aes-neonbs-glue.o
diff --git a/arch/arm64/crypto/aes-neonbs-glue.c b/arch/arm64/crypto/aes-neonbs-glue.c
index 20b2b23ffa1f2..74fe14cd858b2 100644
--- a/arch/arm64/crypto/aes-neonbs-glue.c
+++ b/arch/arm64/crypto/aes-neonbs-glue.c
@@ -25,24 +25,6 @@ MODULE_ALIAS_CRYPTO("cbc(aes)");
 MODULE_ALIAS_CRYPTO("ctr(aes)");
 MODULE_ALIAS_CRYPTO("xts(aes)");
 
-asmlinkage void aesbs_convert_key(u8 out[], u32 const rk[], int rounds);
-
-asmlinkage void aesbs_ecb_encrypt(u8 out[], u8 const in[], u8 const rk[],
-				  int rounds, int blocks);
-asmlinkage void aesbs_ecb_decrypt(u8 out[], u8 const in[], u8 const rk[],
-				  int rounds, int blocks);
-
-asmlinkage void aesbs_cbc_decrypt(u8 out[], u8 const in[], u8 const rk[],
-				  int rounds, int blocks, u8 iv[]);
-
-asmlinkage void aesbs_ctr_encrypt(u8 out[], u8 const in[], u8 const rk[],
-				  int rounds, int blocks, u8 iv[]);
-
-asmlinkage void aesbs_xts_encrypt(u8 out[], u8 const in[], u8 const rk[],
-				  int rounds, int blocks, u8 iv[]);
-asmlinkage void aesbs_xts_decrypt(u8 out[], u8 const in[], u8 const rk[],
-				  int rounds, int blocks, u8 iv[]);
-
 struct aesbs_ctx {
 	u8	rk[13 * (8 * AES_BLOCK_SIZE) + 32];
 	int	rounds;
diff --git a/include/crypto/aes.h b/include/crypto/aes.h
index caaee0bda9e43..0438ba3e1e6a2 100644
--- a/include/crypto/aes.h
+++ b/include/crypto/aes.h
@@ -250,6 +250,20 @@ asmlinkage void ce_aes_xts_decrypt(u8 out[], u8 const in[], u32 const rk1[],
 asmlinkage void ce_aes_mac_update(u8 const in[], u32 const rk[], int rounds,
 				  size_t blocks, u8 dg[], int enc_before,
 				  int enc_after);
+
+asmlinkage void aesbs_convert_key(u8 out[], u32 const rk[], int rounds);
+asmlinkage void aesbs_ecb_encrypt(u8 out[], u8 const in[], u8 const rk[],
+				  int rounds, int blocks);
+asmlinkage void aesbs_ecb_decrypt(u8 out[], u8 const in[], u8 const rk[],
+				  int rounds, int blocks);
+asmlinkage void aesbs_cbc_decrypt(u8 out[], u8 const in[], u8 const rk[],
+				  int rounds, int blocks, u8 iv[]);
+asmlinkage void aesbs_ctr_encrypt(u8 out[], u8 const in[], u8 const rk[],
+				  int rounds, int blocks, u8 iv[]);
+asmlinkage void aesbs_xts_encrypt(u8 out[], u8 const in[], u8 const rk[],
+				  int rounds, int blocks, u8 iv[]);
+asmlinkage void aesbs_xts_decrypt(u8 out[], u8 const in[], u8 const rk[],
+				  int rounds, int blocks, u8 iv[]);
 #elif defined(CONFIG_PPC)
 void ppc_expand_key_128(u32 *key_enc, const u8 *key);
 void ppc_expand_key_192(u32 *key_enc, const u8 *key);
diff --git a/lib/crypto/Makefile b/lib/crypto/Makefile
index ccd702f58f3d6..8fadfcbe70ccc 100644
--- a/lib/crypto/Makefile
+++ b/lib/crypto/Makefile
@@ -61,7 +61,8 @@ libaes-$(CONFIG_ARM) += arm/aes-cipher-core.o
 libaes-$(CONFIG_ARM64) += arm64/aes-cipher-core.o \
 			  arm64/aes-ce-core.o \
 			  arm64/aes-ce.o \
-			  arm64/aes-neon.o
+			  arm64/aes-neon.o \
+			  arm64/aes-neonbs-core.o
 
 ifeq ($(CONFIG_PPC),y)
 ifeq ($(CONFIG_SPE),y)
diff --git a/arch/arm64/crypto/aes-neonbs-core.S b/lib/crypto/arm64/aes-neonbs-core.S
similarity index 99%
rename from arch/arm64/crypto/aes-neonbs-core.S
rename to lib/crypto/arm64/aes-neonbs-core.S
index 74c7db2d76101..9e2a95bb2a6ed 100644
--- a/arch/arm64/crypto/aes-neonbs-core.S
+++ b/lib/crypto/arm64/aes-neonbs-core.S
@@ -556,6 +556,7 @@ SYM_FUNC_START_LOCAL(aesbs_decrypt8)
 	ret
 SYM_FUNC_END(aesbs_decrypt8)
 
+#if IS_ENABLED(CONFIG_CRYPTO_AES_ARM64_BS)
 	/*
 	 * aesbs_ecb_encrypt(u8 out[], u8 const in[], u8 const rk[], int rounds,
 	 *		     int blocks)
@@ -629,6 +630,7 @@ SYM_FUNC_END(aesbs_ecb_encrypt)
 SYM_TYPED_FUNC_START(aesbs_ecb_decrypt)
 	__ecb_crypt	aesbs_decrypt8, v0, v1, v6, v4, v2, v7, v3, v5
 SYM_FUNC_END(aesbs_ecb_decrypt)
+#endif /* CONFIG_CRYPTO_AES_ARM64_BS */
 
 	/*
 	 * aesbs_cbc_decrypt(u8 out[], u8 const in[], u8 const rk[], int rounds,
@@ -721,6 +723,7 @@ SYM_FUNC_START(aesbs_cbc_decrypt)
 	ret
 SYM_FUNC_END(aesbs_cbc_decrypt)
 
+#if IS_ENABLED(CONFIG_CRYPTO_AES_ARM64_BS)
 	.macro		next_tweak, out, in, const, tmp
 	sshr		\tmp\().2d,  \in\().2d,   #63
 	and		\tmp\().16b, \tmp\().16b, \const\().16b
@@ -807,6 +810,7 @@ SYM_FUNC_END(aesbs_xts_encrypt)
 SYM_TYPED_FUNC_START(aesbs_xts_decrypt)
 	__xts_crypt	aesbs_decrypt8, v0, v1, v6, v4, v2, v7, v3, v5
 SYM_FUNC_END(aesbs_xts_decrypt)
+#endif /* CONFIG_CRYPTO_AES_ARM64_BS */
 
 	.macro		next_ctr, v
 	mov		\v\().d[1], x8
diff --git a/lib/crypto/arm64/aes.h b/lib/crypto/arm64/aes.h
index b8efad0c9d0cc..086cd150fbe8c 100644
--- a/lib/crypto/arm64/aes.h
+++ b/lib/crypto/arm64/aes.h
@@ -154,6 +154,16 @@ EXPORT_SYMBOL_NS_GPL(ce_aes_xts_decrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(ce_aes_mac_update, "CRYPTO_INTERNAL");
 #endif
 
+#if IS_MODULE(CONFIG_CRYPTO_AES_ARM64_BS)
+EXPORT_SYMBOL_NS_GPL(aesbs_convert_key, "CRYPTO_INTERNAL");
+EXPORT_SYMBOL_NS_GPL(aesbs_ecb_encrypt, "CRYPTO_INTERNAL");
+EXPORT_SYMBOL_NS_GPL(aesbs_ecb_decrypt, "CRYPTO_INTERNAL");
+EXPORT_SYMBOL_NS_GPL(aesbs_cbc_decrypt, "CRYPTO_INTERNAL");
+EXPORT_SYMBOL_NS_GPL(aesbs_ctr_encrypt, "CRYPTO_INTERNAL");
+EXPORT_SYMBOL_NS_GPL(aesbs_xts_encrypt, "CRYPTO_INTERNAL");
+EXPORT_SYMBOL_NS_GPL(aesbs_xts_decrypt, "CRYPTO_INTERNAL");
+#endif
+
 static void aes_encrypt_arch(const struct aes_enckey *key,
 			     u8 out[AES_BLOCK_SIZE],
 			     const u8 in[AES_BLOCK_SIZE])
-- 
2.98.0


