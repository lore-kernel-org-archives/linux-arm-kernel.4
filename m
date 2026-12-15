Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65F9F606A322
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 12:58:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZPHlNirI;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=L0I1EDrf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NFx9cnDh0rtBor+k64MUxX6l13LKwT0wjGHp3Wuq9Bo=; b=ZPHlNirIE810Z8
	cXYKdi+G8hVPnhb8gX74UyZkwNcqTRe3N+kjGKQjyi59TwsJkqu88vTtVbVW6c6+usOwp6PXKpyld
	IYT8sn5gTnJPEiluXb2FxstvknMVviEw3SsgK8eU2gvgaUl9yFOtCt6v+BU5aKjoiGiYJpQ/kZUyf
	q2bVI5C5mF//bqoIHX9Hxu0y4sb/eUzqeA/MYJrySvGBDY3F2BhfrWCE0H+zjBsUk2sKy6pkGcb//
	NYPL4aLr8vy1ZQl1vuwtHN5b7Vffr2M8MazbzYK6v5ZcoZl3cgkvm/UWIpOY8It2TiFRmHc0Ebywu
	kZklocr/XGhVSsWt8jVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdS6H-0000000AZdD-247A;
	Tue, 15 Dec 2026 12:57:49 +0000
Received: from mail-ed1-x530.google.com ([2a00:1450:4864:20::530])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdS65-0000000AZVx-2g3S
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 12:57:39 +0000
Received: by mail-ed1-x530.google.com with SMTP id 4fb4d7f45d1cf-6bc91681ccbso816030a12.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 04:57:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797339455; x=1797944255; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NFx9cnDh0rtBor+k64MUxX6l13LKwT0wjGHp3Wuq9Bo=;
        b=L0I1EDrfoM+blrRDj5iDF76fWhIRouiSyFOZ2lvbWn/Gw2WAd2EsNEkkdgCxtrFPDH
         7sVKNMiLTcUHvv7wQYC5Pm6c2KchxmLy6QoVqxBOHyUJObqSKiKwElibgoDFjl98QRG6
         V1RR38ZeLvp/TI294LMYbOJZwckxiFoPA0SfYLlgt2ioc3ZADe2JEE9Xwz79S/iR8v7S
         Y8V9he4U1QtrM4oCXvEQ5X/cyWkYzKGi2dikDnPFIrZQ1MrnSmbLjsV+YWQi15YJB+cQ
         +IcZvd4oXdzbQ5iOURq75p0dm6cbVPCdw8zmlfCYfzFo0gNe72V2O6D7ZBWF6Ha3E3nS
         PTWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339455; x=1797944255;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NFx9cnDh0rtBor+k64MUxX6l13LKwT0wjGHp3Wuq9Bo=;
        b=t15ejlorvW0QLq7gDgJVelB4BOhnOp6gPDzaEoVDwIY2QIXVjtpc8r7Y3evrA7fyOB
         EwJQfU4bMjCFj1GTxjFemmEDX913xtN8ayaBF/jMm9ZvKeJ2oVB/5I1brn+cYv2zn6qC
         1KaEs6Std+0nDkMjB741nf34ILX/en7ZfVK6dueWouQiOi8NprdYHAcDdIul1yWNbwWJ
         /svlCPaRRd0ATRcKZmJE1zjVU9QUs6478S1jscpqKqOhwSiv8woQtf/bm1+sNu3jJkRM
         FCEK0Hc4maGnncqv3K7nGBf6y/IXXDKyvdBrp83IGDqWYf2+RdhJxwoIfznojXGuXrfw
         25Fw==
X-Forwarded-Encrypted: i=1; AL+hErFg4KC8QVGIMumkbNXTbg21N+fyx0kVmVQ0QoRV2T1Bfku2fjZakOPUm14ml4lBjD9t6TSYd0uJs/tmvAwV/d1o@lists.infradead.org
X-Gm-Message-State: AB4q+uHhue5+FRp4EviVlMVl0c5k9S5aUDBpaTybY1ysNPjcy9S6CRrm
	P4WGI/zMd5o2Kq15EQs/wGMH2IcdH2RDcWLZDjHqPAz1cV4nIU0pxwHqeiB1L2bYmQ4=
X-Gm-Gg: AZFdTZfea8ZkJnn9jIBB6sOuyt/mqm0rSdSZ6DukzipgkRY9qRVPVv6WIG3IUzDW6d9
	XUN4yo6ndND2qGgBMCCRIAX7wikuoZmJB3LJGrYvOsJI7yGWKweiClXVpywPs61Msdh2hT+qlBT
	xdtx9ChVcGSFKyB5C8VZ5u31TynBd93D25MeOCgMEVuAWV75l4SI6LUY0MOfsX4PSNwE2OLLt5Z
	c8pGLOhapY99LK3NHZoZgNC05k1+DS7eygWcOlOayV4/yPa4qkHnXoYKtSfaLYrYDOlW6fDKlVd
	qNXu8LAyiUGwREt0V3YnOoR8UWTeay95TABy33BAD44CatP/iH+N9YGUe+h/yFzfNui2t1DmjgM
	AkEi6GtEtZsXoLbDgkeTCG++T4imIuABINWRroTPALaG39esnyld8UMD47X1sIHU+Es+GmsXFbk
	mGc/cvHpyT4woiqwV5Tu/amjE9uphelFSdmAcOFsic51ltzp+yAk49xQbSgK5c4U59mxViNQ+m3
	hzgi67F+1DwGnrXfs992SlgyGMBnG05pxIagLFwFgKv7J3GmXXn2EHIahQPBQZe5rSGPWbvy8fp
	5QU4yo3B4t5gvwSMa7D2D26BI/9ALWlACFFtZUO8nxmbtRJ40GwFII+yHJYmg5dD+huwlETCuoI
	IJciHJbn+mPdVVyw3+4v4R6a1OmD1k18EShdTJe0=
X-Received: by 2002:a05:6402:234a:b0:6c5:fa3:fa09 with SMTP id 4fb4d7f45d1cf-6c50fa47958mr4900491a12.10.1797339455522;
        Tue, 15 Dec 2026 04:57:35 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650f89sm617405a12.12.2026.12.15.04.57.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:57:35 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 12:57:32 +0000
Subject: [PATCH v4 7/7] thermal/drivers/samsung: acpm-tmu: honour low if
 unpolled
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-b4-acpm-tmu-irq-storm-v4-7-46402d9fa4d8@linaro.org>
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
X-CRM114-CacheID: sfid-20261215_045737_745894_45ACD1C3 
X-CRM114-Status: GOOD (  21.97  )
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

.set_trips() ignores low, so a zone that is not polled never tells the
thermal core that it left its trip window at the lower end. With
polling-delay = <0>, as in gs101-tmu.dtsi, a zone is only polled while
a passive trip is crossed. A hot trip that is moved below the lowest
passive trip via sysfs, or a user-space threshold below switch-on,
therefore stays crossed after the zone cools down.

FALL[0] cannot simply follow low all the time: every probe of a sensor
group raises it on its own, while the zone reads as the hottest probe,
so cooler probes interrupt while the zone is still above low.

Arm FALL[0] only if low >= 0 and the zone is not polled
(next.unpolled = !thermal_zone_is_polled(tz)). Store fall_low inside
struct acpm_tmu_hw_state (-INT_MAX while parked) so the rollback path in
acpm_tmu_update_thresholds() keeps it synchronized with the programmed
hysteresis. Keep FALL[0] parked otherwise, which leaves behaviour under
load unchanged.

In acpm_tmu_handle_irq(), extend the existing read_temp() check on
unpolled zones (under the same sensor->lock acquisition that clears the
pending bits) to also check temp <= sensor->hw.fall_low. This filters
out per-probe FALL[0] interrupts while the zone stays above low, and
catches any window exit cleared alongside another pending bit.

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

Pixel 6 checks (next-20261208):

- Debug kernel (KASAN, lockdep; debug_locks: 1, splats=0), big cluster
  with hot trip at 69 °C and passive raised to 88 °C, three load pulses:
  all 3 cycles crossed up at 69 °C and caught cooling at 63 °C (low:
  63999) via FALL[0], alternating window bounds between 63999..88000 and
  below 69000. Raising passive above [low, high] while both were crossed
  with [63999, 90000] unchanged also re-invoked .set_trips(), armed
  FALL[0], and caught cooling below 64 °C.
- Non-debug kernel (CONFIG_THERMAL_NETLINK=y), user-space thresholds at
  52.5 and 55 °C on the big cluster (idle 49 °C): all 3 of 3 cool-downs
  exited switch-on (unpolled below 68 °C) and reported THRESHOLD_DOWN
  for 52.5 °C (prev=55000 temp=52000).
- Non-debug 250 ms split run: 8 s dual-X1 (2-21 IRQs step_wise, 28
  power_allocator) and 60 s all-core (35-65 IRQs step_wise) match
  "thermal/drivers/samsung: acpm-tmu: fix IRQ storm" because FALL[0]
  stays parked above switch-on.
- Earlier next-20261202 draft with counters added: 5 of 5 cool-downs
  restored the window 1 K below FALL[0], and user-space thresholds gave
  12-16 TMU interrupts/s while the zone stayed at 44-46 °C (1079 of
  1090 were dropped FALL[0]), each costing one READ_TEMP.

Fixes: 50a2c5d4062a ("thermal/drivers/samsung: Add Exynos ACPM TMU driver GS101")
Cc: stable+noautosel@kernel.org # depends on acpm-tmu IRQ storm fix and core API
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/thermal/samsung/acpm-tmu.c | 46 ++++++++++++++++++++++++--------------
 1 file changed, 29 insertions(+), 17 deletions(-)

diff --git a/drivers/thermal/samsung/acpm-tmu.c b/drivers/thermal/samsung/acpm-tmu.c
index 8930c09929ec..28a3b0f82805 100644
--- a/drivers/thermal/samsung/acpm-tmu.c
+++ b/drivers/thermal/samsung/acpm-tmu.c
@@ -77,6 +77,7 @@ struct acpm_tmu_hw_state {
 	u8 hysteresis[ACPM_TMU_NUM_THRESHOLDS];
 	u8 inten;
 	int rise_high;
+	int fall_low; /* -INT_MAX while FALL[0] is parked */
 	bool unpolled;
 };
 
@@ -285,6 +286,7 @@ static void acpm_tmu_reset_hw_state(struct acpm_tmu_sensor *sensor)
 	sensor->has_hw_state = false;
 	sensor->hw = (struct acpm_tmu_hw_state){
 		.rise_high = INT_MAX,
+		.fall_low = -INT_MAX,
 	};
 }
 
@@ -494,9 +496,10 @@ static int acpm_tmu_program_thresholds(struct thermal_zone_device *tz,
 	struct acpm_tmu_sensor *sensor = thermal_zone_device_priv(tz);
 	struct device *dev = sensor->priv->dev;
 	struct acpm_tmu_trips trips = { trip, INT_MAX, 0 };
-	int high = sensor->high;
+	int low = sensor->low, high = sensor->high;
 	struct acpm_tmu_hw_state next = {
 		.rise_high = high,
+		.fall_low = -INT_MAX,
 	};
 	int ret;
 
@@ -522,23 +525,28 @@ static int acpm_tmu_program_thresholds(struct thermal_zone_device *tz,
 
 	/*
 	 * ACPM enables both RISE[i] and FALL[i] per bit in inten, and probes
-	 * fire independently. Track whether the core is polling so IRQ
-	 * handling knows when BIT(8) may have masked a cleared RISE[0].
+	 * fire independently, so cooler probes trigger FALL at low while the
+	 * zone is above it. Use FALL[0] while the zone is not polled;
+	 * otherwise park it at its minimum code with hysteresis = high.
 	 */
 	next.unpolled = !thermal_zone_is_polled(tz);
 
-	/*
-	 * Park FALL[0] at its minimum code (threshold - hysteresis = 0) so
-	 * cooler probes do not raise falling interrupts inside the window; the
-	 * core detects cooling via passive polling.
-	 */
-	if (high < INT_MAX) {
+	if (low >= 0 && next.unpolled)
+		next.fall_low = low;
+
+	if (high < INT_MAX || next.fall_low > -INT_MAX) {
 		u8 high_c = DIV_ROUND_UP(clamp(high, 0,
 					       U8_MAX * MILLIDEGREE_PER_DEGREE),
 					 MILLIDEGREE_PER_DEGREE);
+		u8 fall_c = 0;
+
+		/* FALL triggers below its threshold: floor(low / 1000) + 1 C */
+		if (next.fall_low > -INT_MAX)
+			fall_c = min(next.fall_low / MILLIDEGREE_PER_DEGREE + 1,
+				     high_c);
 
 		next.thresholds[0] = high_c;
-		next.hysteresis[0] = high_c;
+		next.hysteresis[0] = high_c - fall_c;
 		next.inten = BIT(0);
 	}
 
@@ -673,18 +681,21 @@ static bool acpm_tmu_handle_irq(struct acpm_tmu_sensor *sensor, bool *notify)
 	}
 
 	/*
-	 * Ignore BIT(8) (forced enabled by firmware for slot 7) and parked
-	 * FALL[0]. clear_tz_irq() clears every pending bit of the group,
-	 * including any crossing latched after the regmap_field_read() loop,
-	 * so on an unpolled zone check the temperature to catch a cleared
-	 * RISE[0].
+	 * BIT(8) (forced enabled by firmware for slot 7) and FALL[0] land
+	 * here. Every probe raises FALL[0] on its own, also while the zone is
+	 * still above low; and clear_tz_irq() clears every pending bit of the
+	 * group, including crossings latched after the regmap_field_read()
+	 * loop. On an unpolled zone, read the temperature to filter FALL[0]
+	 * and catch any cleared crossing.
 	 */
 	if (sensor->enabled && sensor->hw.unpolled &&
-	    sensor->hw.rise_high < INT_MAX) {
+	    (sensor->hw.rise_high < INT_MAX ||
+	     sensor->hw.fall_low > -INT_MAX)) {
 		ret = ops->read_temp(priv->handle, priv->mbox_chan_id,
 				     sensor->group->id, &temp);
 		*notify = ret ||
-			  temp * MILLIDEGREE_PER_DEGREE >= sensor->hw.rise_high;
+			  temp * MILLIDEGREE_PER_DEGREE >= sensor->hw.rise_high ||
+			  temp * MILLIDEGREE_PER_DEGREE <= sensor->hw.fall_low;
 	}
 
 	return true;
@@ -802,6 +813,7 @@ static int acpm_tmu_probe(struct platform_device *pdev)
 		sensor->group = &data->sensor_groups[i];
 		sensor->priv = priv;
 		sensor->hw.rise_high = INT_MAX;
+		sensor->hw.fall_low = -INT_MAX;
 		sensor->low = -INT_MAX;
 		sensor->high = INT_MAX;
 		sensor->temp = THERMAL_TEMP_INVALID;

-- 
2.56.1.987.g2ec0ab4260-goog


