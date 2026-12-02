Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F15A5606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:27:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ECh7Rsnm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=bN3EiQJG;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oCGUjmpx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8caqw5VOHObHa9i6jaNTfn3l3k3FsQZTUOVIpve7oUM=; b=ECh7RsnmPXnWMA
	CRvEt0EAwD0AgmPVt1xzPBa+2/xKrEXL2+qqrMTfcPG4q5g0NNRWY9VlOfQULAGAR/q3IXPGwWgT4
	JXfU2yQ/0TWjk8NqEfqJKgCAlNXgtp57BVVJd3gC7WB2zS9FKq2UG+1yCVTyP/LrBzeCsSznd9QAz
	inHqpVKLbj4WbM4pcL4FapN1ReA4K7r1rrJAYECNjLPLCYtTuhxQg9pGIJsuQSJUpRFrOboiFloNm
	pruG1YTF/bV/LTfipRD2PobkQOO2+t8NdHKsBSQqjDjNVf05gWkZHQeNxAgAQEFn8NngR7d9STO17
	JMURc9OIApTbzPravzzg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhG1-0000000B1wN-2dW6;
	Wed, 02 Dec 2026 10:08:13 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhFx-0000000B1ms-3hNa
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 02 Dec 2026 10:08:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=8caqw5VOHObHa9i6jaNTfn3l3k3FsQZTUOVIpve7oUM=; b=bN3EiQJGtGxHgzfep4dRz+T2dq
	iaCHT+zCF7Kee1dXcqZ26xuWDufmWD5KkDJdOrCT8gGSWHCJoAMLdfpjdwwPYblOWK6fnNcUkbzOW
	wjaCISxF6CG2NGXPgfgyc2bhBBnHImgbdUBj5L81bA0gPSIGsTUnNqApG+Df8P/lacltYxd1ihFMd
	HjZnqAihyrfPU3gaSX4XB4Ffr9hLfYItC0CYIZ23zs+Y6Jj/nUjjPulRh2xmGMltlkzGGtMj1uc8U
	Lu6O6y4SMmFnnrs4E+QFeKn9nX6b3GDA1qBQhMIyDuHofpPyH6O3KwQ9+cJ2xk7nbnJqqLJTcuhgp
	VmSYo3bw==;
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhFX-0000000C8CL-1D7J
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:08:02 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so119640255e9.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 02:07:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206061; x=1796810861; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8caqw5VOHObHa9i6jaNTfn3l3k3FsQZTUOVIpve7oUM=;
        b=oCGUjmpxPYXnsY+cKAAUhayAYvyNMoZU/OOBRCe5e63SGdmz9hWyxAt3T9neRZgq+L
         pUCcw68zyDFUV8OWE0dwVJL+BXqpNHKSfiiPE85CVEJYUNokcLz6bFDXYPv7azOqshbt
         Ffd6C7UiVFjYdTzJIRfnP81k6R291ieT16gBGQswgE54y0k4cW8Vz/6v6orOC4SKmuEv
         TKVzb2mYBgePTSxZAWZQUdw8xNOZ+9OljqpejURTPzRar+bMpRa4clJKBmFqtKFtLqhy
         0LUOcccyGvrmkHjRZnw+V+W1HQqx6w2NiYlUD4T9ZP5WhpPv4xdSX+HG1AimDc3yRJAQ
         +QnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206061; x=1796810861;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8caqw5VOHObHa9i6jaNTfn3l3k3FsQZTUOVIpve7oUM=;
        b=H8h7MXV+Esb7chhjBJwIa203/4HvJsUV/yT11r3vDGkjeu4Tunk9qQI8uw6XrUKsBn
         jVufdEh3qCGquEMgyLBIZQJ0IKAYmMLtfjG+DkRXUghba/us+gKtn5IKft/kHi4lMior
         HcjL28n7ftjDhDBRlbTw4fhTeLgHIX1YvzUZiAZDtrc9Ezrcu2/NiApbDqa8bCBMaESf
         xOMjJ9nRqQVHCVOyeD0Ca/bI7YyW8tXlb3O+G8bTXOlQj4P0wEjHwn8sHeki+vD1Sp2v
         pbdVLj2QEHLBfKlIHf3SBM/qiIvuza+uBw83mxa7wTbxc6ZdY6DcnGUzuiOuiqwPLAyp
         sjYg==
X-Forwarded-Encrypted: i=1; AL+hErHayysgiwNfWCjH5Woer7iW7k1lrlhP3gqAdTGx2RSENzS6n/bJokbBNOTm3/tfU2l3NSvFTPBdbeOr2up992xU@lists.infradead.org
X-Gm-Message-State: APuU4Z8ns9663oWIle1lW3vCTmOCe7AedqxUIuABm/vE+5utTVraYDX8
	Dz72cKFfXCILC2hnQG5RH79Gbd89jqo6TqRT4sDr8scn5FjKT/tV8Czo
X-Gm-Gg: AZFdTZekkWW/DVqQPlE73JPniU9oO/NXGfe3Ea4mClaRSr1G9Yyt3Wlm7xOZge3cGLr
	Hp0CMyUiPxMpzqad4O6Tys/ZLyslFdRJM4utrfzYesJ2LCEh5BqYKv8QTT69ICgBS/YfNAEoyBY
	qebQLxM0whFTiwOb1t7hO7Te7PKhQeEZS6eqhcjBRo079BasOZcNYMpMyglLF0ys81CopOz3UUH
	5lukJgx/+2jeGnK4OS+LQC17KDErDndQYeOzBPvIiFACLqRTEez/E3XxU4+IRtU6l/UM+AqJf7k
	E8Ewz6JE/WBGjz9G9iT7TnzRLogOfIS294w+Zgup9xVuvHJT7oUXAEjkoV383Z0qi4lUuTveW8Z
	r9JiG/1KMXd8Psnt5di5lRzppZBaS330E7nv4ccFsKLfQQwdkcRIEEs6LMlhccrwPOmGIu7kc2C
	BYxLZvwrIyw7q6EHRnXJVL48I7jQFbGmmKbPcwYDQL9PNGDZqSp9vxsz6RmXWFZ/O6oPcKLio4A
	FuFyWPkB6T3z8Gs+jdH6Mlmff+bkNACp6yh9QJJNrK/9hgr9EZmGPfwxGAo7uzektspeP2ZfxOH
	zjc/0M6jlDpa++fBD5k6OZHrKjkSfRbEDHJJ3gDi9trN6A==
X-Received: by 2002:a05:600c:4f15:b0:4bb:6861:657d with SMTP id 5b1f17b1804b1-4bb88923954mr933681195e9.21.1796206060766;
        Wed, 02 Dec 2026 02:07:40 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:40 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Corentin Labbe <clabbe@baylibre.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alexey Romanov <romanov.alexey2000@gmail.com>,
	Jose Nieto <jnieto.alaber@gmail.com>
Subject: [PATCH v15 10/35] crypto: amlogic - Cleanup defines
Date: Wed,  2 Dec 2026 11:06:49 +0100
Message-ID: <20261202100714.115460-11-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202100714.115460-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_100743_705831_94C78DF1 
X-CRM114-Status: GOOD (  16.00  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alexey Romanov <romanov.alexey2000@gmail.com>

It is bad to use hardcoded values directly in the code.

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-cipher.c | 24 ++++++++++-----------
 drivers/crypto/amlogic/amlogic-gxl.h        | 16 ++++++++------
 2 files changed, 21 insertions(+), 19 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-cipher.c b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
index 00d3247ebea1..c17ce5cc70a8 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-cipher.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
@@ -141,8 +141,8 @@ static int meson_cipher(struct skcipher_request *areq)
 						 ivsize, 0);
 		}
 	}
-	if (keyivlen == 24)
-		keyivlen = 32;
+	if (keyivlen == AES_KEYSIZE_192)
+		keyivlen = AES_MAX_KEY_SIZE;
 
 	phykeyiv = dma_map_single(mc->dev, bkeyiv, keyivlen,
 				  DMA_TO_DEVICE);
@@ -161,7 +161,7 @@ static int meson_cipher(struct skcipher_request *areq)
 		todo = min(keyivlen - eat, 16u);
 		desc->t_src = cpu_to_le32(phykeyiv + i * 16);
 		desc->t_dst = cpu_to_le32(i * 16);
-		v = (MODE_KEY << 20) | DESC_OWN | 16;
+		v = DESC_MODE_KEY | DESC_OWN | 16;
 		desc->t_status = cpu_to_le32(v);
 
 		eat += todo;
@@ -214,7 +214,7 @@ static int meson_cipher(struct skcipher_request *areq)
 		desc->t_src = cpu_to_le32(sg_dma_address(src_sg));
 		desc->t_dst = cpu_to_le32(sg_dma_address(dst_sg));
 		todo = min(len, sg_dma_len(src_sg));
-		v = (op->keymode << 20) | DESC_OWN | todo | (algt->blockmode << 26);
+		v = op->keymode | DESC_OWN | todo | algt->blockmode;
 		if (rctx->op_dir)
 			v |= DESC_ENCRYPTION;
 		len -= todo;
@@ -363,14 +363,14 @@ static int meson_aes_setkey(struct crypto_skcipher *tfm, const u8 *key,
 	struct meson_dev *mc = op->mc;
 
 	switch (keylen) {
-	case 128 / 8:
-		op->keymode = MODE_AES_128;
+	case AES_KEYSIZE_128:
+		op->keymode = DESC_MODE_AES_128;
 		break;
-	case 192 / 8:
-		op->keymode = MODE_AES_192;
+	case AES_KEYSIZE_192:
+		op->keymode = DESC_MODE_AES_192;
 		break;
-	case 256 / 8:
-		op->keymode = MODE_AES_256;
+	case AES_KEYSIZE_256:
+		op->keymode = DESC_MODE_AES_256;
 		break;
 	default:
 		dev_dbg(mc->dev, "ERROR: Invalid keylen %u\n", keylen);
@@ -388,7 +388,7 @@ static int meson_aes_setkey(struct crypto_skcipher *tfm, const u8 *key,
 static struct meson_alg_template algs[] = {
 {
 	.type = CRYPTO_ALG_TYPE_SKCIPHER,
-	.blockmode = MESON_OPMODE_CBC,
+	.blockmode = DESC_OPMODE_CBC,
 	.alg.skcipher.base = {
 		.base = {
 			.cra_name = "cbc(aes)",
@@ -417,7 +417,7 @@ static struct meson_alg_template algs[] = {
 },
 {
 	.type = CRYPTO_ALG_TYPE_SKCIPHER,
-	.blockmode = MESON_OPMODE_ECB,
+	.blockmode = DESC_OPMODE_ECB,
 	.alg.skcipher.base = {
 		.base = {
 			.cra_name = "ecb(aes)",
diff --git a/drivers/crypto/amlogic/amlogic-gxl.h b/drivers/crypto/amlogic/amlogic-gxl.h
index 608ce75f027a..15b4335942d5 100644
--- a/drivers/crypto/amlogic/amlogic-gxl.h
+++ b/drivers/crypto/amlogic/amlogic-gxl.h
@@ -11,19 +11,21 @@
 #include <linux/crypto.h>
 #include <linux/scatterlist.h>
 
-#define MODE_KEY 1
-#define MODE_AES_128 0x8
-#define MODE_AES_192 0x9
-#define MODE_AES_256 0xa
-
 #define MESON_DECRYPT 0
 #define MESON_ENCRYPT 1
 
-#define MESON_OPMODE_ECB 0
-#define MESON_OPMODE_CBC 1
+#define DESC_MODE_KEY (0x1 << 20)
+#define DESC_MODE_AES_128 (0x8 << 20)
+#define DESC_MODE_AES_192 (0x9 << 20)
+#define DESC_MODE_AES_256 (0xa << 20)
 
 #define MAXDESC 64
 
+#define DESC_OPMODE_ECB (0 << 26)
+#define DESC_OPMODE_CBC (1 << 26)
+
+#define DESC_MAXLEN GENMASK(16, 0)
+
 #define DESC_LAST BIT(18)
 #define DESC_ENCRYPTION BIT(28)
 #define DESC_OWN BIT(31)
-- 
2.47.3


