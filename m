Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59711606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 11:35:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=efW1gYpa;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qP9YfuAE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KvvXv3zqlSnJtcg6ka5Y2plgIswqUVdrc//212pEeU4=; b=efW1gYpaw4j9XS
	iORO5T7mt/pAD7kVRcxSHt9r9WD760IKVrH7ZnfDat4J6i+uIi4palY+kYzvivNuDg2KcwLwzZACs
	VBZFm9ssHPHzgvBovDDBJNDSl6Iy4qMGXx8yX2UwFrda9U2T3eIEzMgurgzL/19ROy2zkg7+QdOaW
	KOfhuawLS3NfhkUOUQh0d7OimWFiiI4XcDQa513Tr8bQeTLzA5XlH8K36HbrW2jbdzLIpkj/r3XKV
	vf5u3/K2hKfxegUGiesbu0ZSOsQdUQ/QBcYgW022smyQh9S1WSTiZuo8CFodFHn803nc4UuWSbVAz
	49VIrewxdgI8iO9sXFhg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnI5-0000000DaNC-11t8;
	Wed, 16 Dec 2026 11:35:25 +0000
Received: from mail-pl1-x636.google.com ([2607:f8b0:4864:20::636])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnHt-0000000DaGQ-0ntR
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 11:35:14 +0000
Received: by mail-pl1-x636.google.com with SMTP id d9443c01a7336-2f02f04a426so13295095ad.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 03:35:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797420912; x=1798025712; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KvvXv3zqlSnJtcg6ka5Y2plgIswqUVdrc//212pEeU4=;
        b=qP9YfuAE7HqIDAcV9oTRx9ShDyMSal0dAsaV95Yqm+KKr1sML7Dn+rSJ9uGuE2XvLW
         CSWHO5SmMZeK4F0Mo63dGZ4J1MHYz//WyCUS6pSDvz04gxWQuPduHOOLJf0PVegq5qiY
         Pn0pELlGVKcISOcuFo2cJaD7RhLyDfaqWUd+wC5abpGddaOzoKdKLMk/T1RHtGF5/+kh
         IioCf+5qMlHDgSYa02SPps7XWCHur5Cq4DBXXwduXlOtpvHhVa+2Q5XAh7+VTZTWpqxf
         Fla8r6NYb9IbOh89IAp5SpPNZiOu2NlQ0AA+27Hn8RWvDul8egfBqCaaf0w6NEcKws9j
         O7Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420912; x=1798025712;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KvvXv3zqlSnJtcg6ka5Y2plgIswqUVdrc//212pEeU4=;
        b=rSJMgN0CMHmQxvMeli6xilllI8PiZeq288g+qr/MCRUxCsBIy+TW3k7TU+Qv4vjiTz
         xIQ5I1btLbmjYMcIhSSjV6AIAVvo6jh4kX9gU/Ny6VzzCuTiBKkMWj9RY0hyfpTobZ5K
         SDk9DrdOQMUovE2vDh86ydqTmwyYT5zcB9qJNwIcZYTMQVk+VG8CAolpPUAE/UMnCtSX
         LNFlGnc/3pcUxuEBf1XlQzoHD5vRqnJZVeRg853yFsHqsk22mxTFGGP8uVZKQjF45Rz0
         X6V4ObJCLcVJrQnELmB2a8Ho/Wgh9b9w4GkGtDO963cp7SQ56lW9uHOq+o/rT5Y/xYUZ
         0alg==
X-Forwarded-Encrypted: i=1; AL+hErGom9Nai99kwd/vPCl9mjh6eMbhiU3y0rW0naRF4oqgW/Oz9sjYSVi+K/+TAgUtJnZ1nYpJCS/DNiAk7K0781OQ@lists.infradead.org
X-Gm-Message-State: AB4q+uFboyVA2vmSHBpA+1MuNtCMB03nhMbFJfJSSK0vsQbLXLoAnDVp
	2Erkogn9XRM7SLcjvkcEtLpN18n0oAroT70ghOdgLRoEG5auuP6mqk+YtC+5xVnWJPw=
X-Gm-Gg: AZFdTZccLHY56LX1j0rNlkdX0Ostg2VoTJH2fjncYILKFlKISEM4v90vZqXak8Bfu7m
	rpzE3mvZBgpX0r1TBqVoacWvQTdASgKarMdieV2KvQup3X+VgIt3oh44bgMavqUWccBz3musm2C
	tJXtwJ3ge8cHGaocVF23wS1g8PXKzD+AiddRLUn21+gmiUqQDHOYz+cVXzQWwkdZ56w3Qgpz1/0
	B6fj/U+tYpz0cW1QLM8Uin+vNUa4tgzo/zV1S9tm1vScIjqkiER6cVIAQx7sVoLVbbLI69OKmJU
	Ijgn3di1HQJgd7cfwt1mKy2lrwySLdTeFmW6Hx6MU4OtFMBlHOs9+OZhdtRL389Ki+t6ay9o3Bi
	jY+b9DiyA8GTk/XS9VgBEkvKY9Ckti603pQMrv9bbY2N84v2zbMlWE1SzcOhpcXt63xDAaoRKz6
	I2W/18FR0ynwVO4FxJZTXZHoAy4BGE1mjJ3xNEBl3GV3FSgPkPx9ulwWc6hxu5sFQjuZhD2TSQw
	Yf8MeGFP+M+holzlcdkojzsStOfWpNb71Hr+t2hD7A7Ougtg3LmHO4ggZAtw1f2PmRngUBw2PkL
	JlufsFUI90OC0+1khI0DG5sRL41YAA8uuLcdUpcKggjrAcdK37T4c74=
X-Received: by 2002:a17:902:f78c:b0:2f4:66a0:905e with SMTP id d9443c01a7336-2f51ff5c330mr20788725ad.15.1797420912093;
        Wed, 16 Dec 2026 03:35:12 -0800 (PST)
Received: from [127.0.1.1] ([2001:fb1:d9:ff42:dddf:39c6:d718:98e9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a563a5sm48720735ad.28.2026.12.16.03.35.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:35:11 -0800 (PST)
From: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
Date: Wed, 16 Dec 2026 18:34:28 +0700
Subject: [PATCH 4/4] crypto: sun8i-ce - enable hmac(sha256) on H6/H616
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-hmac-v1-4-c8228105579b@gmail.com>
References: <20261216-hmac-v1-0-c8228105579b@gmail.com>
In-Reply-To: <20261216-hmac-v1-0-c8228105579b@gmail.com>
To: Corentin Labbe <clabbe.montjoie@gmail.com>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: linux-crypto@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797420894; l=6512;
 i=woradorn.laon@gmail.com; s=20261216; h=from:subject:message-id;
 bh=b9+DJTxCbyFkZJcWYoY4PP4c7pmIwffBHQuxT/b+4HQ=;
 b=8MxGBv85PUeQ/Z/5SbvXOHDBcVR9IG+RLEEfuykjsoIP7nT8l5U+fLbF/hv3vHNNkyp7DJCqk
 1uTodA54w1MD2Y1cywejhqXUdwlopTpplR8Tt/n7PZBCkcl4mqhhQ3b
X-Developer-Key: i=woradorn.laon@gmail.com; a=ed25519;
 pk=09CG5tPzKdbxTZ2p/lBj8R4qtV1fkOfvb7kxtXCzPdw=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_033513_244676_34C02BCD 
X-CRM114-Status: GOOD (  15.29  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add hardware-accelerated hmac(sha256) support for Allwinner H6/H616 Crypto
Engine.

The H6/H616 CE computes HMAC-SHA256 using the same hardware pipeline as
HMAC-SHA256.

Signed-off-by: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
---
 drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c | 47 +++++++++++++++++++----
 drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c | 10 ++++-
 drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h      |  5 ++-
 3 files changed, 53 insertions(+), 9 deletions(-)

diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c
index 41d58982e03f..380a6a2deb34 100644
--- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c
+++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c
@@ -39,7 +39,7 @@ static const struct ce_variant ce_h3_variant = {
 	.alg_cipher = { CE_ALG_AES, CE_ALG_DES, CE_ALG_3DES,
 	},
 	.alg_hash = { CE_ALG_MD5, CE_ALG_SHA1, CE_ALG_SHA224, CE_ALG_SHA256,
-		CE_ALG_SHA384, CE_ALG_SHA512, CE_ID_NOTSUPP,
+		CE_ALG_SHA384, CE_ALG_SHA512, CE_ID_NOTSUPP, CE_ID_NOTSUPP,
 	},
 	.op_mode = { CE_OP_ECB, CE_OP_CBC
 	},
@@ -55,7 +55,7 @@ static const struct ce_variant ce_h5_variant = {
 	.alg_cipher = { CE_ALG_AES, CE_ALG_DES, CE_ALG_3DES,
 	},
 	.alg_hash = { CE_ALG_MD5, CE_ALG_SHA1, CE_ALG_SHA224, CE_ALG_SHA256,
-		CE_ID_NOTSUPP, CE_ID_NOTSUPP, CE_ID_NOTSUPP,
+		CE_ID_NOTSUPP, CE_ID_NOTSUPP, CE_ID_NOTSUPP, CE_ID_NOTSUPP,
 	},
 	.op_mode = { CE_OP_ECB, CE_OP_CBC
 	},
@@ -71,7 +71,7 @@ static const struct ce_variant ce_h6_variant = {
 	.alg_cipher = { CE_ALG_AES, CE_ALG_DES, CE_ALG_3DES,
 	},
 	.alg_hash = { CE_ALG_MD5, CE_ALG_SHA1, CE_ALG_SHA224, CE_ALG_SHA256,
-		CE_ALG_SHA384, CE_ALG_SHA512, CE_ALG_HMAC_SHA1,
+		CE_ALG_SHA384, CE_ALG_SHA512, CE_ALG_HMAC_SHA1, CE_ALG_HMAC_SHA256,
 	},
 	.op_mode = { CE_OP_ECB, CE_OP_CBC
 	},
@@ -92,7 +92,7 @@ static const struct ce_variant ce_h616_variant = {
 	.alg_cipher = { CE_ALG_AES, CE_ALG_DES, CE_ALG_3DES,
 	},
 	.alg_hash = { CE_ALG_MD5, CE_ALG_SHA1, CE_ALG_SHA224, CE_ALG_SHA256,
-		CE_ALG_SHA384, CE_ALG_SHA512, CE_ALG_HMAC_SHA1,
+		CE_ALG_SHA384, CE_ALG_SHA512, CE_ALG_HMAC_SHA1, CE_ALG_HMAC_SHA256,
 	},
 	.op_mode = { CE_OP_ECB, CE_OP_CBC
 	},
@@ -115,7 +115,7 @@ static const struct ce_variant ce_a64_variant = {
 	.alg_cipher = { CE_ALG_AES, CE_ALG_DES, CE_ALG_3DES,
 	},
 	.alg_hash = { CE_ALG_MD5, CE_ALG_SHA1, CE_ALG_SHA224, CE_ALG_SHA256,
-		CE_ID_NOTSUPP, CE_ID_NOTSUPP, CE_ID_NOTSUPP,
+		CE_ID_NOTSUPP, CE_ID_NOTSUPP, CE_ID_NOTSUPP, CE_ID_NOTSUPP,
 	},
 	.op_mode = { CE_OP_ECB, CE_OP_CBC
 	},
@@ -131,7 +131,7 @@ static const struct ce_variant ce_d1_variant = {
 	.alg_cipher = { CE_ALG_AES, CE_ALG_DES, CE_ALG_3DES,
 	},
 	.alg_hash = { CE_ALG_MD5, CE_ALG_SHA1, CE_ALG_SHA224, CE_ALG_SHA256,
-		CE_ALG_SHA384, CE_ALG_SHA512, CE_ID_NOTSUPP,
+		CE_ALG_SHA384, CE_ALG_SHA512, CE_ID_NOTSUPP, CE_ID_NOTSUPP,
 	},
 	.op_mode = { CE_OP_ECB, CE_OP_CBC
 	},
@@ -149,7 +149,7 @@ static const struct ce_variant ce_r40_variant = {
 	.alg_cipher = { CE_ALG_AES, CE_ALG_DES, CE_ALG_3DES,
 	},
 	.alg_hash = { CE_ALG_MD5, CE_ALG_SHA1, CE_ALG_SHA224, CE_ALG_SHA256,
-		CE_ID_NOTSUPP, CE_ID_NOTSUPP, CE_ID_NOTSUPP,
+		CE_ID_NOTSUPP, CE_ID_NOTSUPP, CE_ID_NOTSUPP, CE_ID_NOTSUPP,
 	},
 	.op_mode = { CE_OP_ECB, CE_OP_CBC
 	},
@@ -638,6 +638,39 @@ static struct sun8i_ce_alg_template ce_algs[] = {
 		.do_one_request = sun8i_ce_hash_run,
 	},
 },
+{	.type = CRYPTO_ALG_TYPE_AHASH,
+	.ce_algo_id = CE_ID_HASH_HMAC_SHA256,
+	.alg.hash.base = {
+		.init = sun8i_ce_hash_init,
+		.update = sun8i_ce_hash_update,
+		.final = sun8i_ce_hash_final,
+		.finup = sun8i_ce_hash_finup,
+		.digest = sun8i_ce_hash_digest,
+		.export = sun8i_ce_hash_export,
+		.import = sun8i_ce_hash_import,
+		.init_tfm = sun8i_ce_hash_init_tfm,
+		.exit_tfm = sun8i_ce_hash_exit_tfm,
+		.setkey = sun8i_ce_hmac_setkey,
+		.halg = {
+			.digestsize = SHA256_DIGEST_SIZE,
+			.statesize = sizeof(struct sha256_state),
+			.base = {
+				.cra_name = "hmac(sha256)",
+				.cra_driver_name = "hmac-sha256-sun8i-ce",
+				.cra_priority = 300,
+				.cra_flags = CRYPTO_ALG_TYPE_AHASH |
+					CRYPTO_ALG_ASYNC |
+					CRYPTO_ALG_NEED_FALLBACK,
+				.cra_blocksize = SHA256_BLOCK_SIZE,
+				.cra_ctxsize = sizeof(struct sun8i_ce_hash_tfm_ctx),
+				.cra_module = THIS_MODULE,
+			}
+		}
+	},
+	.alg.hash.op = {
+		.do_one_request = sun8i_ce_hash_run,
+	},
+},
 #endif
 };
 
diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c
index af1444541088..e9737d7fb9b6 100644
--- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c
+++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c
@@ -40,11 +40,19 @@ int sun8i_ce_hmac_setkey(struct crypto_ahash *tfm, const u8 *inkey,
 			unsigned int keylen)
 {
 	struct sun8i_ce_hash_tfm_ctx *tfmctx = crypto_ahash_ctx(tfm);
+	struct ahash_alg *alg = __crypto_ahash_alg(tfm->base.__crt_alg);
+	struct sun8i_ce_alg_template *algt;
 	unsigned int bs = crypto_ahash_blocksize(tfm);
 	unsigned int digestsize = crypto_ahash_digestsize(tfm);
 
+	algt = container_of(alg, struct sun8i_ce_alg_template, alg.hash.base);
+
 	if (keylen > bs) {
-		sha1(inkey, keylen, tfmctx->key);
+		if (algt->ce_algo_id == CE_ID_HASH_HMAC_SHA1)
+			sha1(inkey, keylen, tfmctx->key);
+		else
+			sha256(inkey, keylen, tfmctx->key);
+
 		tfmctx->keylen = digestsize;
 	} else {
 		memcpy(tfmctx->key, inkey, keylen);
diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
index c438cdb6af71..b8311f24744b 100644
--- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
+++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
@@ -58,6 +58,7 @@
 #define CE_ALG_SHA384           20
 #define CE_ALG_SHA512           21
 #define CE_ALG_HMAC_SHA1        22
+#define CE_ALG_HMAC_SHA256      23
 #define CE_ALG_TRNG		48
 #define CE_ALG_TRNG_V2		0x1c
 
@@ -76,7 +77,8 @@
 #define CE_ID_HASH_SHA384	4
 #define CE_ID_HASH_SHA512	5
 #define CE_ID_HASH_HMAC_SHA1	6
-#define CE_ID_HASH_MAX		7
+#define CE_ID_HASH_HMAC_SHA256	7
+#define CE_ID_HASH_MAX		8
 
 #define CE_ID_OP_ECB	0
 #define CE_ID_OP_CBC	1
@@ -384,6 +386,7 @@ static inline bool sun8i_ce_hash_is_hmac(u32 ce_algo_id)
 {
 	switch (ce_algo_id) {
 	case CE_ID_HASH_HMAC_SHA1:
+	case CE_ID_HASH_HMAC_SHA256:
 		return true;
 	default:
 		return false;

-- 
2.53.0


