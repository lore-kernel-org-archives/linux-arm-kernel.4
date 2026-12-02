Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BCB5606A6AB
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:08:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Mq2rHnW3;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OUMV8ZUo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8VDxRfMZCaPn7h3rXa4xolD5lLAcRsQTPWmIK3Fn1SE=; b=Mq2rHnW3oIsnak
	0/hIrQcv7a91B2nKDe1iqBQSG6rs0fBQkkvJ7PbdeSzx011iqN1WXmLooqkhyCcF00YmNxhps+Iwm
	Zfi/YlLSWrYrAshoVKH7Kbm+3NlXCkUAxJ3hwEy0DlSX3wYQk31WIGWaKkbS+Y76fek6P94RKLJhe
	t3F2Tpufc71cjoaou1tR9kNHmVD13E81enQINvnlgeZyw35gKYGatWgs6i9P64aau+6D6/PbxvWmd
	XoVj7xgzEIE38SdAQb/ZpTEmC1DJAmeNy+jCW33tYwcgkfQSaFMIhmRqEYW/bKKjGuiUb7oLPNq/u
	5gKHRHnULtOvhv24vlxQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhFS-0000000B0ll-43YS;
	Wed, 02 Dec 2026 10:07:39 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhFO-0000000B0dt-2YWx
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:07:37 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso1531620f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 02:07:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206053; x=1796810853; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8VDxRfMZCaPn7h3rXa4xolD5lLAcRsQTPWmIK3Fn1SE=;
        b=OUMV8ZUoWvzsr/SWzn5XD+cTu7TTH5ItSI91dz/IPzq+w2+2aJtOIGvfXBCviGugHL
         PQLe4rVVFzTKTdW+42P6I0xb3bSvXk9gk9KOVpNcVbkAVvDrefLUoPpqTSW0jaiwrPEq
         z1fqH8Lo/oH8A+miB/z40PVBxAlwOI0F+SFN0Zem06iPRORCs5IS6AaEukKavu5hTZXV
         oQ7ONTsxV3IsIgEG29iVtuO7IOBf5E2iCJcOkdJhF0SzqOXCMCJIzssMIf330RYYVqqW
         ESenjzLzTuDqOfBeAO7tE1B1dPAn6GN2Jj+ZeTW+rVcnGkGyebOaaN4oXlu1eWES4F9F
         UQNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206053; x=1796810853;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8VDxRfMZCaPn7h3rXa4xolD5lLAcRsQTPWmIK3Fn1SE=;
        b=mSIv++UAfE1qeni4hcyole2Z0jdhwJ9WdD3wGd51hRY5gbnSNJiN9nKy1gyGnBLcXh
         hkiMflHWHywAwRRE34CHzByHS7+y4Ui7L2X5aDaWpLttHyaBxkOztCTfpbOJ8gLlqNaG
         y7SjS5lowD26KjReg++ukMQN+fdFzLK+AWBVAs212U9ZvqtOQI9Ijo6lUeF/URTznBAH
         qiVw0SJjwBlH3UBBhhxWx7vH+eLPbYJ5YvjWsEnlHegPurwFuB8hGH4TV3MRYsOU3jrr
         hKgKITNvM/S14jwzc3QvncBCfTKjXqo6vNeo3f4NW7FlJhgNppM0Cfurs6t7KA82afSa
         pw6w==
X-Forwarded-Encrypted: i=1; AL+hErH5r+YgH7d8mHXxoRVMzZfgAvahDfbyUgnsxwnlFzGr36xnE+aSfsmr9tswnw1Pp2ySkzM8LOhw3J/c+keGkhho@lists.infradead.org
X-Gm-Message-State: APuU4Z8zwgT6AmLZMkBG5/l3wyXOZp8PG+lDOYbuVFl5WBZrSSpMn3lM
	++yo/kn4zrwtmua20hMolCF14BwlJNBHP+gUUB3Y4cR6m9JoMejZYcCf
X-Gm-Gg: AZFdTZfwDywbmcHFh+8dzOmdka1qnROCe1fdYwVGBpmn7JN01AYhKdk1//9DH6f3jZw
	EMcXDJdUfTRscGhYr5lJbiPVVNvVBKE7HwRv6KbcSjjRawHxplKxmFy8IwZTaoAN6tGD1IoPfBD
	PZEzImgg+0yV+vRxEKJB5fb48BJVqfE/eTzME9MvojEBqXXls1UIWRJN5pQ7NSWEadayWvmW1c7
	fGHQe5SVgFX8iNFYIKsQgfyCE4awhOk8HU7xsIdyvlAQcEgbOc4W/kJGTvshuQcTbY2OZ97tAwt
	OuDXPDv4wE0co/fMIi1GXOH4vIaP4ZaGnHSNq4z3P4uLR3+cIz+Yw0U6LGMXWd2Woog/ZNHSVwz
	BKpzNQTDgwnio5FgFsszAqORjDZurbFoPkRwsulRTYW0mYzFi1mnE6+o97s3+F05MNtD4ITsZI8
	jF2SCN3HhQf632Pv7mVtDubd5q5CYV16yjc6ukZnrmsXiHgM7ztAOewdCvwbfvJOvvV9AJ97WLG
	DuR4QVR7MLsQ13h/emam1kxXtk9Rjf7/N23I82ri1rK0K2z9H0ulCWptAr34zLSWPxnPcJF5/Sl
	KWvjBFq9NFbJdlrKPJiQ7sW3d0W0dSuCbEpwCStkAvEntQ==
X-Received: by 2002:a05:6000:4812:b0:491:a219:8506 with SMTP id ffacd0b85a97d-4abb55183dbmr75612140f8f.48.1796206052514;
        Wed, 02 Dec 2026 02:07:32 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:30 -0800 (PST)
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
Subject: [PATCH v15 05/35] crypto: amlogic - Remove clock input
Date: Wed,  2 Dec 2026 11:06:44 +0100
Message-ID: <20261202100714.115460-6-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202100714.115460-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_020734_861564_FC0540C2 
X-CRM114-Status: GOOD (  15.47  )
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

From: Alexey Romanov <romanov.alexey2000@gmail.com>

Amlogic crypto IP, which uses DMA crypto engine,
doesn't take a clock input.

Fixes: 48fe583fe541 ("crypto: amlogic - Add crypto accelerator for amlogic GXL")
Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-core.c | 8 --------
 drivers/crypto/amlogic/amlogic-gxl.h      | 2 --
 2 files changed, 10 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index 24ef7d5a5607..37224d75edfb 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -9,7 +9,6 @@
 
 #include <crypto/engine.h>
 #include <crypto/internal/skcipher.h>
-#include <linux/clk.h>
 #include <linux/dma-mapping.h>
 #include <linux/err.h>
 #include <linux/interrupt.h>
@@ -267,13 +266,6 @@ static int meson_crypto_probe(struct platform_device *pdev)
 	if (IS_ERR(mc->base))
 		return PTR_ERR(mc->base);
 
-	mc->busclk = devm_clk_get_enabled(&pdev->dev, "blkmv");
-	if (IS_ERR(mc->busclk)) {
-		err = PTR_ERR(mc->busclk);
-		dev_err(&pdev->dev, "Cannot get/enable core clock err=%d\n", err);
-		return err;
-	}
-
 	err = meson_allocate_chanlist(mc);
 	if (err)
 		return err;
diff --git a/drivers/crypto/amlogic/amlogic-gxl.h b/drivers/crypto/amlogic/amlogic-gxl.h
index e0bc5c39bf2c..5149dc6e9f60 100644
--- a/drivers/crypto/amlogic/amlogic-gxl.h
+++ b/drivers/crypto/amlogic/amlogic-gxl.h
@@ -91,7 +91,6 @@ struct meson_pdata {
 /*
  * struct meson_dev - main container for all this driver information
  * @base:	base address of amlogic-crypto
- * @busclk:	bus clock for amlogic-crypto
  * @dev:	the platform device
  * @chanlist:	array of all flow
  * @flow:	flow to use in next request
@@ -101,7 +100,6 @@ struct meson_pdata {
  */
 struct meson_dev {
 	void __iomem *base;
-	struct clk *busclk;
 	struct device *dev;
 	const struct meson_pdata *pdata;
 	struct meson_flow *chanlist;
-- 
2.47.3


