Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76A33606A339
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 00:03:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mfJyTVsS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kwwYu9iw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qfhMi+suH1f633UbmL6BwlNYDp9ysOIqbWGZlp0om5A=; b=mfJyTVsSUh1+aJ
	nYkskDNPksF/EZ/pGCyCpQsYN8SLc3m05ZLn8T3M2fCiL6H/RiMlgSvLPB8ROsrDmrThI7AF8wFsP
	ERsK3jFapA3eFln+zvLi66O14n37lWftPCW7hysyTvrvKZ/zx93/xV9UNehr1UwJsJdwYf2/fJY6q
	zSepVSu2dX1vViOCmVc1gUliQ0m/2L4oMHkX2cKaiKx0aCdv8RN++tlCrKKyjJ4D8g0KPW1Kr2+O+
	YRghPc3SL2UDwPkViEl5VqbSPgHnT6nL9H8UMN/BAofOmizbFWo8EIG0TVbQexoKM7YJlG2sR8Y+n
	GyXLR4a6aoWeallJxJJw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcUf-0000000Bt1e-04hj;
	Wed, 16 Dec 2026 00:03:41 +0000
Received: from mail-oa1-x34.google.com ([2001:4860:4864:20::34])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcUa-0000000Bsyf-0Bon
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 00:03:38 +0000
Received: by mail-oa1-x34.google.com with SMTP id 586e51a60fabf-486f013db83so528831fac.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 16:03:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379415; x=1797984215; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qfhMi+suH1f633UbmL6BwlNYDp9ysOIqbWGZlp0om5A=;
        b=kwwYu9iw5DVgHeUCpnp7Q1gCBcCEHAWtkYGbdAJ71Z8qa5vbn/G665rYoOdLbb4gWc
         SaiqpAMEPLsq3MWwnd4Z+/netIrhl+JP5s+Jn86JXpIESNKdEDuxPz5kOumJVBahs81D
         v8oa+TkvBeSh5ahlX1Il9ZLX3CfKufcb+XAbUFoymTOp2Md89fIZY9zH6YVGqDXZ1vx7
         hHjHU0p6C3FLx1msgerOAdy3iLZXDyCcFY6W+V8LGQeFndwX2U5hXiCAqPaLsqh5qczT
         vcXs+KV+lZZOM308GHMPGrSfd1riRKKLCQWnrfTJDVzq/P/H6dRz0XwryeLrVNLzlx0J
         tdsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379415; x=1797984215;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qfhMi+suH1f633UbmL6BwlNYDp9ysOIqbWGZlp0om5A=;
        b=dHLgPL7MemNs/qKuT5B2XqQLMMPIpNYxlbwx5s35Jk8OpZGi3dZRKvTEWH7EcbRQ1D
         3dzD3v3xYcI4DAPogEaroYwA51n/lfRqwfSKGNc5bRJRwtJxTQnsNM2namwAk8pqBo+2
         1hKKeUMC356t527G5+nyXLJFoxRvmQbDHqqz9seQRW2Oe8Zbd9CXwBjA1rJLcB3vUqyY
         AgGAMZ3RyNSB+dKchO03RDgNWuG+jOgiJUaa+JbGKKnf0E5Oyr706tUKWw5hWyrFYFXv
         hHFK5BbBeebJE5Wt3ewej7kgu4SfKWBEDkqjvDQbSwZlfWXR9+eHwGSozPZdXJTVZ2lT
         M3ww==
X-Forwarded-Encrypted: i=1; AL+hErF3ckrMH6A2JC0CMeMzPZ9sn3wbZAfiZJ1FB9rY1dLV2ecXtUlqu/KSK1fLY4uVV0Xs59a59/Azpb9V0Ie+ApXh@lists.infradead.org
X-Gm-Message-State: AB4q+uGBem/lrQGBW4zqPo3Z4HyGO4ygPq50crsaZHvfJXy3PPA5H4AY
	WpXc32Wru22nO462eXI7aNeCzBeDwYj336lcEu8D4A5c+U+jlsgRc7Mz
X-Gm-Gg: AZFdTZeq0IaLhOzXDKJlfPGuDtOKxsueGpcMHuGNBxqIpT/lZqKUjiN2ydJJqVY9MSW
	8pXC5ZakKZI5qipm/8i4UBFl4AHUIwZwrWHeUO7fByMpOrYbEJn5o6n9gU3Yg4G52XIoOOjGV7M
	UdWBFEghfzmzM0RrInYpWJRaG8X2sjZnHhGUzIGTLEOd6kTK0HFwco4YJU8T0OswFkqll35E2h9
	FySnToonJHMlA3rflH495MKQBgH9zuS0XtUMLwuLgJnnjOcpWdqwOaiUtzRlWp1zCw6zhXLm1yC
	gRT/NRqtiyPcDb36b2pQqP8PD2RhHQDNB/ZuomlPmBGltq3LEGbgMNGufryYHxOzrRN91Gh1YWl
	VZ3egvYqq0Wz3Dogv1rYTKlXAW2Q8a+Q08d17GLgeNVJK3BE0Ucz5R2VeLo3ZeGERzA7Vc1xZUO
	kd3z9qSSpQoYaqqjsaxsyLsOt15q232ayin/mkr31UWTWgDAxMwn+NxqnWOGTX5ymNlyqhx2KyF
	lL57WopNl+E18S6S1tQBpybs7hpBb4Oi1ygm9h9wN3GSR65HbUsvASeiSYF4LbqBaXQGLwOvMpV
	wXcu+45KOuQ7x1L1Yf/tsXI1R5YnVK1kTFNlH9Isrxo6mjGY4kK33SHCEH+URXiEbpJ3zftwjr7
	o+E0U0YgBCFs1O9DJW+vb0S3cVmqjz2DQjmWo69KmEDDMum2U8ZEoJQ6FkZuxTx0tu3NaXDhvmC
	0WCvPVQ7z+DVIyjiu1rhhvDEWSNk4v9OZT9yVAKqdwDSllkTtnDUEcGfeVXAHEzUPsqbDs/rhl9
	Ck=
X-Received: by 2002:a05:6820:907:b0:71b:8696:f9ac with SMTP id 006d021491bc7-71f586cc336mr843733eaf.1.1797379414661;
        Tue, 15 Dec 2026 16:03:34 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:34 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:03 -0700
Subject: [PATCH v5 04/16] dmaengine: sun6i: handle the last partial
 interrupt bank
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-4-71b695390a7b@gmail.com>
References: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
In-Reply-To: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Jean-Francois Moine <moinejf@free.fr>, 
 Robert Jarzmik <robert.jarzmik@free.fr>
Cc: Hongling Zeng <zenghongling@kylinos.cn>, 
 Chengfeng Ye <cyeaa@connect.ust.hk>, 
 Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>, 
 dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Sashiko <sashiko-bot@kernel.org>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_160336_123646_30FAB94C 
X-CRM114-Status: GOOD (  14.35  )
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

The number of physical channels need not be a multiple of the number
covered by an interrupt-status register. H3 has twelve channels and
eight channels per bank. Rounding down the number of banks leaves its
channels 8 through 11 without completion handling.

Round up the number of banks to visit, and stop processing the last bank
at num_pchans so unused status bits cannot index past the physical-channel
array. Use the controller's configured bank size for both limits and
the physical-channel index.

Fixes: f008db8c00c1 ("dmaengine: sun6i: Add support for Allwinner H3 (sun8i) variant")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/20260706065650.34B131F00A3A@smtp.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 885cb237b2b9..9533f3bdb949 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -589,12 +589,13 @@ static void sun6i_dma_tasklet(struct tasklet_struct *t)
 static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 {
 	struct sun6i_dma_dev *sdev = dev_id;
+	u32 channels_per_reg = sdev->cfg->num_channels_per_reg;
 	struct sun6i_vchan *vchan;
 	struct sun6i_pchan *pchan;
 	int i, j, ret = IRQ_NONE;
 	u32 status;
 
-	for (i = 0; i < sdev->num_pchans / sdev->cfg->num_channels_per_reg; i++) {
+	for (i = 0; i < DIV_ROUND_UP(sdev->num_pchans, channels_per_reg); i++) {
 		status = sun6i_read_irq_stat(sdev, i);
 		if (!status)
 			continue;
@@ -604,8 +605,9 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 
 		sun6i_write_irq_stat(sdev, i, status);
 
-		for (j = 0; (j < sdev->cfg->num_channels_per_reg) && status; j++) {
-			pchan = sdev->pchans + i * sdev->cfg->num_channels_per_reg + j;
+		for (j = 0; status && j < channels_per_reg &&
+		     i * channels_per_reg + j < sdev->num_pchans; j++) {
+			pchan = sdev->pchans + i * channels_per_reg + j;
 			vchan = pchan->vchan;
 			if (vchan && (status & vchan->irq_type)) {
 				if (vchan->cyclic) {

-- 
2.53.0


