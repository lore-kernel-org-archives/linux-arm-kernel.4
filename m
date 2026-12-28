Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF0F4606A683
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 22:22:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WWVo3TOp;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a95TteGD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oU3Ae3hr49uaoZ1iO6ALGoy09UsxHVVj3k2AXg938tE=; b=WWVo3TOpWgIig/
	wzWH6euP3rvo5c88zQ3gvmgBaNB2sIPdBIqrUtsHrpUr1C+qBiWaj9/Bt4Jv7O3znxg1hOyEX+uRj
	ozZSaI9ePMhvPZHgOMknSt2kTaiu+YkMHUEBcb1l1VW/WFFYbAniwUdKIAd9E30GSEayQ9NomXZpu
	pZGV+IYlMlgGN4VvorNVv47YfJd6J8g6FEJb1xgytp7cQBXFXjTSne3sNi3l/Yg6D/mafM8XnuGhN
	jd9i4J5AntSN+/FbIjyBenQmjaP3HsgMmk8I700Hhgpw0f7ZCvM8mCcC7q+RHMqiA0yjLmaOLiZ4X
	1cXJZbuOTrT/uwCtKswA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiJ6v-000000030VJ-3T2B;
	Mon, 28 Dec 2026 22:22:33 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiJ6f-000000030KQ-1Ny4
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 22:22:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1B2434445A;
	Mon, 28 Dec 2026 22:22:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9684B1F000DD;
	Mon, 28 Dec 2026 22:22:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496537;
	bh=oU3Ae3hr49uaoZ1iO6ALGoy09UsxHVVj3k2AXg938tE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a95TteGD9MJxiPchSRGZAygqVJXHSLfEiIDH84zU1oD79KJxYNZa2i4k5qypU+62m
	 UxBf3CxeDq4C4sAPsEB3LJ1583WLpwSJA6q8mB1CgLSY0lvTdH9nuXwbl+YVSVi6vl
	 aBsOMjCUisvin3EdGiTlit2dXduJdUGxPxbmY7vuQCNdmg0qiPvbKSBGwmE2BWqyRM
	 Xy1C0JqSo5YgMD0UhFKAJ5gaj21DEOvk/9DelD2SNTAreaBHjKfXjogd1KOBszzoqR
	 jJrriZDRvliqsbIrwvaSE0qGteLvW6C3+7DNhetyP+fDmHn+/qsKRvdZ+S+XvGGtI9
	 8nNP7cHlRXoDA==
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
Subject: [PATCH 07/40] lib/crypto: aes-ccm: Add architecture hooks for stitched implementations
Date: Mon, 28 Dec 2026 14:21:10 -0800
Message-ID: <20261228222145.1157409-8-ebiggers@kernel.org>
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

arch/arm64/crypto/ has a "stitched" implementation of AES-CCM that does
the AES-CBC-MAC and AES-CTR steps together.  To allow the library to use
that code, add aes_ccm_encrypt_update_arch() and
aes_ccm_decrypt_update_arch() hooks to lib/crypto/aes.c.  They are very
similar to the AES-GCM update hooks.

For now no one-shot hooks are provided.  Those are worth it for AES-GCM
to get every last bit of performance; however, AES-CCM is not used as
much, and only one architecture (arm64) optimizes AES-CCM specially
anyway.  The update hooks are good enough to preserve the main benefit
of arm64's stitched AES-CCM assembly code.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 lib/crypto/aes.c | 72 ++++++++++++++++++++++++++++++++++++++++--------
 1 file changed, 61 insertions(+), 11 deletions(-)

diff --git a/lib/crypto/aes.c b/lib/crypto/aes.c
index 82410ed593f0e..50870703ce1c3 100644
--- a/lib/crypto/aes.c
+++ b/lib/crypto/aes.c
@@ -1855,6 +1855,45 @@ static inline void aes_gcm_fips_test(void)
 #endif /* !CONFIG_CRYPTO_LIB_AES_GCM */
 
 #if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_CCM)
+/*
+ * Hooks for optimized AES-CCM implementations, overridable by the architecture.
+ * They are called with len > 0 && len % AES_BLOCK_SIZE == 0.  I.e. they aren't
+ * expected to handle empty inputs or partial blocks, as those cases are handled
+ * by non-arch-specific code instead.
+ *
+ * mac is the CBC-MAC accumulator, unencrypted on both entry and exit.  For each
+ * plaintext block, encrypt mac and XOR the block into it.
+ *
+ * ctr is the big-endian counter block for the first block to process and must
+ * be advanced past the processed blocks.  Incrementing only the low 64 bits of
+ * ctr without carry suffices, as CCM's counter field is at most 8 bytes.
+ *
+ * Returning false causes the fallback implementation to be used instead.  In
+ * that case, mac and ctr must be left unmodified.
+ *
+ * These hooks are used only for en/decrypted data.  For the associated data
+ * aes_cbcmac_blocks() is called instead, so aes_cbcmac_blocks_arch() should be
+ * implemented too.
+ */
+#ifndef aes_ccm_encrypt_update_arch
+static bool aes_ccm_encrypt_update_arch(u8 *dst, const u8 *src, size_t len,
+					u8 mac[AES_BLOCK_SIZE],
+					u8 ctr[AES_BLOCK_SIZE],
+					const struct aes_enckey *key)
+{
+	return false;
+}
+#endif
+#ifndef aes_ccm_decrypt_update_arch
+static bool aes_ccm_decrypt_update_arch(u8 *dst, const u8 *src, size_t len,
+					u8 mac[AES_BLOCK_SIZE],
+					u8 ctr[AES_BLOCK_SIZE],
+					const struct aes_enckey *key)
+{
+	return false;
+}
+#endif
+
 int aes_ccm_preparekey(struct aes_ccm_key *key, const u8 *in_key,
 		       size_t key_len, size_t authtag_len)
 {
@@ -2004,7 +2043,7 @@ static __always_inline void aes_ccm_crypt_update(struct aes_ccm_ctx *ctx,
 						 size_t len, bool enc)
 {
 	size_t partial_len = ctx->partial_len;
-	size_t n, nblocks;
+	size_t n;
 
 	if (unlikely(len == 0))
 		return;
@@ -2049,16 +2088,27 @@ static __always_inline void aes_ccm_crypt_update(struct aes_ccm_ctx *ctx,
 
 	if (len >= AES_BLOCK_SIZE) {
 		n = round_down(len, AES_BLOCK_SIZE);
-		nblocks = len / AES_BLOCK_SIZE;
-		if (enc)
-			aes_cbcmac_blocks(ctx->mac, &ctx->key->aes, src,
-					  nblocks, /* enc_before= */ true,
-					  /* enc_after= */ false);
-		aes_ctr(dst, src, n, ctx->ctr, &ctx->key->aes);
-		if (!enc)
-			aes_cbcmac_blocks(ctx->mac, &ctx->key->aes, dst,
-					  nblocks, /* enc_before= */ true,
-					  /* enc_after= */ false);
+		if (enc) {
+			if (unlikely(!aes_ccm_encrypt_update_arch(
+				    dst, src, n, ctx->mac, ctx->ctr,
+				    &ctx->key->aes))) {
+				aes_cbcmac_blocks(ctx->mac, &ctx->key->aes, src,
+						  n / AES_BLOCK_SIZE,
+						  /* enc_before= */ true,
+						  /* enc_after= */ false);
+				aes_ctr(dst, src, n, ctx->ctr, &ctx->key->aes);
+			}
+		} else {
+			if (unlikely(!aes_ccm_decrypt_update_arch(
+				    dst, src, n, ctx->mac, ctx->ctr,
+				    &ctx->key->aes))) {
+				aes_ctr(dst, src, n, ctx->ctr, &ctx->key->aes);
+				aes_cbcmac_blocks(ctx->mac, &ctx->key->aes, dst,
+						  n / AES_BLOCK_SIZE,
+						  /* enc_before= */ true,
+						  /* enc_after= */ false);
+			}
+		}
 		dst += n;
 		src += n;
 		len -= n;
-- 
2.98.0


