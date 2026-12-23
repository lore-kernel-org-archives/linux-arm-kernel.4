Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 449A1606A685
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 10:01:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=izQFK62Q;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=QFiVI65N
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=v9SfVjsD3Ag/diGooMlu/pXxxBVz9ZWN8MillHWlxyA=; b=izQFK62QATk1PlUc4hpkAl02oT
	A+2CD7+t79EHyTl1slyujfEQM6ngwsveKlZ6brixZnmq0bpwQyWv9UVhbSPZG+nmBAxCemoNMY/BF
	k3skCAzugM8AOpq5iTOQrALM/yklURS/VAnkYnJtxksUS1A0IVKb7wCka8KASm1VlAID0vZ/bvxzi
	mUllaTQtkiOGr1/yIE2JAaq/nppgiqM7ml9tsrLfYTSzLpXzEWoCjatL3Ey1b0V3G0wUBZAKxeug6
	/xQgEDS0BSp91xb/9UG3IFk8uF2bkQfeaS+nNkgJmAsSaMH0bnmas/ZdFQ2fD2ryveF+IwL0rJdId
	zrlUE9AA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJ9t-0000000CwfF-2AOI;
	Wed, 23 Dec 2026 10:01:21 +0000
Received: from esa.microchip.iphmx.com ([68.232.153.233])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJ9l-0000000CwbW-2JYP
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 10:01:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1798020074; x=1829556074;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=bxhww/DR+82Cd9q9P/GSnBGljV1qh9bj/swdGzO1vls=;
  b=QFiVI65N9u3cazcfplKTTj2k/uGnkVsGks20ZbJbvUacZ63UTXZSnXm4
   eN2zXbgSmbjowOhb3PfdAI2Z579V533yPR+09ZkPu4KFU3SmwzgZ2E9cL
   gQnlj3DL2zR531rlIc7vZ/tNhoG+aPM/hEuD9DeU0mjiOAY12QaDufgLe
   RaEeQ6qomgMzISzwkEBhqZWmIuC1xfOJ2xcqaDoJzSlDS3N99EjHJJuKO
   p1/ZLLasVZQYzuwS6mbSTX8sbw7/ZhxNeBeeQzCIOni8MsFs6uxNiEny0
   v2OWbo+Pz1T0mZBl8Dg6o0uqFuyAV99zs+C7fv5lUDCr+WH4U0WtUvaxW
   w==;
X-CSE-ConnectionGUID: G8kyxfCBRGam6Xhobzh1CQ==
X-CSE-MsgGUID: fnlYpb7rRmqqGjTcvAhbmQ==
X-IronPort-AV: E=Sophos;i="6.29,122,1794898800"; 
   d="scan'208";a="299704006"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa5.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 03:01:13 -0700
Received: from chn-vm-ex01.mchp-main.com (10.10.87.71) by
 chn-vm-ex3.mchp-main.com (10.10.87.32) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Wed, 23 Dec 2026 03:01:12 -0700
Received: from che-ll-i67070a.microchip.com (10.10.85.11) by
 chn-vm-ex01.mchp-main.com (10.10.85.143) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Wed, 23 Dec 2026 03:01:08 -0700
From: Varshini Rajendran <varshini.rajendran@microchip.com>
To: Jonathan Cameron <jic23@kernel.org>
CC: Andy Shevchenko <andy@kernel.org>, Eugen Hristev <ehristev@kernel.org>,
	David Lechner <dlechner@baylibre.com>, =?UTF-8?q?Nuno=20S=C3=A1?=
	<nuno.sa@analog.com>, Nicolas Ferre <nicolas.ferre@microchip.com>, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>, Claudiu Beznea
	<claudiu.beznea@tuxon.dev>, <linux-iio@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<varshini.rajendran@microchip.com>
Subject: [PATCH v2 2/2] iio: adc: at91-sama5d2_adc: do not expose the temperature channel to buffers
Date: Wed, 23 Dec 2026 15:30:52 +0530
Message-ID: <20261223100052.3089935-3-varshini.rajendran@microchip.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223100052.3089935-1-varshini.rajendran@microchip.com>
References: <20261223100052.3089935-1-varshini.rajendran@microchip.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_020113_616577_1D4E59BB 
X-CRM114-Status: GOOD (  15.74  )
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

The temperature channel has scan_index 31, so it shows up in
scan_elements (in_temp_en) although it cannot be captured in buffered
mode: it has no scan_type, so with storagebits 0 a temp-only scan is
rejected by the IIO core, temp + voltage is rejected as well, and temp +
timestamp is accepted but delivers only the timestamp, since the trigger
handlers only walk active_scan_mask up to num_channels. It also places a
scan element after the timestamp (scan_index 24), while the timestamp
must be the last one.

Set scan_index to -1 for the temperature channel so it is not offered for
buffered capture.

at91_adc_fwnode_xlate() looks channels up by scan_index, and device trees
refer to the temperature channel as <&adc 31>. Add a special case there
and match it on its channel number instead.

Suggested-by: Jonathan Cameron <jic23@kernel.org>
Signed-off-by: Varshini Rajendran <varshini.rajendran@microchip.com>
---
 drivers/iio/adc/at91-sama5d2_adc.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/adc/at91-sama5d2_adc.c b/drivers/iio/adc/at91-sama5d2_adc.c
index 0467fe25aad0..cc0a4879bd99 100644
--- a/drivers/iio/adc/at91-sama5d2_adc.c
+++ b/drivers/iio/adc/at91-sama5d2_adc.c
@@ -427,7 +427,7 @@ static const struct at91_adc_reg_layout sama7g5_layout = {
 		.type = IIO_TEMP,					\
 		.channel = num,						\
 		.address =  addr,					\
-		.scan_index = num,					\
+		.scan_index = -1,					\
 		.info_mask_separate = BIT(IIO_CHAN_INFO_PROCESSED),	\
 		.info_mask_shared_by_all =				\
 				BIT(IIO_CHAN_INFO_PROCESSED) |		\
@@ -773,6 +773,18 @@ at91_adc_chan_get(struct iio_dev *indio_dev, int chan)
 static inline int at91_adc_fwnode_xlate(struct iio_dev *indio_dev,
 					const struct fwnode_reference_args *iiospec)
 {
+	/*
+	 * The temperature channel cannot be captured in buffered mode, so it
+	 * has scan_index -1 and at91_adc_chan_xlate() cannot find it. Device
+	 * trees refer to it by its channel number (e.g. <&adc 31> for
+	 * AT91_SAMA7G5_ADC_TEMP_CHANNEL), so match it on that instead.
+	 */
+	for (unsigned int i = 0; i < indio_dev->num_channels; i++) {
+		if (indio_dev->channels[i].type == IIO_TEMP &&
+		    indio_dev->channels[i].channel == iiospec->args[0])
+			return i;
+	}
+
 	return at91_adc_chan_xlate(indio_dev, iiospec->args[0]);
 }
 
-- 
2.43.0


