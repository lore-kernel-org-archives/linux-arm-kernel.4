Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9A98606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 07:34:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PoePyLoH;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SuYEunIo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=i587rbj+I1bgOAQapgX+N/H8bZJHSHwMkHXjrbTWbNk=; b=PoePyLoHw6p5ww
	PIHw2theEd5KYDjdHsIDJgmS20df/1MW1DVIDNLGogRIIOUL5uBKp1H4B3TUA0i7AHy4YbhD72adJ
	4Tjww0hbd9VXRYRPfg4e2KKmtYj9qHaMZJwvvrZPlhX3JqqDeqJT/FuKiKRLRtul7PwZc/DhmfxqO
	mGL483+Yj8Z3CjOWXI36nN6T7TcvIhc5aN/ytDwwnygrUtyYp0DD2xkkQjIqWasu7VaxwcYCMW2l3
	4Xi0E8jgWJK/lTDqFmABm1IVCX7+/0x+dY2g8dzYdE8L85H4SQriwQaVh983i6vx21fUtAKPdpbir
	HgZnfwIREuRpLikCBzFA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgdKt-0000000EcZd-2yPu;
	Thu, 24 Dec 2026 07:34:03 +0000
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgdKp-0000000EcXd-48Cy
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 07:34:01 +0000
Received: by mail-dy1-x132a.google.com with SMTP id 5a478bee46e88-3282db206d3so1822726eec.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 23:33:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097639; x=1798702439; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i587rbj+I1bgOAQapgX+N/H8bZJHSHwMkHXjrbTWbNk=;
        b=SuYEunIorSajjMGMcGg330pecFJn5ZMV6dJorNNN01cSbY9Xi5Jv+mRWfgnWOiaETs
         dUgSqaBuQmHr94qy5M0Fu7kS8E4Q3L2t9VoB3bVxuAN5qzPpcapzzosR0T0+S/DSAHFa
         OoS8bH0aQRNcn1jYMuU9/Y+EUmCaotRYEdQYO9DmGpsK+UufLxPAAsy2563HhTsBLHuh
         VSBFT0M9wKhbbadPk2glkV6S6hNjwBZr0R5RTq5I6h3/Oio/3TbWgUtL/46KmM+FmWd2
         Eq9/CEgggD4/ugT67TNreUIte1IoHSjqbRSv6FnRIuJP8QZiLnydGzHpwOUL17fdo9ZM
         DtLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097639; x=1798702439;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i587rbj+I1bgOAQapgX+N/H8bZJHSHwMkHXjrbTWbNk=;
        b=RVI/x05NA1iEigyaLjSzi9xcSWeARLOWEiSUQ01czxdlSw5Frz1aLU+fE/Gbx/BDbJ
         c2Al7OxUFN8zGJhhYB06hXKs420HU/RFQELCzQC57tFS1Xdj0wKYJFMdy3yzuqnXUkli
         OGYpv4vk03kpFOK3lKTwl9VX48pP1LcfnwNWoNM5Rf/z6P5kl/Q+m4nPutSvKTaeLUlq
         VlU+CW9d4BvTHcK/aexJ9Ri2k/UV4B6NcyUaSIt1XRwOSSY14LiI+IB7kjsD7EtJsc9L
         4v0uTnxZ08bysAz8EOAZ+4bllbJ+hiFs0FTVgI/sOfFCWiGI1MQwTSuI/gIS+b1H3+r0
         Vf+A==
X-Forwarded-Encrypted: i=1; AL+hErFz00jG05BQKWwJV2Wiw/u5qvh/kWn2oLMucVe0ZybeWmpwtKFXlkaoU+KIVY1N5OqaBJxHbmc528oOw5pcH0Ka@lists.infradead.org
X-Gm-Message-State: AB4q+uF0eIliGFJU6SGLza+YiqzsEYOsOSz37B7DY3Kx5vqR3gsJ6ZcI
	0d440eEIV7XdRPtJOclsPdokxKYFudpSc8aBsP9FglmP92ywRUNTMJTR
X-Gm-Gg: AZFdTZc20dd3EWYwBg2j+OhL5fBwnX/mK3Y+ABUPQqzcQKjSieKWWUsPX4Hg7NfKwZF
	A9j6S8NGybGZYL+ptw9yMFXNaemFe6Hcgbxh6rQUSXX+0dbCW2cVeS7pNJgDGXEZ/3A/r+7CxK3
	XtEBoRgN0AdVJbBKr9jySZI5yNFOOtyftNSzoVTLh1SAoVnIk/xcECuDuWCFfNNEwO8Z7F5bg3s
	haEypuZs5gpNtQ2UPAlgC0A8Hg00iFK7VWAButJZ2efrbuAYHDqV2S2haSiCdFLzHNAkaFOii4V
	pFXA/9N68Q+Yn/fLXIjJAPDmEG07yo1EP+hyX4zeGvJM24zvGkTg59z/mQ55MIo4gCetWq3WDh+
	2fydZjnMfKlxeYARsKxAB/yGajO8bkQHK1feTAyIprbcFxcYTdt0/x1BQn3p6o334xj7wmyrgdk
	NZGhHgve8g8Uho7xz/Nr5jZVrZBpGORiMZG9twRdNMUgqgBohmLQLF3o52XWRGKtgm9sFlZ87va
	uPaaY8HRpkiVuDAJHUCO66J8cZubyc2SwnT7ZRtY6ZjdP6NK7+1Ec+e/I3Y2UFD+ISiNit/89xN
	iSc8Gkp5gKuZl5NFSsPFCW5qtQAE+/sjgrJ9ilEcOGiTKVmYcylG7gM5Uul5P6nxj0YFtNT/qIK
	c+ZPHI2uk2ejV8sjms1WOLfTPiUOzAi0CWoKW5ZF3yu6XI/3LBgNv83fGhklQPRQxCg==
X-Received: by 2002:a05:7300:d505:b0:38a:bcd5:59d with SMTP id 5a478bee46e88-38b27967c3dmr11661489eec.20.1798097639059;
        Wed, 23 Dec 2026 23:33:59 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f24c:77d3:9d5d:77e7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm1348958eec.27.2026.12.23.23.33.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:33:58 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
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
Subject: [PATCH 3/7] pmdomain: bcm: bcmbca-pmb: Add BCM47622 support
Date: Thu, 24 Dec 2026 15:32:55 +0800
Message-ID: <20261224073316.285601-4-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224073316.285601-1-hjf3108@gmail.com>
References: <20261224073316.285601-1-hjf3108@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_233400_028718_B308B6CF 
X-CRM114-Status: GOOD (  18.80  )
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

The BCM47622 uses the same zone control layout as the BCM6846.

Move the domain table to match data and add BCM47622 specific data.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/pmdomain/bcm/Kconfig      |  5 ++--
 drivers/pmdomain/bcm/bcmbca-pmb.c | 42 +++++++++++++++++++++++++++----
 2 files changed, 40 insertions(+), 7 deletions(-)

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
index 9a631b7b0360..d95a4a52b265 100644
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
@@ -86,6 +93,26 @@ static const struct bcmbca_pmb_power_data bcm6846_domains[] = {
 	},
 };
 
+static const struct bcmbca_pmb_power_variant bcm6846_power_variant = {
+	.domains = bcm6846_domains,
+	.num_domains = ARRAY_SIZE(bcm6846_domains),
+};
+
+static const struct bcmbca_pmb_power_block bcm47622_crypto[] = { { 0, 1, 1 } };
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
@@ -205,6 +232,7 @@ static int bcmbca_pmb_power_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
 	struct regmap *regmap = dev_get_regmap(dev->parent, NULL);
+	const struct bcmbca_pmb_power_variant *variant;
 	struct bcmbca_pmb_power_domain *domains;
 	struct genpd_onecell_data *onecell;
 	unsigned int i;
@@ -213,11 +241,14 @@ static int bcmbca_pmb_power_probe(struct platform_device *pdev)
 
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
@@ -229,7 +260,7 @@ static int bcmbca_pmb_power_probe(struct platform_device *pdev)
 
 		pd->dev = dev;
 		pd->regmap = regmap;
-		pd->data = &bcm6846_domains[i];
+		pd->data = &variant->domains[i];
 		pd->genpd.name = pd->data->name;
 		pd->genpd.flags = pd->data->flags;
 		pd->genpd.power_on = bcmbca_pmb_power_on;
@@ -260,7 +291,8 @@ static int bcmbca_pmb_power_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id bcmbca_pmb_power_of_match[] = {
-	{ .compatible = "brcm,bcm6846-pmb-power" },
+	{ .compatible = "brcm,bcm47622-pmb-power", .data = &bcm47622_power_variant },
+	{ .compatible = "brcm,bcm6846-pmb-power", .data = &bcm6846_power_variant },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, bcmbca_pmb_power_of_match);
-- 
2.53.0


