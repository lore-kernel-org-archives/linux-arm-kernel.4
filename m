Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B1C9606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 19:06:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4OIVwJjB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=khKMendZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=SpVJPB3YIcG31qfLzbfgFpGGw6NcimVn4+xAkyUPSak=; b=4OIVwJjB8TN5XbkCSxxySHgls5
	tcQ2NxUqKSzciKKs+C7kXRcFeTmlFdOZxvgZFREvQJIdCu6+4vvAvQTwBVu82zIeqfVFpkc58Tbn3
	ty9zml+P0SSh5wWBlDldW/woHCcKjYWjsLUk07YFQyptVbj4miNbAY1KLU8IVk4mIe6nCNkp+1gKM
	je3bYQQQetcjPyq0UO+C/U+WL+v55tUVsAFofkc+L1/ngrg6zJnoBjYRHJI24j6zgEgiKkDonBg3B
	KDlL3MGwi5I1kwuna+jNTqKb+XC4WS3j65/7/RdqOKcTU4imD0SZ+6nn15sFBQ+uGfDYwTIbBHrHb
	YKhX5tLA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhtZT-00000001Edk-2GxS;
	Sun, 27 Dec 2026 19:06:19 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhtZS-00000001Edc-1rT2
	for linux-arm-kernel@lists.infradead.org;
	Sun, 27 Dec 2026 19:06:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 88D3760DF3;
	Sun, 27 Dec 2026 19:06:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E33221F000D9;
	Sun, 27 Dec 2026 19:06:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798398377;
	bh=SpVJPB3YIcG31qfLzbfgFpGGw6NcimVn4+xAkyUPSak=;
	h=From:To:Cc:Subject:Date;
	b=khKMendZrwzPkorKwxMjiefYX+F1WVwWSKHRlhOJ/Cg3bHjHfBJxJbIBwxOUG1mAt
	 BoR/rAavJqwmhr4ai2UOp5SqAy3VqkeKKYeu56ylD5Y7cfHPKHuTrK7fDZq2Rsgpu7
	 7KRTTi9newaUaV/v7V41yEwl2X7vkQuRMnt96I16Xt6mQ0yb65HwgNTuYDqEzFo1eJ
	 uc9bl3ROxSKq2LiIo/OKHuMscndL1onT1LhE6kOH07dusThnb4NIvztcMe+nmzMlpN
	 Dp2JLXblinuzixysIWrjoXDTXVlhN/I8vihGZTEUBGBSUktXbs9Ytrs087XTFooDap
	 dSfaJUfDuVELQ==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	linux-arm-kernel@lists.infradead.org,
	Eric Biggers <ebiggers@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH] crypto: arm/ghash-ce - Disable on big-endian kernels
Date: Sun, 27 Dec 2026 11:05:59 -0800
Message-ID: <20261227190600.38497-1-ebiggers@kernel.org>
X-Mailer: git-send-email 2.98.0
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

arch/arm/crypto/ghash-ce-core.S has two big-endian bugs:

- gcm_aes_setkey() expands the AES round keys as CPU-endian u32 words,
  whereas aes_encrypt loads them using vld1.8 rather than vld1.32.  On
  big-endian kernels this loads each round key word with its bytes
  reversed and produces wrong AES-GCM output.

- ghash_update loads the optional head block using vld1.64 rather than
  vld1.8 before unconditionally running vrev64.8 on it.  On big-endian
  kernels, the two byte-swaps cancel out and produce wrong GHASH output
  whenever a head block is passed.  This affects split AAD in AES-GCM,
  and in older kernels it also affects standalone GHASH.

For stable backports, just disable CRYPTO_GHASH_ARM_CE on big-endian
kernels so that a working implementation is used instead.  A later
commit migrating this code into lib/crypto/ will fix this to be
endian-independent.

Fixes: b575b5a1e625 ("ARM: 9286/1: crypto: Implement fused AES-CTR/GHASH version of GCM")
Cc: stable@vger.kernel.org
Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---

This commit is targeting libcrypto-fixes

 arch/arm/crypto/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/crypto/Kconfig b/arch/arm/crypto/Kconfig
index f884b8b2fd933..b3819016b8b45 100644
--- a/arch/arm/crypto/Kconfig
+++ b/arch/arm/crypto/Kconfig
@@ -4,7 +4,7 @@ menu "Accelerated Cryptographic Algorithms for CPU (arm)"
 
 config CRYPTO_GHASH_ARM_CE
 	tristate "AEAD cipher: AES in GCM mode (ARMv8 Crypto Extensions)"
-	depends on KERNEL_MODE_NEON
+	depends on KERNEL_MODE_NEON && !CPU_BIG_ENDIAN
 	select CRYPTO_AEAD
 	select CRYPTO_LIB_AES
 	select CRYPTO_LIB_GF128MUL

base-commit: a79bf1f88dfcc4669a7b8c8dd1dcf354deda32bc
-- 
2.98.0


