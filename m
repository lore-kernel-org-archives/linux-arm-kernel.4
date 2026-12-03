Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D9CE606A33A
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 17:33:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IV+i6xpp;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yiVCtudG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SDrOQUasKXhcnBIKVYolcFrj17/ZLirToIrTTqdyrcU=; b=IV+i6xppGXPYaA
	wSDoNjdIfB5kNnqRZiiydsIupgQXDGkoQQjR+o4bwLH0gbdpJCe0c9EeCgMReLn7Md080CvmgCJVj
	8Chsaj1yxrZT+RuM11tg0MP+43E55mKhbjNhNcF1EHhLCl/wCTWUd9MOCaOkXguA3SmTLBtl/9dRy
	WDo0wnhVmLE9mDfuPRvQy1ILlxsomgznhBJBoeRLfZXYNYyubVTLK+lO47Xn7dOIap05O5o7a8kQq
	7ySy+gtBWTparG9ak6FlXGRartfu76ZXdAjevfpykkZd9YGSVF06QE1F4jjdbjAnE0haqrxjxW8vt
	UNMdwATguDMdVYW5VXwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAgf-0000000FSpZ-4AQ2;
	Thu, 03 Dec 2026 17:33:41 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAgb-0000000FSlV-2jBQ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 17:33:38 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so734170f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 09:33:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796319216; x=1796924016; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SDrOQUasKXhcnBIKVYolcFrj17/ZLirToIrTTqdyrcU=;
        b=yiVCtudG+x0P42vFfaE7pU5GyY2hB8iQgl1T7gXc4KIIDuMYKq/VCB8rdM2htzrocI
         arad0r+u4ryBd2mAJ5D0WblqRiVI2zznWdPXQSBwOT3Wli/O7ymtjC3O387vsZ4E6Ozi
         L4HoofpMVXysWOR0XvpKQRmbz/GIHWlsD11WRTT1rgkeJQhp9l90Z5w5Vxil16oXL4h2
         4wcnz0dRjL77uy02UUYl365kyl05ZTuncEMW0XZkUfe/DQpz+v3auGJ6sj2U8RaNkBAF
         3waEUDxe8dADmaand/iBH6OxHFCSAN0uC39jCBCGA4JH0LI/AOqGSDK+j/iZCsI1HI2v
         B6qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796319216; x=1796924016;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SDrOQUasKXhcnBIKVYolcFrj17/ZLirToIrTTqdyrcU=;
        b=JNIp+/RK8Ck++IzXXI/55pTX2CcWFbev9Nf5Md0jHBDrWQw9qpd50WrVIN9m4TO2hY
         pcvaY8VrrJDYD9J+ZoLwzO6gLP9yXkAXd+s8TLvhtOK62X/PVkEF7vWA3Wi1Aj7uK8nc
         PbXDs/0LQzAkAH7G221MBbANhBl2qLc+Ebwzpr1MsHFvT9uJfhuoywnaDXedRw7T5cAt
         /fpZL7vzWk/6SDAknSKBKlw8eS/tR9gn198AkbF3B1TIAD/KN+uZq9AqY31hoJcdoa4H
         YMEixWPfM86DgntVHLANrSrapLe8hrSceMlvcmTTjgNw+VW6DkQdX6DhMMxVDgezij+Z
         xndg==
X-Forwarded-Encrypted: i=1; AL+hErEpl7pKHO+kvgSYpJXO35IAd8ZqPfnPtZozrwGnUp/DhaG1D/Sbc/DJY63Xc6h+k+VSPBDk0E+84fsLt/REK9Ax@lists.infradead.org
X-Gm-Message-State: APuU4Z9N9kw8y9rYLctcLrHLphdXnz1rA1T6mGm2ht4z4QGVzgCA8YXj
	hUCzLTg/0R2AxVt0dvAMh2GdyZEZF81IN+1VUdTqKVmc5UtXz4yJVT65
X-Gm-Gg: AZFdTZf8mIrW/12CDFB0bAOcRVYg15X7AGii9LwC3a3h64aBO9pv+A5Cr78rZmh2j/a
	YL9lzCbSZcsa09w/H5fOmLHAVacvGfXPHdOTp6KL60Y+4yuqGumj4UaTgGXKLVAuo/vMX1Rv32q
	aRaJrU9PHre3h/Kmt3FuJjjPMjqqy/mjD6Exjnht6N6+aW4tLksBuLaGspKGx6aGsXpqjS+a3fJ
	LNBElc6Rlhpw2FbE+PB6xbiqOy7dpIn1Gyr0sMobXyVTr5Ts8D0b6n4W7t9k4MwF/JO8u4OQVhc
	FRld6tV/gGOXWI8rFNHd5ZVc+Tx9pDGGKA8V3Dm2JIvwGSHKmv65BaWkntfOC6IInhEwmaft75l
	K/ka33L7UceR3z1m5tiKgkIp+TGXKnSGYrLfwj7LSlQQZbC3F3O8vXdQ+2pw47arsxfKTY4qIW2
	3cvml5nUGPD3O1JT3V56HsVaHN/OY+F9i1h59KEoQojkNnz65INg8CIuExkRt0aOsmKlZ4lvB5S
	ybjAhG35vfv4Aom3cxd5g6nI7hxJ7oyfQzZVzlGN1fPDoHQXrFZbBswtYuD6ZDpwGKOK9X3BDBZ
	Bj72c3btpnxFj8f9Vzp1PDrC74t7BpDXCbeLjPFjW1HND9UWs8+Kjw==
X-Received: by 2002:a7b:cc0e:0:b0:4a1:c6f5:2450 with SMTP id 5b1f17b1804b1-4bbe199b5edmr36848345e9.17.1796319215804;
        Thu, 03 Dec 2026 09:33:35 -0800 (PST)
Received: from [192.168.100.235] ([154.182.95.194])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0066657sm74447655e9.11.2026.12.03.09.33.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:33:35 -0800 (PST)
From: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Date: Thu, 03 Dec 2026 19:30:08 +0200
Subject: [PATCH v6 4/8] iio: adc: at91_adc: convert to device_property_*()
 APIs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-at91-adc-v6-v6-4-bfa754299f54@gmail.com>
References: <20261203-at91-adc-v6-v6-0-bfa754299f54@gmail.com>
In-Reply-To: <20261203-at91-adc-v6-v6-0-bfa754299f54@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Maxime Ripard <mripard@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 u.kleine-koenig@baylibre.com
Cc: linux-iio@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, 
 Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796319202; l=5424;
 i=abdelnasserhussein11@gmail.com; s=20261130; h=from:subject:message-id;
 bh=wAkuaBm1arqNxAQkuJiGxxk2eICihWNmOmvvRKKAtUw=;
 b=nwzSMDtebwn7VJrPAkGQYVtR4QqQrcxSt+/5PU87kQRKuZLv7/POeqBPq0uLBMqjz46XTsdXG
 yyRUpy4oTNfCrBoKTVBrFdf/rL+lsJUj8Zpf63ie0Ew+9qkPPf/HbMR
X-Developer-Key: i=abdelnasserhussein11@gmail.com; a=ed25519;
 pk=Dmo6Edgd8J/+KWpQVKEL2K7SRVNAVmPL14Bhmt3tWrY=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_093337_731235_754FE0A8 
X-CRM114-Status: GOOD (  18.49  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Read the atmel,adc-* properties through device_property_*() in
at91_adc_probe() and at91_adc_probe_ts(), dropping the local
device_node.

Use a local struct device pointer and a propname variable, return the
actual property-read error with the property name in the message, and
replace the atmel,adc-use-res string comparison with
device_property_match_string().

With the of_* helpers gone, drop <linux/of.h> (<linux/platform_device.h>
already provides struct of_device_id).

Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
---
 drivers/iio/adc/at91_adc.c | 60 +++++++++++++++++++++++++++-------------------
 1 file changed, 35 insertions(+), 25 deletions(-)

diff --git a/drivers/iio/adc/at91_adc.c b/drivers/iio/adc/at91_adc.c
index 9439eef7b564..cbaad9473239 100644
--- a/drivers/iio/adc/at91_adc.c
+++ b/drivers/iio/adc/at91_adc.c
@@ -16,7 +16,6 @@
 #include <linux/jiffies.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
-#include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/property.h>
 #include <linux/sched.h>
@@ -798,13 +797,14 @@ static u32 calc_startup_ticks_9x5(u32 startup_time, u32 adc_clk_khz)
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
@@ -822,15 +822,20 @@ static int at91_adc_probe_dt_ts(struct device_node *node,
 
 	if (!st->caps->has_tsmr)
 		return 0;
+
 	prop = 0;
-	of_property_read_u32(node, "atmel,adc-ts-pressure-threshold", &prop);
+	propname = "atmel,adc-ts-pressure-threshold";
+	ret = device_property_read_u32(dev, propname, &prop);
+	if (ret)
+		return dev_err_probe(dev, ret, "Missing %s property.\n", propname);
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
@@ -998,12 +1003,12 @@ static void at91_ts_unregister(struct at91_adc_state *st)
 static int at91_adc_probe(struct platform_device *pdev)
 {
 	unsigned int prsc, mstrclk, ticks, adc_clk, adc_clk_khz, shtim;
-	struct device_node *node = pdev->dev.of_node;
+	struct device *dev = &pdev->dev;
+	const char *propname;
 	int ret;
 	struct iio_dev *idev;
 	struct at91_adc_state *st;
 	u32 reg, prop;
-	const char *s;
 
 	idev = devm_iio_device_alloc(&pdev->dev, sizeof(struct at91_adc_state));
 	if (!idev)
@@ -1015,33 +1020,38 @@ static int at91_adc_probe(struct platform_device *pdev)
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
+		return dev_err_probe(dev, ret, "Missing %s property.\n", propname);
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
+		return dev_err_probe(dev, ret, "Missing %s property.\n", propname);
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
+		return dev_err_probe(dev, ret, "Missing %s property.\n", propname);
 	st->vref_mv = prop;
 
 	st->res = st->caps->high_res_bits;
 	if (st->caps->low_res_bits &&
-	    !of_property_read_string(node, "atmel,adc-use-res", &s)
-	    && !strcmp(s, "lowres"))
+	    device_property_match_string(dev, "atmel,adc-use-res", "lowres") >= 0)
 		st->res = st->caps->low_res_bits;
 
 	dev_info(&idev->dev, "Resolution used: %u bits\n", st->res);
@@ -1051,7 +1061,7 @@ static int at91_adc_probe(struct platform_device *pdev)
 
 	/* Check if touchscreen is supported. */
 	if (st->caps->has_ts) {
-		ret = at91_adc_probe_dt_ts(node, st, &idev->dev);
+		ret = at91_adc_probe_ts(dev, st);
 		if (ret)
 			return ret;
 	}

-- 
2.56.0


