Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8021606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 12:23:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YqLusgH1;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l7oeTiib
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cjw3DkXfVzJuxmzcy+Yws1ANgBsTly0rqcn2ue78J58=; b=YqLusgH1HQ/FmL
	uhuTYFfFRFHioc8rV6ZKGHSknzWWrRtPp6B62INfymL/Osnti3Ox6HNQHtNG4Rl3Jsiint/U+P8D/
	mIbhVCvOndnsLZD1cyt/HMOHb9qTyA/erPHVUR2IscklGBtUsSDBGNDJ9TrDvmpmPhmK8qBAKrKyf
	WRsHfQKWQMpjxafWbgIw4EFg2zCfyRzcxuEql/K04DKyZeodOsZxqyzGdMzDuhY8d6aVZ18Tfv2BP
	i4iWbnJlXe441kAcnzq3fuLWBoK/EA54nquj1p7Ud0J9MJwSeqIY5tgqIpp7Chv+3jV/Dl0BUBwE2
	ze/DlqEjC4e6nm6UYkvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfFwX-000000069gU-0Nl7;
	Sun, 20 Dec 2026 12:23:13 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfFwH-000000069To-422y
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 12:22:59 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso498268f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 04:22:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797769376; x=1798374176; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cjw3DkXfVzJuxmzcy+Yws1ANgBsTly0rqcn2ue78J58=;
        b=l7oeTiibY54KstzHaAu7cknoYNOig2prh6cd4RswcOz87z2S/SaNkRKP8MQPf/5G/z
         Q2lLxgtXlHowCb4XYoeDgf+ooDJPt7Twu5sJ9g0iYWtK2Gr1B9QrRwXrVa359vEj31Ce
         ImvSd6DpD8aSTRIJ2OAWjhjTJZekmpr3nvUZcwEPOohb+BpH2ZTu66PndvWWjxpbPtUl
         dAm0IedltO74o0Qp6TEq97kZvbU5LqD9LpD9uBznCFgdlbm7Xf/LbH/axFndTYoOL4v7
         OGn6N108WqSRJhOZAIrzf3oRcjVBP8DAWDkmo3GbTe/3RnkfzxyA/BR3IK0EQPvSduaH
         c//g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797769376; x=1798374176;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cjw3DkXfVzJuxmzcy+Yws1ANgBsTly0rqcn2ue78J58=;
        b=qCEl8/woY8h2qx4XB79ivXxQsSWm8ywuie+Yjqyf3JoJaG/bvWePnPNl5Lcmmu9qq/
         Ay4e3xYiy10nKCKxGuw+2scOckMW2PirfAcojVL5upg4SxFStny36gGIr8DegT4eYzPU
         HtNAqM00s100LsgCkdSBaIVX24xmRXo3KdVwnlh/lt9257UU0holi39U1/Rj2VJrbOGY
         5WsUq+y862BCi5Lsnj91yyYreZ7eccbz0PapdP6VVYQ/BfMI5miNC5mOorEFTuK3nWTc
         ZqlKEe9gzBflLNLOF7pTu2/EuF1tXs4YX+wUpg0v+4kpX1lHzn1g8qOmcGKPOmwSScK/
         YqXQ==
X-Forwarded-Encrypted: i=1; AL+hErFHy18FEPOpRB5kLMWm+5L2o9xoidORlJQCeyDXitJzmHo/XEhM3E0rU7b5R3706HqNgx2BlzMbuaYDbxHHud63@lists.infradead.org
X-Gm-Message-State: AB4q+uGynPNgQPpXRW+NZVAGcBaRv3GBFWfSW/FL04YLJrxOj1OR68si
	nxVoML++j4H2uuooG4Dd3i3lH+huycXRJn75fWNlcTtl8x6THjwHG9lj
X-Gm-Gg: AZFdTZfD4Jk2BToiTaResS2jyigYsJWWTMknGTp0whHOU2jL1nOl4qX61wE1iay44ns
	8/a09zdkbhGTKzgQ0eOEvjyL4BbVdQPQq6fXE6q5eeeTSHbYmYh1bclZSyTVsBDjty8L/WtrWDo
	T3xo1/mpYJUi6TJkFUVoRE23pwskFFV3VeRY+tC+Xt9ND81LLhptPAfHZTW1VeVW1U4yXsJpxKq
	M0F+HxvaRyd3eDs3Ow7BPDbRr3/dyi6xYxpK/E4gjF33d/4hkNZh+hApxSFxwbMXpDqmOtPUKQR
	kZwMs1mcZhGEIgAlowgpiUAryrXVrLz+JSkVGBIpfptF3TtohYZot+WrXjcubnNPyQfx8lfNbx4
	J+jK0EFRIfok9VfhaQGMBidn4jTQylbV08wPDHiOMSVDEjI7OZM4TGgqtPJEq73C8tMTBwCVfUc
	VFSJc9ajCf4xPOET0472Urh0skOsqOUen5UV/6USQSqRc26Pf9cZOa+P0wGcfvNqbA3p9BFDfAu
	RSD3uBhBWK6I8swLUiUQcTGMIeMKdE3gsPgdglrc6kzRUNBAio8B2mIZt5H5RhIRI68/6Qs2rky
	pwwz2eiI3ABKLP9iDy2WEX2xJgAzKbceAS3tG9lpaDiPHytEOXeHIh1+syGRPmihT/Vkm+rsHvO
	80KyLVvqw+3pEahf1TQ==
X-Received: by 2002:a05:6000:228a:b0:4eb:79c2:7d8c with SMTP id ffacd0b85a97d-4eef68e2481mr6981642f8f.22.1797769376096;
        Sun, 20 Dec 2026 04:22:56 -0800 (PST)
Received: from [192.168.100.235] ([154.182.98.151])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e0354sm9900479f8f.41.2026.12.20.04.22.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:22:55 -0800 (PST)
From: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Date: Sun, 20 Dec 2026 14:21:19 +0200
Subject: [PATCH v7 05/10] iio: adc: at91_adc: convert to
 device_property_*() APIs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-at91-adc-v7-v7-5-9ef936d4e3d9@gmail.com>
References: <20261220-at91-adc-v7-v7-0-9ef936d4e3d9@gmail.com>
In-Reply-To: <20261220-at91-adc-v7-v7-0-9ef936d4e3d9@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Maxime Ripard <mripard@kernel.org>
Cc: linux-iio@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797769358; l=4925;
 i=abdelnasserhussein11@gmail.com; s=20261130; h=from:subject:message-id;
 bh=5T06OshPp3qTdGNm+0WVAh6IIdnWn+L5vSweLS/lgAI=;
 b=G9J7UsamTQ0Wvc1SnsCPcCyM4ljYBjRUMgd0YAH+JYzGbOtX1fWOjsah8NPq05Yd9o+3MoRQC
 2/TUVrlOzbIAsSH3hrQGcFhC9jqPYc0/wOiShSEwhRVuM7Y+2Kj7u6i
X-Developer-Key: i=abdelnasserhussein11@gmail.com; a=ed25519;
 pk=Dmo6Edgd8J/+KWpQVKEL2K7SRVNAVmPL14Bhmt3tWrY=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_042258_042697_8F4ABDC9 
X-CRM114-Status: GOOD (  17.62  )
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

Replace the OF-specific of_property_read_bool() and of_property_read_u32()
calls in at91_adc_probe() and at91_adc_probe_dt_ts() with the
firmware-agnostic device_property_read_bool() and
device_property_read_u32() equivalents, so that the driver does not
depend on device_node based property accessors.

Rename at91_adc_probe_dt_ts() to at91_adc_probe_ts() since it no longer
takes a device_node, report the actual property-read error along with
the property name instead of a hard-coded -EINVAL, and use the local
struct device pointer for the property accessors.

The atmel,adc-use-res string property is converted separately.

Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
---
 drivers/iio/adc/at91_adc.c | 58 ++++++++++++++++++++++++++++++----------------
 1 file changed, 38 insertions(+), 20 deletions(-)

diff --git a/drivers/iio/adc/at91_adc.c b/drivers/iio/adc/at91_adc.c
index b6a665a1a29d..f69ec5653546 100644
--- a/drivers/iio/adc/at91_adc.c
+++ b/drivers/iio/adc/at91_adc.c
@@ -791,13 +791,14 @@ static u32 calc_startup_ticks_9x5(u32 startup_time, u32 adc_clk_khz)
 	return ticks;
 }
 
-static int at91_adc_probe_dt_ts(struct device_node *node,
-	struct at91_adc_state *st, struct device *dev)
+static int at91_adc_probe_ts(struct device *dev, struct at91_adc_state *st)
 {
+	const char *propname;
 	int ret;
 	u32 prop;
 
-	ret = of_property_read_u32(node, "atmel,adc-ts-wires", &prop);
+	propname = "atmel,adc-ts-wires";
+	ret = device_property_read_u32(dev, propname, &prop);
 	if (ret) {
 		dev_info(dev, "ADC Touch screen is disabled.\n");
 		return 0;
@@ -815,15 +816,21 @@ static int at91_adc_probe_dt_ts(struct device_node *node,
 
 	if (!st->caps->has_tsmr)
 		return 0;
+
 	prop = 0;
-	of_property_read_u32(node, "atmel,adc-ts-pressure-threshold", &prop);
+	propname = "atmel,adc-ts-pressure-threshold";
+	ret = device_property_read_u32(dev, propname, &prop);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "Failed to read %s property.\n", propname);
+
 	st->ts_pressure_threshold = prop;
-	if (st->ts_pressure_threshold) {
-		return 0;
-	} else {
+	if (!st->ts_pressure_threshold) {
 		dev_err(dev, "Invalid pressure threshold for the touchscreen\n");
 		return -EINVAL;
 	}
+
+	return 0;
 }
 
 static const struct iio_info at91_adc_info = {
@@ -992,6 +999,8 @@ static int at91_adc_probe(struct platform_device *pdev)
 {
 	unsigned int prsc, mstrclk, ticks, adc_clk, adc_clk_khz, shtim;
 	struct device_node *node = pdev->dev.of_node;
+	struct device *dev = &pdev->dev;
+	const char *propname;
 	int ret;
 	struct iio_dev *idev;
 	struct at91_adc_state *st;
@@ -1008,27 +1017,36 @@ static int at91_adc_probe(struct platform_device *pdev)
 	if (!st->caps)
 		return -ENODATA;
 
-	st->use_external = of_property_read_bool(node, "atmel,adc-use-external-triggers");
+	propname = "atmel,adc-use-external-triggers";
+	st->use_external = device_property_read_bool(dev, propname);
 
-	if (of_property_read_u32(node, "atmel,adc-channels-used", &prop))
-		return dev_err_probe(&idev->dev, -EINVAL,
-				     "Missing adc-channels-used property in the DT.\n");
+	propname = "atmel,adc-channels-used";
+	ret = device_property_read_u32(dev, propname, &prop);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "Failed to read %s property.\n", propname);
 	st->channels_mask = prop;
 
-	st->sleep_mode = of_property_read_bool(node, "atmel,adc-sleep-mode");
+	propname = "atmel,adc-sleep-mode";
+	st->sleep_mode = device_property_read_bool(dev, propname);
 
-	if (of_property_read_u32(node, "atmel,adc-startup-time", &prop))
-		return dev_err_probe(&idev->dev, -EINVAL,
-				     "Missing adc-startup-time property in the DT.\n");
+	propname = "atmel,adc-startup-time";
+	ret = device_property_read_u32(dev, propname, &prop);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "Failed to read %s property.\n", propname);
 	st->startup_time = prop;
 
 	prop = 0;
-	of_property_read_u32(node, "atmel,adc-sample-hold-time", &prop);
+	propname = "atmel,adc-sample-hold-time";
+	device_property_read_u32(dev, propname, &prop);
 	st->sample_hold_time = prop;
 
-	if (of_property_read_u32(node, "atmel,adc-vref", &prop))
-		return dev_err_probe(&idev->dev, -EINVAL,
-				     "Missing adc-vref property in the DT.\n");
+	propname = "atmel,adc-vref";
+	ret = device_property_read_u32(dev, propname, &prop);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "Failed to read %s property.\n", propname);
 	st->vref_mv = prop;
 
 	st->res = st->caps->high_res_bits;
@@ -1044,7 +1062,7 @@ static int at91_adc_probe(struct platform_device *pdev)
 
 	/* Check if touchscreen is supported. */
 	if (st->caps->has_ts) {
-		ret = at91_adc_probe_dt_ts(node, st, &idev->dev);
+		ret = at91_adc_probe_ts(dev, st);
 		if (ret)
 			return ret;
 	}

-- 
2.56.1


