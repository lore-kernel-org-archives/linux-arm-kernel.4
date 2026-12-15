Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 743DE606A324
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 12:58:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AXebZfFV;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ltgexNpG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RSEwVnHVPXIwKuRzRlKAKI052diHX7U11u8oPX1KHaI=; b=AXebZfFVtQtiDc
	HByysNgUez/gE4Uro92uzsblIcOTlXPBiCaB1Kf+unJ2t7UK+QtswgGfYKWL5O8bTpWQxKttBMC7f
	79v0cpsy4+CgXFgOiquUb/n2zD+n3h1M4mfP4JNcPz3sR9WydX0PjU6gu2Acz1r3vgsEPqnsgt7Df
	WjEs6f7Urz4XxDaWi+3272gpbJ37C0OhmGmRPov57AiRw+xg3aJMtR59MVGSyNgXi86ZCrxo9TleU
	ORI5tw44z/jmzjfHsaWZa7KbCbwAq2lPdqglVf4LFRmhengycitcv/SJVDcdUvXKE49hMsMUEbWYV
	bHw+eo4zU7OUTTrff4aA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdS6H-0000000AZc1-0IHe;
	Tue, 15 Dec 2026 12:57:49 +0000
Received: from mail-ed1-x535.google.com ([2a00:1450:4864:20::535])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdS63-0000000AZUr-1NcD
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 12:57:37 +0000
Received: by mail-ed1-x535.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so1124396a12.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 04:57:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797339453; x=1797944253; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RSEwVnHVPXIwKuRzRlKAKI052diHX7U11u8oPX1KHaI=;
        b=ltgexNpGTYg/8D/JiGty3eBd/C2CaK1P5rTsdpMmrklTfClVPLPIW1Z90iHeE0GWfY
         0jmkxviFaflFpCq0SWcUxq1l3Fojm9EAq60qwM6vIBWfRRJXCxtPjQefxVJXbaPXcj9q
         SUP4eZYumYkeBtqntrGeCZY0kk1Vvt0KTrncIrbIO7lN87AvoX52XeKEOIYCmiK6nPCo
         PS763jl1rl/bdx3LXzH/hy7MMItVSbUVg3xJTwJ1ipd7Xz9Yzy4cLNxdc5puqLtOOoio
         gUWCjDFQSXlsugxcK0Q43HYKSS//hbiiL370zwhBRlJgasini6hqTYDNwaVtm1dEWF/o
         qZCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339453; x=1797944253;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RSEwVnHVPXIwKuRzRlKAKI052diHX7U11u8oPX1KHaI=;
        b=sZ4tFOB1vC6AvNv/95VbjJtKkVErs9/govgPSJ7KJ1wRiIwrPKYlegBUPUzerOV6hx
         bKhpsHOR7aNWitwFA6xU2tplGhdSUPWfBekkZGx1UOHVg3bgFN2SwwzqEs7Kbj8tMho6
         XuJZkqzyMi5CDZjtbGW+qfSLBhtk1Q4nnSJ6Y3bHfL+gqSJQvoWUwuiEI3/ZclSxkwer
         zhFyF3jbpokMIjS0f5hntjvYlDFlTD8st9r+gHqUDWQYgVHjarSwejCfsU7xWkD9lsto
         F0HphlxK0wJh5U0ZYsz5IuYvFS9PS7vlR72SUTqYtlYpPWpS5u6HMyeEQRuCHUSwXJpC
         PDKg==
X-Forwarded-Encrypted: i=1; AL+hErHNBFJF5MC1ZFVJo6yQ5g2J7qjweGgo8ypfc/O2C+2Mk9CqMSP5LuseOF75+L0Scr16R09QsF/zwxuyhP7dXVsb@lists.infradead.org
X-Gm-Message-State: AB4q+uFtM80/305WPeQgAVDONAwqsVW3qrbcOk6cx9+UMn4YcO0C9xiL
	04OP82wVjOeQajCxU46nhKJtYl5QcMKQ2QEAOHy+TMsmII4m/EWj2SR180oMjdb2ONI=
X-Gm-Gg: AZFdTZfq7yBPx5t5OypGzP/iQgylDTYL1kbE95g0Lt/TMsU/qayrFgrdboMQUgHckc3
	kG9f2RqnwBgFMK/z40hbZ5GNOsdQOm0pCoEIswNVHUrNClLk8r29E+O0X/pN4oiO73t3nMiwH9e
	vgiHU0eO2eyfW3ygi3YL/slxEoHQtueMIbrFUh2I0exVItvHE5rSmR45njuAgXBk79n3r60ZWtw
	3dKouampxlyWBikwaTvC7Ya4zx3gwu41qFgjx3Bd/yecX4cA24WAqM/SnEYUObb4yp56vR2HcCr
	6AtJllbMYbiLYpLkES1QxghRn6nvBrW2IVWi3nDYZY6nwbppF6v5EnJ7lSbEQV3mM8RsZdyrfRR
	uXwGFZZxp1/zuPzvw5oE2eYzTHkveHdYaw1oR+suXC43MNo1VfhQkfQyeqeMHh9hbhqvDko4lCW
	xQG6XuJAFWaLMYwvhhABzmANDpaS7CkNY08JlOkpFOBSO7ZpXY1k0/KO7VGYNpZnlU10Zr2gUvT
	zCql8aCgRvnjpKhV1ryIeuOlimXihO/KMoAzsahxrp/oeBhc81qHjQlISoI6lx24No3Yhothy/Q
	X/IQx/4LCQkSHRlL2nsT1U1p38KLkx88U6b9SXYyLrDsQQTV3wJLDIPCPWMxFq3Tvcc9fMn1Qia
	EzWBUsQLtI8Xm5cKXfFCltPcOFdYcyzpEAURn1qaaqWpE+FQBLRNJ/2c8wB33
X-Received: by 2002:a05:6402:cd83:20b0:6c2:4941:74a0 with SMTP id 4fb4d7f45d1cf-6c7fa1b27b7mr907721a12.24.1797339453268;
        Tue, 15 Dec 2026 04:57:33 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650f89sm617405a12.12.2026.12.15.04.57.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:57:32 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 12:57:29 +0000
Subject: [PATCH v4 4/7] thermal/drivers/samsung: acpm-tmu: add .get_trend()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-b4-acpm-tmu-irq-storm-v4-4-46402d9fa4d8@linaro.org>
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
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable+noautosel@kernel.org
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_045735_414073_89A71760 
X-CRM114-Status: GOOD (  20.09  )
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

Cluster temperatures on GS101 swing by 15 K or more between consecutive
sensor readings (about 13 ms apart), both when heating under load and
when hardware-throttling at the hot trip. Because the thermal core's
default two-sample trend delta compares consecutive polls, step_wise
drops a cooling state on any small dip while still above a trip
(e.g. 82 to 81 °C above an 80 °C trip) and holds cooling on any flat
reading. Under 250 ms passive polling on an all-core load, the big
cluster hovers around 96 °C and repeatedly hits its 100 °C hot trip.

A trip-relative .get_trend() makes step_wise hold a zone at its passive
trip: with all eight cores loaded, the big cluster settles at 90 °C
instead of 96 °C and no longer reaches the hot trip, and the mid and
little clusters run faster (numbers below). (power_allocator does not
call get_tz_trend(), so it is unaffected; step_wise is the only in-tree
caller.)

The thermal core's copy of the zone temperature is in
struct thermal_zone_device, which is private to the core. Cache the
last .get_temp() reading in sensor->temp under the thermal zone lock
instead and compare it against trip->temperature:

- above the trip:  THERMAL_TREND_RAISING (increase throttling)
- at the trip:     THERMAL_TREND_STABLE (hold the current state)
- below the trip:  THERMAL_TREND_DROPPING (reduce throttling)

Even if the sensor reading is momentarily dipping while still above the
trip, reporting THERMAL_TREND_RAISING keeps step_wise increasing cooling
until temperature returns to the trip setpoint (the same idea as
drivers/acpi/thermal.c with tc1 = 0). Reporting THERMAL_TREND_STABLE on
equality lets step_wise hold an intermediate cooling state rather than
stepping it up and down on every poll; it depends on
"thermal: gov_step_wise: avoid cur_state underflow" so a subsequent drop
into the hysteresis band with cur_state == 0 does not wrap to max state.

Also move sensor->enabled above the thermal zone lock comment, as
sensor->lock protects it instead.

Pixel 6, non-debug kernel on next-20261208, 250 ms polling, 115 °C
critical trips, one boot each. Columns are TMU interrupts, peak
big-cluster temperature and busy loop throughput (M iter/s;
big/mid/little for all-core).

Both Cortex-X1 cores loaded for 8 s (step_wise: 2 before, 3 after;
power_allocator: 2 each):

          step_wise                    power_allocator
  before  133-195 101 °C    1.08-1.16  214-464  83-90 °C 0.27-0.32
  after   56-123  98-99 °C  1.01-1.11  208-1304 84-91 °C 0.27-0.52

All eight cores loaded for 60 s under step_wise (2 runs each):

          irqs       peak       steady    M iter/s (big/mid/lit)
  before  1555-10789 102-103 °C ~94-97 °C 0.76/0.49-0.60/0.26-0.30
  after   75-252     95-97 °C   ~89-91 °C 0.61-0.65/0.66-0.69/0.30-0.33

IRQ-thread CPU time dropped from 429-3793 ms to 17-34 ms (kworker time
from 191-966 ms to 50-82 ms) and hot-trip hits from 13-67 to 0.
(Holding the big cluster at ~90 °C lowers big throughput while raising
mid and little.)

In an earlier same-boot KASAN+lockdep trace (next-20261202 with 10 ms
polling), returning THERMAL_TREND_STABLE instead of THERMAL_TREND_RAISING
at equality cut step_wise cdev_update transitions on cpucl2 from 503/506
and 494/496 to 223/498 and 174/506 (8 s dual-X1), and in 60 s all-core
from 3420/3427 to 1256/3518 (cpucl1: 1592/3437 to 1/3515; kworker CPU
2500 to 1782 ms).

Fixes: 50a2c5d4062a ("thermal/drivers/samsung: Add Exynos ACPM TMU driver GS101")
Cc: stable+noautosel@kernel.org # depends on gov_step_wise fix, lowers big throughput
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/thermal/samsung/acpm-tmu.c | 31 +++++++++++++++++++++++++++++--
 1 file changed, 29 insertions(+), 2 deletions(-)

diff --git a/drivers/thermal/samsung/acpm-tmu.c b/drivers/thermal/samsung/acpm-tmu.c
index 08856d713d5d..4490602fa182 100644
--- a/drivers/thermal/samsung/acpm-tmu.c
+++ b/drivers/thermal/samsung/acpm-tmu.c
@@ -74,10 +74,11 @@ struct acpm_tmu_sensor {
 	struct acpm_tmu_priv *priv;
 	struct mutex lock; /* protects sensor state */
 	enum thermal_device_mode mode;
-	/* Last requested window, protected by the thermal zone lock */
+	bool enabled;
+	/* Protected by the thermal zone lock */
 	int low;
 	int high;
-	bool enabled;
+	int temp;
 };
 
 struct acpm_tmu_priv {
@@ -230,6 +231,30 @@ static int acpm_tmu_get_temp(struct thermal_zone_device *tz, int *temp)
 		return ret;
 
 	*temp = acpm_temp * MILLIDEGREE_PER_DEGREE;
+	sensor->temp = *temp;
+
+	return 0;
+}
+
+static int acpm_tmu_get_trend(struct thermal_zone_device *tz,
+			      const struct thermal_trip *trip,
+			      enum thermal_trend *trend)
+{
+	struct acpm_tmu_sensor *sensor = thermal_zone_device_priv(tz);
+
+	if (sensor->temp == THERMAL_TEMP_INVALID)
+		return -EINVAL;
+
+	/*
+	 * Cluster temperatures swing faster than polling can track, so a
+	 * two-sample delta is unreliable.
+	 */
+	if (sensor->temp > trip->temperature)
+		*trend = THERMAL_TREND_RAISING;
+	else if (sensor->temp < trip->temperature)
+		*trend = THERMAL_TREND_DROPPING;
+	else
+		*trend = THERMAL_TREND_STABLE;
 
 	return 0;
 }
@@ -389,6 +414,7 @@ static int acpm_tmu_change_mode(struct thermal_zone_device *tz,
 static const struct thermal_zone_device_ops acpm_tmu_sensor_ops = {
 	.change_mode = acpm_tmu_change_mode,
 	.get_temp = acpm_tmu_get_temp,
+	.get_trend = acpm_tmu_get_trend,
 	.set_trips = acpm_tmu_set_trips,
 	.set_trip_temp = acpm_tmu_set_trip_temp,
 };
@@ -541,6 +567,7 @@ static int acpm_tmu_probe(struct platform_device *pdev)
 		sensor->priv = priv;
 		sensor->low = -INT_MAX;
 		sensor->high = INT_MAX;
+		sensor->temp = THERMAL_TEMP_INVALID;
 
 		tzd = devm_thermal_of_zone_register(dev, i, sensor,
 						    &acpm_tmu_sensor_ops);

-- 
2.56.1.987.g2ec0ab4260-goog


