Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72F70606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 11:47:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=luDlcxdL;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CdD3lZve
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rVIM7pNHC3Nw5aKbEFpsRxpI0CzVd9T+jngGho/NRak=; b=luDlcxdLysARsV
	cDbCUtczNscN5nM0KAZOdukrrpQdVC8VLuh8DwbsoVkC/wpotw/pWydbJMY7K2BD54K1wfNJiOYr+
	2zVe7eHKCPIM5EBOhizvCba9oYnlh0Dv4A5ucnqVuyn8vDcktBV60pNs2z898n/6hy6e8escFWb63
	WmM1zcnZ/Ve/iBVp138QDx+SD9GYxqbvZ/ozC1sfr4Imz0lLsyPnQ+W0amjcTZ1+zPZZ+BcH5yFSq
	0yUV1h0ZOPQ7f1vn942yYwRUBpXqCr8SckBBCCq277lcKj8fyff6z6/mdh6V8KqgjhKloTtwPrSIe
	aF4B5qS/akCC5OoVtrOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVg3-00000003tpn-1jUb;
	Tue, 29 Dec 2026 11:47:39 +0000
Received: from mail-wm1-f45.google.com ([209.85.128.45])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVfV-00000003tR7-3gVR
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 11:47:07 +0000
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so32685605e9.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 03:47:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798544824; x=1799149624; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rVIM7pNHC3Nw5aKbEFpsRxpI0CzVd9T+jngGho/NRak=;
        b=CdD3lZveZIR8hgOReWPj+FjmpNHWtVo8YyyXYLbCfGTaIYNs2JoWrQN0PBSaDNRqg8
         Wchp2zgbJRHpT3HJwR7aiCD3Cli35lK7lYzDMqRX0wZgOukx6pmcJqcTIedDtSnTcJ5G
         ZrKD7AXcGdWTFo0QOlV4v9ixixOOQEqesSWsZKmK1bMuUidJ5H1jzmO0hDvNlRRkPGq8
         rx3mejTsbJRwEAvnDyVYbHcqNTJ3VAzTzmaDjeg5mI29mo2gd7UaD16YpxxcyehhDOLu
         Oj/McvfuUY1uEPruc1HaSjO2B4wTMo2K2B3xk4F9xwF8FyR3msg6FO5M44yMg1uPX3E6
         +s1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798544824; x=1799149624;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rVIM7pNHC3Nw5aKbEFpsRxpI0CzVd9T+jngGho/NRak=;
        b=xe0q7SyPqr8c7VdgNRzlC5HrKViYWJXsnrksYbBMMWftXp0M0TtTfU5UcV49zoHM1F
         2gM+2tDV1akHafP1k1mqy3cEvb3RvSPnwdxRwGluFqaBC1GBIpdPgaXCxH5c929Z+wHe
         EJr0AdsKLszvNGgKswWHIWF2kSVa2DMzDap+f/AU06Cy3Kg+vsmgHpmhPeYARnyCsO9f
         NuOQ6ZelQUp7O+oJ2wVbe5oe+BNhYJQrfZtl/AwFUNZJ6jGizuUUYZES1JBU0dEKr5mt
         j9WCeYGSR0ir057/VvN0gjuZOh6O1iT/JWa+agfPsDjMln9Ha1gIFc/RQSn+5OtGtUy/
         IMcw==
X-Forwarded-Encrypted: i=1; AL+hErFGVBNKWp5jwMfHK2NwnszR1nknQLqDz0+bhLJE+VbN+g2b4KkvzGohPe6Omjc0SPp59FfSFSd6kWTBRIrRW/g6@lists.infradead.org
X-Gm-Message-State: AB4q+uEjauVngNCzWg/pWblUnerOmn8HiZextV8UsIeiEdZpiXDvNbq7
	SlGz8odYXKQVaWWvX6zgATjgpqCpLU0pvNRXVqnlQtTTNYfrOup+LeuetaBrXKG1tpE=
X-Gm-Gg: AZFdTZcyKmVo1aITJOIIUF2wiJskYW6NRMOiXNj6K0o+RCQ15VBfLmA3jb3v7P8oNfk
	c6ff0Ow7ehrnDBZiLxkjJUWmY6LIxnvLhCYrazS+Lv2MOwOWCUsdbnDhLPFIzwuCks0p1XUBsX+
	9zW3ZjRGWrXITIUBPYkdBNENDTsC8fDGUn49m83b48JA/TVPflGotqDrdDfMjJhwkeHkNVWcio3
	HlylCSGczO7WPJvAPHgujz/rXh4tot9uqSdokiZYWVPo/Ec/TOf5DdU+69L1CKwXkp9ubDWUhMP
	65jdHeems/7Vnq6QXoGiAFtDVuuGiMRCrk7zJVuWhG0Vrgk1PgtFJNLEwauoY+VfSkKwTpPuGks
	wfW0gGt5fGXyqrZTU1gjR4dQxeDHiMUFxn9qyx2GCMhPx8iGUpMPc0A8su2Xb6Tnq7Z6b77JIrq
	i5hIqrdDNLUZeqcpWpQIq1PgwItEutXdJRy4M76fYD8AdciC8ZEjU5vvmiYQdYaHESIDK8VbAbZ
	IhslUM5dSKqxqY4m8Y+2iRT0EzQCMLWRWV41XaH+5Gq8Sj9ST8AC0gkM96t1S30KukN/WA+tByO
	52SvmC8hNtyyLtuH/3YvQLgkiUPBXoNDyxPo61xlV2SigY4HyVWDdbENlCEoSbNPYv/4Na5r/DS
	4i+j/8vaW/XTZTVg/pDzu/DUqjqAp8rxy8pNTrUfave4PC0J2GnSYP6S/+w==
X-Received: by 2002:a05:600c:8b74:b0:4bd:c09f:8d88 with SMTP id 5b1f17b1804b1-4bdcf891a5dmr334215885e9.7.1798544823645;
        Tue, 29 Dec 2026 03:47:03 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm52680858f8f.54.2026.12.29.03.47.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:47:03 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Date: Tue, 29 Dec 2026 12:46:52 +0100
Subject: [PATCH 4/4] ASoC: meson: axg-spdifout: Add S7 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-upstream-s7-audio-asoc-v1-4-b92dba53f52e@baylibre.com>
References: <20261229-upstream-s7-audio-asoc-v1-0-b92dba53f52e@baylibre.com>
In-Reply-To: <20261229-upstream-s7-audio-asoc-v1-0-b92dba53f52e@baylibre.com>
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Jiebing Chen <jiebing.chen@amlogic.com>, linux-sound@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, Carlo Caione <ccaione@baylibre.com>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_034706_024640_D4FFC5A0 
X-CRM114-Status: GOOD (  18.64  )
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On S7, the SPDIF output enables its channels with CTRL0[15:0], two bits
per lane, lane 0 at [1:0]. AXG uses CTRL0[11:4]: written there, the
stereo mask selects lane 2 instead of lane 0, and the output is silent.
The FRDDR select is also wider, CTRL1[26:24]: the AXG gain enable, bit
26, selects another FRDDR and stalls playback. The S7 gain enable is
outside the SPDIF output registers.

Move the channel mask field and the component to per-SoC data. Add S7
data with the new mask field, a source mux on the whole FRDDR select and
no gain controls.

Signed-off-by: Carlo Caione <ccaione@baylibre.com>
---
 sound/soc/meson/axg-spdifout.c | 82 +++++++++++++++++++++++++++++++++++++-----
 1 file changed, 73 insertions(+), 9 deletions(-)

diff --git a/sound/soc/meson/axg-spdifout.c b/sound/soc/meson/axg-spdifout.c
index e2374ea16ffc..2860eae96cbd 100644
--- a/sound/soc/meson/axg-spdifout.c
+++ b/sound/soc/meson/axg-spdifout.c
@@ -33,8 +33,6 @@
 #define  SPDIFOUT_CTRL0_MSB_FIRST	BIT(19)
 #define  SPDIFOUT_CTRL0_VSEL		BIT(18)
 #define  SPDIFOUT_CTRL0_VSET		BIT(17)
-#define  SPDIFOUT_CTRL0_MASK_MASK	GENMASK(11, 4)
-#define  SPDIFOUT_CTRL0_MASK(x)		((x) << 4)
 #define SPDIFOUT_CTRL1			0x10
 #define  SPDIFOUT_CTRL1_MSB_POS_MASK	GENMASK(12, 8)
 #define  SPDIFOUT_CTRL1_MSB_POS(x)	((x) << 8)
@@ -56,8 +54,14 @@
 #define SPDIFOUT_CHSTSB			0x48
 #define SPDIFOUT_MUTE_VAL		0x4c
 
+struct axg_spdifout_match_data {
+	const struct snd_soc_component_driver *component_drv;
+	const struct reg_field field_mask;
+};
+
 struct axg_spdifout {
 	struct regmap *map;
+	struct regmap_field *field_mask;
 	struct clk *mclk;
 	struct clk *pclk;
 };
@@ -128,10 +132,10 @@ static int axg_spdifout_sample_fmt(struct snd_pcm_hw_params *params,
 	/* Set the samples spdifout will pull from the FIFO */
 	switch (params_channels(params)) {
 	case 1:
-		val = SPDIFOUT_CTRL0_MASK(0x1);
+		val = 0x1;
 		break;
 	case 2:
-		val = SPDIFOUT_CTRL0_MASK(0x3);
+		val = 0x3;
 		break;
 	default:
 		dev_err(dai->dev, "too many channels for spdif dai: %u\n",
@@ -139,8 +143,7 @@ static int axg_spdifout_sample_fmt(struct snd_pcm_hw_params *params,
 		return -EINVAL;
 	}
 
-	regmap_update_bits(priv->map, SPDIFOUT_CTRL0,
-			   SPDIFOUT_CTRL0_MASK_MASK, val);
+	regmap_field_write(priv->field_mask, val);
 
 	/* FIFO data are arranged in chunks of 64bits */
 	switch (params_physical_width(params)) {
@@ -348,6 +351,31 @@ static const struct snd_kcontrol_new axg_spdifout_controls[] = {
 		   SPDIFOUT_CTRL0, 23, 1, 0),
 };
 
+static const unsigned int s7_spdifout_sel_values[] = { 0, 1, 2 };
+
+static SOC_VALUE_ENUM_SINGLE_DECL(s7_spdifout_sel_enum, SPDIFOUT_CTRL1, 24, 0x7,
+				  spdifout_sel_texts, s7_spdifout_sel_values);
+
+static const struct snd_kcontrol_new s7_spdifout_in_mux =
+	SOC_DAPM_ENUM("Input Source", s7_spdifout_sel_enum);
+
+static const struct snd_soc_dapm_widget s7_spdifout_dapm_widgets[] = {
+	SND_SOC_DAPM_AIF_IN("IN 0", NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_IN("IN 1", NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_IN("IN 2", NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_MUX("SRC SEL", SND_SOC_NOPM, 0, 0, &s7_spdifout_in_mux),
+};
+
+/*
+ * No gain controls on S7: CTRL1 bit 26 is part of the FRDDR select, and the
+ * gain enable register is outside the SPDIF output register range.
+ */
+static const struct snd_kcontrol_new s7_spdifout_controls[] = {
+	SOC_DOUBLE("Playback Switch", SPDIFOUT_CTRL0, 22, 21, 1, 1),
+	SOC_SINGLE("Playback Channels Mix Switch",
+		   SPDIFOUT_CTRL0, 23, 1, 0),
+};
+
 static int axg_spdifout_set_bias_level(struct snd_soc_component *component,
 				       enum snd_soc_bias_level level)
 {
@@ -386,6 +414,17 @@ static const struct snd_soc_component_driver axg_spdifout_component_drv = {
 	.legacy_dai_naming	= 1,
 };
 
+static const struct snd_soc_component_driver s7_spdifout_component_drv = {
+	.controls		= s7_spdifout_controls,
+	.num_controls		= ARRAY_SIZE(s7_spdifout_controls),
+	.dapm_widgets		= s7_spdifout_dapm_widgets,
+	.num_dapm_widgets	= ARRAY_SIZE(s7_spdifout_dapm_widgets),
+	.dapm_routes		= axg_spdifout_dapm_routes,
+	.num_dapm_routes	= ARRAY_SIZE(axg_spdifout_dapm_routes),
+	.set_bias_level		= axg_spdifout_set_bias_level,
+	.legacy_dai_naming	= 1,
+};
+
 static const struct regmap_config axg_spdifout_regmap_cfg = {
 	.reg_bits	= 32,
 	.val_bits	= 32,
@@ -393,18 +432,38 @@ static const struct regmap_config axg_spdifout_regmap_cfg = {
 	.max_register	= SPDIFOUT_MUTE_VAL,
 };
 
+static const struct axg_spdifout_match_data axg_spdifout_match_data = {
+	.component_drv	= &axg_spdifout_component_drv,
+	.field_mask	= REG_FIELD(SPDIFOUT_CTRL0, 4, 11),
+};
+
+static const struct axg_spdifout_match_data s7_spdifout_match_data = {
+	.component_drv	= &s7_spdifout_component_drv,
+	.field_mask	= REG_FIELD(SPDIFOUT_CTRL0, 0, 15),
+};
+
 static const struct of_device_id axg_spdifout_of_match[] = {
-	{ .compatible = "amlogic,axg-spdifout", },
-	{}
+	{
+		.compatible = "amlogic,axg-spdifout",
+		.data = &axg_spdifout_match_data,
+	}, {
+		.compatible = "amlogic,s7-spdifout",
+		.data = &s7_spdifout_match_data,
+	}, {}
 };
 MODULE_DEVICE_TABLE(of, axg_spdifout_of_match);
 
 static int axg_spdifout_probe(struct platform_device *pdev)
 {
+	const struct axg_spdifout_match_data *data;
 	struct device *dev = &pdev->dev;
 	struct axg_spdifout *priv;
 	void __iomem *regs;
 
+	data = of_device_get_match_data(dev);
+	if (!data)
+		return dev_err_probe(dev, -ENODEV, "failed to match device\n");
+
 	priv = devm_kzalloc_obj(dev, *priv);
 	if (!priv)
 		return -ENOMEM;
@@ -421,6 +480,11 @@ static int axg_spdifout_probe(struct platform_device *pdev)
 		return PTR_ERR(priv->map);
 	}
 
+	priv->field_mask = devm_regmap_field_alloc(dev, priv->map,
+						   data->field_mask);
+	if (IS_ERR(priv->field_mask))
+		return PTR_ERR(priv->field_mask);
+
 	priv->pclk = devm_clk_get(dev, "pclk");
 	if (IS_ERR(priv->pclk))
 		return dev_err_probe(dev, PTR_ERR(priv->pclk), "failed to get pclk\n");
@@ -429,7 +493,7 @@ static int axg_spdifout_probe(struct platform_device *pdev)
 	if (IS_ERR(priv->mclk))
 		return dev_err_probe(dev, PTR_ERR(priv->mclk), "failed to get mclk\n");
 
-	return devm_snd_soc_register_component(dev, &axg_spdifout_component_drv,
+	return devm_snd_soc_register_component(dev, data->component_drv,
 			axg_spdifout_dai_drv, ARRAY_SIZE(axg_spdifout_dai_drv));
 }
 

-- 
2.56.1


