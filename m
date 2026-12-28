Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF400606A682
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 22:23:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AGX2Z74a;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=liT992Ep
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fFiJsoI1JygV4fs0Mk19fTeKOSK7yOeBEgFTOKAQwPI=; b=AGX2Z74al4Uf9o
	E/r4j8Y5Qzalg5HWramrL1ucgi2fwm8eIXsAFbJO9yIQYkNw7nAqCMVTq5WfzrvCBiPub4gDoaQrQ
	7PrW1t+tGFx9OF2iSQzSHmsTCm0YvnLvLvTviCDLa7D6Bad/AvxqWxwr8qSEmgijK4umuKvSTy0Gx
	q/Mg7vqSI+f8al8bHctt+PqIeK8yEz0w5Y5QffG0mCAEPWVNK3+PgonbE0agYssT8uLgIblLJHC5f
	7kgOdXkiYWXJuQA94Y7BOTygpm2t8uZILfDKpdoCTnnlUXnuQQuupPyz3osTUy1bmY+ZLNfovM8n8
	FmSFIkwREatRKVUrI8Wg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiJ77-000000030xz-3AoS;
	Mon, 28 Dec 2026 22:22:45 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiJ6p-000000030QX-2qfR
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 22:22:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 65DF64150C;
	Mon, 28 Dec 2026 22:22:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2CA71F000DB;
	Mon, 28 Dec 2026 22:22:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496547;
	bh=fFiJsoI1JygV4fs0Mk19fTeKOSK7yOeBEgFTOKAQwPI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=liT992EpbKHaWano8X37GxlhpKCqZQ3Koayz0LsgjJREFG716Ci3qcnxEVFN/zaRJ
	 nFR0K8Xg+gp9naMEQDPX7oPMb0KD3KvrNNU1aTcUkYaYVgQtXiyhNcHf1YSZOyOXzj
	 Hkd3AQz7qaXBqcqisOzOS5y0NCBtzbhcKE7diQ7ZMXIM2QYS4PEZX/dRRCb5yqMMHm
	 TGSCgUqEv96Z0IRdYMqDmgAw4v1/QWIjY24wzKGSXh+mjlfJSMIDYfdj9kklY9vIQz
	 3SSu51BD7RiF5O2O4bYlZh97PjQKAY7sB2R/qA+ZIpspYdpPVo/MhWdzg7bRG7uxdX
	 gPuZm0XE8LvVA==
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
Subject: [PATCH 27/40] lib/crypto: s390/aes-ecb: Migrate optimized code into library
Date: Mon, 28 Dec 2026 14:21:30 -0800
Message-ID: <20261228222145.1157409-28-ebiggers@kernel.org>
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

Replace the "ecb-aes-s390" crypto_skcipher algorithm with
implementations of the AES-ECB library hooks.  This simplifies the code
and results in both the AES-ECB library and crypto_skcipher being
optimized rather than just crypto_skcipher.  It also fixes the
longstanding issue where this optimization was disabled by default.

Refactor aes_crypt_s390() (renamed to aes_km_s390()) to take a data
length argument so that it is usable for both single-block AES and
AES-ECB, and deduplicate the three cpacf_km() calls.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 arch/s390/crypto/aes_s390.c | 78 -------------------------------------
 crypto/aes.c                |  1 +
 lib/crypto/s390/aes.h       | 63 ++++++++++++++++++------------
 3 files changed, 39 insertions(+), 103 deletions(-)

diff --git a/arch/s390/crypto/aes_s390.c b/arch/s390/crypto/aes_s390.c
index 0be6fa779d2cc..319d913a8c486 100644
--- a/arch/s390/crypto/aes_s390.c
+++ b/arch/s390/crypto/aes_s390.c
@@ -96,59 +96,6 @@ static int fallback_skcipher_crypt(struct s390_aes_ctx *sctx,
 		crypto_skcipher_encrypt(subreq);
 }
 
-static int ecb_aes_set_key(struct crypto_skcipher *tfm, const u8 *in_key,
-			   unsigned int key_len)
-{
-	struct s390_aes_ctx *sctx = crypto_skcipher_ctx(tfm);
-	unsigned long fc;
-
-	/* Pick the correct function code based on the key length */
-	fc = (key_len == 16) ? CPACF_KM_AES_128 :
-	     (key_len == 24) ? CPACF_KM_AES_192 :
-	     (key_len == 32) ? CPACF_KM_AES_256 : 0;
-
-	/* Check if the function code is available */
-	sctx->fc = (fc && cpacf_test_func(&km_functions, fc)) ? fc : 0;
-	if (!sctx->fc)
-		return setkey_fallback_skcipher(tfm, in_key, key_len);
-
-	sctx->key_len = key_len;
-	memcpy(sctx->key, in_key, key_len);
-	return 0;
-}
-
-static int ecb_aes_crypt(struct skcipher_request *req, unsigned long modifier)
-{
-	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
-	struct s390_aes_ctx *sctx = crypto_skcipher_ctx(tfm);
-	struct skcipher_walk walk;
-	unsigned int nbytes, n;
-	int ret;
-
-	if (unlikely(!sctx->fc))
-		return fallback_skcipher_crypt(sctx, req, modifier);
-
-	ret = skcipher_walk_virt(&walk, req, false);
-	while (!ret && ((nbytes = walk.nbytes) != 0)) {
-		/* only use complete blocks */
-		n = nbytes & ~(AES_BLOCK_SIZE - 1);
-		cpacf_km(sctx->fc | modifier, sctx->key,
-			 walk.dst.virt.addr, walk.src.virt.addr, n);
-		ret = skcipher_walk_done(&walk, nbytes - n);
-	}
-	return ret;
-}
-
-static int ecb_aes_encrypt(struct skcipher_request *req)
-{
-	return ecb_aes_crypt(req, 0);
-}
-
-static int ecb_aes_decrypt(struct skcipher_request *req)
-{
-	return ecb_aes_crypt(req, CPACF_DECRYPT);
-}
-
 static int fallback_init_skcipher(struct crypto_skcipher *tfm)
 {
 	const char *name = crypto_tfm_alg_name(&tfm->base);
@@ -175,23 +122,6 @@ static void fallback_exit_skcipher(struct crypto_skcipher *tfm)
 	crypto_free_skcipher(sctx->fallback.skcipher);
 }
 
-static struct skcipher_alg ecb_aes_alg = {
-	.base.cra_name		=	"ecb(aes)",
-	.base.cra_driver_name	=	"ecb-aes-s390",
-	.base.cra_priority	=	401,	/* combo: aes + ecb + 1 */
-	.base.cra_flags		=	CRYPTO_ALG_NEED_FALLBACK,
-	.base.cra_blocksize	=	AES_BLOCK_SIZE,
-	.base.cra_ctxsize	=	sizeof(struct s390_aes_ctx),
-	.base.cra_module	=	THIS_MODULE,
-	.init			=	fallback_init_skcipher,
-	.exit			=	fallback_exit_skcipher,
-	.min_keysize		=	AES_MIN_KEY_SIZE,
-	.max_keysize		=	AES_MAX_KEY_SIZE,
-	.setkey			=	ecb_aes_set_key,
-	.encrypt		=	ecb_aes_encrypt,
-	.decrypt		=	ecb_aes_decrypt,
-};
-
 static int cbc_aes_set_key(struct crypto_skcipher *tfm, const u8 *in_key,
 			   unsigned int key_len)
 {
@@ -1002,14 +932,6 @@ static int __init aes_s390_init(void)
 	cpacf_query(CPACF_KMCTR, &kmctr_functions);
 	cpacf_query(CPACF_KMA, &kma_functions);
 
-	if (cpacf_test_func(&km_functions, CPACF_KM_AES_128) ||
-	    cpacf_test_func(&km_functions, CPACF_KM_AES_192) ||
-	    cpacf_test_func(&km_functions, CPACF_KM_AES_256)) {
-		ret = aes_s390_register_skcipher(&ecb_aes_alg);
-		if (ret)
-			goto out_err;
-	}
-
 	if (cpacf_test_func(&kmc_functions, CPACF_KMC_AES_128) ||
 	    cpacf_test_func(&kmc_functions, CPACF_KMC_AES_192) ||
 	    cpacf_test_func(&kmc_functions, CPACF_KMC_AES_256)) {
diff --git a/crypto/aes.c b/crypto/aes.c
index 0cd84b96896a9..d2cedf5a45331 100644
--- a/crypto/aes.c
+++ b/crypto/aes.c
@@ -634,6 +634,7 @@ static struct skcipher_alg skcipher_algs[] = {
 		.base.cra_priority = (IS_ENABLED(CONFIG_ARM) ||
 				      IS_ENABLED(CONFIG_ARM64) ||
 				      IS_ENABLED(CONFIG_RISCV) ||
+				      IS_ENABLED(CONFIG_S390) ||
 				      IS_ENABLED(CONFIG_SPARC) ||
 				      IS_ENABLED(CONFIG_X86)) ? 500 : 110,
 		.base.cra_blocksize = AES_BLOCK_SIZE,
diff --git a/lib/crypto/s390/aes.h b/lib/crypto/s390/aes.h
index 5466f6ecbce78..cb1cf9817add8 100644
--- a/lib/crypto/s390/aes.h
+++ b/lib/crypto/s390/aes.h
@@ -41,40 +41,36 @@ static void aes_preparekey_arch(union aes_enckey_arch *k,
 			      in_key, key_len);
 }
 
-static inline bool aes_crypt_s390(const struct aes_enckey *key,
-				  u8 out[AES_BLOCK_SIZE],
-				  const u8 in[AES_BLOCK_SIZE], int decrypt)
+/* len is always a positive multiple of AES_BLOCK_SIZE here. */
+static inline bool aes_km_s390(u8 *dst, const u8 *src, size_t len,
+			       const struct aes_enckey *key,
+			       unsigned long modifier)
 {
+	unsigned long fc;
+
 	if (key->len == AES_KEYSIZE_128) {
-		if (static_branch_likely(&have_cpacf_aes128)) {
-			cpacf_km(CPACF_KM_AES_128 | decrypt,
-				 (void *)key->k.raw_key, out, in,
-				 AES_BLOCK_SIZE);
-			return true;
-		}
+		if (!static_branch_likely(&have_cpacf_aes128))
+			return false;
+		fc = CPACF_KM_AES_128;
 	} else if (key->len == AES_KEYSIZE_192) {
-		if (static_branch_likely(&have_cpacf_aes192)) {
-			cpacf_km(CPACF_KM_AES_192 | decrypt,
-				 (void *)key->k.raw_key, out, in,
-				 AES_BLOCK_SIZE);
-			return true;
-		}
+		if (!static_branch_likely(&have_cpacf_aes192))
+			return false;
+		fc = CPACF_KM_AES_192;
 	} else {
-		if (static_branch_likely(&have_cpacf_aes256)) {
-			cpacf_km(CPACF_KM_AES_256 | decrypt,
-				 (void *)key->k.raw_key, out, in,
-				 AES_BLOCK_SIZE);
-			return true;
-		}
+		if (!static_branch_likely(&have_cpacf_aes256))
+			return false;
+		fc = CPACF_KM_AES_256;
 	}
-	return false;
+
+	cpacf_km(fc | modifier, (void *)key->k.raw_key, dst, src, len);
+	return true;
 }
 
 static void aes_encrypt_arch(const struct aes_enckey *key,
 			     u8 out[AES_BLOCK_SIZE],
 			     const u8 in[AES_BLOCK_SIZE])
 {
-	if (likely(aes_crypt_s390(key, out, in, 0)))
+	if (likely(aes_km_s390(out, in, AES_BLOCK_SIZE, key, 0)))
 		return;
 	aes_encrypt_generic(key->k.rndkeys, key->nrounds, out, in);
 }
@@ -83,12 +79,29 @@ static void aes_decrypt_arch(const struct aes_key *key,
 			     u8 out[AES_BLOCK_SIZE],
 			     const u8 in[AES_BLOCK_SIZE])
 {
-	if (likely(aes_crypt_s390((const struct aes_enckey *)key, out, in,
-				  CPACF_DECRYPT)))
+	if (likely(aes_km_s390(out, in, AES_BLOCK_SIZE,
+			       (const struct aes_enckey *)key, CPACF_DECRYPT)))
 		return;
 	aes_decrypt_generic(key->inv_k.inv_rndkeys, key->nrounds, out, in);
 }
 
+#if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_ECB)
+#define aes_ecb_encrypt_arch aes_ecb_encrypt_arch
+static bool aes_ecb_encrypt_arch(u8 *dst, const u8 *src, size_t len,
+				 const struct aes_enckey *key)
+{
+	return aes_km_s390(dst, src, len, key, 0);
+}
+
+#define aes_ecb_decrypt_arch aes_ecb_decrypt_arch
+static bool aes_ecb_decrypt_arch(u8 *dst, const u8 *src, size_t len,
+				 const struct aes_key *key)
+{
+	return aes_km_s390(dst, src, len, (const struct aes_enckey *)key,
+			   CPACF_DECRYPT);
+}
+#endif /* CONFIG_CRYPTO_LIB_AES_ECB */
+
 #define aes_mod_init_arch aes_mod_init_arch
 static void aes_mod_init_arch(void)
 {
-- 
2.98.0


