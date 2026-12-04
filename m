Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88358606A697
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 10:05:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tldEV/Sa;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Rrpk0DZf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mMwC2R6Bas5j69prSVd13BJLcJR6cC5deLg5mJWvbPw=; b=tldEV/SaHGP/bV
	leDEWVZUoe4Icc2fQpNwsbdLqbJ5B1bCRm6Hann4rt+c8fPRDN50Xv54rxpwH4wRAPqBQ4YcZZwEW
	uFuXfaPrZ9tnTY7dYxmqMmJqi78/TEzDyz7Ccssz4nxYgRlz0kdt9mzLn54mZMcohO4pXT9o1G1q3
	0vhG1RmU/NizWiTBjCleeQI7gXu64E/9IFq5Cm8PurzbLys6Fufred4QF5Y1KZLa81XtqBc15z7P8
	DoCEjrybqtid5tkK9QNDrXzKSaig7pRbHYc6ug76zNDamVVcK9L51gNz2wFpxtRZlXHJKuHua80qC
	jlmTKdA/AzPVFO+Pi4jw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQAq-0000000HTVn-0Q3E;
	Fri, 04 Dec 2026 10:05:52 +0000
Received: from mail-ej1-f50.google.com ([209.85.218.50])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQAV-0000000HTMF-1vkR
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 10:05:36 +0000
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5272b99fabso4645666b.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 02:05:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796378729; x=1796983529; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mMwC2R6Bas5j69prSVd13BJLcJR6cC5deLg5mJWvbPw=;
        b=Rrpk0DZft6xBGZ6zNtx7TpBRV0K8k/gWE3dVJPZG0IbXX6hJ3j0x33CyJSozU6S3A7
         f0gJxn6WkAHBezfnUpIoYowOiA0bOEV7tLQnA8DU+USTDn/+Rnh0aJr6aUkOtVkD9d9G
         tmqLIRYJ4cHoapp3r0Ob3XhCQn2CZmIUv66pkE2ZDIbw3oGSn80N+H2Jk8TPX1XC6xtw
         97IGuP8BkRXW644mtKRec0UnKBpXKrFB7TjljxWuxCOSHcQ1Uw5ZlLjpQRY1JzEHw4Fk
         rvIJmvPc/NUNxfK3ROBAWF/FSnYBAKQ7hjlxppR9qx0+g3YbsJx12UY+qMhfoklfT1Yh
         JCAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378729; x=1796983529;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mMwC2R6Bas5j69prSVd13BJLcJR6cC5deLg5mJWvbPw=;
        b=qMfFVn2lfxj2vJNVA95LseLgrQsN1b2ojnm4HxurUab21aPdK+XfUjlIvt6UKHuOH1
         +Tfdtx/JqoxxwMKsGYON08y9XdWfNSfTIDXWDSfnLTVZgTd5zLGCFroKpvrcXqqXLk3+
         Q05G1bbtocvd5wlRTA39bT9TKd9JZnMPOa3rrIUuXkR8bEiR69mo2ATZTh7IqkK5w9Sj
         wnSZVEb3pZslOOqoF7Mte5mcniHKQ95QDffHf/DN8yjMGJdbBjswQGRyY41gW9156Yt3
         G3hk4c1Vq5hVLolPBZDGcLaoP8fDyVizaHbAUVQCMmkXTR/VmrmmicMaxegYmbDJMZDC
         iHsQ==
X-Forwarded-Encrypted: i=1; AL+hErHjgIqHn6bATfVc0ycyRFmusVfOHMylGMv+kROSRlpwz93svf2r8IKuk9uT+xY9+2sN6Ik14g0wGO64bylDhI+2@lists.infradead.org
X-Gm-Message-State: APuU4Z9sQ3Yawt7mmpLNpts6Ag9d6fqAJdAyFrCRuf6WGkLjGaCUclfr
	uIGr/ECLF9mEcLw5omkFonSI7USK86GY0OX1x7Qp6cqB+ZF/8nNg4JTBp9wjBg/4884=
X-Gm-Gg: AZFdTZc7wexTFicGA7DcPfirc135jr+aKTfOfWbstQM6LDLK4xu1WytuORRJaJ8Q6WL
	fNMuvsR3okhkGASMACcU6GOba8bUwRZS8TxS7d/m7hVsk23dujxeg8yp0nq7b2cAnUpiwWWlILx
	Imugw+CdYbtm+TLzZB+5s/aREC4E5FMlOvW9r4yKsumWXmiHWnnS/JIhPXnbl5TnsgsFNGyfkDW
	spHMPl3mPFsjqI7J8yGyMiNAFx8+LcHL4v4TN3Daya/4A6sf8fErA6QGVDyQAlSv9N+D/mkJ9aO
	/UTt+nq6Ix69zy94aUKwEqzcFOAxXCUtzP7YbEpjWnrYNVWMoPGGHH+O9JGeJRTRaccTY2onHLc
	xpgA7BsDkl55T4YbA5m0i1C58SEun50QvOmMpfKORzroSN48IRK+cqF/vawF9oL40P/6XrpPaap
	tPg2fFualHj3ELC38aqd4sRsy5KeJ9kZ0USlaiN8XKXWtMA4WVvJtGtGKBdE0eP7GagA0aQWCVS
	In2Xjx0gvF0PvfqL2KAZcqZ6FAYtQCi3uNNn014Gv0pfaDlw4rk6VXVMQR97ok3GbnIowX0pBQq
	bMyGkUnQphxgQgEFYnkEwS1LJJH5n9VX5RLSSUBTbRsHHPgIB+/GmO4wCi+mLvE4q+UplwevNH7
	uZS8+MlTcDvPcQM1wCA==
X-Received: by 2002:a17:906:3718:b0:c52:6301:f577 with SMTP id a640c23a62f3a-c526301f6cfmr64155666b.30.1796378729053;
        Fri, 04 Dec 2026 02:05:29 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b42be89sm96229666b.59.2026.12.04.02.05.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:05:28 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Fri, 04 Dec 2026 10:05:28 +0000
Subject: [PATCH v2 6/6] thermal/drivers/samsung: acpm-tmu: add .get_trend()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-b4-acpm-tmu-irq-storm-v2-6-614fe39140ce@linaro.org>
References: <20261204-b4-acpm-tmu-irq-storm-v2-0-614fe39140ce@linaro.org>
In-Reply-To: <20261204-b4-acpm-tmu-irq-storm-v2-0-614fe39140ce@linaro.org>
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
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_020532_180605_CE9292AE 
X-CRM114-Status: GOOD (  15.55  )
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With only the upper bound of the trip window armed, the thermal core
only polls a CPU zone at its passive polling period while the zone is
inside its window. Because cluster temperatures swing by 15 K or more
within 15 ms (heating under load or hardware-throttling at the hot
trip), the core's two-sample trend lags the zone and step_wise lets the
big cluster run into the hot trip, where the hardware throttles it.

Add .get_trend() to report rising at or above the trip and dropping
below it, caching the last .get_temp() reading under tz->lock.

Pixel 6, non-debug kernel, 250 ms polling, one boot, 2 to 3 runs per
cell. Columns are TMU interrupts, peak temperature of the big cluster
zone and the throughput of a busy loop on the two Cortex-X1 cores in
million iterations per second.

Both Cortex-X1 cores loaded for 8 s:

          step_wise                    power_allocator
  before  85-232 101-102 °C 0.87-1.10  28 82-83 °C 0.50-0.51
  after   4-6    98-100 °C  1.03-1.06  28 83-85 °C 0.46-0.49

All eight cores loaded for 60 s under step_wise:

  before  3700-4450 104-105 °C 0.64-0.66
  after   9-95      100-101 °C 0.72-0.77

"arm64: dts: exynos: gs101: tune CPU thermal zones" tunes DT polling and
sustainable-power for power_allocator.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/thermal/samsung/acpm-tmu.c | 25 ++++++++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

diff --git a/drivers/thermal/samsung/acpm-tmu.c b/drivers/thermal/samsung/acpm-tmu.c
index ff7a07dbd58a..5c3285f0bd20 100644
--- a/drivers/thermal/samsung/acpm-tmu.c
+++ b/drivers/thermal/samsung/acpm-tmu.c
@@ -77,8 +77,9 @@ struct acpm_tmu_sensor {
 	struct acpm_tmu_priv *priv;
 	struct mutex lock; /* protects sensor state */
 	enum thermal_device_mode mode;
-	/* Last requested upper bound, protected by the thermal zone lock */
+	/* Protected by the thermal zone lock */
 	int high;
+	int temp;
 	bool enabled;
 };
 
@@ -232,6 +233,26 @@ static int acpm_tmu_get_temp(struct thermal_zone_device *tz, int *temp)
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
+	*trend = sensor->temp >= trip->temperature ? THERMAL_TREND_RAISING :
+						      THERMAL_TREND_DROPPING;
 
 	return 0;
 }
@@ -414,6 +435,7 @@ static int acpm_tmu_change_mode(struct thermal_zone_device *tz,
 static const struct thermal_zone_device_ops acpm_tmu_sensor_ops = {
 	.change_mode = acpm_tmu_change_mode,
 	.get_temp = acpm_tmu_get_temp,
+	.get_trend = acpm_tmu_get_trend,
 	.set_trips = acpm_tmu_set_trips,
 	.set_trip_temp = acpm_tmu_set_trip_temp,
 };
@@ -569,6 +591,7 @@ static int acpm_tmu_probe(struct platform_device *pdev)
 		sensor->group = &data->sensor_groups[i];
 		sensor->priv = priv;
 		sensor->high = INT_MAX;
+		sensor->temp = THERMAL_TEMP_INVALID;
 
 		tzd = devm_thermal_of_zone_register(dev, i, sensor,
 						    &acpm_tmu_sensor_ops);

-- 
2.56.1.915.g69d5ec7298-goog


