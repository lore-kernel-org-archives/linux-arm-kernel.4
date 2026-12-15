Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76272606A339
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 12:57:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NqEDuG6U;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xSyms5HO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Jjrbwkse/AjNdF4JJVPOED6ouZv612Inr56dijfIOuA=; b=NqEDuG6Uyifhk/
	rzSihudGB9jxsQINsOry2TJvO29mFbn2UTDT7/vV5xDjTg7TNZ+fOCFGH6IQhwfO8lmmvbnr29uhL
	Ky9krBa93nUFF4IIq8G3Ucmb+T8g4ctCva1EdRww5Nn1jwFuMcrbsZ+HC4HufiAQiSeZT2W32F4aI
	Xw6KZvutdb6zKtR7/XUX2f7wA0TvakgfunkcMzUpu7Tzs6fVLYLrJkj7uSLezCXIxpsi36j7ZJqQo
	2Zm5gev1uA1Za0C5BktAYBWVO+mMntniwMVR/wg+q5aWXa6nMqKVhRLwghpMG9eqCZKBnbEPopIv1
	p8xKjmCwI+UgTL0areNg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdS6G-0000000AZbl-3tsT;
	Tue, 15 Dec 2026 12:57:48 +0000
Received: from mail-ed1-x52d.google.com ([2a00:1450:4864:20::52d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdS63-0000000AZUo-0QpV
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 12:57:36 +0000
Received: by mail-ed1-x52d.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so913450a12.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 04:57:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797339453; x=1797944253; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jjrbwkse/AjNdF4JJVPOED6ouZv612Inr56dijfIOuA=;
        b=xSyms5HOnwp4Yy/lu8RsYlyH2suM/lJ7xuQILBKkrPU7YDHrNrn62MrMoptk6SH5Py
         5lByqwhKUykOxB8zGv4DW8vUhLMXOPKEcauT4mV4LY1MUq6Bj7g5m0v0euh7RS8DuSWu
         7SwijG8dC4hQpvvRaHse1TsKycRfplbFNSMBFR7/4ivQqe7RR3NjewHrmjmbNu3C93vp
         v7DsGFoEcdh+r2srvVTZt4IiyENNHp+I/QmUe70qzTEGGQDPBCshu+InXVxp1F7HJI9T
         k+qpdjdZVB0kttpm76TPy+OEI/yoRt9D4fRJbqxwdBTeVHvPEUmhCbnlUbNr2hyjC3pD
         S//w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339453; x=1797944253;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jjrbwkse/AjNdF4JJVPOED6ouZv612Inr56dijfIOuA=;
        b=YekS0jqoHUpuUmkaBsxy1xyjD+yFvLJvjrgB3SGosuKIihrPyFU1kM3eP0qXb+q1mD
         srkcfF2dSTlTpG34V7ZrhZPMLMsK/O7eqXFREUdgtiyaJjaV5zwgx1wjXjeOc0ffsHop
         0c/I2r35yonLtA1Cevp2aaYC+Bypcu8HdjEoYB2de8b3SNWzfr8D5LwTSeWspjfccpzD
         CX/qEgoM9povOvpw/ufjxBoaRIpthpApQTTw4Pzi5M4GYFAFhg5adqcuEHmDl6Dr6BWa
         hHXTG3tv9D79W93Eks514t8f4Rgt/BUcoVuGiiYKQetYxlieY6MBJQa+KdUd75eG8Nn+
         3mQA==
X-Forwarded-Encrypted: i=1; AL+hErGoQFnaQs2dHl/9ITmZe7O4sJ6ynyDFb+67crVQ1MIBO+bnq4PxXdJkvbJf3qkNlpYIlJ5pWkMj9TNMalEULU5u@lists.infradead.org
X-Gm-Message-State: AB4q+uGv5znqFw7w+4rl8HdHOByBY0OmN5LUfNLndofRvL4cHKgiC0X4
	nbX59+sWGmyLJl3PH5YdUor3wRxmyYp1kF8s1LSjw2wwL+hO8cHlseuTa95rrR7aQwc=
X-Gm-Gg: AZFdTZc3A62Z68jwADzKFfsREj1H4+4m5EE+JB/PlhcqQ+AR19B05ypEuYWLPFDlCCv
	oTa6qaYxrXpVLEQtPOmsMYD7JC081rbh3xexCmu1hIPKiP5B64iurOrFVpgc775j4H2EzFpuzoI
	iy55rkVYFMbC0i2Y0C/ACgbCuZaIs0k+hqCrbe08UxUwBme878k4RYCFm145qzJVCkU0t6l9Rdl
	kipiQIJc5UfuUc+oX5YCoJ0oR5n3DpjK3f4/h7JY8Krk9yK0yqmkcmU8xRV+jIdEstrXMzMTUKm
	filEunWZLliDcXfcQlW/8EapCfSv1h+82yCxrzw9CWCrg7Bl/BdA2jYT49xSOc+yxE6kXa9YPrO
	g/DORttJ1JeO7PuoUzoR82eL0T8xm13Ydjvt56okPWYHWfp8iMZ+O1yeq4eRF5zZ5uhuAH4B4KG
	OuMztAZ1vMogX1ZaZ0oUgAAaJnm4l209q1atYpuqgoU3qYy0GNfBIKNTCLRPzg5pDXL/ylQtF8K
	OVZTlJow7XO+nay6u6OLqbFdoTxCq0F3b6FT+bxErok6g9Q6AUPr70Ae4bb+UV9GDZatORWdqvs
	msg6o26JlpNg8JGuiudmWJCKtmpvI+pfMxH8VFEejqOuP4mHNIUgiAxU+0pHCMuWVq5Ycxfj4iy
	dNgm/ssdOcpcIG7MIKHxkw59KsJ888+OnxLWz7Ldp
X-Received: by 2002:a05:6402:2812:b0:6b7:1c:eae6 with SMTP id 4fb4d7f45d1cf-6c7f9ec0f09mr1158346a12.10.1797339452659;
        Tue, 15 Dec 2026 04:57:32 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650f89sm617405a12.12.2026.12.15.04.57.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:57:31 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 12:57:28 +0000
Subject: [PATCH v4 3/7] thermal: core: track polling state and expose
 thermal_zone_is_polled()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-b4-acpm-tmu-irq-storm-v4-3-46402d9fa4d8@linaro.org>
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
In-Reply-To: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
To: Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Alexey Klimov <alexey.klimov@linaro.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Christian Loehle <christian.loehle@arm.com>, 
 Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_045735_333918_9E0AB811 
X-CRM114-Status: GOOD (  17.19  )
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Drivers that implement .set_trips() may handle boundaries differently
depending on whether the thermal core keeps polling the zone, such as
omitting or suppressing lower-bound hardware interrupts while passive
or regular polling detects cooling.

The core already tracks the current polling condition in
monitor_thermal_zone(), but struct thermal_zone_device and its polling
fields are private to drivers/thermal/thermal_core.h. In addition,
thermal_zone_set_trips() skips invoking .set_trips() whenever low and
high match tz->prev_low_trip and tz->prev_high_trip, which misses a
transition between polled and unpolled when a passive trip crosses with
[low, high] held unchanged by another trip or user-space threshold.

Expose thermal_zone_is_polled() (asserting @tz->lock, with a
!CONFIG_THERMAL stub) returning whether monitor_thermal_zone() schedules
polling for @tz, and record tz->prev_polled in
thermal_zone_device_init() (initialized to !!tz->polling_delay_jiffies
so tripless polled zones keep skipping .set_trips(-INT_MAX, INT_MAX) on
init and resume) and thermal_zone_set_trips() so .set_trips() is called
whenever the polling state changes.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/thermal/thermal_core.c | 21 +++++++++++++++++++++
 drivers/thermal/thermal_core.h |  2 ++
 drivers/thermal/thermal_trip.c |  7 ++++++-
 include/linux/thermal.h        |  3 +++
 4 files changed, 32 insertions(+), 1 deletion(-)

diff --git a/drivers/thermal/thermal_core.c b/drivers/thermal/thermal_core.c
index e8d4da0aeac3..79bbd9531c5c 100644
--- a/drivers/thermal/thermal_core.c
+++ b/drivers/thermal/thermal_core.c
@@ -294,6 +294,26 @@ static void monitor_thermal_zone(struct thermal_zone_device *tz)
 		thermal_zone_device_set_polling(tz, tz->polling_delay_jiffies);
 }
 
+/**
+ * thermal_zone_is_polled - check if a thermal zone is currently polled
+ * @tz: thermal zone device to check
+ *
+ * Check whether the thermal core will keep polling @tz based on its configured
+ * polling and passive delays and currently active passive trips, matching
+ * monitor_thermal_zone(). Must be called with @tz->lock held (for example
+ * from .set_trips() or .set_trip_temp() callbacks).
+ *
+ * Return: true if polling is scheduled for @tz, false otherwise.
+ */
+bool thermal_zone_is_polled(struct thermal_zone_device *tz)
+{
+	lockdep_assert_held(&tz->lock);
+
+	return (tz->passive > 0 && tz->passive_delay_jiffies) ||
+	       tz->polling_delay_jiffies;
+}
+EXPORT_SYMBOL_GPL(thermal_zone_is_polled);
+
 static struct thermal_governor *thermal_get_tz_governor(struct thermal_zone_device *tz)
 {
 	if (tz->governor)
@@ -1310,6 +1330,7 @@ static void thermal_zone_device_init(struct thermal_zone_device *tz)
 	tz->passive = 0;
 	tz->prev_low_trip = -INT_MAX;
 	tz->prev_high_trip = INT_MAX;
+	tz->prev_polled = !!tz->polling_delay_jiffies;
 	for_each_trip_desc(tz, td) {
 		struct thermal_instance *instance;
 
diff --git a/drivers/thermal/thermal_core.h b/drivers/thermal/thermal_core.h
index 7ef7c6cab437..9a85b9eca2bc 100644
--- a/drivers/thermal/thermal_core.h
+++ b/drivers/thermal/thermal_core.h
@@ -101,6 +101,7 @@ struct thermal_governor {
  *			trip point.
  * @prev_high_trip:	the above current temperature if you've crossed a
  *			passive trip point.
+ * @prev_polled:	whether polling was active on the previous update.
  * @ops:	operations this &thermal_zone_device supports
  * @tzp:	thermal zone parameters
  * @governor:	pointer to the governor for this thermal zone
@@ -138,6 +139,7 @@ struct thermal_zone_device {
 	int passive;
 	int prev_low_trip;
 	int prev_high_trip;
+	bool prev_polled;
 	struct thermal_zone_device_ops ops;
 	struct thermal_zone_params *tzp;
 	struct thermal_governor *governor;
diff --git a/drivers/thermal/thermal_trip.c b/drivers/thermal/thermal_trip.c
index 4b8238468b53..65501c695f37 100644
--- a/drivers/thermal/thermal_trip.c
+++ b/drivers/thermal/thermal_trip.c
@@ -53,6 +53,7 @@ EXPORT_SYMBOL_GPL(thermal_zone_for_each_trip);
 
 void thermal_zone_set_trips(struct thermal_zone_device *tz, int low, int high)
 {
+	bool polled;
 	int ret;
 
 	lockdep_assert_held(&tz->lock);
@@ -60,12 +61,16 @@ void thermal_zone_set_trips(struct thermal_zone_device *tz, int low, int high)
 	if (!tz->ops.set_trips)
 		return;
 
+	polled = thermal_zone_is_polled(tz);
+
 	/* No need to change trip points */
-	if (tz->prev_low_trip == low && tz->prev_high_trip == high)
+	if (tz->prev_low_trip == low && tz->prev_high_trip == high &&
+	    tz->prev_polled == polled)
 		return;
 
 	tz->prev_low_trip = low;
 	tz->prev_high_trip = high;
+	tz->prev_polled = polled;
 
 	dev_dbg(&tz->device,
 		"new temperature boundaries: %d < x < %d\n", low, high);
diff --git a/include/linux/thermal.h b/include/linux/thermal.h
index 306ad17aed89..b6f094bc462f 100644
--- a/include/linux/thermal.h
+++ b/include/linux/thermal.h
@@ -307,6 +307,7 @@ struct thermal_zone_device *thermal_zone_get_zone_by_name(const char *name);
 int thermal_zone_get_temp(struct thermal_zone_device *tz, int *temp);
 int thermal_zone_get_slope(struct thermal_zone_device *tz);
 int thermal_zone_get_offset(struct thermal_zone_device *tz);
+bool thermal_zone_is_polled(struct thermal_zone_device *tz);
 bool thermal_trip_is_bound_to_cdev(struct thermal_zone_device *tz,
 				   const struct thermal_trip *trip,
 				   struct thermal_cooling_device *cdev);
@@ -366,6 +367,8 @@ static inline int thermal_zone_get_slope(
 static inline int thermal_zone_get_offset(
 		struct thermal_zone_device *tz)
 { return -ENODEV; }
+static inline bool thermal_zone_is_polled(struct thermal_zone_device *tz)
+{ return false; }
 
 static inline void *thermal_zone_device_priv(struct thermal_zone_device *tz)
 {

-- 
2.56.1.987.g2ec0ab4260-goog


