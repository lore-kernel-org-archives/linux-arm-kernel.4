Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B162606A325
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 12:24:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R21oakur;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g4EgZ22i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fEOdSExaQSck2NRrtnWexYPVWtRsiduJ0NYoptftZPs=; b=R21oakur5RwKyM
	IV51nWhLXfAT+VrxlxXcazxlB/twSyVEEwwhHawNReML+YbbxvGG3bX3exfwHbmhiYQZ07QH62Zhl
	gNzHtnu8zWYElNROUv8DDC/ImluBsAaxrn6GB7ZFsW5Pq/wiy5bmCcjwF0hY79q92bp8YbKvfvz6s
	kq4Zweo7/3+BFLDS976NP3eBQ+kxAfGVnfp/b/8Ykn5ZSoqF81LSb96LzLiYugOgJl314r3DIHfKd
	chFK9NtRPgC3gC6QQ7Lw+yg0upBlHh0jzlAwkJ/5j8G39NJIN+6+OnzHKwr+ftGo0DH62cI9aQwhw
	//2aTaw5QujFHRSpQ5gg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfFxE-00000006AHX-0yVz;
	Sun, 20 Dec 2026 12:23:56 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfFwZ-000000069gz-0Kuq
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 12:23:21 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so2155835e9.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 04:23:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797769393; x=1798374193; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fEOdSExaQSck2NRrtnWexYPVWtRsiduJ0NYoptftZPs=;
        b=g4EgZ22iUaZt219xS31+ToIsTksie3QY/ljP+RqCOUGcVttr88n8swtUkXGz6K7yoX
         oSwKlu7q/p19LaOrCew6gK29SNyiekgsmQXKsPFoCK9b5MkYWNC6wYMiYju+XjYpdHvf
         7Yk0wSxjdY5ZgAW4g8uKIVNjERBdObHWyDEJfJE3VZfg06gOyGgr+9Whrzx883ze3Zpn
         0gitTPIfautNB2UGsIWW/LBBLimvCq2J1LJb+/5ytnlBoiYfLQdRjMVXbB6y8GjZVU8l
         TRbyrmBy9qlopTVnfWNuL8GA4Jvg8AlEgoVuhDYSQ7ptWmazIlzaTQssX+5qHk33CpbY
         9bag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797769393; x=1798374193;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fEOdSExaQSck2NRrtnWexYPVWtRsiduJ0NYoptftZPs=;
        b=ko4k6cL4LwCRfXWHRKv8h3bXwNJaUf/FlkM/Vr3EI+VMGiMfsnGEttCn2DmnV8cozG
         26pfJtMQO9qLlgD+LNqWcJYu2u6vCEywLKNJfayX9xN199fSYiNvjMXasMIadF0s6bPz
         v7uEn+4e4QJvbwEqGCVZd8Evx9idvt6rq7YoQH8f6orzWHgxGj0OWptD0ClbGLcNtpGJ
         Gkp6O/d1YbvcfVPYCKumTmmK4VdeXhTok4uIb40umlHIzLvvQQ+UT0+g9TdIbkiSqaj3
         VRRbQBX9BpSGTKKA+Nu2R+f9O4e2y9WIoJu5f5kCPQY9k+bUkrmSRjpgEAxBn8JApD8z
         YPlQ==
X-Forwarded-Encrypted: i=1; AL+hErElYARvmnRXTvyd0+nm6nU5/l37S3D0yjxzwrdFwHaU7oMJ94LHitvCQXU2nGthQ/oyTO5yRQeICM9rDXP1Ffy4@lists.infradead.org
X-Gm-Message-State: AB4q+uGTZv+lNZ6mpwRVkDW9lZDjPl2frJE/7ywHwM9ulNgnDUNphU7a
	/e9JPXda+Ll8Mkofi20upDh2BuKWag3gNGroqexfec9ZGLXkCa8Gt/Eb
X-Gm-Gg: AZFdTZfsf/QiKxJgdLk5EY27qRLYgU7sQ6pAlJ2vx570O1p+7f+z461d5Uw4WLpXI4M
	bhdGbSPLwemntkSZr25syXHnsfcOv2h4+Ip5KY2bpKfgDi+dx3n2JrshbbQwo228rKsF3+WrxbG
	Z5ZwG8UXQi5rPk1EFbwDEmIGkdretcixfJKllglEoqZVEBI8fXdesmivVfGoA411oqNLPQrYAjY
	TMKh6lgH6o+6Dh6+P8aNyFcgK1AfExW6JHjAf+esJm7TImrcPiBmBokZd6FoOkjXZu25SDJMq/+
	6rLB00h/fiUclZweKecBiKhbJG9TiLAUvbyQNYiefEq/giWwhOImDcXj+onaUpJLTuqFWjozsG6
	efAH0btOoy1WkeX2qzsNzHRgzciT+AkU+YU2IZ+bZ8fPebWlfJM1Rwuu98ereXhmqMzVSo9FLTO
	kNcYZ/Jwa1XCqD0PpNASbsIcMPTGbwzPSWFR/FlmaaDFYgv2hlHazW7779gEUMKJ5yyiRA0YwWN
	ahnJAcNRkbxSC2rerT3Ho4s+4dx5M3oXvLHkdw9pu8DpEDFeYKvrh0PjQXXrj+TjMdMD6ANp/+L
	RKh5IVjHu81I2ta+Ng3OH0Lf7rjnjFmKX4HtehI+7i/7XE7k4LCVnGkP/BXkJglt/zH3hamy
X-Received: by 2002:a05:600c:6212:b0:4bd:a1a5:ec5e with SMTP id 5b1f17b1804b1-4bdb2571d42mr66985925e9.29.1797769392880;
        Sun, 20 Dec 2026 04:23:12 -0800 (PST)
Received: from [192.168.100.235] ([154.182.98.151])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e0354sm9900479f8f.41.2026.12.20.04.23.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:23:12 -0800 (PST)
From: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Date: Sun, 20 Dec 2026 14:21:24 +0200
Subject: [PATCH v7 10/10] iio: adc: at91_adc: convert to device-managed
 resources
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-at91-adc-v7-v7-10-9ef936d4e3d9@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797769358; l=7877;
 i=abdelnasserhussein11@gmail.com; s=20261130; h=from:subject:message-id;
 bh=pxPtaMoJpRynLwidAG+98wu1otGbW06fVnjM6Q9whTQ=;
 b=fdJ1BzUbRe7IVTQ7NnSl1tVByyQeKemhGR8eCzoXdmM6qg7lZc2CyOXGpI1HWtZuRg1q6paoH
 Mx3S97fjhGVB7w3hNZUsf1wQiKu0Eb3xfSAmkYVFDdtQsGJrh4gA9rW
X-Developer-Key: i=abdelnasserhussein11@gmail.com; a=ed25519;
 pk=Dmo6Edgd8J/+KWpQVKEL2K7SRVNAVmPL14Bhmt3tWrY=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_042315_250917_AF0C731D 
X-CRM114-Status: GOOD (  23.93  )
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

Convert the driver to device-managed APIs so that all resources are
released automatically on probe failure and driver detach, which removes
the manual unwinding on the error paths and at91_adc_remove().

The triggers are now only directly referred to in probe(), so drop the
trigger array from struct at91_adc_state together with the helpers that
only existed to manage it, and replace the buffer setup and teardown
wrappers with devm_iio_triggered_buffer_setup().

Suggested-by: Jonathan Cameron <jic23@kernel.org>
Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
---
 drivers/iio/adc/at91_adc.c | 188 +++++++++------------------------------------
 1 file changed, 35 insertions(+), 153 deletions(-)

diff --git a/drivers/iio/adc/at91_adc.c b/drivers/iio/adc/at91_adc.c
index 8751de76c339..6f4accf28b9d 100644
--- a/drivers/iio/adc/at91_adc.c
+++ b/drivers/iio/adc/at91_adc.c
@@ -229,8 +229,7 @@ struct at91_adc_state {
 	u32			startup_time;
 	u8			sample_hold_time;
 	bool			sleep_mode;
-	struct iio_trigger	**trig;
-	struct iio_trigger	*cur_trig;	/* last enabled of trig[] */
+	struct iio_trigger	*cur_trig;	/* last enabled trigger */
 	bool			use_external;
 	u32			vref_mv;
 	u32			res;		/* resolution used for conversions */
@@ -608,95 +607,6 @@ static const struct iio_trigger_ops at91_adc_trigger_ops = {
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
-	st->trig = devm_kzalloc_objs(&idev->dev, *st->trig,
-				     st->caps->trigger_number);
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
@@ -938,17 +848,13 @@ static int at91_ts_register(struct iio_dev *idev, struct device *dev)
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
 
@@ -962,12 +868,9 @@ static int at91_ts_register(struct iio_dev *idev, struct device *dev)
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
@@ -978,20 +881,7 @@ static int at91_ts_register(struct iio_dev *idev, struct device *dev)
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
@@ -1155,16 +1045,34 @@ static int at91_adc_probe(struct platform_device *pdev)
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
@@ -1174,36 +1082,11 @@ static int at91_adc_probe(struct platform_device *pdev)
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
@@ -1353,7 +1236,6 @@ MODULE_DEVICE_TABLE(of, at91_adc_dt_ids);
 
 static struct platform_driver at91_adc_driver = {
 	.probe = at91_adc_probe,
-	.remove = at91_adc_remove,
 	.driver = {
 		   .name = DRIVER_NAME,
 		   .of_match_table = at91_adc_dt_ids,

-- 
2.56.1


