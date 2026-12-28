Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3BA7606A335
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 22:22:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zS9rSszt;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y6Bs2W3G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0yeuT+2/OecwWkrd/ku+HsvdYCuEV/PkaiNt78Ll/UU=; b=zS9rSsztAzAOqy
	Po9J1rASEUBIVYZByWkOPNbK9PVJLLT0ta9O9YRL1ewU4xCxkDjAXXjY6whvqNX5mxnZxOfblVMSC
	4YYz82ELwe6/CsRbnk7/9Qk9E+lnOwBSxepnI6YmllSCh52S8KO5u8ZSdji5SewB85x1ezS6dHhZ0
	XKMojvqZfzt6n5/0BdfTd23q+3Eul7fbJ6QpngkThMqsbi5KTCV6TRFJuq1YKAuFjMrHLNwwqQsEH
	635LiPCFVN3KBReJZxLawS0dFck65BpR5JEa53D4W7Owfd7pWPiWrUeLgofYUMlAl3Qxkk1+mIlD0
	BYLCJNvze14NXFUi0OhQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiJ6u-000000030Th-2c7m;
	Mon, 28 Dec 2026 22:22:32 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiJ6d-000000030JS-0rHB
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 22:22:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 71FDB40670;
	Mon, 28 Dec 2026 22:22:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E82F51F000D9;
	Mon, 28 Dec 2026 22:22:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496534;
	bh=0yeuT+2/OecwWkrd/ku+HsvdYCuEV/PkaiNt78Ll/UU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Y6Bs2W3GscXM1kpX0rO8PSGoJAG1IoAH8FXTMjICMENHkAUAdW6rKoW9bTDGIHCl2
	 TMhAhHORtYuxMtzJoC+lnIPc/+WTh0DGhc285hR1AcGsAmuYuUxDyJxrsGd+Zs3BmH
	 GKEFE5H155zEsKizkoC6GVo4ateJxm97/2eNSIkLmOnvOYNjTLNQbNIjdj1GTSo9Xc
	 xk5dakob2yaKRcf8/vMq2sBkvJ3C48Ks15QikO02OwAYnq4I283G9vM1zcF2BP/9wz
	 EWls0sHckQ/2cblbnWrN1aIAw3mPujR3qioxe/OS0ro+qMlCBlsEQ6TRf3csGczHx/
	 TrS6fa32ENbIA==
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
	Eric Biggers <ebiggers@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH 02/40] crypto: arm/ghash-ce - Disable on big-endian kernels
Date: Mon, 28 Dec 2026 14:21:05 -0800
Message-ID: <20261228222145.1157409-3-ebiggers@kernel.org>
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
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
-- 
2.98.0


