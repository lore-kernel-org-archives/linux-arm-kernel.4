Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 549D8606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 22:23:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L3ZpxTCs;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iZ78tLCM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1kaPhml4xyD/Y+bhOuVrSceA7s439kCdKYM7nTNXmzg=; b=L3ZpxTCsVoqLAT
	AM6sAKeQdoDZKChTL0tFkicvWHwBnMW2V1OXHlRi26XbUPeZc8trsVrtuFUJkXrKqT+LQr4ZvhQMl
	X8X90JHWsiG/T6X9LrpXaePizMG92qJ0JI/3f1h/ZXNbdTwuyJJDIa4Sj9haNfe467J7lrfk8w5Uu
	3WMbp1x884ljPof8Kmi/s3kIsjcO/F7I1H1xjJxbPchAXahJNOXEHoEYkQRMx0V6zTfvLRho0eKNK
	Y72WkfmEH2+v0vqQRIqewfz6ijvABcYs4o2zk3cey2DedrEKVp1jwclXiGLqE/LFEv2Z6UjZoyn6V
	jE7t5KL+Nn8u7C5VGFXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiJ7f-000000032R3-1aGd;
	Mon, 28 Dec 2026 22:23:19 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiJ6w-000000030Wi-3q0y
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 22:22:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 51BCD612E0;
	Mon, 28 Dec 2026 22:22:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A26F71F000DA;
	Mon, 28 Dec 2026 22:22:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496554;
	bh=1kaPhml4xyD/Y+bhOuVrSceA7s439kCdKYM7nTNXmzg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iZ78tLCMfFO+uQCOQRLSo5YoAHvj5g+vRM1ZEWJzaLZhZKaAQp7VSntw9C9CHTIpq
	 EmfMLmrBJYauQ6pYUC2G8hCpmvc2QqzlL5dTJBPWnfT62ArifEWiGBfsPLaU1tnYxZ
	 SRzEJvkcMP7HlL/G2/ZlhfwDBUQhhzUfO8VycDQuA4Fy8Zygnzqvz/z0kfivKeVr3E
	 MInFkJMyDJAvji10idWJE6atszlQOve12fM0Ost3rkuAl7Np5lOg64dpCeA1kDHuAE
	 ER9LwgCfwL4r6U8N/GGSWegz8gW7X4i55eLu0jBlgSaM5g+yw2IlOfb6KCT5rUpfJ4
	 wWC9ZzvO/NTwg==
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
Subject: [PATCH 40/40] crypto: aes - Drop obsolete per-architecture priority adjustments
Date: Mon, 28 Dec 2026 14:21:43 -0800
Message-ID: <20261228222145.1157409-41-ebiggers@kernel.org>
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

Now that all architecture-optimized implementations of AES modes have
been migrated into lib/crypto/, there's no longer any need for *-aes-lib
algorithms to artificially lower their cra_priority on certain
architectures to prevent masking the algorithms in arch/*/crypto/.

Therefore, drop the IS_ENABLED() conditions and just use fixed
priorities like what the hash algorithms do.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 crypto/aes.c | 69 ++++++++--------------------------------------------
 1 file changed, 10 insertions(+), 59 deletions(-)

diff --git a/crypto/aes.c b/crypto/aes.c
index 5d45de5fa3389..5f61abe7bd2c1 100644
--- a/crypto/aes.c
+++ b/crypto/aes.c
@@ -631,13 +631,7 @@ static struct skcipher_alg skcipher_algs[] = {
 	{
 		.base.cra_name = "ecb(aes)",
 		.base.cra_driver_name = "ecb-aes-lib",
-		.base.cra_priority = (IS_ENABLED(CONFIG_ARM) ||
-				      IS_ENABLED(CONFIG_ARM64) ||
-				      IS_ENABLED(CONFIG_PPC) ||
-				      IS_ENABLED(CONFIG_RISCV) ||
-				      IS_ENABLED(CONFIG_S390) ||
-				      IS_ENABLED(CONFIG_SPARC) ||
-				      IS_ENABLED(CONFIG_X86)) ? 500 : 110,
+		.base.cra_priority = 500,
 		.base.cra_blocksize = AES_BLOCK_SIZE,
 		.base.cra_ctxsize = sizeof(struct aes_key),
 		.base.cra_module = THIS_MODULE,
@@ -652,13 +646,7 @@ static struct skcipher_alg skcipher_algs[] = {
 	{
 		.base.cra_name = "cbc(aes)",
 		.base.cra_driver_name = "cbc-aes-lib",
-		.base.cra_priority = (IS_ENABLED(CONFIG_ARM) ||
-				      IS_ENABLED(CONFIG_ARM64) ||
-				      IS_ENABLED(CONFIG_PPC) ||
-				      IS_ENABLED(CONFIG_RISCV) ||
-				      IS_ENABLED(CONFIG_S390) ||
-				      IS_ENABLED(CONFIG_SPARC) ||
-				      IS_ENABLED(CONFIG_X86)) ? 500 : 110,
+		.base.cra_priority = 500,
 		.base.cra_blocksize = AES_BLOCK_SIZE,
 		.base.cra_ctxsize = sizeof(struct aes_key),
 		.base.cra_module = THIS_MODULE,
@@ -675,13 +663,7 @@ static struct skcipher_alg skcipher_algs[] = {
 		.base.cra_name = "cts(cbc(aes))",
 		.base.cra_driver_name = "cts-cbc-aes-lib",
 		/* 10 above cts(cbc-aes-lib) */
-		.base.cra_priority = (IS_ENABLED(CONFIG_ARM) ||
-				      IS_ENABLED(CONFIG_ARM64) ||
-				      IS_ENABLED(CONFIG_PPC) ||
-				      IS_ENABLED(CONFIG_RISCV) ||
-				      IS_ENABLED(CONFIG_S390) ||
-				      IS_ENABLED(CONFIG_SPARC) ||
-				      IS_ENABLED(CONFIG_X86)) ? 510 : 120,
+		.base.cra_priority = 510,
 		.base.cra_blocksize = AES_BLOCK_SIZE,
 		.base.cra_ctxsize = sizeof(struct aes_key),
 		.base.cra_module = THIS_MODULE,
@@ -697,13 +679,7 @@ static struct skcipher_alg skcipher_algs[] = {
 	{
 		.base.cra_name = "ctr(aes)",
 		.base.cra_driver_name = "ctr-aes-lib",
-		.base.cra_priority = (IS_ENABLED(CONFIG_ARM) ||
-				      IS_ENABLED(CONFIG_ARM64) ||
-				      IS_ENABLED(CONFIG_PPC) ||
-				      IS_ENABLED(CONFIG_RISCV) ||
-				      IS_ENABLED(CONFIG_S390) ||
-				      IS_ENABLED(CONFIG_SPARC) ||
-				      IS_ENABLED(CONFIG_X86)) ? 500 : 110,
+		.base.cra_priority = 500,
 		.base.cra_blocksize = 1,
 		.base.cra_ctxsize = sizeof(struct aes_enckey),
 		.base.cra_module = THIS_MODULE,
@@ -720,8 +696,7 @@ static struct skcipher_alg skcipher_algs[] = {
 	{
 		.base.cra_name = "xctr(aes)",
 		.base.cra_driver_name = "xctr-aes-lib",
-		.base.cra_priority = (IS_ENABLED(CONFIG_ARM64) ||
-				      IS_ENABLED(CONFIG_X86)) ? 500 : 110,
+		.base.cra_priority = 500,
 		.base.cra_blocksize = 1,
 		.base.cra_ctxsize = sizeof(struct aes_enckey),
 		.base.cra_module = THIS_MODULE,
@@ -739,13 +714,7 @@ static struct skcipher_alg skcipher_algs[] = {
 		.base.cra_name = "xts(aes)",
 		.base.cra_driver_name = "xts-aes-lib",
 		/* 10 above xts(ecb-aes-lib) */
-		.base.cra_priority = (IS_ENABLED(CONFIG_ARM) ||
-				      IS_ENABLED(CONFIG_ARM64) ||
-				      IS_ENABLED(CONFIG_PPC) ||
-				      IS_ENABLED(CONFIG_RISCV) ||
-				      IS_ENABLED(CONFIG_S390) ||
-				      IS_ENABLED(CONFIG_SPARC) ||
-				      IS_ENABLED(CONFIG_X86)) ? 510 : 120,
+		.base.cra_priority = 510,
 		.base.cra_blocksize = AES_BLOCK_SIZE,
 		.base.cra_ctxsize = sizeof(struct aes_xts_key),
 		.base.cra_module = THIS_MODULE,
@@ -1216,13 +1185,7 @@ static struct aead_alg aead_algs[] = {
 		.base.cra_name = "gcm(aes)",
 		.base.cra_driver_name = "gcm-aes-lib",
 		/* 10 above gcm_base(ctr-aes-lib,ghash-lib) */
-		.base.cra_priority = (IS_ENABLED(CONFIG_ARM) ||
-				      IS_ENABLED(CONFIG_ARM64) ||
-				      IS_ENABLED(CONFIG_PPC) ||
-				      IS_ENABLED(CONFIG_RISCV) ||
-				      IS_ENABLED(CONFIG_S390) ||
-				      IS_ENABLED(CONFIG_SPARC) ||
-				      IS_ENABLED(CONFIG_X86)) ? 510 : 120,
+		.base.cra_priority = 510,
 		.base.cra_blocksize = 1,
 		.base.cra_ctxsize = sizeof(struct aes_gcm_key),
 		.base.cra_module = THIS_MODULE,
@@ -1238,13 +1201,7 @@ static struct aead_alg aead_algs[] = {
 		.base.cra_name = "rfc4106(gcm(aes))",
 		.base.cra_driver_name = "rfc4106-gcm-aes-lib",
 		/* 10 above rfc4106(gcm-aes-lib) */
-		.base.cra_priority = (IS_ENABLED(CONFIG_ARM) ||
-				      IS_ENABLED(CONFIG_ARM64) ||
-				      IS_ENABLED(CONFIG_PPC) ||
-				      IS_ENABLED(CONFIG_RISCV) ||
-				      IS_ENABLED(CONFIG_S390) ||
-				      IS_ENABLED(CONFIG_SPARC) ||
-				      IS_ENABLED(CONFIG_X86)) ? 520 : 130,
+		.base.cra_priority = 520,
 		.base.cra_blocksize = 1,
 		.base.cra_ctxsize = sizeof(struct aes_rfc4106_key),
 		.base.cra_module = THIS_MODULE,
@@ -1263,15 +1220,9 @@ static struct aead_alg aead_algs[] = {
 		.base.cra_driver_name = "ccm-aes-lib",
 		/*
 		 * 10 above ccm_base(ctr-aes-lib,cbcmac-aes-lib), which averages
-		 * ctr-aes-lib (500 or 110) and cbcmac-aes-lib (300).
+		 * ctr-aes-lib (500) and cbcmac-aes-lib (300).
 		 */
-		.base.cra_priority = (IS_ENABLED(CONFIG_ARM) ||
-				      IS_ENABLED(CONFIG_ARM64) ||
-				      IS_ENABLED(CONFIG_PPC) ||
-				      IS_ENABLED(CONFIG_RISCV) ||
-				      IS_ENABLED(CONFIG_S390) ||
-				      IS_ENABLED(CONFIG_SPARC) ||
-				      IS_ENABLED(CONFIG_X86)) ? 410 : 215,
+		.base.cra_priority = 410,
 		.base.cra_blocksize = 1,
 		.base.cra_ctxsize = sizeof(struct aes_ccm_key),
 		.base.cra_module = THIS_MODULE,
-- 
2.98.0


