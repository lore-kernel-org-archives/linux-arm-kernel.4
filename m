Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BCA2606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 03:20:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hrTCU4Fr;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=onuWgTdJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3GHyJWNyeICtA8Pe9BnwQ9ahk1Tq0rG8/kOJyNyrpS8=; b=hrTCU4FrwpbpP/
	+YN1RPQWmeSyeKruPsSqSCShwNQrMVJagceJ3cZ3g2hGBuM821mhwNPwDsY4Cb6zn9Z7EvesUqwft
	z8mf3Z/5LUw3eL6hlbMKBKp/Vx+j1Bg9xwQfY4s3Y5Pgvp8F0QNHqlHBCTFo9CITdn8Tjg1+QjtuA
	l6SeokZ2gMOqgKS9XRD9BYBQEcBJdR7RK+QndSBMDzXxVToQ+SqX4xhhtx2KqzJNzA2WZBFtAN+iT
	3fyl2nNMc9rzwovqDjnes0K504DMrHBqv48FWSF3ytyZVC/ETzYEYwJ0rgYQrX1mr4g3SUChqYRPk
	C0Ne21/fKgsXwRnQj0xA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJqn-0000000GVUn-2szi;
	Fri, 04 Dec 2026 03:20:45 +0000
Received: from mail-pf1-x435.google.com ([2607:f8b0:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJpf-0000000GUa6-3fP0
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 03:19:53 +0000
Received: by mail-pf1-x435.google.com with SMTP id d2e1a72fcca58-8ddf2867f40so28279b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 19:19:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796354375; x=1796959175; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3GHyJWNyeICtA8Pe9BnwQ9ahk1Tq0rG8/kOJyNyrpS8=;
        b=onuWgTdJsBTmaK+5kVqWwAVNSEDua3KAu2hgSHRxFGzxSt+GMts8ww8+Styrp0wxB7
         zZ9/aP8ojOZ9Syt4foUNU84PUxrf6xzQdETJ1pYs1FFdqBIsidPhxA4QxVTVTwHzCi8D
         /2l2sbWagiyvgh6feNoy5VOdp1hXDkOsawZTvyTtfF8+GT3Tphnr6GGKpbrkqZZ2vSSZ
         8juIEgLpQsT7JkTBY8TJ1B2IWnVDcpsb+6dOGt+SdXmBZIlnjkJKjs87fJ5ux5fWryZc
         3w//cZSIIP91jIO0IMFRWwkd055opDi+ov9kQuS79q9+lnzQVpKIAmcsAtP4dHnR9NDq
         PhGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796354375; x=1796959175;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3GHyJWNyeICtA8Pe9BnwQ9ahk1Tq0rG8/kOJyNyrpS8=;
        b=eeMx4K7l2nIcVIi4jN8DduCGz6pr7l6q+iX68sRNHBRH+4lThd5gJuI4oDpTp+BJZa
         m4BM3RArI/7f5cVuN18hLXo5lvy45b/mVGp6weMOMVOgxaiV2H1UmZVfJ5zKhQSKSh4z
         48dOk0tl0c1i8dVObb5tBjqp1ymFmC8BLVsLJCaF2CrwGRZGf5PC6GwKBuKKNuvMv7YO
         qTjETPSwutjGITwBQMclfokfus3S20WTU5weDlnFbw1DFlRR9rc+DFNzrpKEk+htGKEw
         kYtFVqgCW5Yx7dL1WhBita8Sk23YKjn/Z1sVChZbuXwJBgAJf0PWlMGL17mVQLQAmpQu
         a/+A==
X-Forwarded-Encrypted: i=1; AL+hErHXUcdn5dC3WPb9KFtHJeG0PYKa3mlqqWuqCqj8Rrl9o/DBwAs7v8ccepbzVMdurEKrNvQErpxfbwg0a2OkbCxv@lists.infradead.org
X-Gm-Message-State: APuU4Z/c6HC12JyT5gL1n2PoFBuOOgrbQlUNEIhnJehOVYP+7sA2y2uQ
	9HT2QPVzRoia7TG1wNe08p19B2FxeqZI/XDvamVfV+W28sB4j+YsVcXb
X-Gm-Gg: AZFdTZf6CMY1MDKFYUUbEym4pTxrg5oLvoOCf2G9/IRwjwOOVYOefLJBkq9Mtb34lWF
	EkvcpfZwHIwbLLu39ebNuVcYTJnGZSZjo1VwMbVNfDaepgQH4viP6NCkm11x2RzzGBP3txt5kph
	xPVureyq4WggDyABD5uZY/5aqNgWkqertd+/w6pIv5J2Mxg0WJ3zfhpOaLqvxpCmAf+ZgX1nB6y
	mWx4ZRcXlFDzwYutJ8C9JVlTPJLXvREWaXorJyuzQp3gSP0Q3s8VNh2RMDxsL2a5xCUJX/ek+O8
	yLyt4SjoAUHN5bsQMDKTKUEt10Lr8KwYH1O/r5cmJyP8LJ1V/4N8J3Oz/sa4Pd20wzMs4p699kp
	8cgV95rak2qhWTTK5v4rNGsBafb9X95gkFUvUtwk5VKKp+X8yqCU2jN8/qPasbdX1tmoGW+k3Bj
	CtHOvlTWJ7eBy5JNXcX1NE4LxVVfPbtZlzk+Vy0XOTIb60IRwarVuJcogjjIwZl0Bw5staV5bij
	IPU8ovshCVBG/R7E4NtnRlO95CejgjHO12ja66Uha6C0c2QFO9BFHUur33ysJlmjs5oSWMZ7kPr
	33YaSxLh43ct1Gt8by7/8fLDnBOGOzhOGqsy+L47mHqzVCcTuUyIiLAF/TWUjPmIV/snjT1bVy/
	0mRmyAsgtJD2I6ldwpJ/e
X-Received: by 2002:a17:903:1b0d:b0:2f0:3cbf:743d with SMTP id d9443c01a7336-2f1ba128fedmr9528315ad.4.1796354374665;
        Thu, 03 Dec 2026 19:19:34 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791a308sm3316285ad.28.2026.12.03.19.19.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:19:34 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Date: Fri, 04 Dec 2026 11:18:58 +0800
Subject: [PATCH v9 08/10] phy: rockchip-samsung-dcphy: Support the new
 phy-type and direction binding
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-dcphy-rx-v1-v9-8-fad1cfe7f536@gmail.com>
References: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
In-Reply-To: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796354337; l=3409;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=AUaZkHQE+oIVR/HqA9GOtYpcsUI8tU79Ey4oHVifaMM=;
 b=YLKOrtpx7hc+PexVdn2Z/8F96OF6bZcs+LEbJCs9YUUm9QkHqYl14TaLfMX8P+u5RfZfYlKmg
 6PA4x/aUN5IAtyc0Jc81UbYWoDfMVnw6OfwtLB3dF5dsfelsgQqr4kk
X-Developer-Key: i=jason98166@gmail.com; a=ed25519;
 pk=xQmD001Q/ooHl39PxyQtusbUQmgbOsSfpFryRVWZ/k4=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_191938_828994_63A55696 
X-CRM114-Status: GOOD (  14.67  )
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
---
 drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c | 32 ++++++++++++++++++-----
 1 file changed, 25 insertions(+), 7 deletions(-)

diff --git a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
index 7517cf4d4068..ee1c8f5219ae 100644
--- a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
+++ b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
@@ -309,6 +309,7 @@ struct samsung_mipi_dcphy {
 	struct reset_control *grf_apb_rst;
 	struct samsung_mipi_phy tx;
 	u8 type;
+	bool legacy_mismatch;
 
 	const struct samsung_mipi_dcphy_plat_data *pdata;
 };
@@ -1384,6 +1385,9 @@ static int samsung_mipi_dcphy_tx_power_on(struct phy *phy)
 {
 	struct samsung_mipi_dcphy *samsung = phy_get_drvdata(phy);
 
+	if (samsung->legacy_mismatch)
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
+			samsung->legacy_mismatch = true;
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
2.43.0


