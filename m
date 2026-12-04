Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 600E6606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 03:20:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=joDujqeI;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zdwnQbMB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QV7/azGZskXYhWhh8bvjrBkzYwv/Uf2HoCpYkbr0EGk=; b=joDujqeIo7os95
	CunKFL1t4goQPkt8RuQWzq4yHkZH5aiW9ymgEjF8j4k0Ib/XaA30bPBFCMCwH7N3qyOHPAB/2qEgh
	rhXQredpgwDWub1GWZmD0amiL9/FPVgDolTQihAlYj0LOeuCirX2oYu8siGwBd3mqFdGwBuH9LL6d
	BbrcRBWEt9MUQ6jgnydnC5smwACPWLeKWYNqoDpJMp1QRvq1IHpIhUtC5KaZIxnVVb33DkLikWBtu
	zu7A49Cgtce1i8k9b8SHCBoZkasQfZzL0Sh3pIuWq6oUqSgSSUBFQvmsJUqZ8O7fdd4WRAYVSLc4L
	N5iumelOBUC8k6UDLjaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJq2-0000000GUsP-3YE8;
	Fri, 04 Dec 2026 03:19:58 +0000
Received: from mail-pg1-x52c.google.com ([2607:f8b0:4864:20::52c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJpL-0000000GUOT-2hcj
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 03:19:31 +0000
Received: by mail-pg1-x52c.google.com with SMTP id 41be03b00d2f7-cdec1c95fa2so60039a12.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 19:19:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796354355; x=1796959155; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QV7/azGZskXYhWhh8bvjrBkzYwv/Uf2HoCpYkbr0EGk=;
        b=zdwnQbMBPSREBEt8E0h0yL4rfQD/ycPWSI2Ss8tFpTcTcFgtGIjaz7//hK5PJYx3hq
         Mj9wx0534eOy2rpddNgCrpRQ35oUZRWiBzxT2W09krjFdbYi14u5JO12aIP3eY15cyZ8
         9tXfkUKZTvF1alB6PlPrpNVwR85BBl7TAR1oSy45x3SxfIGASwRzF56BrV610Cr94vgr
         z44OOgXBTQBhcJ1ZQhjs+zDwCFu0OqnObQ/u/tMai/tZLNnrSsbLsEZtmEbFslEWets9
         Mp2WfHoHrw9vNwQWkQBIbY28/zKIoPbfmPEAiq0lPDEKpHB9cT4FgnKykrdBZh7gTvaz
         IO+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796354355; x=1796959155;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QV7/azGZskXYhWhh8bvjrBkzYwv/Uf2HoCpYkbr0EGk=;
        b=R8/PiChF8GEppDK++OpvnspIpwdLEdTi+HKuVU/ugDNDtPwUk7xldiOmvKkb7DXlcK
         KoDYoGgpQTb/cVt0hVuJz5NTFkSoihwEVJ5WR5JPjcCsNsPtGAVoynhUth5soNBA266y
         ZCcipKKzHbCgmqB6V102tSl0EZni0CXmts7jhq21i7ZyY6/ZDUKK8BrjJV36Ml7IJ1e3
         /F8+tXry3odaqQSfEpazD2EszT7rytKliPniXwXewtyunHHWF1WmziGpIiaRTn9xX1OR
         162MM5Yc0x6FrQfzC/2SW3pP4oz1I/pZp1cIOlzBPDTrNPvlIi0RsfLDdjBRMEzYqFb0
         Ilwg==
X-Forwarded-Encrypted: i=1; AL+hErEae9ELifXZ04Jh+8xDxEcNVjBHxOPsRVeoG334zjxqtZwgcjI8yl4T1u7mjZsULrhik9eN+LbP2pdeAomBy6Cd@lists.infradead.org
X-Gm-Message-State: APuU4Z+er1+9ydywrUIFwyNOhb1RplOkYbKARfJj4Q18twBPqQ4m2z6z
	bLyrXbNgm8QSGwwDd8ikDHfyodrJchdxQLSQq4OqGVsIYb3XHe2qdmQR
X-Gm-Gg: AZFdTZeLi7D4sD1noESqSNLes6G85YFVhyR1qOnPTi4Y7ukzLlxsV5f9X83yTvGD1pa
	FFeY4Ipvz92rytlCAT40atYPcSg+wJxjYDcMtKrSbqxpfjWzhjczPj/JvNPnz8Xm7f8H5Ep/UCN
	BasyYP9Z9l57wVDPLdfScqHw0q7LAPm6CPejmmdTq0euoPU5mgeINQOl8i8/U/Vm9MQONPJR6d8
	R28fUTr9hfjHawlqZg10Y4rKtLhZ/tgzmC7OangcT0XUil5/MolTQR2uz68kS5L9gfqdY7yq/ip
	l4wv8/uUt+jRacgDHnGA4IYNsN8kbbqu1u3rp79tIyMf4Ibav1ifPYn+NFHtPWiNrVa0UAfRdnA
	cQXfBrMp+HDGtMrLrvPylLK7ctLUZ7G7CvTfVWEasFX2V2CTMWIxjDsSo+eW82XjQmQxll3nmY0
	FAeAABmVaz2HuS8tsQ0H4xceve8DcNn5kcPbfqyEEFOZ2LY0i358Nf2hz6nisgf5JccS5i6yneP
	6Wh+K+YqZto1m3oLCbChBYaIfxp/ii5JLDN82Cw2STdlvu/F+oOqS/7n7GaANg8XYHeumK+rqw9
	s8vQ4c8OHl9wvIY9u53724C/Ml3+XO9RtgXahxNsqI7yaS48bGyFLlyPJPfnamE/qupwDkAIKxI
	euMO7cJ1AYV2WHWC2Pxhc
X-Received: by 2002:a17:903:240c:b0:2ef:de59:1af9 with SMTP id d9443c01a7336-2f1ba0c8808mr10026995ad.2.1796354354165;
        Thu, 03 Dec 2026 19:19:14 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791a308sm3316285ad.28.2026.12.03.19.19.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:19:13 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Date: Fri, 04 Dec 2026 11:18:53 +0800
Subject: [PATCH v9 03/10] phy: rockchip-samsung-dcphy: Unwind power-on on
 PLL lock failure
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-dcphy-rx-v1-v9-3-fad1cfe7f536@gmail.com>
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
 Sashiko <sashiko-bot@kernel.org>, Jason Yang <jason98166@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796354337; l=1650;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=W4uqFjWfli07BWEGnXyu4qteuMVlaJHZHz3TMUadK50=;
 b=qQISLB6G0QS/VgtCLn5NewIZN9qxhG2F3JI/o2yhUvD3zqol5cIicOJh5WMePLZ94lF0Jpe/1
 cS6fcvDTN4UDum0qnfQuClktEYdoN83XQnHG12Fwv2szSt68ZtbbtEU
X-Developer-Key: i=jason98166@gmail.com; a=ed25519;
 pk=xQmD001Q/ooHl39PxyQtusbUQmgbOsSfpFryRVWZ/k4=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_191928_169389_299F6404 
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

samsung_mipi_dphy_power_on() returns on a PLL lock timeout with PLL_EN
set and m_phy_rst still asserted, and the PHY core does not call
power_off after a failed power_on.

Today the APB reset at the start of the next power_on cleans this up.

A later change moves that reset to runtime resume, so the leftover
PLL_EN would stay set, and regmap_update_bits() would not even write
it again.

Unwind the power-on before returning the error.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/linux-phy/sashiko-outbox-174059@kernel.org/
Signed-off-by: Jason Yang <jason98166@gmail.com>
Reviewed-by: Michael Riesch <michael.riesch@collabora.com>
Tested-by: Quentin Schulz <quentin.schulz@cherry.de> # RK3588 Tiger CSI1 2-lane IMX219, CSI0 2-lane OV5675+DSI
---
 drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
index 7382043e1f31..ce1bc62497c5 100644
--- a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
+++ b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
@@ -1343,8 +1343,11 @@ static int samsung_mipi_dphy_power_on(struct samsung_mipi_dcphy *samsung)
 	samsung_mipi_dphy_clk_lane_timing_init(samsung);
 	samsung_mipi_dphy_data_lane_timing_init(samsung);
 	ret = samsung_mipi_dcphy_pll_enable(samsung);
-	if (ret < 0)
+	if (ret < 0) {
+		samsung_mipi_dcphy_pll_disable(samsung);
+		reset_control_deassert(samsung->m_phy_rst);
 		return ret;
+	}
 
 	samsung_mipi_dphy_lane_enable(samsung);
 

-- 
2.43.0


