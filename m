Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C0AA606A6B4
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:08:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0HIxJNcz;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fc02v0Tl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6o5PkBcDr5mo9vn6AHRcwo7DgEVc20BXfKxW4pDcM60=; b=0HIxJNczfDYxFl
	qLGW27PjETfUvbYis3Tl0AdL2OoDwYEDQySgfBBOTvm2SllzkbfLjjswOc+UwZcIhyF0fuRG8ONlf
	4aIvodu4AIEk2WVDCZBxEDwFPjXH/GYjnjujPhMEsaN8jzngUCOpVhylPCbfTo5npSMKG832T621W
	LvVYGRFKg9YH85EByJxY2GX+FL/pXwnw5P+Kh90L2z9xydiAnXEQb8ovUx9gVvt4qR9yogbIlabdB
	i8jL5b5KXHD1RGp47O3zQZTgFdpFZt2NnTOZGF9qPWEn7yle9md4PGiW3BmMH+suvakZpA8GU0PMT
	KAwh2UZO6I+MZPI6URFA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhFv-0000000B1j1-1ScR;
	Wed, 02 Dec 2026 10:08:07 +0000
Received: from mail-wr1-f54.google.com ([209.85.221.54])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhFn-0000000B1P7-2GYE
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:08:01 +0000
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso11255779f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 02:07:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206077; x=1796810877; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6o5PkBcDr5mo9vn6AHRcwo7DgEVc20BXfKxW4pDcM60=;
        b=Fc02v0Tla4klLfskcJjjic6O21A031pNaaZ63t7tWSLcp+PDur+u0BSIjVSEH8fjQN
         IwVpTpz9abcroOsPIjU+St+46NnfS/Xuxk0BI3m8MBKXrs+vZRiVb81QI9Iz0m9viigv
         1c5A2IWmPEuYNp82QeoOIpNyj0u7wl+nVY3Kbo9Vm9tWlXjeXTC176dQKPvjzfSc1nH4
         vt7gBh7S23eLLTxzMkWOBgnNL3euXOq2pjC2Xmww3y4uux8K0IygENta98oUjLM78RGj
         N0WFOpjokUn6pnQkOMVcDjVokFm4splzEXtyIMsJg9t5IIDO5Pl2qhyzIQ9FCOugSLER
         QRSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206077; x=1796810877;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6o5PkBcDr5mo9vn6AHRcwo7DgEVc20BXfKxW4pDcM60=;
        b=pxdlRljWKPTzpe0F2uDcgrsc0+lzbhvcmoq6Pzgk2kGUpiz7kgyAzQXNbbjKd0z7Y4
         6rEhmekA+4WLI4tXXqCvdkSh5sX0q47+qTfJ5beaG/0YBJ1qGu+iyFBECaZEolac+AZ4
         7VOMJnobB2OVxeoQqLLpghJ9mthrrhk3TCFQTOluJFR9EmdfevXDuG/xRGUBYUJYHZ2x
         yb02QwWQ3i69Lf1Alxs7Co2iE9cpf1HYQ5NWd0MOnhSdpSiBDfzMVqA7aqfvuRCWGcXF
         S+FPt52bwLiTZcd2qjau5WJaq/xNhX/rIch8X98oJ0rFUU+c/yRmMjSykocghbD5cln+
         4uRw==
X-Forwarded-Encrypted: i=1; AL+hErHwFf02DGdJLa5sXt02ino7vM5xLzpDW5EiNzeGhG4U4n2K+5TMvSlLHAAjJmmIihfq1zTBQVqK+LJrGqxHXnkR@lists.infradead.org
X-Gm-Message-State: APuU4Z+ocPAcAM21FfoPzTGoYZeYOoG9kz0js2uf/XqUoRlTh0OMFcHb
	RVZjThDSSb87Zor+0SAc1c2Bkkn4HkKk6izr3ILYk6rKc0HsM9d3isbo
X-Gm-Gg: AZFdTZdsOuCRBPBQGBnFF7RZszPQhW0Juo6sHGNNTzlZ6DsczcuCb7EtHHiEeyQVEKJ
	CYadwqAvJelksCwDTLMnhD8RBf3gJvbkxq6mq+O8T5dc/y8R136MVfnj0ZawB7Y5qOvXgrZMlgI
	Ll3Ca4Oa32yuhlgf8Fr3xZ5EUMOOfGgBV6Tw4wXPNAvCNl6KaDCkXtwe1axBM1K76KzE6MgRkJC
	ezou/w1Pp4utf1dUHGd5jBOGe54EWAEdi1g4xFhhpxJ2K4YnjBps5PTqdM2vfqlqC0Zee6aiSE9
	fFbkuHnSGgVSPwZrFoWSfW6Zo7vmJbL0A//uucLTbGwaHJ7NdAKWWSdlOgc7Pbr60wZT8vQ0NRi
	XSuZCvzplQXtXy2jmmNvmX5d+dMvBXme74/EBVXNS/DrdhjpSgMW3rz5fxgI2y4kV+pusNE24RM
	OH21Y8gnPA3o0t6l6AOSxNnt8jXuE1N9MnlQv8/MXklBj2cpOtM9S3yojPz5Bn4ixd842q0BGWD
	d6FpallsMccTkw28GjM1muMB2+jVllMl/YitUKtw3yt4rM4BgqQ352UnYXVw31dt9/DA9EMLyJD
	kJasxcmtYgeu4ipL1/Hd85IG5pL1EiYMoiWCI19u9DK3gw==
X-Received: by 2002:a05:6000:2887:b0:4b3:e5d7:215a with SMTP id ffacd0b85a97d-4b3e5d72317mr63392472f8f.24.1796206076867;
        Wed, 02 Dec 2026 02:07:56 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:55 -0800 (PST)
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
	Jose Nieto <jnieto.alaber@gmail.com>
Subject: [PATCH v15 18/35] crypto: amlogic: g12: drop CRYPTO_ALG_ALLOCATES_MEMORY
Date: Wed,  2 Dec 2026 11:06:57 +0100
Message-ID: <20261202100714.115460-19-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202100714.115460-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_020759_714238_4CE5BC4A 
X-CRM114-Status: GOOD (  13.12  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The driver queues requests to a crypto_engine kthread and does not
allocate memory per request, so CRYPTO_ALG_ALLOCATES_MEMORY is stale.

dm-crypt allocates its skcipher with a mask that excludes
implementations carrying CRYPTO_ALG_ALLOCATES_MEMORY, which prevented
the hardware cipher from being selected.  Dropping the flag lets
dm-crypt bind to the engine.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-cipher.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-cipher.c b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
index 6070ee6b488e..72892fdcd55d 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-cipher.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
@@ -498,7 +498,7 @@ static struct meson_alg_template algs[] = {
 			.cra_priority = 400,
 			.cra_blocksize = AES_BLOCK_SIZE,
 			.cra_flags = CRYPTO_ALG_TYPE_SKCIPHER |
-				CRYPTO_ALG_ASYNC | CRYPTO_ALG_ALLOCATES_MEMORY |
+				CRYPTO_ALG_ASYNC |
 				CRYPTO_ALG_NEED_FALLBACK,
 			.cra_module = THIS_MODULE,
 			.cra_alignmask = 0xf,
@@ -526,7 +526,7 @@ static struct meson_alg_template algs[] = {
 			.cra_priority = 400,
 			.cra_blocksize = AES_BLOCK_SIZE,
 			.cra_flags = CRYPTO_ALG_TYPE_SKCIPHER |
-				CRYPTO_ALG_ASYNC | CRYPTO_ALG_ALLOCATES_MEMORY |
+				CRYPTO_ALG_ASYNC |
 				CRYPTO_ALG_NEED_FALLBACK,
 			.cra_module = THIS_MODULE,
 			.cra_alignmask = 0xf,
-- 
2.47.3


