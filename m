Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE3D3606A320
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 09:26:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mxD5Q1nr;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TENm5jVs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7rY0ZUj13pmK+H/Xr9UIPrE35vPbhMSsh73eLu0P1VM=; b=mxD5Q1nregWphj
	XEZjLwwP/B/pw5NRU8qOT3H9if7J2uF+TzULDml+J+fe6XKYRZHAWkMRXcMqqhcz03kqZ0JqOEynk
	6VxX2yCDrMBYOBAEdtrdJWCJWzacUp5GzlPY6thuIpTl9BweMKtF40mseS3VFWuhHtIxheLKOXzkb
	LNIPyrh1DKjzXnOMfYS6L/nke+kk0cG9zsQNuiJP1Wd+48vkH7MINVW3vSE3GPG5mScUWEINnzWAZ
	iPrqDH5pdafrFCgxN58B54kydP6iSrtw8BHo5KdsS5qoHFFWdyWZ1XufmOMAY5038vuCkkB8FB+fI
	htVyGLjihmc32753x8GA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgf5d-0000000Elpu-1og3;
	Thu, 24 Dec 2026 09:26:25 +0000
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgf5O-0000000ElUK-0II6
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 09:26:12 +0000
Received: by mail-pl1-x62c.google.com with SMTP id d9443c01a7336-2f71f594fb7so5267995ad.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 01:26:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798104369; x=1798709169; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7rY0ZUj13pmK+H/Xr9UIPrE35vPbhMSsh73eLu0P1VM=;
        b=TENm5jVsTH00PuwCo+wu8bGt1T7MZaLYNNdKGRUWtdz0k4R/D4ViiimIhM3fNgzpR1
         UZHpmZtf4o3U3sGu7oRH0uCC+/4gLdUHh8m+qdkcsRPV+jIqjsvG6sbux5goL+HsxqQw
         HjCWjA+uRSU6iZo2qh+lSOoUw8MsAhpFNdKNS9+86d9lBXRCHCpwhf7V/c1S0Ov//+Jy
         p9r/dR79ZgDiKG0BoleecIguCnSu7rgPVLgbaNkFh/c3csd7v1w31wAIdb4XipiCkv/i
         29cn1briCuDoI+7k02LplzKPU+ql4mHdLQc6HFHW3uCwIX10vZgVA0k6W/0e4DADWt+U
         tL/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798104369; x=1798709169;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7rY0ZUj13pmK+H/Xr9UIPrE35vPbhMSsh73eLu0P1VM=;
        b=rpGHS4iXM0PLDn21gGTpLK6S2Ps1f1zTaPUr1VMU66ms3t/F2KD4gOeHVcCQe7vZ92
         V1/B6z8r8VYYU+Qfl4Xt7N6+pxE0YX62D+kKZZrpSq4UYo9zOqXxDoJXDVH1QK5Ezfce
         OBu4RXdmJ8MzPuVNU19YzT/4djHx6w49D+wOcaVcptqCOXxZHkKIqn6RUZzQELaZcLi1
         9KGnlZM7r8T4ARVoMpvhunX5gYB703S9BmQLwttPq5BDFuviIAcrMXGDuxuI4m0ws5ZO
         kJCqYtWJOD9Yo8z5Oi1YQB5YqyK8Vm9n1Q/RgztP3oy1jvfj+030xAiW4fbF68H8h/TP
         yzsw==
X-Forwarded-Encrypted: i=1; AL+hErGzBf3/PmSmloDRGTjfXHRgXb0HtQLVq328pvNTJW+96AOKQLE2OxTV1Wzsdo0lMJtRwQi01bKp2uNAUDlzE81z@lists.infradead.org
X-Gm-Message-State: AB4q+uFoYi1FO5JzTMxc69A8NcChdCYTOTsYEFFC3wVosRNxsEPV96VQ
	j+PKS15lk0/BZD4W5BoAAFiL/CQRDn/CI8JoucEFVI1y4g3a/LLPWIYf
X-Gm-Gg: AZFdTZfi/7Or/9bcGtWvk+jsxY/9T7vCFAlCzxU0ntTL/j6zyF5az+llAFN3sSTWITg
	9/N60918pD36xQ5xPYJidiBE0leEU8Mu6JZp7Q/Xx8Mho8zdeaSaPg3DgJlEghSbS4BTTA0R3/w
	kHGEISCBw4nmH1mks7w/e2jxoPFjokTr8D+U5K94uaYnX3OiVxmLAErPqPx49r2S2rMWmOJUdDV
	7y7IlDiLxBCTLret4a5It2rXSqf7kC8DJByLLgPBng7+/1WRRKRTly07sbQFbhmIaUo3ohk6TgE
	/fSiH2c3mK5kiCwaEwWbdjv8Y+zfdUJCP8X1wjFa/agUaEVJcoeypfb8xUAM7DHy5iS7/UPqcLQ
	Dkdh1iGUEl5AUZoN5jwlvOPnEuKkdUBI/F9se/DZRXQosRuUpDDHxoxZF0YhN6o1Uis1LEHYs+B
	oaH9v9jrvjS0yH6WRfvCO6Y3LP2+RByuQmRnaDvfQy8Gv99l6UxtP5Xtk3ecb+6eEKHHO0vffQs
	EO2SiYTkFx1gpp9hTwP7dYeQYBC3SnY9Ux28flmqmDtzB5vET1sNKhoqEy7zCUg9DZGlFAj/Von
	t1PbTmHKO3H7zrfI5pm+c2I8EJixvy+DtXa2EoG8df99r/wsEcTeCLK98gvGIH2PcVfYcz9oUsT
	gOnln/CtPtCrdnwv78YaS9nEvglS6KctBHXMoalgSoKg=
X-Received: by 2002:a17:90b:2681:b0:3ac:73c7:9c07 with SMTP id 98e67ed59e1d1-3bbbae4e2a8mr10697212a91.0.1798104369067;
        Thu, 24 Dec 2026 01:26:09 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm25381716a91.10.2026.12.24.01.26.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:26:08 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Date: Thu, 24 Dec 2026 17:25:11 +0800
Subject: [PATCH v10 06/10] phy: rockchip-samsung-dcphy: Explicitly request
 exclusive reset controls
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-dcphy-rx-v1-v10-6-cbec238464e8@gmail.com>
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
 Jason Yang <jason98166@gmail.com>, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798104342; l=2183;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=nylw2o100QWEl3dFGkLeL5/w5SM/KPB2vLv+Pk1W6Mg=;
 b=fx0ivt/2ISVToXmcntAvbylEAOgTPRyQcdpohxRY3HTjlJVlIsC2+2t7Ms6dLmGfeUWzYv/4I
 S57QauS/AGdDw3PYDXaPABgsMso0kA6IYtAvif6FOTD8z5xhqtXv+62
X-Developer-Key: i=jason98166@gmail.com; a=ed25519;
 pk=xQmD001Q/ooHl39PxyQtusbUQmgbOsSfpFryRVWZ/k4=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_012610_144910_AF3A93FD 
X-CRM114-Status: GOOD (  10.22  )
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

Since the reset controls obtained in the DC-PHY driver are exclusively
used by the DC-PHY, use exclusive reset control request API calls.

No functional change intended.

Suggested-by: Philipp Zabel <p.zabel@pengutronix.de>
Signed-off-by: Jason Yang <jason98166@gmail.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Tested-by: Sebastian Reichel <sebastian.reichel@collabora.com> # RK3588 EVB1
---
 drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
index d6acc3e2d448..4685a9dead6d 100644
--- a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
+++ b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
@@ -1596,22 +1596,22 @@ static int samsung_mipi_dcphy_probe(struct platform_device *pdev)
 	if (IS_ERR(samsung->pclk))
 		return dev_err_probe(dev, PTR_ERR(samsung->pclk), "Failed to get pclk\n");
 
-	samsung->m_phy_rst = devm_reset_control_get(dev, "m_phy");
+	samsung->m_phy_rst = devm_reset_control_get_exclusive(dev, "m_phy");
 	if (IS_ERR(samsung->m_phy_rst))
 		return dev_err_probe(dev, PTR_ERR(samsung->m_phy_rst),
 				     "Failed to get system m_phy_rst control\n");
 
-	samsung->s_phy_rst = devm_reset_control_get(dev, "s_phy");
+	samsung->s_phy_rst = devm_reset_control_get_exclusive(dev, "s_phy");
 	if (IS_ERR(samsung->s_phy_rst))
 		return dev_err_probe(dev, PTR_ERR(samsung->s_phy_rst),
 				     "Failed to get system s_phy_rst control\n");
 
-	samsung->apb_rst = devm_reset_control_get(dev, "apb");
+	samsung->apb_rst = devm_reset_control_get_exclusive(dev, "apb");
 	if (IS_ERR(samsung->apb_rst))
 		return dev_err_probe(dev, PTR_ERR(samsung->apb_rst),
 				     "Failed to get system apb_rst control\n");
 
-	samsung->grf_apb_rst = devm_reset_control_get(dev, "grf");
+	samsung->grf_apb_rst = devm_reset_control_get_exclusive(dev, "grf");
 	if (IS_ERR(samsung->grf_apb_rst))
 		return dev_err_probe(dev, PTR_ERR(samsung->grf_apb_rst),
 				     "Failed to get system grf_apb_rst control\n");

-- 
2.56.1


