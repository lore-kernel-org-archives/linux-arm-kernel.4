Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4CB4606A322
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 16:53:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=igfKRjyu;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aqW5MAoN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kf+whrGS1OySNbZlAgVOaeIhy0JSDvx3pu2GOWHyzO0=; b=igfKRjyu6xg/LK
	8UjUtg8iAY2tKX98VER3Ch3RaNhVEAjene0pKPUp09PPXW8+rGDACnbJwgZGauGQlFsXFg4BNteI9
	bvp7bK/2kA2jpwzkKsDNJdXlRi8qSGCgBYgmO/nBzdfAXwALortDzYwOXQkrJEICn74ZeNqwFMqdg
	JVBZ52SgsFYVQ5qLTVljPQbxcoVJySxFb2q6i5VmwpsT3L6XqLNaVfMXxppHEUYJ+Cl3vIFjpx/Ds
	X4R9xkDHP+wulQI2J8D+6lTI0DzAn/GSa5DrsKr0Eja75f9vsQm2cmT6eykTz3wSCIhokhLHpoLU6
	66PpW3X2uEMPY4ODF04A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabxt-00000006XXj-1iyR;
	Mon, 07 Dec 2026 16:53:25 +0000
Received: from mail-ed1-x533.google.com ([2a00:1450:4864:20::533])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabxl-00000006XQc-43KT
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 16:53:19 +0000
Received: by mail-ed1-x533.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so3885528a12.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 08:53:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796662395; x=1797267195; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kf+whrGS1OySNbZlAgVOaeIhy0JSDvx3pu2GOWHyzO0=;
        b=aqW5MAoNi1THQjAwIdUyi0W+YmC5baqlzVa0Z5Jeadqz6UIaE/tb2Sn8NyCPlyEsBM
         W2eMBcbA8lgG8GsoecTT81zyevndCDsyzoWGy51wi1Qio9Rwv2JOvzHjySRMltBRs+Jm
         aHD09LJtc8Hvp9YTWnKTAU830WEt4G0GrAZaX00lihpW0aTj7182eHQTTvmkqHKzvFLN
         iaQTXQfKJ6TmJuLMiYephRD/uc3jPX4IjWkKRlpvkptfOKHAla8xRK8hh3Iba08B6HE6
         xr/VL5OIDKTZAARGqekw+bjzHRxYwJNVPQqoc6LYYkMoGFTP+WIfZu7SSRV3cyXKd/1j
         dZCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662395; x=1797267195;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kf+whrGS1OySNbZlAgVOaeIhy0JSDvx3pu2GOWHyzO0=;
        b=CtxhN8OG4JVHOZ2JPi3Is3e/wWUeaGQIh8Wh2FNes8g1AvSImVeo/38cCI/cROn3eN
         Y4oGxZRbtLkazHZWZ/TOVBW3cXaIrXCfki3r0vXZ/87sWab2kE8dz60alj1U3dPMDKfj
         3pAGyTNN0dSkMKEK2FYJ7R6x1MNWeG/XPXdffbaW7hBwxVaDetB36dXZ1Pfws2gigEFC
         AwYFcHXfp/UAWuP4hO+8wob111uOEsXxnQc6RjKBJpRRUCZ5TkxZxlBfHHsSJ2vFtlNu
         61e9rb0q09+mOHjBhzgg4qMAdQhg8TQTwBd9UJ31l/EtQefzRKqVrpAVxAcus/TcJPOz
         FBkA==
X-Forwarded-Encrypted: i=1; AL+hErEgjntNxZM7h4L2ib1oKWO4pM1V6h6WlUY4275l7O0eIDqmpEIkU2hZXiWl6nuIzjpUI0bniTJS0dLNBjBfBmc4@lists.infradead.org
X-Gm-Message-State: AB4q+uEM9tzSOLSuRap13SMxf7s7F0jrjbDJ/Qqlr+o1+KotkGOsuCZE
	R5io1cOSxdawmRqDh4Kn1doobgcWPDQn9GuasavntKAM12XH6fRNISFPvY5XoJT/XRW5btDTitD
	+ymilaCfbJQ==
X-Gm-Gg: AZFdTZdcahYlkj6HdCnxbKI3aLVEppegL8DDujOooKMiQIOHfEdgS8pWyUKC5wm2DZf
	hI+oX6cSHLqbRfk0nbXMi68wqhssm7LmVlY7MNv600iIe0a6TnlxV0VzZXdPM2dtICXUv5uDeAI
	l2kQHWWPpr+aFOaB8Yj21WydBqqghx6AjvFWHFwWRBiYQBv6UxWHqX9LP8jhk7fzcL5bW+OJxsX
	VykGytbirz7jZylVdQ4wwO1ZKbOb2ilWSJ4xZCTdYhHqKqtJzxJ/FY+wW9gg7iBzdzozYPQniNS
	tvJ4zGSAM/jvFqz3Q8IQU2DCe+cTnHyUU3tvKRITRAWUnvqieTL7/vilD5upR0hUcZ7xQzWTm4z
	2O6S3J9RPcqXUk4mJVOs1N+HdvxlcPHXV8CpPyZPCYr+Yowxwfvvl1ANbjsfkdx9NV6eXtfVuSm
	Bw1xON7rcZRpTmfpKP72fK3kDF842oSrwCqfI7CoUWa/ljOn02uzX4bt5S7L4gCdxGkuQQ38EPE
	oOJLGY12pzDXGuQtvUh6A6O/n5u18TNXt7iOx+06TdRbnK2z2oEBAwTA5Hn0cI0R4b2iQyalGBs
	N3wEWYuVUdWBLJt62YPrXvFm9JvOYeVHHG9GMAhMQofSN1uJQkCcw12SQU7khxSpEV5T0vg2zX6
	eKhtqvn9aggVmI12EzQ==
X-Received: by 2002:a05:6402:364a:b0:6ba:eb4c:487a with SMTP id 4fb4d7f45d1cf-6bcc1644269mr6165959a12.22.1796662395099;
        Mon, 07 Dec 2026 08:53:15 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbc00ed87sm3419771a12.34.2026.12.07.08.53.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:53:14 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Mon, 07 Dec 2026 16:53:06 +0000
Subject: [PATCH v3 6/7] thermal/drivers/samsung: acpm-tmu: honour low if
 unpolled
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261207-b4-acpm-tmu-irq-storm-v3-6-cf7a288d17cb@linaro.org>
References: <20261207-b4-acpm-tmu-irq-storm-v3-0-cf7a288d17cb@linaro.org>
In-Reply-To: <20261207-b4-acpm-tmu-irq-storm-v3-0-cf7a288d17cb@linaro.org>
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
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_085318_174917_DBF14D7C 
X-CRM114-Status: GOOD (  34.12  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

.set_trips() ignores low, so a zone that is not polled never tells the
thermal core that it left its trip window at the lower end. With
polling-delay = <0>, as in gs101-tmu.dtsi, a zone is only polled while
a passive trip is crossed. A hot trip that is moved below the lowest
passive trip via sysfs therefore stays crossed after the zone cools
down.

FALL[0] cannot simply follow low all the time: every probe of a sensor
group raises it on its own, while the zone reads as the hottest probe,
so cooler probes interrupt while the zone is still above low.

Arm FALL[0] only if low >= 0 and high is at or below the lowest valid
passive trip. While no passive trip is crossed, the lowest one caps
high, so this covers every time the zone may not be polled. Keep
FALL[0] parked otherwise, which leaves the behaviour under load as it
is. In the interrupt thread, read the zone when FALL[0] is pending,
and notify the thermal core only if the zone is at or below low or if
the read fails.

A falling comparator triggers when a probe drops below the programmed
value, not when it reaches it (slot 1, steps of up to two codes: 0 of
84 onto the programmed code, 74 of 74 from it or from above to below
it). Program floor(low / 1000) + 1 °C therefore, limited to high. The
firmware subtracts the hysteresis before it limits a threshold to its
range ((255, 210), (150, 105) and (45, 0) all give the falling code of
45 °C), so high == INT_MAX needs no special case.

The firmware neither programs nor reports temperatures below 10 °C:
falling thresholds of 1, 5 and 9 °C gave the same code as 10 °C on each
probe of the big cluster, 11 and 12 °C higher codes, and with the phone
in a freezer all three zones read 10 °C for an hour while the probe
codes kept falling. A lower bound below 10 °C is therefore never
reached, polled or not.

The core can skip .set_trips() when a trip moves but the window stays
the same, so reprogram from .set_trip_temp() for passive trips as
well. A write to a passive trip via sysfs now fails if the firmware
call fails.

sensor->fall_low is protected by sensor->lock. Move enabled next to
it, away from the comment about the thermal zone lock, which does not
protect it.

Pixel 6, hot trip moved below switch-on via sysfs, zone heated above
the hot trip and left to cool:

- Debug kernel (KASAN, lockdep), big cluster, hot trip at 71 °C,
  three load pulses: the interrupt thread updated the zone 19 times at
  61-65 °C (low: 65999) and 19 times at 71-75 °C, never in between,
  and the window alternated between 65999..88000 and below 71000.
- Non-debug kernel, earlier version of this patch with counters
  added: the window was restored in 5 of 5 cool-downs, with the zone
  reading one degree below FALL[0] each time (big cluster 3 times at
  44 °C, mid cluster at 45 °C, little cluster at 40 °C), after 5, 4,
  6, 1 and 7 FALL[0] interrupts that were dropped because the zone was
  still above low. 8 s of load on the two Cortex-X1 cores with the
  trips as shipped raised no FALL[0] interrupt under either governor.
- The same module with FALL[0] left parked, hot trip of the big
  cluster at 50 °C: the window stayed at 44999..70000 while the zone
  cooled to 41 °C.
- Non-debug kernel with CONFIG_THERMAL_NETLINK, user-space thresholds
  at 42.5 and 45 °C on the big cluster, one Cortex-X1 core busy at
  984 MHz, so that the zone levelled off at 45-46 °C, below switch-on
  and not polled: each of 3 cool-downs reported THRESHOLD_DOWN for the
  42.5 °C threshold. With the driver as of
  "thermal/drivers/samsung: acpm-tmu: fix IRQ storm", none of 3 did.

While the zone stays above low, a cooler probe that sits at the FALL[0]
code keeps crossing it. In the threshold test above, this gave 12-16
TMU interrupts per second while the zone was at 44-46 °C, nearly all
of them dropped FALL[0] (1079 of 1090 in a run with counters added),
each costing a temperature read. A polled zone reads its temperature
100 times per second.

Fixes: 50a2c5d4062a ("thermal/drivers/samsung: Add Exynos ACPM TMU driver GS101")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/thermal/samsung/acpm-tmu.c | 127 ++++++++++++++++++++++++++-----------
 1 file changed, 91 insertions(+), 36 deletions(-)

diff --git a/drivers/thermal/samsung/acpm-tmu.c b/drivers/thermal/samsung/acpm-tmu.c
index ff7a07dbd58a..6331bec60b43 100644
--- a/drivers/thermal/samsung/acpm-tmu.c
+++ b/drivers/thermal/samsung/acpm-tmu.c
@@ -45,6 +45,7 @@
 /* Threshold 7 throttles the CPUs in hardware, regardless of the INTEN mask. */
 #define ACPM_TMU_HW_TRIP_THRESHOLD	7
 #define ACPM_TMU_INTPEND_RISE0		BIT(0)
+#define ACPM_TMU_INTPEND_FALL0		BIT(16)
 
 enum {
 	P0_INTPEND,
@@ -77,9 +78,11 @@ struct acpm_tmu_sensor {
 	struct acpm_tmu_priv *priv;
 	struct mutex lock; /* protects sensor state */
 	enum thermal_device_mode mode;
-	/* Last requested upper bound, protected by the thermal zone lock */
-	int high;
 	bool enabled;
+	int fall_low; /* -INT_MAX while FALL[0] is parked */
+	/* Last requested window, protected by the thermal zone lock */
+	int low;
+	int high;
 };
 
 struct acpm_tmu_priv {
@@ -239,7 +242,7 @@ static int acpm_tmu_get_temp(struct thermal_zone_device *tz, int *temp)
 static int acpm_tmu_update_thresholds(struct acpm_tmu_sensor *sensor,
 				      u8 thresholds[ACPM_TMU_NUM_THRESHOLDS],
 				      u8 hysteresis[ACPM_TMU_NUM_THRESHOLDS],
-				      u8 inten)
+				      u8 inten, int fall_low)
 {
 	struct acpm_tmu_priv *priv = sensor->priv;
 	struct acpm_handle *handle = priv->handle;
@@ -267,6 +270,8 @@ static int acpm_tmu_update_thresholds(struct acpm_tmu_sensor *sensor,
 	if (!ret)
 		ret = ops->set_interrupt_enable(handle, mbox_chan_id,
 						acpm_sensor_id, inten);
+	if (!ret)
+		sensor->fall_low = fall_low;
 
 	if (was_enabled) {
 		restore_ret = acpm_tmu_op_tz_control(sensor, true);
@@ -280,21 +285,27 @@ static int acpm_tmu_update_thresholds(struct acpm_tmu_sensor *sensor,
 	return ret;
 }
 
-struct acpm_tmu_hot_trip {
+struct acpm_tmu_trips {
 	const struct thermal_trip *updated;
-	int temperature;
-	int hysteresis;
+	int hot_temp;
+	int hot_hyst;
+	int passive_temp;
 };
 
-static int acpm_tmu_get_hot_trip(struct thermal_trip *trip, void *arg)
+static int acpm_tmu_collect_trips(struct thermal_trip *trip, void *arg)
 {
-	struct acpm_tmu_hot_trip *hot = arg;
+	struct acpm_tmu_trips *trips = arg;
 
-	if (trip->type == THERMAL_TRIP_HOT && trip != hot->updated &&
-	    trip->temperature != THERMAL_TEMP_INVALID &&
-	    trip->temperature < hot->temperature) {
-		hot->temperature = trip->temperature;
-		hot->hysteresis = trip->hysteresis;
+	if (trip == trips->updated || trip->temperature == THERMAL_TEMP_INVALID)
+		return 0;
+
+	if (trip->type == THERMAL_TRIP_HOT &&
+	    trip->temperature < trips->hot_temp) {
+		trips->hot_temp = trip->temperature;
+		trips->hot_hyst = trip->hysteresis;
+	} else if (trip->type == THERMAL_TRIP_PASSIVE &&
+		   trip->temperature < trips->passive_temp) {
+		trips->passive_temp = trip->temperature;
 	}
 
 	return 0;
@@ -305,27 +316,33 @@ static int acpm_tmu_program_thresholds(struct thermal_zone_device *tz,
 {
 	struct acpm_tmu_sensor *sensor = thermal_zone_device_priv(tz);
 	struct device *dev = sensor->priv->dev;
-	struct acpm_tmu_hot_trip hot = { trip, INT_MAX, 0 };
+	struct acpm_tmu_trips trips = { trip, INT_MAX, 0, INT_MAX };
 	u8 thresholds[ACPM_TMU_NUM_THRESHOLDS] = {};
 	u8 hysteresis[ACPM_TMU_NUM_THRESHOLDS] = {};
-	int high = sensor->high;
+	int low = sensor->low, high = sensor->high;
+	int fall_low = -INT_MAX;
 	u8 inten = 0;
 	int ret;
 
 	/* Exclude the trip being updated until the proposed value is considered. */
-	for_each_thermal_trip(tz, acpm_tmu_get_hot_trip, &hot);
-	if (trip && temp != THERMAL_TEMP_INVALID && temp < hot.temperature) {
-		hot.temperature = temp;
-		hot.hysteresis = trip->hysteresis;
+	for_each_thermal_trip(tz, acpm_tmu_collect_trips, &trips);
+	if (trip && temp != THERMAL_TEMP_INVALID) {
+		if (trip->type == THERMAL_TRIP_HOT && temp < trips.hot_temp) {
+			trips.hot_temp = temp;
+			trips.hot_hyst = trip->hysteresis;
+		} else if (trip->type == THERMAL_TRIP_PASSIVE &&
+			   temp < trips.passive_temp) {
+			trips.passive_temp = temp;
+		}
 	}
 
-	if (hot.temperature < INT_MAX) {
-		u8 hot_c = clamp_val(hot.temperature / MILLIDEGREE_PER_DEGREE,
+	if (trips.hot_temp < INT_MAX) {
+		u8 hot_c = clamp_val(trips.hot_temp / MILLIDEGREE_PER_DEGREE,
 				     0, U8_MAX);
 
 		thresholds[ACPM_TMU_HW_TRIP_THRESHOLD] = hot_c;
 		hysteresis[ACPM_TMU_HW_TRIP_THRESHOLD] =
-			clamp_val(hot.hysteresis / MILLIDEGREE_PER_DEGREE,
+			clamp_val(trips.hot_hyst / MILLIDEGREE_PER_DEGREE,
 				  0, hot_c);
 	} else {
 		thresholds[ACPM_TMU_HW_TRIP_THRESHOLD] = U8_MAX;
@@ -333,17 +350,27 @@ static int acpm_tmu_program_thresholds(struct thermal_zone_device *tz,
 
 	/*
 	 * ACPM enables both RISE[i] and FALL[i] per bit in inten, and probes
-	 * fire independently, so cooler probes would trigger FALL at low while
-	 * the zone is above it. Park FALL[0] at its minimum code with
-	 * hysteresis = high; cooling below low relies on polling.
+	 * fire independently, so cooler probes trigger FALL at low while the
+	 * zone is above it. Use FALL[0] while high is at or below the lowest
+	 * passive trip, which covers all times the zone may not be polled.
+	 * Otherwise park it at its minimum code with hysteresis = high.
 	 */
-	if (high < INT_MAX) {
+	if (low >= 0 && high <= trips.passive_temp)
+		fall_low = low;
+
+	if (high < INT_MAX || fall_low > -INT_MAX) {
 		u8 high_c = DIV_ROUND_UP(clamp(high, 0,
 					       U8_MAX * MILLIDEGREE_PER_DEGREE),
 					 MILLIDEGREE_PER_DEGREE);
+		u8 fall_c = 0;
+
+		/* FALL triggers below its threshold: floor(low / 1000) + 1 C */
+		if (fall_low > -INT_MAX)
+			fall_c = min(fall_low / MILLIDEGREE_PER_DEGREE + 1,
+				     high_c);
 
 		thresholds[0] = high_c;
-		hysteresis[0] = high_c;
+		hysteresis[0] = high_c - fall_c;
 		inten = BIT(0);
 	}
 
@@ -351,7 +378,8 @@ static int acpm_tmu_program_thresholds(struct thermal_zone_device *tz,
 	if (ret)
 		return ret;
 
-	ret = acpm_tmu_update_thresholds(sensor, thresholds, hysteresis, inten);
+	ret = acpm_tmu_update_thresholds(sensor, thresholds, hysteresis, inten,
+					 fall_low);
 
 	pm_runtime_put_autosuspend(dev);
 
@@ -362,7 +390,8 @@ static int acpm_tmu_set_trips(struct thermal_zone_device *tz, int low, int high)
 {
 	struct acpm_tmu_sensor *sensor = thermal_zone_device_priv(tz);
 
-	/* The core remembers high even if programming fails; low relies on polling. */
+	/* The core remembers this window even if programming fails. */
+	sensor->low = low;
 	sensor->high = high;
 
 	return acpm_tmu_program_thresholds(tz, NULL, INT_MAX);
@@ -371,12 +400,13 @@ static int acpm_tmu_set_trips(struct thermal_zone_device *tz, int low, int high)
 static int acpm_tmu_set_trip_temp(struct thermal_zone_device *tz,
 				  const struct thermal_trip *trip, int temp)
 {
-	if (trip->type != THERMAL_TRIP_HOT)
+	if (trip->type == THERMAL_TRIP_HOT) {
+		if (temp != THERMAL_TEMP_INVALID &&
+		    (temp < 0 || temp > U8_MAX * MILLIDEGREE_PER_DEGREE))
+			return -EINVAL;
+	} else if (trip->type != THERMAL_TRIP_PASSIVE) {
 		return 0;
-
-	if (temp != THERMAL_TEMP_INVALID &&
-	    (temp < 0 || temp > U8_MAX * MILLIDEGREE_PER_DEGREE))
-		return -EINVAL;
+	}
 
 	/*
 	 * The core can skip .set_trips() when the window is unchanged and has
@@ -452,6 +482,27 @@ static u32 acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
 	return pending;
 }
 
+/*
+ * Every probe raises FALL[0] on its own, also while the zone, which reads
+ * as its hottest probe, is still above low.
+ */
+static bool acpm_tmu_below_low(struct acpm_tmu_sensor *sensor)
+{
+	struct acpm_tmu_priv *priv = sensor->priv;
+	const struct acpm_tmu_ops *ops = &priv->handle->ops->tmu;
+	int temp = 0, ret;
+
+	guard(mutex)(&sensor->lock);
+
+	if (sensor->fall_low == -INT_MAX || !sensor->enabled)
+		return false;
+
+	ret = ops->read_temp(priv->handle, priv->mbox_chan_id,
+			     sensor->group->id, &temp);
+
+	return ret || temp * MILLIDEGREE_PER_DEGREE <= sensor->fall_low;
+}
+
 static irqreturn_t acpm_tmu_thread_fn(int irq, void *id)
 {
 	struct acpm_tmu_priv *priv = id;
@@ -478,8 +529,10 @@ static irqreturn_t acpm_tmu_thread_fn(int irq, void *id)
 
 		handled = true;
 
-		/* Ignore BIT(8) (forced enabled by firmware for slot 7) and parked FALL[0]. */
-		if (pending & ACPM_TMU_INTPEND_RISE0)
+		/* Ignore BIT(8) (forced enabled by firmware for slot 7). */
+		if ((pending & ACPM_TMU_INTPEND_RISE0) ||
+		    ((pending & ACPM_TMU_INTPEND_FALL0) &&
+		     acpm_tmu_below_low(sensor)))
 			thermal_zone_device_update(sensor->tzd,
 						   THERMAL_EVENT_UNSPECIFIED);
 	}
@@ -568,6 +621,8 @@ static int acpm_tmu_probe(struct platform_device *pdev)
 		mutex_init(&sensor->lock);
 		sensor->group = &data->sensor_groups[i];
 		sensor->priv = priv;
+		sensor->fall_low = -INT_MAX;
+		sensor->low = -INT_MAX;
 		sensor->high = INT_MAX;
 
 		tzd = devm_thermal_of_zone_register(dev, i, sensor,

-- 
2.56.1.915.g69d5ec7298-goog


