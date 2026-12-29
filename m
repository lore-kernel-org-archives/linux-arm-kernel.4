Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68CE8606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 15:28:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1W4YlzEA;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YhhovYkR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yaeaYZDuw4odcJmuDtqyfbvOvn9ct/umHwFVtokskio=; b=1W4YlzEAr/qz8K
	4vIuAdV+hQeqBfiMIrWKc4SVDJGy8q7MdgqNLiHNm55t/yRLCJn4Lhky3KQnzGx2AunwkNm7VE535
	orZ9QNHtuW7TPVhcIQujIF+K6+r+JN6COcC38icPMWtmSWHQsFzEUAR+DfTvo55NDFWDnDleNjWrl
	WEUNT+FmnYZgpywTdFfXtzoom0A8ftOXViZEF607Ng9bAQOZ8L8ifKJNE0a+tsHc7Fo1oaaLzkvcr
	b1XDIThHg9D1lHop9k/p2WkvXgPQV0a30snHe0azIwWvzPK+XiP1BNXIQ36X6h3UQXOBZoWnklo83
	AcqNcSTWz7Uonq2G6lXw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiZ7D-0000000494q-0fPI;
	Tue, 29 Dec 2026 15:27:55 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiZ71-000000048wP-0nrY
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 15:27:44 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bf3f0d44e6so4080775e9.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 07:27:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798558061; x=1799162861; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yaeaYZDuw4odcJmuDtqyfbvOvn9ct/umHwFVtokskio=;
        b=YhhovYkR5sVf3POBOQnVcguVGkMeXk3mGn+wr/lgbGzSqz02+pRibYGUBuBSWkRBP9
         rQm3CYyJLWOx/mA3lFmLpcixCqE9+RCGe2LZniLxPiB97ae78LnTdU0f0u6shGegqlLO
         aGdYMyuhH13fekmLOxkgwV7ATY/CX2N//yih0u34JVDwLaRoMDlmuLyWKIcOwn4sBD3o
         9aikMTWSOPMMZ3NHoxkE+ihiPxdJ9m78w+dr0ZuPIed5gUdrpkxxDOtScaWUUClCIyMc
         wRTlAn98PbLx48y65jNbLhIDHntmDhYZhUQle2edD0E5z+zpUPGkZH9YtgWtT2BHUYvF
         GeuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798558061; x=1799162861;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yaeaYZDuw4odcJmuDtqyfbvOvn9ct/umHwFVtokskio=;
        b=RJojBZg+3Iq6uN8ezU0FiKrHvyoMOn1NZsJpchU0FjqIEB0soNcRyMF2BItWbsQr42
         iaz0aZij4Sg2ey1v5d6etKa559mx7EspfYPCJ3ZhFj07q3yteSwnkuSDd06v60cMxECu
         K7nPPK7p62NZy6RUmONcQT2R3jerME1jFjaUir9QoZiSu4cN5SAnVrlC29S9uoKrA70h
         MLvuan0bcCXUX3lgXR+aUO2gSSKgxlDLC29sC6SIdVqadnqxcJpCPDrh509yPN4Sbzvb
         R21PJs27lxm6X0/dpbmhe4YS3GnlKpOy0BrukZcIeE1GCV1qLswGqp9X42jcSJZ/70Cf
         1GXw==
X-Forwarded-Encrypted: i=1; AL+hErELFmq+dLMIhlBOv3hQYYnoirw+KPIrmOg9BmeXMUDZ3Sw4zs5LWX9BoJh5sPBtNh7+1ZaEiniXNkKus4vBCHug@lists.infradead.org
X-Gm-Message-State: AB4q+uGbdUKuk1Wp5zzH5wYkAFmpvRcutWWBxSt/GqI7M6GekSKxxO98
	Ysgn0xj8qPj6oD0FYujr8KENNd0xHcDD5GAgxQowSn1TsynwKDgFoDIw
X-Gm-Gg: AZFdTZdobWgX786NBHkvvVXbWp5SsUtXfHdXTIy+jUmJ864IjbqC4JiOlLD7mBe0Zr2
	lXHaEucPXwA1MVme10z74tt9xo5OqCGwvOdNq5KD/41/n+OdP/eMPFEhK2uLqD2aruYFnNIgWgW
	Lwm93j0A0HhJDkHzy2XHnnpK7PpWRb+zdcyRGWH42TS4VRG8UXz+pzBEl7pUQcoVVti6KgQC1gn
	zJrkynwLDDhgDaZ29NPYjSaDN7VgfOL4FMEnSwUa9O9vnOKsMVuFMyPRCJv+BSZPZV6nLAOqUDQ
	g0N5cFCjdv89ED9z9OYtnQdNHYfOkFseI8dLoKIAnCxe8LG5p63jqlon1xDOnG0D8Ij3Rsg/psA
	IRATbZn3fH+mSvKPO9VnL0X78cpGMMMGC+0G3sqoFAEChHb1S/SCW5fE0XJZ7Xfb4gVREWTXs6t
	rAvAEnFioQh12CZ3HLZ8Vu+w0wYXnOkLlOOyIhBRnyFeupG6X414VkZgL7OVkRLSPnC+4fqiCKs
	k9vNjEw1Fq0Tu+NNGQZjYMW/3VzeQmf/CqB1jXQQHj4e6RJW1RZnMIwsofSHJ8QEF/lqpN0mgLN
	NEB2TgntY3m3nPsS3keNxK6prGuOFWb1dUx1AXSvyB/bbga2wmkT5gk=
X-Received: by 2002:a05:600c:4e90:b0:4bd:84ee:f6d4 with SMTP id 5b1f17b1804b1-4bdcf8b5cbemr383258025e9.16.1798558060925;
        Tue, 29 Dec 2026 07:27:40 -0800 (PST)
Received: from [127.0.1.1] ([2001:861:3201:3d10:21d4:3664:9500:2a70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46d19f1sm351781875e9.2.2026.12.29.07.27.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:27:40 -0800 (PST)
From: Gary Bisson <bisson.gary@gmail.com>
Date: Tue, 29 Dec 2026 16:27:23 +0100
Subject: [PATCH 3/4] ASoC: mediatek: mt8188-mt6359: add WM8962 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-mtkaudio-v1-3-07b0e52667f0@gmail.com>
References: <20261229-mtkaudio-v1-0-07b0e52667f0@gmail.com>
In-Reply-To: <20261229-mtkaudio-v1-0-07b0e52667f0@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Alexandre Mergnat <amergnat@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Trevor Wu <trevor.wu@mediatek.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 devicetree@vger.kernel.org, Gary Bisson <bisson.gary@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798558057; l=7489;
 i=bisson.gary@gmail.com; s=20251201; h=from:subject:message-id;
 bh=PPXzacEvOnXqnUAbqV609qteipcRtnu/FnHx+pHWBZU=;
 b=fmBbfZV7fKqs20xlmjZYeSFznS+EsclzfcWyhmPIHDKNXpkEqNV9U/3CSR4Qn70T+M0Sm9bEu
 uxQemeqZEd2AurOWbIFqJeT428LqESEQx5eB4cfSp/8NeZFkJ8d89pR
X-Developer-Key: i=bisson.gary@gmail.com; a=ed25519;
 pk=eaOrLwovHUZBMoLbrx+L1ppj+AH+TfgxkVhIEyrhkeE=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_072743_276230_46C29FA4 
X-CRM114-Status: GOOD (  26.17  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a "mediatek,mt8188-wm8962" card for boards with a WM8962 codec on
the ETDM interfaces. The codec is clocked from the SoC with MCLK set to
256 * fs, for both the CPU and codec DAIs.

The WM8962 has its own "Headphone Switch" control which conflicts with the
"Headphone" pin switch of the existing card and makes its registration
fail. Use a card without it, and expose "Headphone Jack" and "Ext Spk"
widgets for the codec outputs instead.

The WM8962 driver depends on INPUT, so the machine driver which selects
it now has to depend on it too.

Signed-off-by: Gary Bisson <bisson.gary@gmail.com>
---
 sound/soc/mediatek/Kconfig                |  3 +-
 sound/soc/mediatek/mt8188/mt8188-mt6359.c | 97 +++++++++++++++++++++++++++++++
 2 files changed, 99 insertions(+), 1 deletion(-)

diff --git a/sound/soc/mediatek/Kconfig b/sound/soc/mediatek/Kconfig
index ff2869641a35..8f48dc2d65bc 100644
--- a/sound/soc/mediatek/Kconfig
+++ b/sound/soc/mediatek/Kconfig
@@ -266,7 +266,7 @@ config SND_SOC_MT8188_MT6359
 	tristate "ASoC Audio driver for MT8188 with MT6359 and I2S codecs"
 	depends on SND_SOC_MT8188 && MTK_PMIC_WRAP
 	depends on SND_SOC_MT6359_ACCDET || !SND_SOC_MT6359_ACCDET
-	depends on I2C
+	depends on I2C && INPUT
 	select SND_SOC_MT6359
 	select SND_SOC_HDMI_CODEC
 	select SND_SOC_DMIC
@@ -275,6 +275,7 @@ config SND_SOC_MT8188_MT6359
 	select SND_SOC_NAU8825
 	select SND_SOC_RT5682S
 	select SND_SOC_ES8326
+	select SND_SOC_WM8962
 	help
 	  This adds support for ASoC machine driver for MediaTek MT8188
 	  boards with the MT6359 and other I2S audio codecs.
diff --git a/sound/soc/mediatek/mt8188/mt8188-mt6359.c b/sound/soc/mediatek/mt8188/mt8188-mt6359.c
index 0406e3bcaa40..f719309c07a1 100644
--- a/sound/soc/mediatek/mt8188/mt8188-mt6359.c
+++ b/sound/soc/mediatek/mt8188/mt8188-mt6359.c
@@ -19,6 +19,7 @@
 #include "../../codecs/mt6359.h"
 #include "../../codecs/mt6359-accdet.h"
 #include "../../codecs/rt5682.h"
+#include "../../codecs/wm8962.h"
 #include "../common/mtk-afe-platform-driver.h"
 #include "../common/mtk-soundcard-driver.h"
 #include "../common/mtk-dsp-sof-common.h"
@@ -37,6 +38,7 @@
 #define RT5682S_HS_PRESENT	BIT(1)
 #define ES8326_HS_PRESENT	BIT(2)
 #define MAX98390_TWO_AMP	BIT(3)
+#define WM8962_PRESENT		BIT(4)
 /*
  * Maxim MAX98390
  */
@@ -56,6 +58,11 @@
  */
 #define ES8326_CODEC_DAI  "ES8326 HiFi"
 
+/*
+ * WM8962
+ */
+#define WM8962_CODEC_DAI  "wm8962"
+
 #define SOF_DMA_DL2 "SOF_DMA_DL2"
 #define SOF_DMA_DL3 "SOF_DMA_DL3"
 #define SOF_DMA_UL4 "SOF_DMA_UL4"
@@ -333,6 +340,10 @@ static const struct snd_kcontrol_new mt8188_mt6359_controls[] = {
 	SOC_DAPM_PIN_SWITCH("Headset Mic"),
 };
 
+static const struct snd_kcontrol_new mt8188_wm8962_controls[] = {
+	SOC_DAPM_PIN_SWITCH("Headset Mic"),
+};
+
 static const struct snd_soc_dapm_widget mt8188_nau8825_widgets[] = {
 	SND_SOC_DAPM_HP("Headphone Jack", NULL),
 };
@@ -973,6 +984,60 @@ static const struct snd_soc_ops mt8188_es8326_ops = {
 	.hw_params = mt8188_es8326_hw_params,
 };
 
+static int mt8188_wm8962_hw_params(struct snd_pcm_substream *substream,
+				   struct snd_pcm_hw_params *params)
+{
+	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
+	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
+	struct snd_soc_dai *codec_dai = snd_soc_rtd_to_codec(rtd, 0);
+	unsigned int mclk = params_rate(params) * 256;
+	int ret;
+
+	ret = snd_soc_dai_set_sysclk(cpu_dai, 0, mclk, SND_SOC_CLOCK_OUT);
+	if (ret) {
+		dev_err(rtd->dev, "failed to set cpu sysclk: %d\n", ret);
+		return ret;
+	}
+
+	ret = snd_soc_dai_set_sysclk(codec_dai, WM8962_SYSCLK_MCLK, mclk,
+				     SND_SOC_CLOCK_IN);
+	if (ret) {
+		dev_err(rtd->dev, "failed to set codec sysclk: %d\n", ret);
+		return ret;
+	}
+
+	return 0;
+}
+
+static const struct snd_soc_ops mt8188_wm8962_ops = {
+	.hw_params = mt8188_wm8962_hw_params,
+};
+
+static int mt8188_wm8962_codec_init(struct snd_soc_pcm_runtime *rtd)
+{
+	struct snd_soc_card *card = rtd->card;
+	struct snd_soc_dapm_context *dapm = snd_soc_card_to_dapm(card);
+	int ret;
+
+	/* "Headphone Jack" widget and switch are shared with the headset codecs */
+	ret = snd_soc_dapm_new_controls(dapm, mt8188_nau8825_widgets,
+					ARRAY_SIZE(mt8188_nau8825_widgets));
+	if (ret) {
+		dev_err(rtd->dev, "unable to add Headphone Jack widget, ret %d\n", ret);
+		return ret;
+	}
+
+	ret = snd_soc_add_card_controls(card, mt8188_nau8825_controls,
+					ARRAY_SIZE(mt8188_nau8825_controls));
+	if (ret) {
+		dev_err(rtd->dev, "unable to add Headphone Jack controls, ret %d\n", ret);
+		return ret;
+	}
+
+	/* speaker outputs */
+	return mt8188_dumb_amp_init(rtd);
+}
+
 static struct snd_soc_dai_link mt8188_mt6359_dai_links[] = {
 	/* FE */
 	[DAI_LINK_DL2_FE] = {
@@ -1320,6 +1385,18 @@ static struct snd_soc_card mt8188_mt6359_soc_card = {
 	.fixup_controls = mt8188_fixup_controls,
 };
 
+static struct snd_soc_card mt8188_wm8962_soc_card = {
+	.owner = THIS_MODULE,
+	.dai_link = mt8188_mt6359_dai_links,
+	.num_links = ARRAY_SIZE(mt8188_mt6359_dai_links),
+	.dapm_widgets = mt8188_mt6359_widgets,
+	.num_dapm_widgets = ARRAY_SIZE(mt8188_mt6359_widgets),
+	.dapm_routes = mt8188_mt6359_routes,
+	.num_dapm_routes = ARRAY_SIZE(mt8188_mt6359_routes),
+	.controls = mt8188_wm8962_controls,
+	.num_controls = ARRAY_SIZE(mt8188_wm8962_controls),
+};
+
 static int mt8188_mt6359_soc_card_probe(struct mtk_soc_card_data *soc_card_data, bool legacy)
 {
 	struct mtk_platform_card_data *card_data = soc_card_data->card_data;
@@ -1330,6 +1407,7 @@ static int mt8188_mt6359_soc_card_probe(struct mtk_soc_card_data *soc_card_data,
 	bool init_nau8825 = false;
 	bool init_rt5682s = false;
 	bool init_max98390 = false;
+	bool init_wm8962 = false;
 	bool init_dumb = false;
 	int i;
 
@@ -1395,6 +1473,13 @@ static int mt8188_mt6359_soc_card_probe(struct mtk_soc_card_data *soc_card_data,
 					dai_link->exit = mt8188_headset_codec_exit;
 					init_es8326 = true;
 				}
+			} else if (card_data->flags & WM8962_PRESENT &&
+				   !strcmp(dai_link->codecs->dai_name, WM8962_CODEC_DAI)) {
+				dai_link->ops = &mt8188_wm8962_ops;
+				if (!init_wm8962) {
+					dai_link->init = mt8188_wm8962_codec_init;
+					init_wm8962 = true;
+				}
 			} else {
 				if (!snd_soc_dlc_is_dummy(dai_link->codecs)) {
 					if (!init_dumb) {
@@ -1457,11 +1542,23 @@ static const struct mtk_soundcard_pdata mt8188_es8326_card = {
 	.soc_probe = mt8188_mt6359_soc_card_probe,
 };
 
+static const struct mtk_soundcard_pdata mt8188_wm8962_card = {
+	.card_name = "mt8188_wm8962",
+	.card_data = &(struct mtk_platform_card_data) {
+		.card = &mt8188_wm8962_soc_card,
+		.num_jacks = MT8188_JACK_MAX,
+		.flags = WM8962_PRESENT
+	},
+	.sof_priv = &mt8188_sof_priv,
+	.soc_probe = mt8188_mt6359_soc_card_probe,
+};
+
 static const struct of_device_id mt8188_mt6359_dt_match[] = {
 	{ .compatible = "mediatek,mt8188-mt6359-evb", .data = &mt8188_evb_card, },
 	{ .compatible = "mediatek,mt8188-nau8825", .data = &mt8188_nau8825_card, },
 	{ .compatible = "mediatek,mt8188-rt5682s", .data = &mt8188_rt5682s_card, },
 	{ .compatible = "mediatek,mt8188-es8326", .data = &mt8188_es8326_card, },
+	{ .compatible = "mediatek,mt8188-wm8962", .data = &mt8188_wm8962_card, },
 	{ /* sentinel */ },
 };
 MODULE_DEVICE_TABLE(of, mt8188_mt6359_dt_match);

-- 
2.43.0


