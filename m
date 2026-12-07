Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D078B606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 18:53:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=erjZ7KIK;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=IS+M66Cn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1Hq1a44NOMvJJ8mmAm5HmTJZLROkfct3LrKLCLPuUks=; b=erjZ7KIK0waJix
	VoBs3CCMfkOxRrOqE9Fgdjk8t96U66NR95Jtyh4+ha2fFY5sx4DH9dj4F+0+Narb6FxOj90hDVhvF
	40k1uAiDdK2Jj6LP9cSOHIwREje06+RKkOWU6xw7tadx5IwSttw8SLK23GIOcIYjKzHCkcztmRRWK
	yZdwM6SeAspU/QRJnhd8xkIcA8wHoHyiDDZI5iwohA4aNb8R8JB7LGxSns8iC+hkrYikPUW9X9n6q
	YyCZpxdBqNed3GsDkVHqbdIE7AHmTq9TWNyugahPZF7v/IFwgnMyC7AtAlHnDgTAG3Z3vKA5CbYB6
	ZUJXqooPY5Yv4qbKt+UA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabxt-00000006XXC-0gdm;
	Mon, 07 Dec 2026 16:53:25 +0000
Received: from mail-ed1-x52c.google.com ([2a00:1450:4864:20::52c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabxm-00000006XRo-0D57
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 16:53:19 +0000
Received: by mail-ed1-x52c.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so4439390a12.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 08:53:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796662396; x=1797267196; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1Hq1a44NOMvJJ8mmAm5HmTJZLROkfct3LrKLCLPuUks=;
        b=IS+M66CnU1vxzkMCT6of3fZUl+wLOcpWBrl4aICESBywA1hrBIGQNiHskCo4cZOz7E
         cwL8vQqnh1PaRzlRmLgyzfjCtONX/twC4BxpzVvCqCVPRNWUGNYPJqIG/l1DbcZ5SCb8
         HS9R9r+JbLKLrEwpdWnHMKnVb5AbUuFnzMe3bOdZ97bXD7vYLvuce2yOb7gLAEehsAaT
         B/xfG9SgdjL/6QUgTSmHjPywndkVoZCHMEJaZCHwxGwOZwGTmeQyo8XZ88P4DNzlMdsW
         3vVlmXEpdiKsXodr2QTUG1hZsI1Uwkqu29DxCeGQ7WcLjQpvOmIzf5nOsxpmb37Bx1qI
         9P+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662396; x=1797267196;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Hq1a44NOMvJJ8mmAm5HmTJZLROkfct3LrKLCLPuUks=;
        b=WT3Llb2y6Qi8cTCL0STGGh1BsTBy4ofXcy5qsfjkAom4r4b1yKZe/mxBM5quz4TIzc
         ss82R0mmm35mY/0IAPkL5c2vF2DmQ+Dz8juwn8pIkDuy/Tmnkf90evKHhBSHPLCEzPeD
         i7jyo5DEBWmH69xINP/z+BRO4/qdPS8W2niRSSV2jGNG6xDeiQGfbPP23NCyX4QzTYNt
         xm/QnB8vFPZ9ObvC3tfQq7zvOxVhalEfNpCmQtbdbRnLEpPWrCO0qN8f7cClbIYkn0Pe
         oIiihjdvxYdmzkl4gx42Lyivda2yhjYCXWENFSzq05+e9At2C2XWrsI6WvtaMXyEV8QA
         TNZA==
X-Forwarded-Encrypted: i=1; AL+hErGYUxbNFVCbn+2P7Quc//+a2LkeEcp7JPhLxWguGBwDy13zYX8NyNcBiX3kwt/8YYR7FcWXW29ShrGjAKs/0iuZ@lists.infradead.org
X-Gm-Message-State: AB4q+uFWHKzsiCEmYzSgUPxNmfqmAStB+3UPYM1UUm6mH1937AnJjvfL
	8uQ1NLY6LZbsNvLbgxKALfNZIZzlSMcRuBeQbudbFZCi9JtYJuf/o1a8CBbXpeC5nE4=
X-Gm-Gg: AZFdTZfdIvus7T94c+0n8xxBgOjZaBL5Ulc8sa0ZPqIl7MfW3M97h0nVfbeD+5oCeP8
	7hVmruxh6WdGYX+hQoRwuWaqGUo4KPYnZNp7Q0zcnb+RCHcC3T7v+H4F11Ku5oM0lafFpqJOFbx
	10Dc42j14uBef1Ue1H0eq2qLgEYaYnbZZj4+APued4RRheRZ20sf0veuPzOmfVCxtKvB5ah0xpT
	OyGiORni2bTNuzXfZMFl90UJuPAGFk17CVcOMudPt17Zv/ryKGFClilSTT/xpx70H3JzHotpkbJ
	f8ED9osJQOGpKrQiAf19ZY1HK6Fo6EXdev9llNkAht0EESXT/DYaRpvBFPVJ0xyiefd9ISbjuUX
	+vqlg+mI2zAgLVJ5Gnd54EjI1Y8kBWgFwkVAmMQVVV8IZAe+8LP4BoPjFzwd2JZZOT8UglxfB41
	+3g+uEWF7g2jG3m17ZqXAEd0HSlXbGYzVWYFHiLR9gM0HCT7chYcDMA58jVFH3AuJm3HkOKrKCK
	oOWhJVlE0OgD/D6kfmYYSPeI5x81vdBYdnmCGXqdHS0aXHVPrI1gm6ECAswHw3Wm0y7MrlAHo41
	BGidtTnZ8MixPSQSRm2XisdXXgTNcDY8eMoFxCchBK1sedR0pJl1fog2b8EaLa3LvNHsNdSmnou
	NtCvJN76kjzLf1TvKDw==
X-Received: by 2002:a05:6402:4515:b0:6b6:f5b0:88b3 with SMTP id 4fb4d7f45d1cf-6bcc04e3f0amr6369682a12.3.1796662396411;
        Mon, 07 Dec 2026 08:53:16 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbc00ed87sm3419771a12.34.2026.12.07.08.53.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:53:16 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Mon, 07 Dec 2026 16:53:07 +0000
Subject: [PATCH v3 7/7] thermal/drivers/samsung: acpm-tmu: add .get_trend()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261207-b4-acpm-tmu-irq-storm-v3-7-cf7a288d17cb@linaro.org>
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
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_085318_150463_F5906518 
X-CRM114-Status: GOOD (  16.95  )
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

While a passive trip of a CPU zone is crossed, the falling comparator
is parked and the thermal core only samples the zone at its passive
polling period and when the zone reaches high. Because cluster
temperatures swing by 15 K or more within 15 ms (heating under load or
hardware-throttling at the hot trip), the core's two-sample trend lags
the zone and step_wise lets the big cluster run into the hot trip,
where the hardware throttles it.

Add .get_trend() to report rising at or above the trip and dropping
below it, caching the last .get_temp() reading under tz->lock.

Pixel 6, non-debug kernel, 250 ms polling, one boot, 2 to 3 runs per
cell, measured without
"thermal/drivers/samsung: acpm-tmu: honour low if unpolled". That patch
never arms the falling comparator with the trips used here, so it does
not change these runs. Columns are TMU interrupts, peak temperature of
the big cluster zone and the throughput of a busy loop on the two
Cortex-X1 cores in million iterations per second.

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
index 6331bec60b43..c6dd81d529cb 100644
--- a/drivers/thermal/samsung/acpm-tmu.c
+++ b/drivers/thermal/samsung/acpm-tmu.c
@@ -80,9 +80,10 @@ struct acpm_tmu_sensor {
 	enum thermal_device_mode mode;
 	bool enabled;
 	int fall_low; /* -INT_MAX while FALL[0] is parked */
-	/* Last requested window, protected by the thermal zone lock */
+	/* Protected by the thermal zone lock */
 	int low;
 	int high;
+	int temp;
 };
 
 struct acpm_tmu_priv {
@@ -235,6 +236,26 @@ static int acpm_tmu_get_temp(struct thermal_zone_device *tz, int *temp)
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
@@ -444,6 +465,7 @@ static int acpm_tmu_change_mode(struct thermal_zone_device *tz,
 static const struct thermal_zone_device_ops acpm_tmu_sensor_ops = {
 	.change_mode = acpm_tmu_change_mode,
 	.get_temp = acpm_tmu_get_temp,
+	.get_trend = acpm_tmu_get_trend,
 	.set_trips = acpm_tmu_set_trips,
 	.set_trip_temp = acpm_tmu_set_trip_temp,
 };
@@ -624,6 +646,7 @@ static int acpm_tmu_probe(struct platform_device *pdev)
 		sensor->fall_low = -INT_MAX;
 		sensor->low = -INT_MAX;
 		sensor->high = INT_MAX;
+		sensor->temp = THERMAL_TEMP_INVALID;
 
 		tzd = devm_thermal_of_zone_register(dev, i, sensor,
 						    &acpm_tmu_sensor_ops);

-- 
2.56.1.915.g69d5ec7298-goog


