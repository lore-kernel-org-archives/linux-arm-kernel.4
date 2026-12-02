Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41D09606A327
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:08:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KkteXu6X;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bi9Bif/g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PdOxqoS3IkgTc/YWMViumYP5wfOQ117N2SViVjkY960=; b=KkteXu6XoQtJ0q
	qhwCDR6feR4srNyM9SSMbJWakXncxsGHqhRPT9SX41XwsDtqs67SLCX1wnHAnboYuOi2rcdBWO2jg
	V4wKe1slR9x6c7e/Otx4NG86WLccvgF49IVZ+9a4snp0+IukDfud8MdgALJpaTyHTca98z6A1BLvU
	a2gLXUaq20L16dDmKHihGewECpMb3S4cmzBuEJzkZRdYt+rihAv70aiehKCPZGefe8NCAB85Cn/RM
	LS8zLHKmuB7yEcHK/shFg6z5nxBVEhCubtCbdi93/n59qoE2QUrn076dGX23PP9s79Exsq2QH7m0H
	Qs6c5gWTpcx2o9YL8wdg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhFV-0000000B0rf-2xNW;
	Wed, 02 Dec 2026 10:07:41 +0000
Received: from mail-wr1-f43.google.com ([209.85.221.43])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhFQ-0000000B0gZ-2X8F
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:07:39 +0000
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso2379258f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 02:07:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206054; x=1796810854; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PdOxqoS3IkgTc/YWMViumYP5wfOQ117N2SViVjkY960=;
        b=bi9Bif/giCvnUe8TUfm/WVRRj6wRiKA/68LLSfERCCYLXxYQVrNzNGqceEf2w3Y5cj
         UiuFwDunp44ON3nJ+yjbYTCL+jnTony5WgVKTV9xJgmHAIbijTNFvLnZQ2F2CWx/R//S
         DrYnot+eMaEUkTtlI5EjRknFwmr2cmxjIUE2FamJ9CfjK2pTV8zUWk921w2222EE1mqh
         VlGbOcy42ULP3athlpMAs42T1FvnCS1DN+NHRwTWmqu0VNB4Of7unjfCkqOU074HwjbY
         eCHXQKBRq/BF8ZRINH7bqjXtQ1UVqymyoV87iOM2OZ/CCSMYLrXLqUnkEDE8ZcaRn51J
         6+CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206054; x=1796810854;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PdOxqoS3IkgTc/YWMViumYP5wfOQ117N2SViVjkY960=;
        b=g/Hm3eSV+I5oNnagJLsuHN5aKbUUDgwFcv/3xlL3WoClHZqO9EAeEC2/LcEBwSSEXV
         4WAwWgZtjdkMaEf4F0IQknYbByermQd/LxQWP9GRT3gvKYRPQ+vExmkWtzvPNcCrZVTx
         cQg+ABjoN3bkxy1HSgxLOSxtsNSMkZ9mT/nXl3kMsbvA9OuhLnowyQPkyywkVJJc+TX2
         G1d7Cu+RI5vwaFQRJ0DDthQfOQTLZHHyjJLWUDWUF3Y/NoZYvWqNR7rYhO5y/Ohozls4
         WX9qCoQ/Z6GtWPDsPo9BSfFa7m/T9OIhlM1RI/3qHsoR4N6Qu6A3+A5o4wAvC/uFOzDC
         5b9w==
X-Forwarded-Encrypted: i=1; AL+hErE4trMNsH4u2LM06VEnXYxXaM8rVEvpxH7K8k2dES4n+6gPNYgF1WqeODkg/yeGM2fSZjn35cm66TF0/AV0zkTM@lists.infradead.org
X-Gm-Message-State: APuU4Z8YWuowISEagx3Xit6H7cXLThpep7/ugXryQV5fsfRD5RHi98lf
	qxVY4e3ixF7O6A5roe0i4aT2nJK/a76uLXaXThYsQY+GxZYgbwbgjNSp
X-Gm-Gg: AZFdTZedCaSHNIbzO9GInT3+Bns3JWR/T21fis4v9pN+6lZ103OPBDRw4V/yd1qRJHg
	A8Thob5dS5kaL13NW/nDl1Lv2TkKrpFRyryFKK6jnt/WAAxAuOzu9Hm9ujJ4gYNKZud0lcwbA8V
	03wW3Pi6+XqC0ZkuRmgjxCV/zOMtBW6klUC1YBT0TuyINXvFwUz0tTRks3L8GhC3H2jxgcpKrGe
	+eTaVq7JdpIjbLl5qFurHFOKNseEqXfO4GybyfV1IRFXPDxdffFE8/wpig0Ecb8t4fdoRxlq84u
	zC4jY+qqfpo4r0nK+hvJrXzZsrsp7Mf9TmFHstnj0LswjDrr5uccEXpLCcst8oT2Ok1D0lwdPlk
	YWRq8UKJCQgPjvfs3IZyCqPi3Ju5CnQyBIigC0693hn+d5VUlc9mGqpEhmieBOYKRoo36Wac0WU
	lsea4fqudGXjTi553wblYTqThopns9EUtQXLWdt4FZXBYxnJCEf8YjlVh2dB7VlILITZiacGIIP
	GpcbWbnII1ZGFQaXgXeBeDV9ttFu+gwhUWyPyUAas/uWSNq6MGQ74OgRI4M1ghARHDsDHqPdAGr
	yV9NvRnoYSckaQ96tZNXFtSZyoCUcCA1AEsmbqdyUOGztw==
X-Received: by 2002:a05:6000:616:b0:4a6:e1ed:771 with SMTP id ffacd0b85a97d-4abb5db73c9mr88423500f8f.34.1796206054207;
        Wed, 02 Dec 2026 02:07:34 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:33 -0800 (PST)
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
Subject: [PATCH v15 06/35] crypto: amlogic - Add MMIO helpers
Date: Wed,  2 Dec 2026 11:06:45 +0100
Message-ID: <20261202100714.115460-7-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202100714.115460-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_020736_852143_8C2D4D80 
X-CRM114-Status: GOOD (  16.01  )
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

Add MMIO access helpers: meson_dma_start() and meson_dma_ready().

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-cipher.c |  2 +-
 drivers/crypto/amlogic/amlogic-gxl-core.c   | 24 ++++++++++++++++-----
 drivers/crypto/amlogic/amlogic-gxl.h        |  2 ++
 3 files changed, 22 insertions(+), 6 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-cipher.c b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
index c458548f29b2..62aa82e1cb5d 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-cipher.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
@@ -234,7 +234,7 @@ static int meson_cipher(struct skcipher_request *areq)
 
 	reinit_completion(&mc->chanlist[flow].complete);
 	mc->chanlist[flow].status = 0;
-	writel(mc->chanlist[flow].t_phy | 2, mc->base + ((mc->pdata->descs_reg + flow) << 2));
+	meson_dma_start(mc, flow);
 	wait_for_completion_interruptible_timeout(&mc->chanlist[flow].complete,
 						  msecs_to_jiffies(500));
 	if (mc->chanlist[flow].status == 0) {
diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index 37224d75edfb..b972df44e8b5 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -22,18 +22,32 @@
 
 #include "amlogic-gxl.h"
 
+void meson_dma_start(struct meson_dev *mc, int flow)
+{
+	u32 offset = (mc->pdata->descs_reg + flow) << 2;
+
+	writel(mc->chanlist[flow].t_phy | 2, mc->base + offset);
+}
+
+static bool meson_dma_ready(struct meson_dev *mc, int flow)
+{
+	u32 offset = (mc->pdata->status_reg + flow) << 2;
+	u32 data = readl(mc->base + offset);
+
+	if (data)
+		writel_relaxed(0xF, mc->base + offset);
+
+	return data;
+}
+
 static irqreturn_t meson_irq_handler(int irq, void *data)
 {
 	struct meson_dev *mc = (struct meson_dev *)data;
 	int flow;
-	u32 p;
 
 	for (flow = 0; flow < mc->flow_cnt; flow++) {
 		if (mc->chanlist[flow].irq == irq) {
-			p = readl(mc->base + ((mc->pdata->status_reg + flow) << 2));
-			if (p) {
-				writel_relaxed(0xF, mc->base +
-					      ((mc->pdata->status_reg + flow) << 2));
+			if (meson_dma_ready(mc, flow)) {
 				mc->chanlist[flow].status = 1;
 				complete(&mc->chanlist[flow].complete);
 				return IRQ_HANDLED;
diff --git a/drivers/crypto/amlogic/amlogic-gxl.h b/drivers/crypto/amlogic/amlogic-gxl.h
index 5149dc6e9f60..64f2f0e63f12 100644
--- a/drivers/crypto/amlogic/amlogic-gxl.h
+++ b/drivers/crypto/amlogic/amlogic-gxl.h
@@ -159,6 +159,8 @@ struct meson_alg_template {
 #endif
 };
 
+void meson_dma_start(struct meson_dev *mc, int flow);
+
 int meson_aes_setkey(struct crypto_skcipher *tfm, const u8 *key,
 		     unsigned int keylen);
 int meson_cipher_init(struct crypto_tfm *tfm);
-- 
2.47.3


