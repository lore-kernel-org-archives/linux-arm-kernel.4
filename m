Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75738606A333
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 09:36:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xR3X6vxx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=A0459BIvuHLJiNv9ILQXWs+LMbtKt0UERLcck7efJcQ=; b=xR3X6vxx9lDMVwGE8T9FjsHtFv
	Yt7d3C5mexPLokyIV6eShLUOvlKoS0LeQJVb0TXtZBloJVx75Kjz8WtFFeM4Xc2Lg3+I/YS8gpqVc
	yicYaEJYoYgfiogQcAXUbyNZHD5Kg5nD4q9zy3NC7ls1VPuCDOj6JV73RLlixJl3UcoToBvD/kDM4
	zIn5pQuMlxCB874wtJkqIVScLBp8BcrZjBgjVna4RWqD3avtV26aKUXC/BrTrqY51+6INHHy5T0DP
	mHnfyuW9jpDrnKwTisblXHLei7G656Zvxy2bYufrqcCtcEB8azV43EE+DfnehK2CGciR05AxxlGKV
	bRcvt6Gw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwIM-0000000AI0B-2XTN;
	Tue, 22 Dec 2026 09:36:34 +0000
Received: from pidgin.makrotopia.org ([2a07:2ec0:3002::65])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwIF-0000000AHwm-37Ua
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 09:36:28 +0000
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xfua5-0000000050O-28OE;
	Tue, 22 Dec 2026 09:36:23 +0000
Date: Tue, 22 Dec 2026 09:36:20 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>, bui duc phuc <phucduc.bui@gmail.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Daniel Golle <daniel@makrotopia.org>,
	Ryan Walklin <ryan@testtoast.com>,
	Andre Przywara <andre.przywara@arm.com>, linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
	linux-sound@vger.kernel.org
Cc: stable@vger.kernel.org, Marcus Cooper <codekipper@gmail.com>,
	Philippe Simons <simons.philippe@gmail.com>,
	Krzysztof Kozlowski <krzk@kernel.org>
Subject: [PATCH v2 2/2] ASoC: sunxi: sun4i-codec: Double the H616 module
 clock rate
Message-ID: <8809a465cdca7dd1ec59e947d6cd5f4cf205ba17.1797902264.git.daniel@makrotopia.org>
References: <cover.1797902264.git.daniel@makrotopia.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1797902264.git.daniel@makrotopia.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_013627_797018_6B23B436 
X-CRM114-Status: GOOD (  18.22  )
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The H616 DAC needs a module clock of 49.152 MHz for the 48 kHz family
and 45.1584 MHz for the 44.1 kHz family, twice the rates in the
sun4i-codec rate table. It played at the right speed only because the
CCU reported the audio PLL at half its real frequency, so a request for
24.576 MHz landed on pll-audio-2x running at 49.152 MHz. Now that the
CCU reports the real rates, request twice the table rate on the H616.

Fixes: 9155c321a1d0 ("ASoC: sun4i-codec: support allwinner H616 codec")
Cc: stable@vger.kernel.org
Cc: Ryan Walklin <ryan@testtoast.com>
Cc: Andre Przywara <andre.przywara@arm.com>
Cc: Marcus Cooper <codekipper@gmail.com>
Cc: Philippe Simons <simons.philippe@gmail.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>
Signed-off-by: Daniel Golle <daniel@makrotopia.org>
---
Depends on patch 1; on the current CCU this patch alone makes the codec
play at twice its rate.

Measurements on an H618 (X98H TV box), DAC drain rate from AC_DAC_CNT
and aplay run time of a 4 s 48 kHz stereo file (4.06 s is real time
plus start-up):

  kernel            CODEC_1X_CLK  real module clock  drain    run time
  unpatched         mux 2X        49.152 MHz         96360/s  4.06 s
  patch 1 only      mux 1X        24.576 MHz         48160/s  8.03 s
  patch 1, 2X mux   mux 2X        49.152 MHz         96360/s  real time
  patches 1 and 2   mux 2X        49.152 MHz         -        4.06 s

With both patches the 44.1 kHz family runs at 45.1584 MHz and also
plays in real time. Codec streams of either family keep their rate when
they alternate with streams of the out-of-tree Audio Hub HDMI driver,
which retunes the PLL between the two settings. A guitar tuner held to
headphones on the line out read 440 Hz for 60 s sines of 440 Hz at 48
and at 44.1 kHz, and 880 Hz on the right channel only for a 60 s 880 Hz
right-channel sine at 48 kHz.

v2:
- new, split out of the v1 patch (Jernej Skrabec)
---
 sound/soc/sunxi/sun4i-codec.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/sound/soc/sunxi/sun4i-codec.c b/sound/soc/sunxi/sun4i-codec.c
index 9d5bc3d7b4dfa..759343bec42a8 100644
--- a/sound/soc/sunxi/sun4i-codec.c
+++ b/sound/soc/sunxi/sun4i-codec.c
@@ -333,6 +333,7 @@ struct sun4i_codec {
 	struct reset_control *rst;
 	struct gpio_desc *gpio_pa;
 	struct gpio_desc *gpio_hp;
+	bool double_mod_freq;
 
 	/* ADC_FIFOC register is at different offset on different SoCs */
 	struct regmap_field *reg_adc_fifoc;
@@ -661,6 +662,9 @@ static int sun4i_codec_hw_params(struct snd_pcm_substream *substream,
 	if (!clk_freq)
 		return -EINVAL;
 
+	if (scodec->double_mod_freq)
+		clk_freq *= 2;
+
 	ret = clk_set_rate(scodec->clk_module, clk_freq);
 	if (ret)
 		return ret;
@@ -2147,6 +2151,7 @@ struct sun4i_codec_quirks {
 	unsigned int reg_adc_rxdata;	/* RX FIFO offset for DMA config */
 	bool has_reset;
 	bool playback_only;
+	bool double_mod_freq;
 	u32 dma_max_burst;
 };
 
@@ -2237,6 +2242,7 @@ static const struct sun4i_codec_quirks sun50i_h616_codec_quirks = {
 	.reg_dac_txdata	= SUN8I_H3_CODEC_DAC_TXDATA,
 	.has_reset	= true,
 	.playback_only	= true,
+	.double_mod_freq = true,
 	.dma_max_burst	= SUN4I_DMA_MAX_BURST,
 };
 
@@ -2365,6 +2371,8 @@ static int sun4i_codec_probe(struct platform_device *pdev)
 		return dev_err_probe(&pdev->dev, PTR_ERR(scodec->reg_dac_fifoc),
 				     "Failed to create regmap fields\n");
 
+	scodec->double_mod_freq = quirks->double_mod_freq;
+
 	/* DMA configuration for TX FIFO */
 	scodec->playback_dma_data.addr = res->start + quirks->reg_dac_txdata;
 	scodec->playback_dma_data.maxburst = quirks->dma_max_burst;
-- 
2.56.1

