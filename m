Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C342D606A321
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 13:07:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZpY7pPeM;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=XAs8MzBh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UOjQtywWiQsijcDmg5wdsU1IgPyVQWp1k6RKBTjODL4=; b=ZpY7pPeMuYN0ZB
	XCU+92XOuSI2QJgg5hUmyNWxPDp3JFp37nPNBlIXTCynjEH/8sb3rBNTJxjtDQv8luHlDJd/YRDc9
	mb6kLcpQYP6QJUoKvS3zZBuEqyuO7SFTY2YCDJSKVhzd7Rdhx2GYaJfJhxN88wVYJsmMC3+Ft/+Tt
	pVM3sGNhUqRh6o1scBP22B7bm3SFXucgC05VCoq1ZVNMdfZcmW3RggStuEfMA/X3/8COlGUHq4gXa
	0Lms+8EcVSPNSbCrQOtclL0BEVncI3gRlykj9/2d5RjhPcAvEGBIr3GBDEre/9BeHJ4yNxcGTnzPN
	ZUF1V1CxidODDsZJJ2xw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiXG-0000000FAJz-39z8;
	Thu, 24 Dec 2026 13:07:10 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiXC-0000000FAGO-1ILN
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 13:07:07 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso1823523f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 05:07:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1798117625; x=1798722425; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UOjQtywWiQsijcDmg5wdsU1IgPyVQWp1k6RKBTjODL4=;
        b=XAs8MzBh4WIq1frjxRgwQ8bk4UEoLJxJp7apo+wu+LNYG6225BVngh2RvD8vq2e0pc
         u/bgbF+5IwiIvXSQ780I/4wMDe0cOY8I7Atem9Q0QHH3bVnmLzDXD3PB/pqZfOQPphwx
         ltcfLbnz/GEqoL2Hogp04OmGdtdsMuYgXIc8chkOSb0D4P+PXvsB/rfyaXC8mODSMImJ
         AJq3CQ+3UMTnvz9//B+iK14YnMdDxKtq9DviEnNVfhJn4D0dyqBKCON0ve0DYPfbjlgM
         1ZbtZ4ztMg6v41qcSSqKV7uNrjQYDbZ6B/c8ejfI3IKcO9+JOVjlzK3tVm4AT1g1ktgO
         mMZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117625; x=1798722425;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UOjQtywWiQsijcDmg5wdsU1IgPyVQWp1k6RKBTjODL4=;
        b=F3qxVZqk/xoK+Oc7I1oAGl44KToOSE33u6TzC3OENXotK1FO6RaZjQ70HarqQrMcpd
         1IzsOvhIIvKHKM/loE5bbNSyh1KfPcKaw/AgJ5xWqHPsHMu0uAnjFX/fpRZMbLmLvExE
         mqmQ6qKSz/tpYIk9OCytNL5ZrYQe2lV5wvFoqj3KVnw/yTmVXuDCqceO3CtFD+aBVQuB
         0P8Ip5+5zHWuYE3LGDGSD4eXcr5wQuKWvFTz2k7D2wRvaI7Y0VCNuN0pJFtshGH/FvE6
         P9m5U05VwMRb1ylZtcolgXMJB09X4/Qf4p9oF69wwWraWMpWVDFyJ44m5T9pDeHIN+KS
         +zlw==
X-Forwarded-Encrypted: i=1; AL+hErEMP/bPbo+ZyjO7ZIrVO43+yHq5dB1f2HiBLOYtesmr/XNgE0yUERVyO7NYDmDF78JcHB28JfGoSEGh4e8CP03K@lists.infradead.org
X-Gm-Message-State: AB4q+uE6AJGYgj86XGB/A3H3+cZhhJAUotWixdnvdlFdz72ziCBLD9PR
	MPUL9JUlQ0K0ikalMxHXJQACV8bBfMvCzGma4uIOz+J8QCK0VP9fRdfr76139hqY7GM=
X-Gm-Gg: AZFdTZePMst68yJ4sf+aKBEl/HTwOF/ew0ZnIeagE0BYfj6wJtYQs/XgkvBsbkXoF6x
	p2qAaxyqLyNj5AXHU2Q5F1PWB+aU6Wv/8t/rsfU9dF4m+FgB5ed0ts3Fs8LZT6Z4UBncYssiXKv
	rpZ6SmwP6O1wOqEXYHD1Sgr+1P+DP5jj3UVauSn6Lsx38SeS8B0G4VfoqyOf/csfSw7dpIbAJIj
	fAKLpLCeQwC+8n86UlYm2l+LoPBw12GFYD8WhObtGz5pQifEdAg1nQDADNH0gnBpYjGHOzxe+8U
	1RM/jm8nbCyjHMtUJgi3W08TBWslABXmpI6VvTHjInCuCBU958heZQ16lwvjAaZGP4mV+6Pa3hC
	9RVAM/FodPjpRtBk7aHeP5aJn5+F+soYBWeTMFPOIm3DeqxI1/6pLCSsX/dwX9gboMwRJC6z7jw
	bs9rNRMLyazFU00yWr5vm0Keme7z6Vv1E3mG70pk6qEnWaeyZay+lfzFgEVdbv+KJacfDl2sQUz
	2hxRGBkDFuSOmbQVdHiDjaAuON4yK9vACaMttmuS52/Imm9vUC/Njudr0GMyzMQ6WiP5K4szGTr
	67kupITzWSonX8tQL4+Aq3z5L3/SxsvAzp4DMARJ8/XFxrJrf646lwkSMGIU7vLExaQ=
X-Received: by 2002:a05:6000:2ac8:b0:4ee:af0c:4239 with SMTP id ffacd0b85a97d-4effbcc9060mr10364049f8f.33.1798117624722;
        Thu, 24 Dec 2026 05:07:04 -0800 (PST)
Received: from alchark-surface.localdomain ([5.194.92.14])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0a61d2a20sm15678455f8f.7.2026.12.24.05.07.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:07:04 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Thu, 24 Dec 2026 17:06:47 +0400
Subject: [PATCH 2/6] phy: rockchip: samsung-hdptx: Manage the PHY supplies
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-rk3576-hdmi-supplies-v1-2-de2670cf7eb9@flipper.net>
References: <20261224-rk3576-hdmi-supplies-v1-0-de2670cf7eb9@flipper.net>
In-Reply-To: <20261224-rk3576-hdmi-supplies-v1-0-de2670cf7eb9@flipper.net>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
 Sandy Huang <hjc@rock-chips.com>, Andy Yan <andyshrk@163.com>, 
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 dri-devel@lists.freedesktop.org, Alexey Charkov <alchark@flipper.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4807; i=alchark@flipper.net;
 h=from:subject:message-id; bh=deU7KKZPPIAOenQgq2lgkaH8pW8NxjhLA06/AgYoSvQ=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWTrSrw+OWHzTIPVm+97me7ld9myT9c5ue7EjbkCvNx1i
 dUfQ6xaOyayMIhxMViKKbLM/bbEdqoR36xdHh5fYeawMoEMkRZpYAACFga+3MS8UiMdIz1TbUM9
 QyMdYx0jBi5OAZjqyM8M/+O6uQ/cVyw65VAu6sZ7osfnpup/wQPZjXFc2Xcap33js2D4zbZkZTh
 D3ryVfc8PGvv3tHinZCxWXTQpZ9XeY4tnN3f5MAMA
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_050706_399261_2469F43C 
X-CRM114-Status: GOOD (  19.54  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The PHY supplies have so far only stayed on because boards mark them as
always-on or boot-on, or because the regulator driver failed to report
them as enabled. Once a supply rail is reported correctly and nothing
holds it, the unused regulator cleanup switches it off, even while the
PHY drives a display. On RK3576 EVB1 this cuts the PHY's 0.75V rail
under an active HDMI link: the display loses its signal for good, and
the system locks up once the display gets switched off.

Get the supplies at probe, and keep them enabled while the PHY is in
use, i.e. runtime resumed along with its clocks. Besides the PHY core,
the clock framework resumes the PHY around its callbacks, so this also
covers the PLL being used as a clock regardless of the PHY ops,
including rate changes on an unprepared clock.

Additionally keep the supplies enabled while the PHY is initialized, for
consumers which depend on them even while the PHY sits idle, such as the
HDMI controller, without keeping the PHY clocks running for them.

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c | 47 ++++++++++++++++++++++-
 1 file changed, 46 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c b/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c
index 515646f9cb64..dbfa7e8e53c9 100644
--- a/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c
+++ b/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c
@@ -20,6 +20,7 @@
 #include <linux/pm_runtime.h>
 #include <linux/rational.h>
 #include <linux/regmap.h>
+#include <linux/regulator/consumer.h>
 #include <linux/reset.h>
 
 #define GRF_HDPTX_CON0			0x00
@@ -418,6 +419,7 @@ struct rk_hdptx_phy {
 	struct clk_bulk_data *clks;
 	int nr_clks;
 	struct reset_control_bulk_data rsts[RST_MAX];
+	struct regulator_bulk_data *supplies;
 
 	/* clk provider */
 	struct clk_hw hw;
@@ -430,6 +432,11 @@ struct rk_hdptx_phy {
 	unsigned int lanes;
 };
 
+static const struct regulator_bulk_data rk_hdptx_phy_supplies[] = {
+	{ .supply = "avdd-0v75" },
+	{ .supply = "vddio-1v8" },
+};
+
 static const struct lcpll_config rk_hdptx_frl_lcpll_cfg[] = {
 	/*                                |              pms             |      sdm       |      */
 	/*         rate, lcen, pien, cken, mdiv, mdafc, pdiv, rdiv, sdiv, deno, nsig, num, sdcn, */
@@ -2200,7 +2207,29 @@ static int rk_hdptx_phy_validate(struct phy *phy, enum phy_mode mode,
 	return rk_hdptx_phy_verify_dp_config(hdptx, &opts->dp);
 }
 
+/*
+ * Consumers may depend on the PHY supplies beyond the PHY being in use, so
+ * keep the supplies enabled while the PHY is initialized as well.
+ */
+static int rk_hdptx_phy_init(struct phy *phy)
+{
+	struct rk_hdptx_phy *hdptx = phy_get_drvdata(phy);
+
+	return regulator_bulk_enable(ARRAY_SIZE(rk_hdptx_phy_supplies),
+				     hdptx->supplies);
+}
+
+static int rk_hdptx_phy_exit(struct phy *phy)
+{
+	struct rk_hdptx_phy *hdptx = phy_get_drvdata(phy);
+
+	return regulator_bulk_disable(ARRAY_SIZE(rk_hdptx_phy_supplies),
+				      hdptx->supplies);
+}
+
 static const struct phy_ops rk_hdptx_phy_ops = {
+	.init      = rk_hdptx_phy_init,
+	.exit      = rk_hdptx_phy_exit,
 	.power_on  = rk_hdptx_phy_power_on,
 	.power_off = rk_hdptx_phy_power_off,
 	.set_mode = rk_hdptx_phy_set_mode,
@@ -2480,6 +2509,7 @@ static int rk_hdptx_phy_runtime_suspend(struct device *dev)
 	struct rk_hdptx_phy *hdptx = dev_get_drvdata(dev);
 
 	clk_bulk_disable_unprepare(hdptx->nr_clks, hdptx->clks);
+	regulator_bulk_disable(ARRAY_SIZE(rk_hdptx_phy_supplies), hdptx->supplies);
 
 	return 0;
 }
@@ -2489,9 +2519,19 @@ static int rk_hdptx_phy_runtime_resume(struct device *dev)
 	struct rk_hdptx_phy *hdptx = dev_get_drvdata(dev);
 	int ret;
 
+	ret = regulator_bulk_enable(ARRAY_SIZE(rk_hdptx_phy_supplies),
+				    hdptx->supplies);
+	if (ret) {
+		dev_err(hdptx->dev, "Failed to enable supplies: %d\n", ret);
+		return ret;
+	}
+
 	ret = clk_bulk_prepare_enable(hdptx->nr_clks, hdptx->clks);
-	if (ret)
+	if (ret) {
 		dev_err(hdptx->dev, "Failed to enable clocks: %d\n", ret);
+		regulator_bulk_disable(ARRAY_SIZE(rk_hdptx_phy_supplies),
+				       hdptx->supplies);
+	}
 
 	return ret;
 }
@@ -2557,6 +2597,11 @@ static int rk_hdptx_phy_probe(struct platform_device *pdev)
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to get resets\n");
 
+	ret = devm_regulator_bulk_get_const(dev, ARRAY_SIZE(rk_hdptx_phy_supplies),
+					    rk_hdptx_phy_supplies, &hdptx->supplies);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to get supplies\n");
+
 	hdptx->grf = syscon_regmap_lookup_by_phandle(dev->of_node,
 						     "rockchip,grf");
 	if (IS_ERR(hdptx->grf))

-- 
2.56.1


