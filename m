Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40691606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 22:23:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3uQxR84c;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jHs/x3bD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RtzWTy2tNtfpXhSB3GPpKjFPTa6n5LuNHOQu1rOq04s=; b=3uQxR84cPRcZ/f
	jcmPxBPC3Tdo5uUW+w+79PHvUaMYphUXTw99Ta2+3fFVVJAWgX0svsK//ZD07gqmhfTeU+l5UCkmM
	MvjYWKr1gZjf/IMPN8FPJvplM3ZOAVhAOIr6hgJlYMXz/c46uyZLq9vQlSk8RL4UvuHIwbcMHGGlW
	R/15vaWZiokMuLP1teVr8TTXHehDepztn+SBiJZQ0hs14qaypVe42rYz/DnO4m9TRlkCrTzxf4Mwb
	RSTvxWKpj7DkosX3bp0yV4hxmtlT3q77RIE/92jNDQ8KMjDsQiFvi5o9+AVhvBAomwkKOwF+fewwM
	mxULkRcer+NTwxiH4Zqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiJ7D-0000000318e-3HfO;
	Mon, 28 Dec 2026 22:22:51 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiJ6s-000000030S5-13aH
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 22:22:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F3A2A41B6E;
	Mon, 28 Dec 2026 22:22:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BE871F000DE;
	Mon, 28 Dec 2026 22:22:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496549;
	bh=RtzWTy2tNtfpXhSB3GPpKjFPTa6n5LuNHOQu1rOq04s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jHs/x3bDH1yxMSxEbuhmEPodLGjqSPnZjwBw2FxZ6XBv9E82cSqQrEd8O93MW4rCT
	 qY+nEnIZDdBgN1LcVP5vUvvqNGaTbjt4hLy56gGtF6rmbQumfLHgR3RQZG07lZmSMy
	 9b+z56W3mp6ZOfbWQtN3hsHVj+Rxpzob72hbWLK2wxt+Uu7lUReHeReA6boKHxL9df
	 MGJc9e2wCM5+G5JtAlV/kc4qNig3ELFDdXgKStYIqE6PY691zHbG+sAE0E48oww/Ne
	 S8U2aKFaHldBlHK3OFnV/B/6oYTQsCGPMjBllna6TRlmyFQLy6nqsR3hevvUzwcvdL
	 oy46Po/IDM5zQ==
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
Subject: [PATCH 32/40] lib/crypto: powerpc/aes: Split SPE code into aes-spe.h
Date: Mon, 28 Dec 2026 14:21:35 -0800
Message-ID: <20261228222145.1157409-33-ebiggers@kernel.org>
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

lib/crypto/powerpc/aes.h contains two independent sections:

1. Optimized functions for 32-bit e500 embedded processors with the
   Signal Processing Engine (SPE).  This is legacy / niche code.

2. Optimized functions for 64-bit POWER8 and higher CPUs.  This is the
   code used on modern PowerPC processors.

Move the SPE functions into their own sub-header so that they don't
clutter up aes.h.  No functional change.

Move Markus's copyright to the new file but not IBM's, matching the
original aes-spe-glue.c.  They had both ended up in aes.h only because I
had made it include both implementations earlier.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 lib/crypto/powerpc/aes-spe.h | 69 ++++++++++++++++++++++++++++++++++
 lib/crypto/powerpc/aes.h     | 72 ++----------------------------------
 2 files changed, 73 insertions(+), 68 deletions(-)
 create mode 100644 lib/crypto/powerpc/aes-spe.h

diff --git a/lib/crypto/powerpc/aes-spe.h b/lib/crypto/powerpc/aes-spe.h
new file mode 100644
index 0000000000000..48cd32ca4bd1f
--- /dev/null
+++ b/lib/crypto/powerpc/aes-spe.h
@@ -0,0 +1,69 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) 2015 Markus Stockhausen <stockhausen@collogia.de>
+ * Copyright 2026 Google LLC
+ */
+#include <asm/switch_to.h>
+#include <linux/preempt.h>
+
+EXPORT_SYMBOL_GPL(ppc_expand_key_128);
+EXPORT_SYMBOL_GPL(ppc_expand_key_192);
+EXPORT_SYMBOL_GPL(ppc_expand_key_256);
+EXPORT_SYMBOL_GPL(ppc_generate_decrypt_key);
+EXPORT_SYMBOL_GPL(ppc_encrypt_ecb);
+EXPORT_SYMBOL_GPL(ppc_decrypt_ecb);
+EXPORT_SYMBOL_GPL(ppc_encrypt_cbc);
+EXPORT_SYMBOL_GPL(ppc_decrypt_cbc);
+EXPORT_SYMBOL_GPL(ppc_crypt_ctr);
+EXPORT_SYMBOL_GPL(ppc_encrypt_xts);
+EXPORT_SYMBOL_GPL(ppc_decrypt_xts);
+
+void ppc_encrypt_aes(u8 *out, const u8 *in, const u32 *key_enc, u32 rounds);
+void ppc_decrypt_aes(u8 *out, const u8 *in, const u32 *key_dec, u32 rounds);
+
+static void spe_begin(void)
+{
+	/* disable preemption and save user's SPE registers if required */
+	preempt_disable();
+	enable_kernel_spe();
+}
+
+static void spe_end(void)
+{
+	disable_kernel_spe();
+	/* reenable preemption */
+	preempt_enable();
+}
+
+static void aes_preparekey_arch(union aes_enckey_arch *k,
+				union aes_invkey_arch *inv_k, const u8 *in_key,
+				int key_len, int nrounds)
+{
+	if (key_len == AES_KEYSIZE_128)
+		ppc_expand_key_128(k->spe_enc_key, in_key);
+	else if (key_len == AES_KEYSIZE_192)
+		ppc_expand_key_192(k->spe_enc_key, in_key);
+	else
+		ppc_expand_key_256(k->spe_enc_key, in_key);
+
+	if (inv_k)
+		ppc_generate_decrypt_key(inv_k->spe_dec_key, k->spe_enc_key,
+					 key_len);
+}
+
+static void aes_encrypt_arch(const struct aes_enckey *key,
+			     u8 out[AES_BLOCK_SIZE],
+			     const u8 in[AES_BLOCK_SIZE])
+{
+	spe_begin();
+	ppc_encrypt_aes(out, in, key->k.spe_enc_key, key->nrounds / 2 - 1);
+	spe_end();
+}
+
+static void aes_decrypt_arch(const struct aes_key *key, u8 out[AES_BLOCK_SIZE],
+			     const u8 in[AES_BLOCK_SIZE])
+{
+	spe_begin();
+	ppc_decrypt_aes(out, in, key->inv_k.spe_dec_key, key->nrounds / 2 - 1);
+	spe_end();
+}
diff --git a/lib/crypto/powerpc/aes.h b/lib/crypto/powerpc/aes.h
index 5a36b637e6b96..1e625d4391cb7 100644
--- a/lib/crypto/powerpc/aes.h
+++ b/lib/crypto/powerpc/aes.h
@@ -1,9 +1,12 @@
 /* SPDX-License-Identifier: GPL-2.0-only */
 /*
- * Copyright (c) 2015 Markus Stockhausen <stockhausen@collogia.de>
  * Copyright (C) 2015 International Business Machines Inc.
  * Copyright 2026 Google LLC
  */
+#ifdef CONFIG_SPE
+#include "aes-spe.h"
+#else /* CONFIG_SPE */
+
 #include <asm/simd.h>
 #include <asm/switch_to.h>
 #include <linux/cpufeature.h>
@@ -11,73 +14,6 @@
 #include <linux/preempt.h>
 #include <linux/uaccess.h>
 
-#ifdef CONFIG_SPE
-
-EXPORT_SYMBOL_GPL(ppc_expand_key_128);
-EXPORT_SYMBOL_GPL(ppc_expand_key_192);
-EXPORT_SYMBOL_GPL(ppc_expand_key_256);
-EXPORT_SYMBOL_GPL(ppc_generate_decrypt_key);
-EXPORT_SYMBOL_GPL(ppc_encrypt_ecb);
-EXPORT_SYMBOL_GPL(ppc_decrypt_ecb);
-EXPORT_SYMBOL_GPL(ppc_encrypt_cbc);
-EXPORT_SYMBOL_GPL(ppc_decrypt_cbc);
-EXPORT_SYMBOL_GPL(ppc_crypt_ctr);
-EXPORT_SYMBOL_GPL(ppc_encrypt_xts);
-EXPORT_SYMBOL_GPL(ppc_decrypt_xts);
-
-void ppc_encrypt_aes(u8 *out, const u8 *in, const u32 *key_enc, u32 rounds);
-void ppc_decrypt_aes(u8 *out, const u8 *in, const u32 *key_dec, u32 rounds);
-
-static void spe_begin(void)
-{
-	/* disable preemption and save users SPE registers if required */
-	preempt_disable();
-	enable_kernel_spe();
-}
-
-static void spe_end(void)
-{
-	disable_kernel_spe();
-	/* reenable preemption */
-	preempt_enable();
-}
-
-static void aes_preparekey_arch(union aes_enckey_arch *k,
-				union aes_invkey_arch *inv_k,
-				const u8 *in_key, int key_len, int nrounds)
-{
-	if (key_len == AES_KEYSIZE_128)
-		ppc_expand_key_128(k->spe_enc_key, in_key);
-	else if (key_len == AES_KEYSIZE_192)
-		ppc_expand_key_192(k->spe_enc_key, in_key);
-	else
-		ppc_expand_key_256(k->spe_enc_key, in_key);
-
-	if (inv_k)
-		ppc_generate_decrypt_key(inv_k->spe_dec_key, k->spe_enc_key,
-					 key_len);
-}
-
-static void aes_encrypt_arch(const struct aes_enckey *key,
-			     u8 out[AES_BLOCK_SIZE],
-			     const u8 in[AES_BLOCK_SIZE])
-{
-	spe_begin();
-	ppc_encrypt_aes(out, in, key->k.spe_enc_key, key->nrounds / 2 - 1);
-	spe_end();
-}
-
-static void aes_decrypt_arch(const struct aes_key *key,
-			     u8 out[AES_BLOCK_SIZE],
-			     const u8 in[AES_BLOCK_SIZE])
-{
-	spe_begin();
-	ppc_decrypt_aes(out, in, key->inv_k.spe_dec_key, key->nrounds / 2 - 1);
-	spe_end();
-}
-
-#else /* CONFIG_SPE */
-
 static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_vec_crypto);
 
 EXPORT_SYMBOL_GPL(aes_p8_set_encrypt_key);
-- 
2.98.0


