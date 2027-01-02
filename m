Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5890606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 14:05:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ePXoHKeZ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YxA6/g++
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=16QXUz6ff3h9Se1gAOTb6tMgIH8J8VbbkUJy1uLwwzg=; b=ePXoHKeZQtaYsq
	VnILn7lhypbUOizHPKF6pcFaj0SJq2pWJyeoVlXJOpHEBpP2Sdli2Tj5GvYnTQw4yUI1Ck4Vby1pG
	Z7If/q/YF6sTsF73vIdWteHL2P9avwMTjyNMv03zi33Lv34si3gDtS7pif0VARMo8LEKUC5CJ39El
	di4ch3t8fhg1t7ZIKOHHfjEgaUS8jpvFAH9AMJdaxMIFl5h1lZOtFJ85g2ZPJVXFtKB7EBfIu9aq3
	R4F6aEKJUpRlhKOIDG9lp1l13PYhhvUfd1XAKzmBMjYuRMKUANigCrpF5GjvqwTl8gch+x26lKtpS
	6h290GNO18VA651hCCwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjzjn-00000002ayG-21uQ;
	Sat, 02 Jan 2027 14:05:39 +0000
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjzjl-00000002axM-2BIm
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 14:05:38 +0000
Received: by mail-pl1-x62a.google.com with SMTP id d9443c01a7336-2f71743cfafso53738935ad.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 02 Jan 2027 06:05:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798898736; x=1799503536; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=16QXUz6ff3h9Se1gAOTb6tMgIH8J8VbbkUJy1uLwwzg=;
        b=YxA6/g++fd0uM3iQeTkmMOeEpmyDrlnhUfflCUqgd68a0PS/P0VPvxxmfDdJN6AcJH
         kW2FUu1bZeX6oEjydem4UPW2VzcjMxxImApDbOAbrcsN73xS6SZTZy7YOvR1zdy4pz8N
         lb2ad+1CX1BMKiHyEHpoACppkrOlRow5H7LFpuxHFoV321pYOyB7uRyibpeSdu0fDWrz
         YkX6rf+qe1Mv8hgG0vxICDy7085e4YQ9MdPcrOhuena+Bkb++9P82RGupGIxJkPhSG2y
         4T03K/DHMRJLu87es7mNEyAbtRrZKZlhd/uZIZNvf415lehk+6/G0ONlN63zfkP6FJ/v
         5W+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798898736; x=1799503536;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=16QXUz6ff3h9Se1gAOTb6tMgIH8J8VbbkUJy1uLwwzg=;
        b=s8AKrD7Vm4aINCryBZ5JlV/4uMdw2jfYEU8WIk7pQC1CL9t6t1H41kcfSIxBoqzNEF
         sxkrdZZ4rxLlncInk+pHBkkK6D5iGHxb+rc5Rw3JN/nsFeKworuNUlCTjB92/wNDmN7y
         QcaNhv0tM5LnRKYUpCQYb3vJoByADdiCACsAWHywvDgkztZttTjHCFjZ+X40gtl2pt2i
         0a2n8+Dp31hqByat7Vhh20Dh0+VU/nPajPanFD1N1oMBZp8eYvPSYzB5oeSE1AoAwGhZ
         kPnhif6FrxrTAWwbK02kSvD3nvVPMULURQLMxFTgoTzjvRGpkyrO/ISqQlw/9bRqtlCH
         iy7Q==
X-Forwarded-Encrypted: i=1; AL+hErGZxsKyvNhhp0AC4l2qKH8rRJJMcbQmMTiv8+o9YyPwRe0B5qy+OSZMN3nv9H7csYCCb1X0OXViyrG5wWGfK1rt@lists.infradead.org
X-Gm-Message-State: AB4q+uHwvVbGmfyvfdgHFjqFLanr3764hH/hy8hzt5TChlG++4MiVML/
	wbYQoxHfirErvIHg2TWhXlTCYuCWffFCwaz0y9aaXx9TICKGOaBwbJme
X-Gm-Gg: AZFdTZc9fZPy7PwLEcal74ZJ9g83jSFrB/PeQXS4WM12YtFM8F/azKvDrWI6Sh4kJg1
	totbrO683rs4XXIIccsA62Fx+gcd/z3yX2t4Wwe5TBvxHN/K6JkPvs85s4VgLR2Nl3sed77DXjq
	mBcG6lAp63c1LYD59wCdwmgYqqfPBUhsmXb5l1X+RocwI60HuszLcxCTVnSKNF6yKK7rKaA6imr
	cK0JKRRLRzE4F53rQi4IzTvcHjjPyW3FvJeDNx0w5VlLf2FAAOVtlOvlNhHqHSORCdTfeMJXtNe
	CIr4FqMmSjm4aOw8Z1mXTbCORUCWCG7esN8Ze3N1jpthPYejvUJNTrMLZLd3ZULAOJnGua+/0lI
	FaG/OHkwm0CRkjW39KHH8E2+W3hjyZXDp2sbXracA4dgnzpavdELCppam6CSj5O+GpG9oeyfCZk
	PNrvvqEcpM4w8fIILiQN4mhFv83Vo6MQJkJnROx1HdZ9sIGpkBqDwV9+PN35jq7bCVa4RqaQ4ET
	VdubWCflOZu5AorjeKZvqgQEgTzeVXdCijy5DeZGwdJmD5cTUufoBG3hjvw7eWYiqJOgW3OWsOR
	CYPBAJ9Q0RMgZyv88XLyDOGebJfCASa1LWj+pCb3K/KBTCK1ZEe7OK41La7lF4hCdDq8/Pe0rit
	tnERFc6BB1X22jMSn7NuPMBR2uHxA05+CWR62o7PzQwMntvZieQ==
X-Received: by 2002:a17:902:fc85:b0:2f7:7005:bafd with SMTP id d9443c01a7336-2f7722eb4e8mr306831895ad.40.1798898736384;
        Sat, 02 Jan 2027 06:05:36 -0800 (PST)
Received: from acemagic-m1.lan ([2401:7400:c804:b668:6336:cbd8:5c5c:5bf9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm289341205ad.19.2027.01.02.06.05.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:05:36 -0800 (PST)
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
Subject: [PATCH v2 3/7] pmdomain: bcm: bcmbca-pmb: Add BCM47622 support
Date: Sat,  2 Jan 2027 22:03:58 +0800
Message-ID: <20270102140417.1204477-4-hjf3108@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102140417.1204477-1-hjf3108@gmail.com>
References: <20270102140417.1204477-1-hjf3108@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_060537_562375_F1231961 
X-CRM114-Status: GOOD (  20.25  )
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

The BCM47622 uses the same zone control layout as the BCM6846.

Move the domain table to match data and add BCM47622 specific data.

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/pmdomain/bcm/Kconfig      |  5 ++--
 drivers/pmdomain/bcm/bcmbca-pmb.c | 44 +++++++++++++++++++++++++++----
 2 files changed, 42 insertions(+), 7 deletions(-)

diff --git a/drivers/pmdomain/bcm/Kconfig b/drivers/pmdomain/bcm/Kconfig
index fb0c2baea156..66b92e875490 100644
--- a/drivers/pmdomain/bcm/Kconfig
+++ b/drivers/pmdomain/bcm/Kconfig
@@ -38,8 +38,9 @@ config BCMBCA_PMB_POWER
 	default MFD_BCMBCA_PMB
 	select PM_GENERIC_DOMAINS
 	help
-	  Provide power domains for BCM6846 blocks through the shared PMC3
-	  Power Management Bus regmap, including the XRDP packet processor.
+	  Provide power domains for BCM6846 and BCM47622 blocks through the
+	  shared PMC3 Power Management Bus regmap, including the XRDP packet
+	  processor of BCM6846 and the SPU crypto engine of BCM47622.
 
 config BCM63XX_POWER
 	bool "BCM63xx power domain driver"
diff --git a/drivers/pmdomain/bcm/bcmbca-pmb.c b/drivers/pmdomain/bcm/bcmbca-pmb.c
index 9a631b7b0360..990bde20304f 100644
--- a/drivers/pmdomain/bcm/bcmbca-pmb.c
+++ b/drivers/pmdomain/bcm/bcmbca-pmb.c
@@ -1,16 +1,18 @@
 // SPDX-License-Identifier: GPL-2.0-only
-/* Broadcom BCM6846 BPCM power zones, accessed through the PMC3 PMB regmap. */
+/* Broadcom BCMBCA BPCM power zones, accessed through the PMC3 PMB regmap. */
 
 #include <linux/bits.h>
 #include <linux/mfd/bcmbca-pmb.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
 #include <linux/pm_domain.h>
+#include <linux/property.h>
 #include <linux/regmap.h>
 
+#include <dt-bindings/power/brcm,bcm47622-pmb.h>
 #include <dt-bindings/power/brcm,bcm6846-pmb.h>
 
-/* BCM6846 BPCM zone control, in PMB words, with eight words per zone. */
+/* BCM6846/BCM47622 BPCM zone control, in PMB words, with eight words per zone. */
 #define BCM6846_ZONE_CONTROL(zone)	(32 + (zone) * 8)
 #define BCM6846_ZONE_DPG_EN		BIT(8)
 #define BCM6846_ZONE_POWER_DOWN		BIT(9)
@@ -33,6 +35,11 @@ struct bcmbca_pmb_power_data {
 	unsigned int flags;
 };
 
+struct bcmbca_pmb_power_variant {
+	const struct bcmbca_pmb_power_data *domains;
+	unsigned int num_domains;
+};
+
 struct bcmbca_pmb_power_domain {
 	struct generic_pm_domain genpd;
 	struct device *dev;
@@ -86,6 +93,28 @@ static const struct bcmbca_pmb_power_data bcm6846_domains[] = {
 	},
 };
 
+static const struct bcmbca_pmb_power_variant bcm6846_power_variant = {
+	.domains = bcm6846_domains,
+	.num_domains = ARRAY_SIZE(bcm6846_domains),
+};
+
+static const struct bcmbca_pmb_power_block bcm47622_crypto[] = {
+	{ .bus = 0, .device = 1, .zones = 1 },
+};
+
+static const struct bcmbca_pmb_power_data bcm47622_domains[] = {
+	[BCM47622_PD_CRYPTO] = {
+		.name = "crypto",
+		.blocks = bcm47622_crypto,
+		.num_blocks = ARRAY_SIZE(bcm47622_crypto),
+	},
+};
+
+static const struct bcmbca_pmb_power_variant bcm47622_power_variant = {
+	.domains = bcm47622_domains,
+	.num_domains = ARRAY_SIZE(bcm47622_domains),
+};
+
 static unsigned int bcmbca_pmb_zone_reg(const struct bcmbca_pmb_power_block *block,
 					unsigned int zone)
 {
@@ -205,6 +234,7 @@ static int bcmbca_pmb_power_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
 	struct regmap *regmap = dev_get_regmap(dev->parent, NULL);
+	const struct bcmbca_pmb_power_variant *variant;
 	struct bcmbca_pmb_power_domain *domains;
 	struct genpd_onecell_data *onecell;
 	unsigned int i;
@@ -213,11 +243,14 @@ static int bcmbca_pmb_power_probe(struct platform_device *pdev)
 
 	if (!regmap)
 		return -ENODEV;
+	variant = device_get_match_data(dev);
+	if (!variant)
+		return -ENODEV;
 
 	onecell = devm_kzalloc(dev, sizeof(*onecell), GFP_KERNEL);
 	if (!onecell)
 		return -ENOMEM;
-	onecell->num_domains = ARRAY_SIZE(bcm6846_domains);
+	onecell->num_domains = variant->num_domains;
 	onecell->domains = devm_kcalloc(dev, onecell->num_domains,
 					sizeof(*onecell->domains), GFP_KERNEL);
 	domains = devm_kcalloc(dev, onecell->num_domains, sizeof(*domains), GFP_KERNEL);
@@ -229,7 +262,7 @@ static int bcmbca_pmb_power_probe(struct platform_device *pdev)
 
 		pd->dev = dev;
 		pd->regmap = regmap;
-		pd->data = &bcm6846_domains[i];
+		pd->data = &variant->domains[i];
 		pd->genpd.name = pd->data->name;
 		pd->genpd.flags = pd->data->flags;
 		pd->genpd.power_on = bcmbca_pmb_power_on;
@@ -260,7 +293,8 @@ static int bcmbca_pmb_power_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id bcmbca_pmb_power_of_match[] = {
-	{ .compatible = "brcm,bcm6846-pmb-power" },
+	{ .compatible = "brcm,bcm47622-pmb-power", .data = &bcm47622_power_variant },
+	{ .compatible = "brcm,bcm6846-pmb-power", .data = &bcm6846_power_variant },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, bcmbca_pmb_power_of_match);
-- 
2.98.0


