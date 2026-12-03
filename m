Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2599606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 18:05:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=n64lloUu;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mTmNNYNA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=iUMyOfFJv8vskpAdzhWUbUIJQQQwiGuO6BIWdPZ743k=; b=n64lloUuaTfAFg
	+P2cE7EfkLZSfi9hcFQoCK7TSM4xRJ6b3e620WCb1aixCmu+lZDb8GuDE52OpYppL5VKE+ljdfGnk
	vBEfZyprIazY1+awfiPo5xQ7hCMMMUVarLZHsE2b3xI9+JQda8rVARDh1YgJcUmYXikoxbkj1Wqw4
	SrBhLMIPmIEwem6nnMorEcYydB8thx+B6A1UwTlG3BdECww7xxq6wSDSXJz9VJd/i8eWDsJaSCeXT
	93pgNTEPXtHI8V8/wxFuyDkBSc5XfBQhc/dzhpe7ihZht9mtvipvMcjjLHKonpi0V6cION5yVNwmo
	mkOQkzGuBrIEN3JtGGmQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAgs-0000000FSz0-21pZ;
	Thu, 03 Dec 2026 17:33:54 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAgl-0000000FSsC-2jAi
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 17:33:52 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so261165e9.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 09:33:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796319226; x=1796924026; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iUMyOfFJv8vskpAdzhWUbUIJQQQwiGuO6BIWdPZ743k=;
        b=mTmNNYNAjSb6Zb3obJOmpnCd1V4186oOPpvwhyEFoKWODLqRhUkTuRCgGKVt5IwIO4
         tLnd7ZhLwaXAGoKoEyPxRxkoclqgrtinw6hyEqBLqQIsXRK2zHsNRGH3ob405BEcSBmC
         cbjVJasQg1AWwrDWbwM5NSDmF8dgdQD7StiwEXnEYJ1Kuvw4QB5PX+y/EIS8Hs6RYRyU
         rbdIai8sQA0wg8zU59yHZkT7ip6aoIzDtbKwrqoAwGNvwkX/72vlYqHeSufPmgPOx8pR
         IZxLcPGCCe1WLPsXkoJ/WWozZ1atyycsYbb6n/LapFkslJilIbiLRbxp9WDe658dyy+Q
         o0vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796319226; x=1796924026;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iUMyOfFJv8vskpAdzhWUbUIJQQQwiGuO6BIWdPZ743k=;
        b=bvFlrWmdQUYlF5sIFiIOzGcoBcLAmU8DJP/Knvge5gSNUVHjPaspiNs0MW5JJ2uoLg
         ykYTF4AJdy0b7FcOuE/pU+y5WDTrr5a9EnsTyTWb96yXVPSNM75S9fAIKkTuaAA+GssM
         lc+JeSNLgS5D4ec7yfFubvo9gbHaNuvX1oneChGXQqmpgNV+10eY8NJlvi45rCF5tNnd
         bNLeKzv99F3WrSHDLPOQ58ULQLDKNuzXUGkitJIeRUGqkR+9LUylyfRr8uIDyHv7y8RZ
         M55h8+pgj9oLpz+0Mbnq0EZn5b2miPkG/VljHbdFYdMwVoNi3oOXPEeYDlT1QwWqHykY
         zSWQ==
X-Forwarded-Encrypted: i=1; AL+hErH+uleC+u2v5XDDLs9EQ/uiFBT51gW9PpoAbWiWu0rVD+VV/7KvqK0Nj3tyzS2SfGENmaqgYrlSgZrl9Sduu7vf@lists.infradead.org
X-Gm-Message-State: APuU4Z+kK7bDFUwK4cvk1OEqHunpGfEQdw73pJZkaYe1ztD1pwUf0X4Q
	EFrrjLWpHWoi1JVm5xQET4ZVbsxbyxzw5/TU4V+TDjhGNDYLztJChn3J
X-Gm-Gg: AZFdTZezHUN4ioBnfvo/ahBdzYQJELPEkCwqv/QsjdyzqsWV+DBc81pOExz/wlKn8cN
	i6GN1tlKIp3iw/qsFfG8oFWfy3iYmRbzmzqhBmOESpp5mZFEOSMRRP3uFKhV1cAYAbDrjdC4tma
	5FITRfcYCkQTJM4ZAK0aWNkmi1fHx3TkNfBNYul93qo1XI4nvkmQjRibSOZTXSzX4rFyilP55VU
	bJvy0TAEyW9+oHw8AdG/3SbwtJGjPL5V/Tp1DG+EMNPK6I62gnaUuPA86BLsTJUtOwE1TI5dcp2
	l0dpazaXKF8Pf+gGjwAltJkd47nUP8wcpnrbDlgi2/NeFf4GkYVSRH291qQpiu3mbZQHGKXGTwt
	OIZ+a9frP0yLCLHubk3armGNMl31Tv+cm7DKiRmfd2kho9ZNvxaKyiZ5T8an00trmHiivoPquLj
	7X/drRHBkV69NfUNsSVR0NxaoxoHTE59MvWpmaoSfYc9DySUac/J0Hhx12gTFzU9z0im042LQfa
	3KRqapG7a/bf8694pD60dPuQvZpgM7MgZz6uQio9HaAGHS9AEBhgdKxsMezqEdfGQikONBXP/zC
	IGnBhVFXcZfGVi26DPNOs/OlN5rboYE9rCsl7oBN3Dt1PNXiqvQL
X-Received: by 2002:a05:600c:4f4a:b0:4bb:6752:8413 with SMTP id 5b1f17b1804b1-4bb8880015bmr1000040815e9.8.1796319225780;
        Thu, 03 Dec 2026 09:33:45 -0800 (PST)
Received: from [192.168.100.235] ([154.182.95.194])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0066657sm74447655e9.11.2026.12.03.09.33.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:33:45 -0800 (PST)
From: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Date: Thu, 03 Dec 2026 19:30:12 +0200
Subject: [PATCH v6 8/8] iio: adc: at91_adc: convert to device-managed
 resources
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-at91-adc-v6-v6-8-bfa754299f54@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796319202; l=7871;
 i=abdelnasserhussein11@gmail.com; s=20261130; h=from:subject:message-id;
 bh=ZRxMbh1Ka+Du6V6V5H6Pdx2KeUAdlTcgxhHmYYuSBn4=;
 b=8YBDtqtxefaJmzJb4x1Q4b12fem0xszLMVJS7sZxHk7Mu75LDX2vGongE1kx2AeKiEoi76kEP
 fE/ZUkplVkJCSrPpIBw+WfZhiXc7iSynK2foOS7ZViYOsJkTOUvlmqn
X-Developer-Key: i=abdelnasserhussein11@gmail.com; a=ed25519;
 pk=Dmo6Edgd8J/+KWpQVKEL2K7SRVNAVmPL14Bhmt3tWrY=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_093349_078408_E1C2B80E 
X-CRM114-Status: GOOD (  24.04  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert the driver to device-managed APIs so that all resources are
freed automatically on probe failure or driver detach.

Includes dropping redundant error messages and helpers.
The triggers are now only directly referred to in probe() so drop the
pointers from struct at91_adc_state.

Suggested-by: Jonathan Cameron <jic23@kernel.org>
Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
---
 drivers/iio/adc/at91_adc.c | 195 ++++++++-------------------------------------
 1 file changed, 34 insertions(+), 161 deletions(-)

diff --git a/drivers/iio/adc/at91_adc.c b/drivers/iio/adc/at91_adc.c
index ed3431b17ad8..6c1a09c4d9f2 100644
--- a/drivers/iio/adc/at91_adc.c
+++ b/drivers/iio/adc/at91_adc.c
@@ -229,7 +229,6 @@ struct at91_adc_state {
 	u32			startup_time;
 	u8			sample_hold_time;
 	bool			sleep_mode;
-	struct iio_trigger	**trig;
 	bool			use_external;
 	u32			vref_mv;
 	u32			res;		/* resolution used for conversions */
@@ -606,104 +605,6 @@ static const struct iio_trigger_ops at91_adc_trigger_ops = {
 	.set_trigger_state = &at91_adc_configure_trigger,
 };
 
-static struct iio_trigger *at91_adc_allocate_trigger(struct iio_dev *idev,
-						     const struct at91_adc_trigger *trigger)
-{
-	struct iio_trigger *trig;
-	int ret;
-
-	trig = iio_trigger_alloc(idev->dev.parent, "%s-dev%d-%s", idev->name,
-				 iio_device_id(idev), trigger->name);
-	if (trig == NULL)
-		return NULL;
-
-	iio_trigger_set_drvdata(trig, idev);
-	trig->ops = &at91_adc_trigger_ops;
-
-	ret = iio_trigger_register(trig);
-	if (ret) {
-		iio_trigger_free(trig);
-		return NULL;
-	}
-
-	return trig;
-}
-
-static int at91_adc_trigger_init(struct iio_dev *idev)
-{
-	struct at91_adc_state *st = iio_priv(idev);
-	int i, ret;
-
-	st->trig = devm_kcalloc(&idev->dev,
-				st->caps->trigger_number, sizeof(*st->trig),
-				GFP_KERNEL);
-
-	if (st->trig == NULL) {
-		ret = -ENOMEM;
-		goto error_ret;
-	}
-
-	for (i = 0; i < st->caps->trigger_number; i++) {
-		if (st->caps->triggers[i].is_external && !(st->use_external))
-			continue;
-
-		st->trig[i] = at91_adc_allocate_trigger(idev,
-							st->caps->triggers + i);
-		if (st->trig[i] == NULL) {
-			dev_err(&idev->dev,
-				"Could not allocate trigger %d\n", i);
-			ret = -ENOMEM;
-			goto error_trigger;
-		}
-	}
-
-	return 0;
-
-error_trigger:
-	for (i--; i >= 0; i--) {
-		/*
-		 * iio_trigger_unregister() is intentionally not NULL-aware so
-		 * unregistering an unallocated trigger fails loudly.
-		 */
-		if (!st->trig[i])
-			continue;
-
-		iio_trigger_unregister(st->trig[i]);
-		iio_trigger_free(st->trig[i]);
-	}
-error_ret:
-	return ret;
-}
-
-static void at91_adc_trigger_remove(struct iio_dev *idev)
-{
-	struct at91_adc_state *st = iio_priv(idev);
-	int i;
-
-	for (i = 0; i < st->caps->trigger_number; i++) {
-		/*
-		 * iio_trigger_unregister() is intentionally not NULL-aware so
-		 * unregistering an unallocated trigger fails loudly.
-		 */
-		if (!st->trig[i])
-			continue;
-
-		iio_trigger_unregister(st->trig[i]);
-		iio_trigger_free(st->trig[i]);
-	}
-}
-
-static int at91_adc_buffer_init(struct iio_dev *idev)
-{
-	return iio_triggered_buffer_setup(idev, &iio_pollfunc_store_time,
-		&at91_adc_trigger_handler, NULL);
-}
-
-static void at91_adc_buffer_remove(struct iio_dev *idev)
-{
-	iio_triggered_buffer_cleanup(idev);
-}
-
 static int at91_adc_read_raw(struct iio_dev *idev,
 			     struct iio_chan_spec const *chan,
 			     int *val, int *val2, long mask)
@@ -944,17 +845,13 @@ static int at91_ts_register(struct iio_dev *idev, struct device *dev)
 {
 	struct at91_adc_state *st = iio_priv(idev);
 	struct input_dev *input;
-	int ret;
 
-	input = input_allocate_device();
-	if (!input) {
-		dev_err(&idev->dev, "Failed to allocate TS device!\n");
+	input = devm_input_allocate_device(dev);
+	if (!input)
 		return -ENOMEM;
-	}
 
 	input->name = DRIVER_NAME;
 	input->id.bustype = BUS_HOST;
-	input->dev.parent = dev;
 	input->open = atmel_ts_open;
 	input->close = atmel_ts_close;
 
@@ -968,12 +865,9 @@ static int at91_ts_register(struct iio_dev *idev, struct device *dev)
 				     0, 0);
 		input_set_abs_params(input, ABS_PRESSURE, 0, 0xffffff, 0, 0);
 	} else {
-		if (st->touchscreen_type != ATMEL_ADC_TOUCHSCREEN_4WIRE) {
-			dev_err(dev,
-				"This touchscreen controller only support 4 wires\n");
-			ret = -EINVAL;
-			goto err;
-		}
+		if (st->touchscreen_type != ATMEL_ADC_TOUCHSCREEN_4WIRE)
+			return dev_err_probe(dev, -EINVAL,
+					     "This touchscreen controller only support 4 wires\n");
 
 		input_set_abs_params(input, ABS_X, 0, (1 << MAX_RLPOS_BITS) - 1,
 				     0, 0);
@@ -984,20 +878,7 @@ static int at91_ts_register(struct iio_dev *idev, struct device *dev)
 	st->ts_input = input;
 	input_set_drvdata(input, st);
 
-	ret = input_register_device(input);
-	if (ret)
-		goto err;
-
-	return ret;
-
-err:
-	input_free_device(input);
-	return ret;
-}
-
-static void at91_ts_unregister(struct at91_adc_state *st)
-{
-	input_unregister_device(st->ts_input);
+	return input_register_device(input);
 }
 
 static int at91_adc_probe(struct platform_device *pdev)
@@ -1161,16 +1042,34 @@ static int at91_adc_probe(struct platform_device *pdev)
 	 * trigger for classic adc.
 	 */
 	if (!st->touchscreen_type) {
-		ret = at91_adc_buffer_init(idev);
-		if (ret < 0)
+		ret = devm_iio_triggered_buffer_setup(dev, idev,
+						      &iio_pollfunc_store_time,
+						      &at91_adc_trigger_handler,
+						      NULL);
+		if (ret)
 			return dev_err_probe(dev, ret,
 					     "Couldn't initialize the buffer.\n");
 
-		ret = at91_adc_trigger_init(idev);
-		if (ret < 0) {
-			dev_err(dev, "Couldn't setup the triggers.\n");
-			at91_adc_buffer_remove(idev);
-			return ret;
+		for (unsigned int i = 0; i < st->caps->trigger_number; i++) {
+			struct iio_trigger *trig;
+
+			if (st->caps->triggers[i].is_external && !st->use_external)
+				continue;
+
+			trig = devm_iio_trigger_alloc(dev, "%s-dev%d-%s",
+						      idev->name,
+						      iio_device_id(idev),
+						      st->caps->triggers[i].name);
+			if (!trig)
+				return -ENOMEM;
+
+			iio_trigger_set_drvdata(trig, idev);
+			trig->ops = &at91_adc_trigger_ops;
+
+			ret = devm_iio_trigger_register(dev, trig);
+			if (ret)
+				return dev_err_probe(dev, ret,
+						     "Couldn't register trigger %u.\n", i);
 		}
 	} else {
 		ret = at91_ts_register(idev, dev);
@@ -1180,36 +1079,11 @@ static int at91_adc_probe(struct platform_device *pdev)
 		at91_ts_hw_init(idev, adc_clk_khz);
 	}
 
-	ret = iio_device_register(idev);
-	if (ret < 0) {
-		dev_err(dev, "Couldn't register the device.\n");
-		goto error_iio_device_register;
-	}
+	ret = devm_iio_device_register(dev, idev);
+	if (ret)
+		return dev_err_probe(dev, ret, "Couldn't register the device.\n");
 
 	return 0;
-
-error_iio_device_register:
-	if (!st->touchscreen_type) {
-		at91_adc_trigger_remove(idev);
-		at91_adc_buffer_remove(idev);
-	} else {
-		at91_ts_unregister(st);
-	}
-	return ret;
-}
-
-static void at91_adc_remove(struct platform_device *pdev)
-{
-	struct iio_dev *idev = platform_get_drvdata(pdev);
-	struct at91_adc_state *st = iio_priv(idev);
-
-	iio_device_unregister(idev);
-	if (!st->touchscreen_type) {
-		at91_adc_trigger_remove(idev);
-		at91_adc_buffer_remove(idev);
-	} else {
-		at91_ts_unregister(st);
-	}
 }
 
 static int at91_adc_suspend(struct device *dev)
@@ -1359,7 +1233,6 @@ MODULE_DEVICE_TABLE(of, at91_adc_dt_ids);
 
 static struct platform_driver at91_adc_driver = {
 	.probe = at91_adc_probe,
-	.remove = at91_adc_remove,
 	.driver = {
 		   .name = DRIVER_NAME,
 		   .of_match_table = at91_adc_dt_ids,

-- 
2.56.0


