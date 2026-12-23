Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBDFE606A68F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 10:01:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Vt04ND2P;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=Ct2rgmDz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=M8yynHj209nK3QqfJb46/348jsaz1NarDBPBUpKOXwg=; b=Vt04ND2PfK8bzMOs2vlVz9xJAc
	LhJm9cbCj3AujMqYPV+exD6oBrHEn4BVFC7Mnw2a8m7SN15bE0MKYp5GLjvDYgvhYgpLpWuqfpAc2
	qE7jN2i8IAFJHUK0XL0r9lgxk6ISXVZTHCxp7UB/DacPVv/6dq18oZfXOWEXZ+ZrQm9ZSrnTtipKw
	7njAjEcMoy0HGHaeLy68OmWKCsmjN09d8gQcgbRlhJi1EoYGsSvfu6GFMnK4gO4gc7NxWJsfcgr06
	X2noxWriuTYA/1fPRoNWYBulXux2takM89AU5AtKYrj9CQ4ZQz4MlAu8PvgY/XNLauoBaW2MJD/lo
	qub8C1DA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJ9t-0000000Cwez-1VLn;
	Wed, 23 Dec 2026 10:01:21 +0000
Received: from esa.microchip.iphmx.com ([68.232.154.123])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJ9h-0000000CwYO-2ro3
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 10:01:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1798020069; x=1829556069;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=E3EpvCRIPpNezLy5KWl2Dt0/GwFjTdxAxJ2J2FoWx3w=;
  b=Ct2rgmDz7YSo6VXQwUzgW+5xXvU1GClcbQk3Lq7DWQmAAtB9ZhUsmCVg
   oDAp3IRjUqxLdrX2tUHsamNLsY9bcnqjVtqx76DGoOUllQIszzGzSh3OF
   J3Q1AREAVaVtxKIw+ObFjEKl45d4KQaka2cVS48/LpP2PaxGaUI6KfKEo
   n7OB2N9rcmpRI4kaS4td685zDlajO04Y0aAWennswA7n1RuKA5bgCkRWP
   nHwKgV81pz/abceKM6XTD3wMLfgK87W4aybZNqmHdqv8qwA793J2+bM3f
   INwiQ/e3w+SyGddhBo0xg6hv3t8J+sNDIa06UnWLnjusE4pmmN/qT9j7Q
   w==;
X-CSE-ConnectionGUID: 00R4glQoRCmFRE5esYMeEw==
X-CSE-MsgGUID: y0SMLeQcRwy+5YF4s1bWVA==
X-IronPort-AV: E=Sophos;i="6.29,122,1794898800"; 
   d="scan'208";a="67271242"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa4.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 23 Dec 2026 03:01:08 -0700
Received: from chn-vm-ex01.mchp-main.com (10.10.85.143) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Wed, 23 Dec 2026 03:01:07 -0700
Received: from che-ll-i67070a.microchip.com (10.10.85.11) by
 chn-vm-ex01.mchp-main.com (10.10.85.143) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Wed, 23 Dec 2026 03:01:04 -0700
From: Varshini Rajendran <varshini.rajendran@microchip.com>
To: Jonathan Cameron <jic23@kernel.org>
CC: Andy Shevchenko <andy@kernel.org>, Eugen Hristev <ehristev@kernel.org>,
	David Lechner <dlechner@baylibre.com>, =?UTF-8?q?Nuno=20S=C3=A1?=
	<nuno.sa@analog.com>, Nicolas Ferre <nicolas.ferre@microchip.com>, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>, Claudiu Beznea
	<claudiu.beznea@tuxon.dev>, <linux-iio@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<varshini.rajendran@microchip.com>
Subject: [PATCH v2 1/2] iio: adc: at91-sama5d2_adc: skip the touch mask for unsupported devices
Date: Wed, 23 Dec 2026 15:30:51 +0530
Message-ID: <20261223100052.3089935-2-varshini.rajendran@microchip.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223100052.3089935-1-varshini.rajendran@microchip.com>
References: <20261223100052.3089935-1-varshini.rajendran@microchip.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_020109_813990_AD564052 
X-CRM114-Status: GOOD (  17.17  )
X-Spam-Score: -5.5 (-----)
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

The SAMA7G5 and SAMA7D65 ADCs have no resistive touchscreen interface
(no TSMR, XPOSR, YPOSR or PRESSR registers), so their platform data
leaves touch_chan_x/y/p at 0. Probe still sets those indices in
touch_st.channels_bitmask, which puts bit 0 there, and the driver then
treats buffered capture of channel 0 as touchscreen use:

- channel 0 alone: at91_adc_current_chan_is_touch() returns true, the
  buffer takes the touchscreen path and at91_adc_configure_touch() writes
  the touchscreen settings to layout->TSMR, which is not defined for these
  SoCs and so is offset 0x00, the control register CR. No data is
  delivered.
- channel 0 with any other channel: at91_adc_update_scan_mode() rejects
  the mix of "touch" and regular channels with -EINVAL.

The same happens whenever the lower max_index + 1 bits of the scan mask
are empty, e.g. for the temperature channel (scan index 31) with the
timestamp.

Add a touch_supported flag, set it for SAMA5D2, and disable for
unsupported devices - SAMA7G5 and SAMA7D65.

Fixes: 840bf6cb983f ("iio: adc: at91-sama5d2_adc: add support for sama7g5 device")
Signed-off-by: Varshini Rajendran <varshini.rajendran@microchip.com>
---
 drivers/iio/adc/at91-sama5d2_adc.c | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/drivers/iio/adc/at91-sama5d2_adc.c b/drivers/iio/adc/at91-sama5d2_adc.c
index 78081cbfde5e..0467fe25aad0 100644
--- a/drivers/iio/adc/at91-sama5d2_adc.c
+++ b/drivers/iio/adc/at91-sama5d2_adc.c
@@ -463,6 +463,7 @@ static const struct at91_adc_reg_layout sama7g5_layout = {
  * @chan_realbits:	realbits for registered channels
  * @temp_chan:		temperature channel index
  * @temp_sensor:	temperature sensor supported
+ * @touch_supported:	the ADC has a resistive touchscreen interface
  */
 struct at91_adc_platform {
 	const struct at91_adc_reg_layout	*layout;
@@ -480,6 +481,7 @@ struct at91_adc_platform {
 	unsigned int				chan_realbits;
 	unsigned int				temp_chan;
 	bool					temp_sensor;
+	bool					touch_supported;
 };
 
 /**
@@ -711,6 +713,7 @@ static const struct at91_adc_platform sama5d2_platform = {
 	.touch_chan_y = AT91_SAMA5D2_TOUCH_Y_CHAN_IDX,
 #define AT91_SAMA5D2_TOUCH_P_CHAN_IDX	(AT91_SAMA5D2_TOUCH_Y_CHAN_IDX + 1)
 	.touch_chan_p = AT91_SAMA5D2_TOUCH_P_CHAN_IDX,
+	.touch_supported = true,
 #define AT91_SAMA5D2_MAX_CHAN_IDX	AT91_SAMA5D2_TOUCH_P_CHAN_IDX
 	.max_channels = ARRAY_SIZE(at91_sama5d2_adc_channels),
 	.max_index = AT91_SAMA5D2_MAX_CHAN_IDX,
@@ -1280,6 +1283,9 @@ static bool at91_adc_current_chan_is_touch(struct iio_dev *indio_dev)
 {
 	struct at91_adc_state *st = iio_priv(indio_dev);
 
+	if (!st->soc_info.platform->touch_supported)
+		return false;
+
 	return !!bitmap_subset(indio_dev->active_scan_mask,
 			       &st->touch_st.channels_bitmask,
 			       st->soc_info.platform->max_index + 1);
@@ -2327,12 +2333,14 @@ static int at91_adc_probe(struct platform_device *pdev)
 	indio_dev->channels = *st->soc_info.platform->adc_channels;
 	indio_dev->num_channels = num_channels;
 
-	bitmap_set(&st->touch_st.channels_bitmask,
-		   st->soc_info.platform->touch_chan_x, 1);
-	bitmap_set(&st->touch_st.channels_bitmask,
-		   st->soc_info.platform->touch_chan_y, 1);
-	bitmap_set(&st->touch_st.channels_bitmask,
-		   st->soc_info.platform->touch_chan_p, 1);
+	if (st->soc_info.platform->touch_supported) {
+		bitmap_set(&st->touch_st.channels_bitmask,
+			   st->soc_info.platform->touch_chan_x, 1);
+		bitmap_set(&st->touch_st.channels_bitmask,
+			   st->soc_info.platform->touch_chan_y, 1);
+		bitmap_set(&st->touch_st.channels_bitmask,
+			   st->soc_info.platform->touch_chan_p, 1);
+	}
 
 	st->oversampling_ratio = 1;
 
-- 
2.43.0


