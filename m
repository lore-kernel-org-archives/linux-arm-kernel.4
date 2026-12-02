Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E882060A260D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:08:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sadMsh+Y;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=MzU/T0B3;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cox0/4Am
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=X8JeDzhJHnWOhoqjF2za0cnIeBJ1CpXJloLBRIoPMTc=; b=sadMsh+Y6/OFEG
	aufoT1l9NuE3u5RZQi+iiXkEzyXxZbuvuJQ3mZu5A0pbWaaXxjiS5ZXilO6QqMYA+cEhJUqHiYNK0
	Yhs8udKtbYocgrqtwL6MDWhl22LfIASq0Wf1sA0BhNqCJinNNstikYXPAlfNCF/xONc7Cr8PIxpCr
	Pz89V+479d9N6aoWp8UdO0WS6/wclttcE3hJmqgENNGH/Zz8rQPvVZjnA1n8tNHkXFcHhJRESSWJP
	QlemBxsZ6jUBh+Hz+hUbR++hDPO8aeYK4vSHqIX/iY2AbH921HAbGVB95p07kGmYh2vfQDb0wQ0YL
	lIkWREP0ZZKwIJ82MzHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhFZ-0000000B0zu-2ekc;
	Wed, 02 Dec 2026 10:07:45 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhFX-0000000B0ul-3yZu
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 02 Dec 2026 10:07:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=X8JeDzhJHnWOhoqjF2za0cnIeBJ1CpXJloLBRIoPMTc=; b=MzU/T0B3kqgrqBGbhRY1YIdote
	sjSyZj2sGcfO3Vs+HDqabDjqzmzDFtR9kX1GLSYzABqjiz60Zhq7iNOjKqE2bWh4jMxeMGRB7lcIl
	1hxXR88byRsGzhSQ5kGbgs+R5mKfmIDjM0BjoDG+dwxNkfUZIitKrkE/3DNStdKcmC9mL5FH4l9Vq
	zTWN+z2Es1YWwAx2CUDfmaEiePrkxszVXoYaGK/CJkBa32j3Rmd76bdKbhNPHuC+NIpPBJ/ehFXAH
	pu2xkkUbVG6ygwjj78s+UA11w5dW97Y3rztBmr6g151vMsXbt5IolFub8awXrQjC2nMdsIVpKzDX3
	9N3f/SnQ==;
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhFR-0000000C89n-3xJH
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:07:40 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so9822623f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 02:07:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206056; x=1796810856; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X8JeDzhJHnWOhoqjF2za0cnIeBJ1CpXJloLBRIoPMTc=;
        b=Cox0/4Am/dIIALt6rEpxEUnSki/eAGshG9UcRQu04FtI9s3Wv0EKYix95SJ7K/Ygww
         TQ4f58ApTE4MtcH0YxPqEZm/fvcs0FcNq953TYnWH3+OaFwCxHtSK/zw494U/zUj01pW
         mZIC++fA7B5hh2aZWcRm2dfq95Lbx9nn9lOkC63a5pUtBb2SnKPVSp66yw4DBWOWQcNt
         CmlXN+EurYgWFLagHYv2ImvlTWQNZEggPN9fk3GBYFv4E/G4Tld1HVbXiA0t2BChC6UC
         Nu5VQ//TDa9+7bK4ZzYbPdTjf/Dzadnj3jIocd9LHHfmTP+UarJhlGNdc58L/jcJF5E0
         XiYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206056; x=1796810856;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X8JeDzhJHnWOhoqjF2za0cnIeBJ1CpXJloLBRIoPMTc=;
        b=Y0FFwblkden1dV25T42ZfIjhhgwxy87Ya0GEWWPiXEcsudETLdVXXHaR9qzf/e1vf5
         mgfAIhM60jA18m6DLwO1h8jGW0qz+6FDAwBrynBdetJ2TBPj8CU63fO4/yIpccg9fKYL
         X3twim8zIJt0YTs37O25fk0WFGtV43Tyst6pvVx3CyYwtF3OG8ecR9Ji6RaGawoMi6Vi
         CnbmVAvS6wEYfSFLf/6v3+ZdcDYuvs1xPeATaauSrOBQvBF2hirNUXpx/bBJ/kYfi9eD
         EeLjL/O2r1fhJG2Jv/LEL3L5fRGhBT6bf6ILQqCyk8FIMziLNy7Yo0DVZYBhVp0cP3xp
         rIeQ==
X-Forwarded-Encrypted: i=1; AL+hErEsh8fwBOvW++F1WnPH217WM+UNQBWcyyuZUt1JZTNOAPZf+Exk6O9ucsYvzz1XMwAhTkGE97SF2CZoFOPms936@lists.infradead.org
X-Gm-Message-State: APuU4Z++WMNyUEjtI37SoQ1LuKZY91DGAJHhVbesXijP3P3h2dfcKlDW
	8sL7hH9LHJTfuqLpWItf6l7x9uSmZyOQblHyDeJWOHlN0tq4VWsU0rUv
X-Gm-Gg: AZFdTZdb9w28B0DOsLtKCo+MrdrD/VPZn+YAf/uLJZKVB9J96HqBoipVlY5W5tZiGkJ
	/oV9h0o6fDHX8XfwXoCipIOFIzuVRPSUMOpDKVjv5v2wMsokbn7UiFTM0q6w8r7sWk/e+GWo6mX
	iFXgQBe4e4kYiCsJbeVSiOQ8JVohc8Gl3C5H+BLT71VPSUTfk3T8Mhoef7RbrcD9Er4zY0GUHgA
	vdsGXisehslFk9RKpvQUWZbTRAQVra6zZZxFykhqfImj4rNeQdlaV3PJ+3A24dowJNF3xJWqNl+
	eFOAJIVf0RClVnrtUYUZu3t1rmiSygx1QVyhM/3CbQdwykQzv3t2L51I6nsie+dGZJlPxfjNZ2n
	N+FN8m8WNMPE3aAOW7A0h4mRNProeIId/eL0nXMowwOPgZ6ye0xie2gD4bONwD7F5PnCTWbG4Ri
	k1qyRVSjK82O4ijIc11FouSm77LZN06zqNkd4beP7aNtc+qHvi0cqqxKoBnnm5BVCB2S18bIW+A
	raYhiHxyufGD1UuQ7TFTwNF1sNaO5UHgivO8MrUUDOd71bEQeN9x9FRgiMXkZO0zCMviNeM00zs
	1MxSMTNKwolvyjpBE0y5ce/RS4pDWv/TUVEUHr/JsvrI/A==
X-Received: by 2002:a05:6000:420b:b0:4a7:518f:bec2 with SMTP id ffacd0b85a97d-4abb2ce47d7mr78270265f8f.28.1796206055812;
        Wed, 02 Dec 2026 02:07:35 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:35 -0800 (PST)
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
Subject: [PATCH v15 07/35] crypto: amlogic - Move get_engine_number()
Date: Wed,  2 Dec 2026 11:06:46 +0100
Message-ID: <20261202100714.115460-8-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202100714.115460-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_100738_381794_F1C4482D 
X-CRM114-Status: GOOD (  13.18  )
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

Move get_engine_number() function from cipher.c to core.c

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-cipher.c | 9 ++-------
 drivers/crypto/amlogic/amlogic-gxl-core.c   | 5 +++++
 drivers/crypto/amlogic/amlogic-gxl.h        | 2 ++
 3 files changed, 9 insertions(+), 7 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-cipher.c b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
index 62aa82e1cb5d..f6c13d8fcb47 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-cipher.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
@@ -17,11 +17,6 @@
 #include <crypto/internal/skcipher.h>
 #include "amlogic-gxl.h"
 
-static int get_engine_number(struct meson_dev *mc)
-{
-	return atomic_inc_return(&mc->flow) % mc->flow_cnt;
-}
-
 static bool meson_cipher_need_fallback(struct skcipher_request *areq)
 {
 	struct scatterlist *src_sg = areq->src;
@@ -297,7 +292,7 @@ int meson_skdecrypt(struct skcipher_request *areq)
 	rctx->op_dir = MESON_DECRYPT;
 	if (meson_cipher_need_fallback(areq))
 		return meson_cipher_do_fallback(areq);
-	e = get_engine_number(op->mc);
+	e = meson_get_engine_number(op->mc);
 	engine = op->mc->chanlist[e].engine;
 	rctx->flow = e;
 
@@ -315,7 +310,7 @@ int meson_skencrypt(struct skcipher_request *areq)
 	rctx->op_dir = MESON_ENCRYPT;
 	if (meson_cipher_need_fallback(areq))
 		return meson_cipher_do_fallback(areq);
-	e = get_engine_number(op->mc);
+	e = meson_get_engine_number(op->mc);
 	engine = op->mc->chanlist[e].engine;
 	rctx->flow = e;
 
diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index b972df44e8b5..58d56f352dd6 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -22,6 +22,11 @@
 
 #include "amlogic-gxl.h"
 
+int meson_get_engine_number(struct meson_dev *mc)
+{
+	return atomic_inc_return(&mc->flow) % mc->flow_cnt;
+}
+
 void meson_dma_start(struct meson_dev *mc, int flow)
 {
 	u32 offset = (mc->pdata->descs_reg + flow) << 2;
diff --git a/drivers/crypto/amlogic/amlogic-gxl.h b/drivers/crypto/amlogic/amlogic-gxl.h
index 64f2f0e63f12..e14cd5021add 100644
--- a/drivers/crypto/amlogic/amlogic-gxl.h
+++ b/drivers/crypto/amlogic/amlogic-gxl.h
@@ -159,6 +159,8 @@ struct meson_alg_template {
 #endif
 };
 
+int meson_get_engine_number(struct meson_dev *mc);
+
 void meson_dma_start(struct meson_dev *mc, int flow);
 
 int meson_aes_setkey(struct crypto_skcipher *tfm, const u8 *key,
-- 
2.47.3


