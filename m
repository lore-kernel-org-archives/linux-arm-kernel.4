Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D3C8606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 11:37:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yGIRuSKK;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Itv8Pc8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=h1zk98mqcUoAw2+sqvpYDcg3iCyW4wuZtoKEL3CGKC8=; b=yGIRuSKKW+8GKa
	SlnteZwAfwtb3TW5aLaltn/+Zfftb/dGdScEUydME2QhqaIQKWxj7IBvYbvBDj+YPLCd7rkh9LUcC
	abl1W/iSYHAv8hdKB4G9dkTXZiq2L3eLFP9a5eiTkMqV9eHQL3AH86FdOMSSWBLe4L85lC+SKi6nP
	tIN4kL7062wHP+1xzdeAjBwaEdxH6Lg4P6DHmQ5gBNZoS9GLEl3Xd2+6gfJyZg+GV8R/RLJNvsGn2
	bdShtAW+z4lCWPJk0dUqlOpozt1uCbrPfAGP3q2iPpDRdXDt4rnuJeLW8MldLFC2WdpWYSKkblu7x
	kjVkHM3RGpDx25HpaTeg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhFb-0000000B131-0D4a;
	Wed, 02 Dec 2026 10:07:47 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhFT-0000000B0kZ-2XOE
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:07:44 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso5696933f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 02:07:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206057; x=1796810857; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h1zk98mqcUoAw2+sqvpYDcg3iCyW4wuZtoKEL3CGKC8=;
        b=0Itv8Pc8F1ZkaLtAWMVneM8kcSUpk1DRqHpF6arBMxrzrBGJLrLb2aq8TVfTuxdkqk
         vGpea7YVh+6yOuY/NlNrNaIgzv5ANJvY71QoBME/Sa5bEuxH3qlDIHrwJUK2zdeIrYA9
         zpyoantXlkmCvBX1okGFyrQsEvSD48vVtDJTbL+KCqYVdsSWYjBiShPgY9lxvVyGjTwx
         hWz+Tzz8ySt/r4cmJOpMXPTJM4r8yXvm5mz3pWGvF5EEUT+wLcVo0QXG4wXyY3ZeAzTv
         iIzVn3RB2E15o5Ff95+ofRMc/f/Jtd3PxuZEJ+QttXfutmH1Dck9XPafSU8UjbA+CwX7
         1b0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206057; x=1796810857;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h1zk98mqcUoAw2+sqvpYDcg3iCyW4wuZtoKEL3CGKC8=;
        b=vEtCFr50vjW9PmnPye/a8gNAFG9lBGnMCB2/tmYl394KOcBo0WMbJbV3/Z4cE9TN3I
         daK9toriNvN9XyldESXneuPXD/5v5UL/0zagIFOnIey6Wh3PVDM5pYFEThs1fOEckJS7
         kiS6+nuEGMNVMLTSnp4p1Gymx9pL16r7FvpSe85pknPmnJuzo0fIAmX+Ip7oRutQmujX
         timdMMuthPk+OkNgnundjz/8fTFUjsmr2JSp8Dd1SWfdQVJarYDOmfVlm0PPt+Kjzxkh
         KT2QZdtS0Py8be2JEc8BZpe2+JFCn0FSqdsceLBCV4g8iYJM8RWwvqMBvppOsZj8/48q
         T+nw==
X-Forwarded-Encrypted: i=1; AL+hErHCKMd9fbl0/NvUE3aml/W+4FF5INFXeNkY8DK8SGZnWQGBZzX1hpQDHS+YnoOsZXiXfuB7BvNirP+Ts5ux1gqK@lists.infradead.org
X-Gm-Message-State: APuU4Z9talNRbDf162NhZAu6F6gNpCjKYG1Z/qapppjhbPDfrvnYqm71
	nXwgTzIQmy33bXelPH1Wd06qpdUEeF+1U2bj1B7Ei3e2XcCGV3PtRMYw
X-Gm-Gg: AZFdTZdyCMDRzT86ifewm93d6napGIhQ57N+f8MOtAevP+FXdAvl3wHWCd+i8EMK1MR
	Nol72+pHnt1dlKMmmNyNqRUetU1YSbxj06pK9DnQxhjeXINtt/Bw5pzPeOYjonfB7s2H4YUas3G
	wLps4yc/nZZLH7WAzbi/urGsj5dWLNPSXfMVXumbMBxjYc+IN7eBLhejwIboJsZ+S6eeoTQepJe
	+nUA56uiJek4pMX82MslUnEXBknrZamYcTQNCCkjpETRjo+/rOw/ugFoXDu8IjhSbm9Y6H6ojhE
	0H0FhFpDnDoK87KR48fe4G70u/TgwWzOUCG7r9olpOfrIxLHgVyEcyEJRA13ExL7ZaOUo9tRAfK
	rytRnoFEK1BKPfMvZUL/Iicr4jV8HQBhfTYOOvxKkrE+Kt5kH/SwIrjelZIoWSKptOc4+W6fyVM
	5VmvWeCZVMw13fDP1P6iqBLkRGmPDtJk32zANCrdVe4UzBqZxq05lpCceI0Dq/iJxunNW+woycw
	fhIZ96f0c52++xCyeBit9Ej7IqeidXTviu6Hwj7YPBpA+yAEN6/MRZALL0M8IBX34QYd6LATadc
	f8HFnnr466DB89pnuOaJ7CMPIH9zqVZmG2HC9iYFDsKYqw==
X-Received: by 2002:a05:6000:2dc5:b0:4b3:71c7:42bb with SMTP id ffacd0b85a97d-4b371c74483mr61839647f8f.19.1796206057424;
        Wed, 02 Dec 2026 02:07:37 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:36 -0800 (PST)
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
Subject: [PATCH v15 08/35] crypto: amlogic - Drop status field from meson_flow
Date: Wed,  2 Dec 2026 11:06:47 +0100
Message-ID: <20261202100714.115460-9-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202100714.115460-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_020739_685092_549A3605 
X-CRM114-Status: GOOD (  18.66  )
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

This field is used only to check for timeout. But there is more
convenient way to achive the same goal.

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-cipher.c | 13 +++++++++----
 drivers/crypto/amlogic/amlogic-gxl-core.c   |  1 -
 drivers/crypto/amlogic/amlogic-gxl.h        |  2 --
 3 files changed, 9 insertions(+), 7 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-cipher.c b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
index f6c13d8fcb47..cd94296e4d9a 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-cipher.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
@@ -228,13 +228,18 @@ static int meson_cipher(struct skcipher_request *areq)
 	}
 
 	reinit_completion(&mc->chanlist[flow].complete);
-	mc->chanlist[flow].status = 0;
 	meson_dma_start(mc, flow);
-	wait_for_completion_interruptible_timeout(&mc->chanlist[flow].complete,
-						  msecs_to_jiffies(500));
-	if (mc->chanlist[flow].status == 0) {
+
+	err = wait_for_completion_interruptible_timeout(&mc->chanlist[flow].complete,
+							msecs_to_jiffies(500));
+	if (err == 0) {
 		dev_err(mc->dev, "DMA timeout for flow %d\n", flow);
 		err = -EINVAL;
+	} else if (err < 0) {
+		dev_err(mc->dev, "Waiting for DMA completion is failed (%d)\n", err);
+	} else {
+		/* No error */
+		err = 0;
 	}
 
 	dma_unmap_single(mc->dev, phykeyiv, keyivlen, DMA_TO_DEVICE);
diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index 58d56f352dd6..81d0e8731ab1 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -53,7 +53,6 @@ static irqreturn_t meson_irq_handler(int irq, void *data)
 	for (flow = 0; flow < mc->flow_cnt; flow++) {
 		if (mc->chanlist[flow].irq == irq) {
 			if (meson_dma_ready(mc, flow)) {
-				mc->chanlist[flow].status = 1;
 				complete(&mc->chanlist[flow].complete);
 				return IRQ_HANDLED;
 			}
diff --git a/drivers/crypto/amlogic/amlogic-gxl.h b/drivers/crypto/amlogic/amlogic-gxl.h
index e14cd5021add..cf07c5fbc5bf 100644
--- a/drivers/crypto/amlogic/amlogic-gxl.h
+++ b/drivers/crypto/amlogic/amlogic-gxl.h
@@ -59,7 +59,6 @@ struct meson_desc {
  * @engine:	ptr to the crypto_engine for this flow
  * @keylen:	keylen for this flow operation
  * @complete:	completion for the current task on this flow
- * @status:	set to 1 by interrupt if task is done
  * @irq:	IRQ number for amlogic-crypto
  * @t_phy:	Physical address of task
  * @tl:		pointer to the current ce_task for this flow
@@ -68,7 +67,6 @@ struct meson_desc {
 struct meson_flow {
 	struct crypto_engine *engine;
 	struct completion complete;
-	int status;
 	int irq;
 	unsigned int keylen;
 	dma_addr_t t_phy;
-- 
2.47.3


