Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B851606A327
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 00:44:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4EMSudse;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PnQMX7FN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AmYuV2yYOVCcVTDubmuIUEFwQZ1CsI8BCMqEbfy6B/Y=; b=4EMSudse4Ovne3
	5uLy9HOOYJ8Isv2idopfp6sAFxCLWO+/s53nXHFe8D9JHXPRXhpu2Kl8waRZMiqH50AUqBwGhzUML
	fwQpu9n1HdziSRGlcnIqO1gqx0BpGQgeC62GN9Mf9oPnl48OvvnpaQgpG6dbLwlky/zVS83OfUfUO
	FjCUraHn8a9A/pMDiguXgZl8ovH2U4Pj9CdwQ2jIDUYiOvcnoFJH3TgU7zdVVXJaAdl3ysGArmAtC
	SSQ1kbB5rmW5FreiWJGIt/63d4e1WOzOaPb3Rej71GcQ2k0GegbqFxGTqzlAnVc9L/PBlww6eV7U6
	vhBA3Zw9+R/FuAsR9JKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcBEJ-00000002GhJ-1p66;
	Sat, 12 Dec 2026 00:44:51 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcBEG-00000002Gf6-1cpc
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 00:44:49 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-490d59c3edaso840820f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 16:44:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797036286; x=1797641086; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AmYuV2yYOVCcVTDubmuIUEFwQZ1CsI8BCMqEbfy6B/Y=;
        b=PnQMX7FNokCErbH70AZRDelJGg4sXVjHeRRJ69YyueL76zUrz23U9BLxJAhUhswO6G
         E+T/St5HZoK3b5vfRBYYLybqZEWR89xpSU9uTZkkJX5gGxiDPIZKVAr8NTekkwhQFRyA
         oDW1joa+emwnhIr94BErD0IkNCFwUQGYHdrZVaxFP+sCHeqAqbDB+aYOYZ50aifctr0L
         LrW/3SYt+h0rcIppGTsMJwO683JvhFe/yLiW5nEPKLevUCTtEKJ+yVAYQbgr5GiioJH5
         9I/RwNQ6KuQPftOLxuTMuUHCTw6gxHxq/cJjzEFDytyNsYrVWswS/gyS9/05M/Ecf2tZ
         KRkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797036286; x=1797641086;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AmYuV2yYOVCcVTDubmuIUEFwQZ1CsI8BCMqEbfy6B/Y=;
        b=sZgksgJXvW4MhEloLztxmeUNozNh/Rabb9NskLFCRDwZd1N+1qEZbffyJdBXx7Da1+
         W7R2X+HJJ9mcfiZAuyMTB6B78ki4Rpo48KniWe9l+50RPa/I5PEokdY7c35P4SnPELrV
         OdYLvVN6hnHi1UPatWExIOAFUJKg6Dogt9+W5Uqs3nqaa6ShbVHRi4kZ4hParIW1+PSd
         JM8GkMbuOBWA24tqAC4z5a/z1YBmIRWVKuWFCw/N0ep/cyKXWZMvCmRqHT1fL07ZH1Mc
         pwdI/CkjAfAxyJ+hq3VqeOIo6840N22RmCqGv2LHc/6/KVn5AXBrMTVfM4u6hQc6zUm7
         k4iw==
X-Forwarded-Encrypted: i=1; AL+hErFa4Q7wPcLBqs7tpdlNlAo+Kzdhu1kGGVlH704coBMvjI4WQH41J5Z6yWJH5b69UcDpTw1pbx7KORqzXY79cMqW@lists.infradead.org
X-Gm-Message-State: AB4q+uHozlaWPfVOJEVR8ARzs04qWPWr6BpuhoWWy+PJB4GW5NBALGGC
	S5yyZyt67Sfkozh3WP8nadxE9VOgtxKZpXJ5wpnlw43CNwV6O1kWOIY=
X-Gm-Gg: AZFdTZez/xw9hlJizCF7GtuDHxKw7PacTIcaILgEYy7990s+mAHa5zgu3YtyE02MarX
	M26zFkaKlPxp3DXPJvhG8aPfFfNmLmz7AKhtCUtnX2KT1rgOSnNkMhZXMwoCcgSizrQelPG7UFD
	ICiJuOmyrmz/9hUzlHfRzUvH+A6N6NBmyhBj1lEYpLBlWtKRFiJGiM5T/ho0ZHb8e/mPDWUULv+
	7eKI46Z+pFPSqU0/km7NJ9vnTh4TjFDrZi2ektYL+JDitALrGp9mgpSgiU7f8m2mDZS/o/yYAAF
	jqhcMNffxf9TngqPWB4iEULN0kjyg+o0NQm49uf3Bq/5sR1vh84Y4+em50fAd7CLEq7KIQtp/vQ
	ezT716GzdwL2W0uirkZW7M4m/+LnQInPKKWAECKAv5DUv1Jz1cGe/v9JLQYuhLURyjsNYcANo5c
	lnCfIBgcoZoXtHfdPurDFMgDhxcT+QWk5SEKcK6KXwaVmFuCPrur0tG2zlHtqAfKOUSfpfBA6N1
	IwK+0wnRqj2N/fZKG2F43abaYdCzBNVWH+vQKI3nItEutlrdaD47xtS0z2a3KInR0mamdEFXR2+
	xovqL02L+VWYmQPsSbw9MRATt7VsVX2baPRFsxy9pj5wLKo8WxOtCQ9dupmOHuKDiaQtdm4=
X-Received: by 2002:a05:6000:200e:b0:4e2:b53c:87b9 with SMTP id ffacd0b85a97d-4e4b74d8bcdmr1513503f8f.25.1797036286455;
        Fri, 11 Dec 2026 16:44:46 -0800 (PST)
Received: from gm-5411 ([193.207.133.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7ab52sm9159988f8f.28.2026.12.11.16.44.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:44:46 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Qii Wang <qii.wang@mediatek.com>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Yao Yuan <yao.yuan@freescale.com>,
	Wolfram Sang <wsa@kernel.org>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH 4/4] i2c: imx: unmap DMA buffer on transfer timeout
Date: Sat, 12 Dec 2026 01:44:16 +0100
Message-ID: <20261212004418.25588-5-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261212004418.25588-1-gianfranco.mariotti94@gmail.com>
References: <20261212004418.25588-1-gianfranco.mariotti94@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_164448_439959_B0B019D9 
X-CRM114-Status: GOOD (  11.65  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When wait_for_completion_timeout() times out in i2c_imx_dma_write() or
i2c_imx_dma_read(), dmaengine_terminate_sync() cancels the pending
descriptor without invoking i2c_imx_dma_callback(), leaking the
dma_map_single() mapping (and any SWIOTLB bounce slot).

Move dma_unmap_single() out of i2c_imx_dma_callback() into
i2c_imx_dma_write() and i2c_imx_dma_read() after
wait_for_completion_timeout() (and after dmaengine_terminate_sync() on
timeout) so the mapping is always released exactly once.

Fixes: ce1a78840ff7 ("i2c: imx: add DMA support for freescale i2c driver")
Cc: stable@vger.kernel.org
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/i2c/busses/i2c-imx.c | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index 89f2b764bbc49..45c6b200ceba4 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -469,8 +469,6 @@ static void i2c_imx_dma_callback(void *arg)
 	struct imx_i2c_struct *i2c_imx = (struct imx_i2c_struct *)arg;
 	struct imx_i2c_dma *dma = i2c_imx->dma;
 
-	dma_unmap_single(dma->chan_using->device->dev, dma->dma_buf,
-			dma->dma_len, dma->dma_data_dir);
 	complete(&dma->cmd_complete);
 }
 
@@ -1220,10 +1218,14 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
 	time_left = wait_for_completion_timeout(
 				&i2c_imx->dma->cmd_complete,
 				msecs_to_jiffies(DMA_TIMEOUT));
-	if (time_left == 0) {
+	if (time_left == 0)
 		dmaengine_terminate_sync(dma->chan_using);
+
+	dma_unmap_single(dma->chan_using->device->dev, dma->dma_buf,
+			 dma->dma_len, dma->dma_data_dir);
+
+	if (time_left == 0)
 		return -ETIMEDOUT;
-	}
 
 	/* Waiting for transfer complete. */
 	while (1) {
@@ -1324,10 +1326,14 @@ static int i2c_imx_dma_read(struct imx_i2c_struct *i2c_imx,
 	time_left = wait_for_completion_timeout(
 				&i2c_imx->dma->cmd_complete,
 				msecs_to_jiffies(DMA_TIMEOUT));
-	if (time_left == 0) {
+	if (time_left == 0)
 		dmaengine_terminate_sync(dma->chan_using);
+
+	dma_unmap_single(dma->chan_using->device->dev, dma->dma_buf,
+			 dma->dma_len, dma->dma_data_dir);
+
+	if (time_left == 0)
 		return -ETIMEDOUT;
-	}
 
 	/* waiting for transfer complete. */
 	while (1) {
-- 
2.25.1


