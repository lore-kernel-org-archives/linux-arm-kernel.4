Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DB20606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 14:06:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HKokH/a0;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jdljkZbi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fz69IMt/n//1QBjWMVaVV0BoX6thDc49C43AQbj9TOA=; b=HKokH/a0BCFYI7
	x9aMhXsM4ss4C4L57ZirmsY5+VIP0jU328cX2Kz+4mR0TZunxyFtTBWZHsdN3CpoQbdygKNTMr6NB
	QaIeo3vVlPwZYPRvwG77mCIkcYGpW8yF4VWnFNK1QNsVHGWnDAFWVYW7qra53Pmr0kGol75hRlpga
	znMHNuFb7iDzk0nsaNIzVBtQbJOgr8cFu+VfsLtXvrjpr/6VRisuJxO63CUn5CZbu3zGR2hxDKLvc
	DN7FFkl4STddMjJqHJyhy46JWHU+en7LRapDmYtFcGa5BWSU7mX30BVVplTDLT0RFee/QAZ856fB1
	FXkeNJo/2czPZtSct5SQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjzk4-00000002b6M-3Q2L;
	Sat, 02 Jan 2027 14:05:56 +0000
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjzk2-00000002b4U-0M1w
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 14:05:55 +0000
Received: by mail-pl1-x634.google.com with SMTP id d9443c01a7336-2f76f7542edso65735385ad.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 02 Jan 2027 06:05:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798898753; x=1799503553; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fz69IMt/n//1QBjWMVaVV0BoX6thDc49C43AQbj9TOA=;
        b=jdljkZbiVHmm7SpndGG/DAUmiInltW7jtAK6dZMXTY/sxEwZ6yyN1DXJbV2Paj8hgE
         /2DvsTmmj0Z0F8AkSGm33zMjdxX0rg3cKIv/hGBt0Md6cuRSDOUdZgFK12McXzcEVD3+
         NVMEWtUGOmzrmRIMBB7HrgEbIc6JL0J4KmyZlTcaBXUXMhMYWGwITCBuuUgOuF1FgUBG
         HrArLgHzgm1gnDelcIzeUumBND6I/iTcaWPbxL3ji5B5WpLC6IxRxCP1sDHuE+/4vWb2
         CMIrG8LUq2YRQhxrFI0kTJRUmV/GzljNoxJAof0UzGQ/lreKLYt7l6BiRmgSblzZQVAZ
         /u8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798898753; x=1799503553;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fz69IMt/n//1QBjWMVaVV0BoX6thDc49C43AQbj9TOA=;
        b=xUO0W/mQoi26M0+yB7yY/1xcqFnUJhjXOzvExgQa0B1hjyLH1j2oW1qGb7SWVE7Cjp
         oNbPoDpKbTxh1k4ZcRm7rlAoGLHlfflkRalO0gvSTX/Q4A/EuO0hB29/0qyOvjW8XEHg
         dILFBrKhddJXAP/0z8zaOCSFH5hyYzqv3OLwbKsifssig1Trbe9UzKD2XW7D65Dy0VbV
         V9Q8IylOOQVUhF4wriPcoPRjGya9SZXS1LEbZKNFxwZssuRnQQ5ONRbm4xj/llEXRSsV
         eVp4wJrPPHWBES8YXKWuEhGVRe3cHCmrqATkxYJopj8o2L02t0/4ZwTRbVUJ/72J28F+
         AHGA==
X-Forwarded-Encrypted: i=1; AL+hErFkGD/ohy+aWLu4Bu2VMlmZQ5aJppAJFjn0uYsmPjYqdPTqzNjzohNsBxLeqUDnEx5xw5yRbwJQXunZX5Y4Yrn6@lists.infradead.org
X-Gm-Message-State: AB4q+uHMdiV4/NYpriRqKXbM88E7qhZWXz64VuyZyD07UZmvbjmA19bL
	ZIUjsxpI63SHv6+XFiyvOyGVMIYW2ut6ly1zK09m3I/W5LgaeFY2ygPf
X-Gm-Gg: AZFdTZdn/8g85+5Flyq9MFBM081DRqfuC+dUWH3HAwt7MwqGjWl6F18QHbK1sPMye5M
	XcrWV3WT20lJfhwH803enY6SmBdrhriYOpesNadTR2B3HAncGauP4TrmJb729c6B3UYxRtiqc41
	7DAyD7Y+ERsO+R3/njl7a1WRdZyg6AUl/hMSGoAWCz0AaGidoInRPNxHj/0VRjK3uL1LskZ+dwQ
	5aLAVib+MpsNWuzEnJKY9D2qsIOqZwhZApjdynLJiRT4cXQnqQ66GcJtNzsxyEv0v78EOInxH2h
	saB6D25NLyo8A7+Z+adTxmMx1QB9iLugPfpAnLUY0WLjPpJvQebO+ip60h8DZgD9UAEUCop8n2d
	vKE0XTnzJ+XnBh9gMNhETbv9qXvjcmI0E7iCvGR2SqphKsh+TgOmh471fhl/d/v8aBW+CV7hCbG
	/7F2/CdFdb/VhpsmvNSKJSxrMamM54TlnRyxmCDImX5d7/pfnhp65iLDkv5+qmWp/xJpRjClecY
	KtqfAhXY4Cji3OSauXEoZrD+roW/6Jpk7xdlXFmZTbOqbbTW2S0FF0FCdhPcyFrOOA9N9ffL653
	3VAHW9yiNxHg3xuUbTKIyXBUv8Udr83hPsyjLrkf21lUexoG1eJe0CtfDSJRZgO2dx0YqHL3yHI
	Wvh4vlCfwaBh3TDpIOfFCH59cXk9Yg2jnQEOg9tzbBzR0flyC
X-Received: by 2002:a17:903:3c4d:b0:2f5:34d5:54ee with SMTP id d9443c01a7336-2f7abdb1511mr234810795ad.36.1798898753017;
        Sat, 02 Jan 2027 06:05:53 -0800 (PST)
Received: from acemagic-m1.lan ([2401:7400:c804:b668:6336:cbd8:5c5c:5bf9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm289341205ad.19.2027.01.02.06.05.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:05:52 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [PATCH v2 5/7] clk: bcm: bcmbca-pmb: Add BCM47622 support
Date: Sat,  2 Jan 2027 22:04:00 +0800
Message-ID: <20270102140417.1204477-6-hjf3108@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102140417.1204477-1-hjf3108@gmail.com>
References: <20270102140417.1204477-1-hjf3108@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_060554_129353_B3186D77 
X-CRM114-Status: GOOD (  21.99  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Move the clock table to match data and add BCM47622 specific data.

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/clk/bcm/Kconfig          |  3 ++-
 drivers/clk/bcm/clk-bcmbca-pmb.c | 37 +++++++++++++++++++++++++++-----
 2 files changed, 34 insertions(+), 6 deletions(-)

diff --git a/drivers/clk/bcm/Kconfig b/drivers/clk/bcm/Kconfig
index 58f815383886..5c432701a303 100644
--- a/drivers/clk/bcm/Kconfig
+++ b/drivers/clk/bcm/Kconfig
@@ -7,7 +7,8 @@ config CLK_BCMBCA_PMB
 	default MFD_BCMBCA_PMB
 	help
 	  Provide BCM6846 PLL output, Runner, crystal, PVTMON and block-zone
-	  clocks through the Power Management Bus.
+	  clocks, and the BCM47622 PVTMON clock, through the Power Management
+	  Bus.
 
 	  The module will be called clk-bcmbca-pmb.
 
diff --git a/drivers/clk/bcm/clk-bcmbca-pmb.c b/drivers/clk/bcm/clk-bcmbca-pmb.c
index fcee63e2ffc6..f82f0b2519e0 100644
--- a/drivers/clk/bcm/clk-bcmbca-pmb.c
+++ b/drivers/clk/bcm/clk-bcmbca-pmb.c
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-only
 /*
- * Broadcom BCM6846 Power Management Bus (PMB) clocks.
+ * Broadcom BCMBCA Power Management Bus (PMB) clocks.
  *
  * PMB transactions sleep, so gating uses the prepare callbacks. Firmware
  * also uses these clocks: leave prepared clocks running and retain PLL
@@ -13,8 +13,10 @@
 #include <linux/mfd/bcmbca-pmb.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
+#include <linux/property.h>
 #include <linux/regmap.h>
 
+#include <dt-bindings/clock/brcm,bcm47622-pmb.h>
 #include <dt-bindings/clock/brcm,bcm6846-pmb.h>
 
 /* PMB register offsets are in 32-bit words. */
@@ -64,6 +66,11 @@ struct bcmbca_pmb_clock_desc {
 	const struct bcmbca_pmb_pll_layout *pll;
 };
 
+struct bcmbca_pmb_clock_data {
+	const struct bcmbca_pmb_clock_desc *descs;
+	unsigned int num_descs;
+};
+
 struct bcmbca_pmb_clock {
 	struct clk_hw hw;
 	struct device *dev;
@@ -299,10 +306,25 @@ static const struct bcmbca_pmb_clock_desc bcm6846_clocks[] = {
 	PMB_GATE(BCM6846_CLK_BIU, "biu", PMB_ZONE, 1, 39, 16),
 };
 
+static const struct bcmbca_pmb_clock_data bcm6846_clock_data = {
+	.descs = bcm6846_clocks,
+	.num_descs = ARRAY_SIZE(bcm6846_clocks),
+};
+
+static const struct bcmbca_pmb_clock_desc bcm47622_clocks[] = {
+	PMB_GATE(BCM47622_CLK_PVTMON, "pvtmon", PMB_PVTMON, 0, 2, PVTMON_CONFIG),
+};
+
+static const struct bcmbca_pmb_clock_data bcm47622_clock_data = {
+	.descs = bcm47622_clocks,
+	.num_descs = ARRAY_SIZE(bcm47622_clocks),
+};
+
 static int bcmbca_pmb_clock_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
 	struct regmap *regmap = dev_get_regmap(dev->parent, NULL);
+	const struct bcmbca_pmb_clock_data *variant;
 	struct clk_hw_onecell_data *data;
 	struct bcmbca_pmb_clock *clocks;
 	unsigned int i;
@@ -310,18 +332,21 @@ static int bcmbca_pmb_clock_probe(struct platform_device *pdev)
 
 	if (!regmap)
 		return -ENODEV;
+	variant = device_get_match_data(dev);
+	if (!variant)
+		return -ENODEV;
 
-	data = devm_kzalloc(dev, struct_size(data, hws, ARRAY_SIZE(bcm6846_clocks)),
+	data = devm_kzalloc(dev, struct_size(data, hws, variant->num_descs),
 			    GFP_KERNEL);
 	if (!data)
 		return -ENOMEM;
-	data->num = ARRAY_SIZE(bcm6846_clocks);
+	data->num = variant->num_descs;
 	clocks = devm_kcalloc(dev, data->num, sizeof(*clocks), GFP_KERNEL);
 	if (!clocks)
 		return -ENOMEM;
 
 	for (i = 0; i < data->num; i++) {
-		const struct bcmbca_pmb_clock_desc *desc = &bcm6846_clocks[i];
+		const struct bcmbca_pmb_clock_desc *desc = &variant->descs[i];
 		struct clk_parent_data parent = {};
 		struct clk_init_data init = {
 			.ops = &bcmbca_pmb_clock_ops,
@@ -330,6 +355,7 @@ static int bcmbca_pmb_clock_probe(struct platform_device *pdev)
 		init.name = devm_kasprintf(dev, GFP_KERNEL, "%s-%s", dev_name(dev), desc->name);
 		if (!init.name)
 			return -ENOMEM;
+		/* Only BCM6846 has a Runner clock. */
 		if (desc->type == PMB_RUNNER) {
 			struct clk_hw *parent_hw = data->hws[BCM6846_CLK_RDPPLL_CH1];
 
@@ -362,7 +388,8 @@ static int bcmbca_pmb_clock_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id bcmbca_pmb_clock_match[] = {
-	{ .compatible = "brcm,bcm6846-pmb-clock" },
+	{ .compatible = "brcm,bcm47622-pmb-clock", .data = &bcm47622_clock_data },
+	{ .compatible = "brcm,bcm6846-pmb-clock", .data = &bcm6846_clock_data },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, bcmbca_pmb_clock_match);
-- 
2.98.0


