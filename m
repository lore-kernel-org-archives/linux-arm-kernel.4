Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F407606A320
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 09:26:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TFQtJxdn;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BUPRZoZ4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wSaivpmCofC9KD1/xK5+fD+2XLJZdfewksrjV3qGwHo=; b=TFQtJxdnIyMBey
	hFlSRzLTSvTvoDHjjoxJEyT2gRteP6Y0nuGoixWJ73elS328Gqc1AN/rvcDDIaWr2QLTfC4vkCG6A
	2GvH8HILH00vlVHNDjn1TWnaEzH7Vwe+Pu0RgOZiYUa6h7LPwRdrr6YvdMrPp3YSVBwaNF1m5JcGk
	9dM8R+8guN3ilzBjRsToypbrvEqS3y2NVv90SZrPoN//xfaFt5c3jlIlTxM94VcC3BdFvw/jrveeT
	UR6Owbyru0/R0O/PWhMGCAfIyVCR55TJ+kxt9ZMvL0rOpLrCxuMezqOKJS3Gr7q/b4jYnli660W1w
	BO9GCO3bvrEHy8Nq40sA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgf5v-0000000EmBG-2qWk;
	Thu, 24 Dec 2026 09:26:43 +0000
Received: from mail-pj1-x102c.google.com ([2607:f8b0:4864:20::102c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgf5V-0000000Elfj-1Bes
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 09:26:26 +0000
Received: by mail-pj1-x102c.google.com with SMTP id 98e67ed59e1d1-3b53c453402so391045a91.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 01:26:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798104376; x=1798709176; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wSaivpmCofC9KD1/xK5+fD+2XLJZdfewksrjV3qGwHo=;
        b=BUPRZoZ484TTHsGNZ2s5waaBODw2TlNmUFajdwjp+CrQaNyCHNsE+wqmoQKu+neV36
         PpxF1YW0U99Fgyd16GOytmBQ160xjKEFDmXN08DorLT/9/mGGTJa+K7t82Hjq3CBM322
         txhpZLLaLxE5s0x6V8BaOoeHHd69zaqk0jAu3+gh1FsvLTJFGju/V93Hnn4OPJqMnF35
         hafzgRPKZbUnHQ7ItWkB0Xc6SsPdkcNfExqZSP01aS7KcIpi7Xvixa9Ug7/8tl0aRYs8
         /3NoY8Phtq/ZAXSn56gYlGyWiJQwG0U/RdGWCiP1joAR/YmtVTUs+vvhQoarfzQ0hBf0
         YHWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798104376; x=1798709176;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wSaivpmCofC9KD1/xK5+fD+2XLJZdfewksrjV3qGwHo=;
        b=lL1CpLycUSXojggfpRC9F5lPXH5q88dyxqQS+eT7gESp5hVmUNzp/nI1FqZfhO5sD4
         gTfQp+l022flojTfufsyRhUR1Cw8iDuc0rlh7pxzNyJxYhD1KZ9MBEo3TquNx0Knlike
         wWtO3OWSqueHbev79emLL0X38Dg377zUjBfsLhRrE5hzfaeQudSsri5fv6ZvPvcZhI6G
         3jCGBGC8POtlk6qPUltY8ginD02EgJ18fxY2Z7q6Kzi4YMI7xY2Fb+wzcrglZW01avDc
         gOTimAlqdRJO75c/TwMK4xtnBHGyuMnqNZ3Yqou2g9hEGIk9A8MZGGa26eVbzUIQt9F/
         GMIA==
X-Forwarded-Encrypted: i=1; AL+hErHmuL0WGGd8a6KSGGr1T+Y1gaXVrwgJpKFj/K2Z4a5lsn5t+oMRXDN6InHxj8NQrFlCtHZy+rDP0rAeZuSATbZn@lists.infradead.org
X-Gm-Message-State: AB4q+uGioOg6DHduuZjt7auLgP8zXFxVyByGzO5cUUtEnndwhxUtFfB0
	7hJie6gOMhAQQ98+jWTRWhl9RvVIxzk5AJc8+eaWHzPWfMjorOSRG/tc
X-Gm-Gg: AZFdTZdX5KIoqqir1uRsm+P76TqFHP22DwcVgvFFBatYTvuXuNMclGTGXFJLHGoEvbL
	vUJadMlrFh14F+prWLYWxEBjpuu0X2mocynsUmQnQMEt3znEwPV+RMOl1SJB2aGzTY2Glsx3eVe
	iPINeO944qg3pYH/E2Vq1+HAJHG53HXnlgRswJbZrim+ll4ANFeQ/hLLAEDQrrTcOH8LyCWeTcC
	pN17aG13HiEbf00VNXnHpmeMXt9w5igBqwWOeY3L/iEfroRIVe/kScQdHi9W7WGob8RWBQybfHS
	nFFQLVjdZI6ZKaXEFoDRnK3jh/GUsleeAoNXXTkuRC/u5yMvWr7PDFpzCWpgu6DYUO2QyuVz/rM
	XJdhAMgCqVesN42diwZY9lorrGCbuqOCZu2EXLXxo+PidyT/0580Xym3ZH6xdSMvK/kZUD2QLYH
	Mt66ncjJBcwu9Ht7cOg9asMAF53+upWYavWKv3lEvegYy5+44+r50PgqUW1+SHDCEHS5Os8UVSy
	goyyUL81qSRrtdvCPr8OmLmT6h0LzADU2cUsJqxzyR1qR/vqDl9qWigCig18O7HV2Si2ZQcVFS1
	C9dmjCP3M9Btf9KhgeM83af4zgSLHTPOZmSlBqpu+ZoWZWwCWiB00VgM0BZwREZfvEhT+yBVcPc
	6X7XWZZM0pCYkNws5NaVcFBKhRTW/+H11S7iz4AC21XY=
X-Received: by 2002:a17:90b:5102:b0:3bb:f0e9:7b4d with SMTP id 98e67ed59e1d1-3bbf0e97fafmr4949769a91.4.1798104376021;
        Thu, 24 Dec 2026 01:26:16 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm25381716a91.10.2026.12.24.01.26.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:26:15 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Date: Thu, 24 Dec 2026 17:25:13 +0800
Subject: [PATCH v10 08/10] phy: rockchip-samsung-dcphy: Support the new
 phy-type and direction binding
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-dcphy-rx-v1-v10-8-cbec238464e8@gmail.com>
References: <20261224-dcphy-rx-v1-v10-0-cbec238464e8@gmail.com>
In-Reply-To: <20261224-dcphy-rx-v1-v10-0-cbec238464e8@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Guochun Huang <hero.huang@rock-chips.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Michael Riesch <michael.riesch@collabora.com>, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Quentin Schulz <quentin.schulz@cherry.de>, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Jason Yang <jason98166@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798104342; l=3511;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=4rfW/SIMmZMpdf5kZZlXfl1ClGoJQQnDCOpoypaIoP0=;
 b=7x46h1N5YuJ5ySflXyNFYW89Fvay5i/ZK3HHgKQpx7Z7COSmDv7L9i981GtQLdfBA0bLJb5IE
 mF89NFdcnCHC0jNpMGLi4uB/ZDF/WSKhESh/QaLCn94SKY01FGG9YSf
X-Developer-Key: i=jason98166@gmail.com; a=ed25519;
 pk=xQmD001Q/ooHl39PxyQtusbUQmgbOsSfpFryRVWZ/k4=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_012617_360639_AC0910F8 
X-CRM114-Status: GOOD (  14.22  )
X-Spam-Score: 1.5 (+)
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

The binding now selects the PHY with the cell and the mode of the block
with the phy-type property of the provider. Read phy-type in probe,
D-PHY by default.

of_xlate() returns the transmitter for PHY_DIRECTION_TX. The deprecated
PHY_TYPE_DPHY and PHY_TYPE_CPHY select the transmitter as today, so
existing DTs are unaffected.

A phy-type other than D-PHY or C-PHY fails probe. A deprecated cell
value that does not match phy-type gets a warning, and the transmitter
then refuses to power on, as in C-PHY mode today.

Signed-off-by: Jason Yang <jason98166@gmail.com>
Reviewed-by: Michael Riesch <michael.riesch@collabora.com>
Tested-by: Quentin Schulz <quentin.schulz@cherry.de> # RK3588 Tiger CSI1 2-lane IMX219, CSI0 2-lane OV5675+DSI
Tested-by: Sebastian Reichel <sebastian.reichel@collabora.com> # RK3588 EVB1
---
 drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c | 32 ++++++++++++++++++-----
 1 file changed, 25 insertions(+), 7 deletions(-)

diff --git a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
index 7517cf4d4068..01b2c81a78a4 100644
--- a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
+++ b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
@@ -309,6 +309,7 @@ struct samsung_mipi_dcphy {
 	struct reset_control *grf_apb_rst;
 	struct samsung_mipi_phy tx;
 	u8 type;
+	bool legacy_dt_phys_mismatch;
 
 	const struct samsung_mipi_dcphy_plat_data *pdata;
 };
@@ -1384,6 +1385,9 @@ static int samsung_mipi_dcphy_tx_power_on(struct phy *phy)
 {
 	struct samsung_mipi_dcphy *samsung = phy_get_drvdata(phy);
 
+	if (samsung->legacy_dt_phys_mismatch)
+		return -EOPNOTSUPP;
+
 	switch (samsung->type) {
 	case PHY_TYPE_DPHY:
 		return samsung_mipi_dphy_tx_power_on(samsung);
@@ -1557,13 +1561,21 @@ static struct phy *samsung_mipi_dcphy_xlate(struct device *dev,
 		return ERR_PTR(-EINVAL);
 	}
 
-	if (samsung->type != PHY_NONE && samsung->type != args->args[0])
-		dev_warn(dev, "phy type select %d overwriting type %d\n",
-			 args->args[0], samsung->type);
-
-	samsung->type = args->args[0];
-
-	return samsung->tx.phy;
+	switch (args->args[0]) {
+	case PHY_DIRECTION_TX:
+		return samsung->tx.phy;
+	case PHY_TYPE_DPHY:
+	case PHY_TYPE_CPHY:
+		if (args->args[0] != samsung->type) {
+			dev_warn(dev, "unsupported phy cell %u with phy-type %u\n",
+				 args->args[0], samsung->type);
+			samsung->legacy_dt_phys_mismatch = true;
+		}
+		return samsung->tx.phy;
+	default:
+		dev_err(dev, "invalid phy cell %u\n", args->args[0]);
+		return ERR_PTR(-EINVAL);
+	}
 }
 
 static int samsung_mipi_dcphy_probe(struct platform_device *pdev)
@@ -1574,6 +1586,7 @@ static int samsung_mipi_dcphy_probe(struct platform_device *pdev)
 	struct phy_provider *phy_provider;
 	struct resource *res;
 	void __iomem *regs;
+	u32 type = PHY_TYPE_DPHY;
 	int ret;
 
 	samsung = devm_kzalloc(dev, sizeof(*samsung), GFP_KERNEL);
@@ -1628,6 +1641,11 @@ static int samsung_mipi_dcphy_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, PTR_ERR(samsung->grf_apb_rst),
 				     "Failed to get system grf_apb_rst control\n");
 
+	of_property_read_u32(np, "phy-type", &type);
+	if (type != PHY_TYPE_DPHY && type != PHY_TYPE_CPHY)
+		return dev_err_probe(dev, -EINVAL, "unsupported phy-type %u\n", type);
+	samsung->type = type;
+
 	ret = devm_pm_runtime_enable(dev);
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to enable runtime PM\n");

-- 
2.56.1


