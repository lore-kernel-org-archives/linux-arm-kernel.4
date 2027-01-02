Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52863606A685
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 14:06:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jbRfD9cD;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pNWSII9m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NRXhixYboI44R6SpGst3pYfucvwn0nSAXSl3Hxr5UqA=; b=jbRfD9cDI9lf2L
	6U5cx5/idj88awL4mewb9SClxMuRScYziqBZKewBHSAhtgd755crtvYRwBQqwW2DW1tC8DWPDJJgZ
	9zb+4uGlfRa4dbU+KstsM2r2D/V7BPTApHjL9bYkvWJZW/0QhZUn/hxTuWuiq18BifWh2E8w4gwZt
	+gxop4YuJVEKTJeJtsm5IXQDlU+sNNYfgb8YklCdX3+IHgLYH77Xkc87Y+FobwJscZ+Px8jWJNLUu
	tNczSNmCCXRt1ABNkLQQ/PJeEIgwGx+Ng8JhkZ0RHJ+oz3gWM3G8MGz+UN4F/zdXXr5WP2B9gjyMl
	OFn/7nixlYsIRArSN40Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjzkD-00000002bBu-3tgs;
	Sat, 02 Jan 2027 14:06:05 +0000
Received: from mail-pl1-x632.google.com ([2607:f8b0:4864:20::632])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjzkB-00000002bA8-0X4y
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 14:06:04 +0000
Received: by mail-pl1-x632.google.com with SMTP id d9443c01a7336-2fa4938ff44so3014455ad.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 02 Jan 2027 06:06:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798898762; x=1799503562; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NRXhixYboI44R6SpGst3pYfucvwn0nSAXSl3Hxr5UqA=;
        b=pNWSII9msJVt4jlYnPtci/ekAx3P80kW6YYN1IyHTaTNfgzXRnjok5xGniEw2ekTWF
         /ZSUTD79iTMFdezIzv5E8m6IC31NLzh8nQ44JK3s56Y+ysP/Rg480xCk70/HKu6EYcKX
         49amDYq+mOgvX/0tbGZY7n0QsE3e+DEka3x1Yl506Pg0e8rMKSL0dqcIkAUnUBCTzC/M
         OhJ5LqSolELjdxeC0P8KG5DYionfFa6lbN6RdGoERPyIZJfIetv9KVHroUPLqxwWyhCv
         0BC8kNEvlLN/vYqgt9KwTECZCOyH6XI5J/rgQAWnjDDqNEiRpp4kWaDPemg0XVPvzTJT
         OqTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798898762; x=1799503562;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NRXhixYboI44R6SpGst3pYfucvwn0nSAXSl3Hxr5UqA=;
        b=kKM865RwsE/LL3dVqvcEwmtweeqq8UXC7D6mNU1TZWsFE1TVFVIUchLmihYvY6VVf8
         AJCZYZhTZ/BAsHBz+9bXMntvzNRUrQlQrS7QTcxGc0CqqFq11GGxYhBQ0dIL5FRLsYqO
         v4CNL5fqup01Lz4C2seL7QU4s/t5z0PS/nUgAKznmTygjb7M981BCNKiXiQYFHs6wutY
         SLuYmrZUin9yb9q7nlHMzFNyM3S3eIcQ+3ipCj/CdODGlGyf4EzKlrtZs3GYAOsU23RA
         YnidzvxJpRE5nTd4TI8SA0Jy5QGWEj/rJ4ns7rGp1QiiIqDWK3GYAZuQ+6BCKRhxjqUD
         fZaw==
X-Forwarded-Encrypted: i=1; AL+hErFyUvzpdH2/8x18oNK4Ax2SoegYekpFt9hgi49IxutoXWO+AyF3L22Tjqt/PFcDbhgKNwisJa9hRp7/2sniRMnr@lists.infradead.org
X-Gm-Message-State: AB4q+uHFRmpnPzqF27I/UXUND+FaQRbjxPQi39KFC0wt0gTy85n+4GS4
	Ny+E1j/p76XTFEzLdIDhTU0v9pEMdtCYCSof9lHcNNQtTzYoxNSxnSig
X-Gm-Gg: AZFdTZerx7cjwZdWGzFddmwPCohlJz+MV50w+VOmo+/6azTcqTwpoDubkmLPjxiEXJJ
	5xoVT2z0fj0nKjKkXohN01fceZNI2Aq0bBkclLK2Dn7ak+SVkgaBWrT/w7LTJquc0ho7vBHyOfb
	QesO3Z/WD+SjAjHb//tUDqYTqT1Wp/w/SvVOGQSzjGFznao/BZEm1r6BA4Wfm8/4NR+cwULdmVL
	N0ta5nKUOgUz86uZrRdRfTW9XBJEflFfQsDdeViG1ViFIkMTgPcd18RNNXBYh/PHolDEimBdkg2
	QZa/ckepDnGcRbrJxKd7wKi/CexGAqyEgTku+szR6yiX1jgfD+bvcnT5wK/mtFYvfNJlRNbCaxl
	5oIKTkih7nhT02QkpdYMRF9Y6VSzaVca+OoHwWcd+0HQSoFnPhMoDM+fmDjcZkyEaQdQM8FInRR
	yy7GxdKbxyPgozJqTJnpTbKHxlL417hOZS1uie8Bad38flre5lZqXAjQxqDaKi8hPsCCx8NY24R
	sAV2xcUyLDnQsEcDJNFjtwa1I6WL3zJ3H/KNczjHlOWxZS4hj/V7HFuPNAb8FRTck5VGtAUpRVr
	cmMvOlhbEY/7b/bciSo82zERplzRRTn6jKofI0OET4xSN14skiyKR0/dxLXgoS6ctkcpDPLZxeG
	YHNxIuetNv5zcFWuUX5wQxj5/W9sXqbnfQNAhbBgphd1TwTvk5lHftiTBRJ9gJfeB3fLSag==
X-Received: by 2002:a17:902:e948:b0:2f5:4c9b:706b with SMTP id d9443c01a7336-2f77236f990mr259853835ad.40.1798898762055;
        Sat, 02 Jan 2027 06:06:02 -0800 (PST)
Received: from acemagic-m1.lan ([2401:7400:c804:b668:6336:cbd8:5c5c:5bf9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm289341205ad.19.2027.01.02.06.05.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:06:01 -0800 (PST)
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
Subject: [PATCH v2 6/7] hwmon: (bcm_pmb_pvtmon) Add BCM47622 support
Date: Sat,  2 Jan 2027 22:04:01 +0800
Message-ID: <20270102140417.1204477-7-hjf3108@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102140417.1204477-1-hjf3108@gmail.com>
References: <20270102140417.1204477-1-hjf3108@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_060603_215189_3DCC0FA8 
X-CRM114-Status: GOOD (  24.48  )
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

Move the bus and device numbers to match data and
add BCM47622 specific data.

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 Documentation/hwmon/bcm_pmb_pvtmon.rst |  8 ++-
 drivers/hwmon/Kconfig                  |  6 +--
 drivers/hwmon/bcm_pmb_pvtmon.c         | 73 +++++++++++++++++++-------
 3 files changed, 63 insertions(+), 24 deletions(-)

diff --git a/Documentation/hwmon/bcm_pmb_pvtmon.rst b/Documentation/hwmon/bcm_pmb_pvtmon.rst
index 8d2412daeed1..1d4bd9175f78 100644
--- a/Documentation/hwmon/bcm_pmb_pvtmon.rst
+++ b/Documentation/hwmon/bcm_pmb_pvtmon.rst
@@ -9,6 +9,10 @@ Supported chips:
 
     Access: Power Management Bus (PMB), bus 1, device 6
 
+  * Broadcom BCM47622 (BCM6755) PVTMON
+
+    Access: Power Management Bus (PMB), bus 0, device 2
+
 Author: Linus Walleij <linusw@kernel.org>
 
 Description
@@ -26,8 +30,8 @@ Sysfs attributes
 ----------------
 
 All attributes are read-only. Temperature is reported in millidegrees
-Celsius and voltages in millivolts, using the BCM6846 vendor conversion
-formulas and input-divider ratios.
+Celsius and voltages in millivolts, using the vendor conversion formulas
+and input-divider ratios, which BCM6846 and BCM47622 share.
 
 ================ ================================
 Attribute        Description
diff --git a/drivers/hwmon/Kconfig b/drivers/hwmon/Kconfig
index 5e42c3dc70f1..94465a8ad47f 100644
--- a/drivers/hwmon/Kconfig
+++ b/drivers/hwmon/Kconfig
@@ -346,9 +346,9 @@ config SENSORS_BCM_PMB_PVTMON
 	default MFD_BCMBCA_PMB
 	help
 	  Enable temperature and voltage monitoring through the
-	  Power Management Bus on Broadcom BCM6846. With THERMAL_OF enabled, the
-	  temperature channel also supplies the thermal zones described in
-	  the device tree.
+	  Power Management Bus on Broadcom BCM6846 and BCM47622. With
+	  THERMAL_OF enabled, the temperature channel also supplies the thermal
+	  zones described in the device tree.
 
 	  This driver can also be built as a module called bcm_pmb_pvtmon.
 
diff --git a/drivers/hwmon/bcm_pmb_pvtmon.c b/drivers/hwmon/bcm_pmb_pvtmon.c
index 3c58e0be3251..0b7b9ed74162 100644
--- a/drivers/hwmon/bcm_pmb_pvtmon.c
+++ b/drivers/hwmon/bcm_pmb_pvtmon.c
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-only
 /*
- * Broadcom BCM6846 process, voltage and temperature monitor (PVTMON).
+ * Broadcom BCMBCA process, voltage and temperature monitor (PVTMON).
  */
 
 #include <linux/bitfield.h>
@@ -9,12 +9,10 @@
 #include <linux/mfd/bcmbca-pmb.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
+#include <linux/property.h>
 #include <linux/regmap.h>
 #include <linux/reset.h>
 
-#define PVTMON_BUS		1
-#define PVTMON_DEVICE		6
-
 /* PMB register offsets are in 32-bit words. */
 #define PVTMON_CONFIG		17
 #define PVTMON_RESET_N		BIT(0)
@@ -31,7 +29,7 @@
 #define PVTMON_SAMPLES		GENMASK(26, 24)
 #define PVTMON_CHANNEL_ENABLE	BIT(31)
 
-/* BCM6846 voltage channel labels and input-divider ratios. */
+/* BCM6846/BCM47622 voltage channel labels and input-divider ratios. */
 static const struct {
 	const char *label;
 	unsigned int divisor;
@@ -45,10 +43,28 @@ static const struct {
 	{ "Vtest", 10 },
 };
 
-static int bcm_pmb_pvtmon_init(struct regmap *regmap,
+struct bcm_pmb_pvtmon_data {
+	const char *name;
+	u8 bus;
+	u8 device;
+};
+
+struct bcm_pmb_pvtmon {
+	struct regmap *regmap;
+	const struct bcm_pmb_pvtmon_data *data;
+};
+
+static unsigned int bcm_pmb_pvtmon_reg(const struct bcm_pmb_pvtmon *pvt,
+				       unsigned int offset)
+{
+	return BCMBCA_PMB_REG(pvt->data->bus, pvt->data->device, offset);
+}
+
+static int bcm_pmb_pvtmon_init(struct bcm_pmb_pvtmon *pvt,
 			       struct reset_control *reset)
 {
-	unsigned int reg = BCMBCA_PMB_REG(PVTMON_BUS, PVTMON_DEVICE, PVTMON_CONFIG);
+	struct regmap *regmap = pvt->regmap;
+	unsigned int reg = bcm_pmb_pvtmon_reg(pvt, PVTMON_CONFIG);
 	u32 config, acq, channel;
 	unsigned int i;
 	int ret;
@@ -67,13 +83,12 @@ static int bcm_pmb_pvtmon_init(struct regmap *regmap,
 			return ret;
 	}
 
-	ret = regmap_read(regmap, BCMBCA_PMB_REG(PVTMON_BUS, PVTMON_DEVICE,
-						 PVTMON_ACQ_CONFIG), &acq);
+	ret = regmap_read(regmap, bcm_pmb_pvtmon_reg(pvt, PVTMON_ACQ_CONFIG), &acq);
 	if (ret)
 		return ret;
 
 	for (i = 0; i < PVTMON_NUM_CHANNELS; i++) {
-		reg = BCMBCA_PMB_REG(PVTMON_BUS, PVTMON_DEVICE, PVTMON_CHANNEL_BASE + i);
+		reg = bcm_pmb_pvtmon_reg(pvt, PVTMON_CHANNEL_BASE + i);
 		ret = regmap_read(regmap, reg, &channel);
 		if (ret)
 			return ret;
@@ -90,8 +105,7 @@ static int bcm_pmb_pvtmon_init(struct regmap *regmap,
 
 	if (!(acq & PVTMON_ACCUM_ENABLE))
 		return regmap_update_bits(regmap,
-					  BCMBCA_PMB_REG(PVTMON_BUS, PVTMON_DEVICE,
-							 PVTMON_ACQ_CONFIG),
+					  bcm_pmb_pvtmon_reg(pvt, PVTMON_ACQ_CONFIG),
 					  PVTMON_SKIP_LENGTH | PVTMON_ACCUM_ENABLE,
 					  PVTMON_ACCUM_ENABLE | FIELD_PREP(PVTMON_SKIP_LENGTH, 8));
 
@@ -101,7 +115,7 @@ static int bcm_pmb_pvtmon_init(struct regmap *regmap,
 static int bcm_pmb_pvtmon_read(struct device *dev, enum hwmon_sensor_types type,
 			       u32 attr, int channel, long *val)
 {
-	struct regmap *map = dev_get_drvdata(dev);
+	struct bcm_pmb_pvtmon *pvt = dev_get_drvdata(dev);
 	unsigned int index;
 	u32 value;
 	int ret;
@@ -122,9 +136,8 @@ static int bcm_pmb_pvtmon_read(struct device *dev, enum hwmon_sensor_types type,
 	}
 
 	/* Release the PMB between samples so other clients can make progress. */
-	ret = regmap_read_poll_timeout(map,
-				       BCMBCA_PMB_REG(PVTMON_BUS, PVTMON_DEVICE,
-						      PVTMON_CHANNEL_BASE + index),
+	ret = regmap_read_poll_timeout(pvt->regmap,
+				       bcm_pmb_pvtmon_reg(pvt, PVTMON_CHANNEL_BASE + index),
 				       value, value & PVTMON_VALID, 1000, 100000);
 	if (ret)
 		return ret;
@@ -182,6 +195,7 @@ static int bcm_pmb_pvtmon_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
 	struct regmap *regmap = dev_get_regmap(dev->parent, NULL);
+	struct bcm_pmb_pvtmon *pvt;
 	struct device *hwmon;
 	struct reset_control *reset;
 	struct clk *clk;
@@ -190,6 +204,14 @@ static int bcm_pmb_pvtmon_probe(struct platform_device *pdev)
 	if (!regmap)
 		return -ENODEV;
 
+	pvt = devm_kzalloc(dev, sizeof(*pvt), GFP_KERNEL);
+	if (!pvt)
+		return -ENOMEM;
+	pvt->regmap = regmap;
+	pvt->data = device_get_match_data(dev);
+	if (!pvt->data)
+		return -ENODEV;
+
 	reset = devm_reset_control_get_exclusive(dev, NULL);
 	if (IS_ERR(reset))
 		return dev_err_probe(dev, PTR_ERR(reset), "failed to get PVTMON reset\n");
@@ -198,11 +220,11 @@ static int bcm_pmb_pvtmon_probe(struct platform_device *pdev)
 	if (IS_ERR(clk))
 		return dev_err_probe(dev, PTR_ERR(clk), "failed to enable PVTMON clock\n");
 
-	ret = bcm_pmb_pvtmon_init(regmap, reset);
+	ret = bcm_pmb_pvtmon_init(pvt, reset);
 	if (ret)
 		return dev_err_probe(dev, ret, "failed to initialize PVTMON\n");
 
-	hwmon = devm_hwmon_device_register_with_info(dev, "bcm6846_pvtmon", regmap,
+	hwmon = devm_hwmon_device_register_with_info(dev, pvt->data->name, pvt,
 						     &bcm_pmb_pvtmon_chip_info, NULL);
 	if (IS_ERR(hwmon))
 		return dev_err_probe(dev, PTR_ERR(hwmon), "failed to register hwmon device\n");
@@ -211,8 +233,21 @@ static int bcm_pmb_pvtmon_probe(struct platform_device *pdev)
 	return 0;
 }
 
+static const struct bcm_pmb_pvtmon_data bcm47622_pvtmon_data = {
+	.name = "bcm47622_pvtmon",
+	.bus = 0,
+	.device = 2,
+};
+
+static const struct bcm_pmb_pvtmon_data bcm6846_pvtmon_data = {
+	.name = "bcm6846_pvtmon",
+	.bus = 1,
+	.device = 6,
+};
+
 static const struct of_device_id bcm_pmb_pvtmon_of_match[] = {
-	{ .compatible = "brcm,bcm6846-pmb-pvtmon" },
+	{ .compatible = "brcm,bcm47622-pmb-pvtmon", .data = &bcm47622_pvtmon_data },
+	{ .compatible = "brcm,bcm6846-pmb-pvtmon", .data = &bcm6846_pvtmon_data },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, bcm_pmb_pvtmon_of_match);
-- 
2.98.0


