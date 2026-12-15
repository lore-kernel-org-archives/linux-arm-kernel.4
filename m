Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A1BC606A327
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 12:58:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=g3st6iGU;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=L2wnUsce
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YdUTiugIIo7sYl9zBMVRvjT3SxaI8nmoKkQE0df553E=; b=g3st6iGUoEu0l+
	d6A6HLJQmgrGxzvYkoySNjsN05FyT3ZdDZLiechx2FphFKsAFl2edzVtflRD4boSPhG0AQvoQTcvS
	Lv7FFLzGuT8AYoiUFCA5cdLiCZn9FnP2HIe9tloNaPauI/BSC2SzC5ILp1xxau10qhydMdjRDcKOS
	EwCyi0XtBJfARdOshdBw6khGxpA9VEbA9gvn0F0jyMN/iQ1BY646a8d8x0wx1JiMWJxxgBcFwKMeD
	U9RFT+NvsgWIwEqR9HsR0pIwnZQ1OWIBmu7jkFp0mokulUmPtNjZ36Nsf+nSovrR8Zmtx/6LxbLC1
	0cbguz6WiZl/lcPr36WA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdS6H-0000000AZdf-2npP;
	Tue, 15 Dec 2026 12:57:49 +0000
Received: from mail-ed1-x530.google.com ([2a00:1450:4864:20::530])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdS65-0000000AZVu-297J
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 12:57:39 +0000
Received: by mail-ed1-x530.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so1124444a12.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 04:57:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797339455; x=1797944255; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YdUTiugIIo7sYl9zBMVRvjT3SxaI8nmoKkQE0df553E=;
        b=L2wnUscet6L1igEKPfHtayCYb5wfIa/80UZTlJFcNe/JT3WtSAgTuceLwHLcOWXH/x
         6rEksPCWbfSlbiL5wDi3kV0tW0C6Fk12AQpoCCS7WBbfCUAODdC2CFycQHq7leIZ4dKg
         KeR1eQkhd8UNgVR1wtoFmijJ/P9QgxXIJHXiyCRJRk+56ElqCLEsLPcD9MRaC6E/6FAo
         hjPQZDPCDEIauaceH1wjkt68vyhHrJ/rCpvwCN2EerauBVZE+xd9atH4P1I/mP9au4JK
         WT3XSALPzIh3+jPVtX0y9ODxqmViBov6VBpJJYlCS2zobjBDF/tay79+hz1iNdNJQonC
         ohYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339455; x=1797944255;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YdUTiugIIo7sYl9zBMVRvjT3SxaI8nmoKkQE0df553E=;
        b=QLerFw7VRvzxZ6BFSxnTere4Cp/kj6uMIY4c+xm68i2/DOfzFukZezpRxvW95kwqTF
         Q+oA/Y5RWBtKwUvsYjvSDqzyoIlx37C3gtLNOOF7v3GjK4m7+juPV0bAw1c7a7XAsW4V
         ++noUb1uyWaxzhed3em4e1qlN+l3x0ieQ0fEtYUa2fuZa0qcc47IpoBo5c9buKY/uoNY
         ZS+OrMKVGRt0kX8Q8x93yb6G3TQsqvJxIg2d8D6Nrx5+YjyH7dmqVW/GCV1SwJ8cOPGw
         VsHW8aPEedka03uygnEFa96c8yfV3JYFQCbaaxM8yminHafDs0ELvZlUaMcerdbKgn/s
         AzAA==
X-Forwarded-Encrypted: i=1; AL+hErEx+EGX2CInlPegrhEVM87Ncdvt7hV+nxZMuFz2n2zl54XbT5xGnSdeq592FYxXadFve6bK3xJ00fOOgaZ/V1I5@lists.infradead.org
X-Gm-Message-State: AB4q+uE9T0uDq1HVX/3mHXmGoqkUIBrwVgvMxlRER0ZrGJZ7S3veCl4/
	UMwOOyjUqA0JM8HYVooMzndPdn9uJohMG/B+SgStbzYj3WlR62QTxHGGbJnBHLyVDR0=
X-Gm-Gg: AZFdTZfXd/CcDeTB+6iJzmQKxe3EmM8+5F1n59uMneGcNMF4ecEtLODNM3zV//E8sP9
	1BH0lnHZxp+xxm/S/K/S1+vmoozc0RS3oeeCWd4uRMbvpPYTr7v/7zPballH15r15utd0bzo2BJ
	ZUxWRAA2+/le8XJ9eV5gwLYNgZTuorbxHrBLQ5Pip9OO1/X/5jQMPcWw0aC2qMyLfhj5dvN5AxO
	EndaSu31aum8Td6Dw7xiokjunlTbUXKGnCrtty4DWL5BRMNg9bAN0nVB4LnoXO62aohUOfr2qHW
	wnJBQycw6TLqg4gTD73f7phb1PsXjjcCt6oHar/4dKZ41ICiaBv+JjwbELaeRfYbf2nZ0fS2pHF
	PniAyrBNsZKrU6Lbji5c/42G9uR01YM2S8imJlz+1Zfzf7qa5yci/vIuqPLYNYvAceLttVJz6x5
	VXS36Rj5T2Fc5J4h+v3gdbOCylDH7soPjr0OdiwvP+fBt6O6NhKJJbtwLuiUlkYkW+U9BrzCNyf
	3c+i6pGpm5GlD3YDNJrOMSzRaJzphgVw+tau4PnqkYhg57xtLHJibZpKWUVJeFbmnO10N34OOQi
	ukj0SEoMDCCCxxHT8MsXrfh+l0T6O4Pis6mcAUiIW4OylefyVR+mhLep8y4KnoUUcqoA9Q2COZ6
	QC99JnO7Ilca4DlSlLWHaG+pChruzL+PRLt7n2uI=
X-Received: by 2002:a05:6402:1f0b:b0:6bc:df72:a575 with SMTP id 4fb4d7f45d1cf-6c7f96f6bbemr1260862a12.12.1797339455026;
        Tue, 15 Dec 2026 04:57:35 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650f89sm617405a12.12.2026.12.15.04.57.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:57:34 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 12:57:31 +0000
Subject: [PATCH v4 6/7] thermal/drivers/samsung: acpm-tmu: fix IRQ storm
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-b4-acpm-tmu-irq-storm-v4-6-46402d9fa4d8@linaro.org>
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
X-CRM114-CacheID: sfid-20261215_045737_762135_2052E5AE 
X-CRM114-Status: GOOD (  28.54  )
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

The driver raises a continuous stream of interrupts whenever a thermal
zone is inside its [low, high] trip window or at or above its hot trip.
On Pixel 6, 8 s of load on the two Cortex-X1 cores under power_allocator
cause up to 2650 TMU interrupts, each of which makes the thermal core
evaluate the zone again.

Three properties of the hardware and the firmware cause this:

1. ACPM_TMU_INTEN enables both the rising (BIT(i)) and the falling
   (BIT(i + 16)) comparator of each slot i in the mask, with
   FALL[i] = threshold[i] - hysteresis[i] and a default hysteresis of
   5 K. With low in slot 0 and high in slot 1, both RISE[0] (at low)
   and FALL[1] (at high - 5 K) sit inside the window and fire
   repeatedly while the zone operates there.
2. All three GS101 CPU sensor groups consist of several probes (5, 2
   and 2). Dumping raw 16-byte ACPM_TMU_READ_TEMP replies on Pixel 6
   (rx.temp at byte 7 and per-probe values in rx.data[] from byte 9)
   showed that probes differed in 3220 of 3315 unique replies and
   rx.temp equalled max(rx.data[]) in all 3315. Each probe has its own
   INTPEND register on the shared IRQ line while ACPM_TMU_INTEN applies
   one mask to the group. A cooler probe can therefore fire a falling
   interrupt at low while the zone remains above low: in a single-slot
   test (RISE[0] = high, FALL[0] = low), the zone read 2-10 K above low
   (81-101 °C) right after 32 of 35 sampled FALL[0] interrupts.
3. The firmware always sets BIT(8) in the interrupt enable register,
   whatever mask is requested. BIT(8) was only seen pending around the
   slot 7 threshold (zone readings of 98-105 °C with the threshold at
   100 °C), where it fires repeatedly. thermal_zone_device_update()
   runs for any pending bit.

Use slot 0 alone for the window: program RISE[0] = high (rounded up with
DIV_ROUND_UP() so fractional-degree thresholds do not fire immediately
at the truncated degree) and set hysteresis[0] = high via
set_hysteresis(). The firmware then parks FALL[0] at its lowest code
(0x0a4, roughly 10 °C extrapolated from 30-100 °C; behaviour with
probes colder than ~10 °C is untested). Give slot 7 the hot trip's
hysteresis, and unused slots 0 K so their falling comparators do not
wrap to the highest code. The thermal core has no callback for a
changed hysteresis, so a new hysteresis of the hot trip takes effect
the next time the thresholds are programmed.

Cache the programmed thresholds, hysteresis, interrupt mask, rise_high
and whether the zone is unpolled (!thermal_zone_is_polled(tz)) in
struct acpm_tmu_hw_state under sensor->lock. Clear INTEN first when
disabling interrupts so an unused slot 0 at 0 °C is never exposed with
RISE[0] enabled. If any threshold, hysteresis or interrupt-enable IPC
fails, roll back via acpm_tmu_restore_hw_state() (clearing INTEN first
when restoring a disabled state so a failed enabling IPC that still took
effect in firmware cannot leave RISE[0] enabled on 0 °C); if rollback
fails or no prior state exists, disable interrupts and clear
has_hw_state.

Handle pending interrupts under one sensor->lock acquisition in
acpm_tmu_handle_irq(). Ignore interrupts until has_hw_state is set, and
notify the thermal core when RISE[0] (BIT(0)) is pending with
sensor->hw.inten non-zero, ignoring BIT(8) and parked FALL[0]. Because
clear_tz_irq()
clears every pending bit of the group, including any crossing latched
after the regmap_field_read() loop, read the temperature on an unpolled
zone when only other bits were pending and notify if the read fails or
the zone is at or above rise_high (polled zones pick it up on the next
poll).

Consequently, .set_trips() ignores low and relies on polling to detect
cooling below low. While a zone with polling-delay = <0> is not polled,
the thermal core does not learn that it cooled below low;
"thermal/drivers/samsung: acpm-tmu: honour low if unpolled" addresses
that.

This does not stop the BIT(8) interrupts themselves: while a zone sits
at its hot trip, every probe still raises BIT(8) each time it rises
above the slot 7 threshold (about 100 interrupts per second with the
hot trip lowered to 85 °C under load). The handler clears BIT(8) and
does not wake the thermal core on a polled zone.

Pixel 6, non-debug kernel on next-20261208, 250 ms polling, 115 °C
critical trips, one boot each, on top of
"thermal/drivers/samsung: acpm-tmu: add .get_trend()" (3 step_wise and 2
power_allocator runs per cell). Columns are TMU interrupts, peak
big-cluster temperature and busy loop throughput in M iter/s.

Both Cortex-X1 cores loaded for 8 s:

          step_wise                    power_allocator
  before  56-123  98-99 °C   1.01-1.11  208-1304  84-91 °C  0.27-0.52
  after   2-21    94-100 °C  0.98-1.09  28        80-82 °C  0.44

Under power_allocator the CPU time of the IRQ thread drops from 80-465 ms
to 15 ms and that of the kworkers from 32-164 ms to 35 ms. Without
sustainable-power, power_allocator keeps throttling the big cluster to
851-984 MHz.

All eight cores loaded for 60 s under step_wise (2 runs each):

  before  75-252   95-97 °C   0.61-0.65
  after   35-65    100-101 °C 0.59-0.63

The zone settles at 89-91 °C in both rows. With 250 ms polling it peaks
at 100-101 °C (3 samples >= hot trip each run at startup before settling)
instead of 95-97 °C (0). With the 10 ms polling and sustainable-power of
"arm64: dts: exynos: gs101: tune CPU thermal zones", both governors drop
to 4-11 interrupts per run with 0 hot-trip hits.

Fixes: 50a2c5d4062a ("thermal/drivers/samsung: Add Exynos ACPM TMU driver GS101")
Cc: stable+noautosel@kernel.org # depends on new ACPM/thermal APIs and OR pending bits
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/thermal/samsung/acpm-tmu.c | 324 ++++++++++++++++++++++++++++++++-----
 1 file changed, 282 insertions(+), 42 deletions(-)

diff --git a/drivers/thermal/samsung/acpm-tmu.c b/drivers/thermal/samsung/acpm-tmu.c
index 00e43746945d..8930c09929ec 100644
--- a/drivers/thermal/samsung/acpm-tmu.c
+++ b/drivers/thermal/samsung/acpm-tmu.c
@@ -12,6 +12,9 @@
 #include <linux/err.h>
 #include <linux/firmware/samsung/exynos-acpm-protocol.h>
 #include <linux/interrupt.h>
+#include <linux/limits.h>
+#include <linux/lockdep.h>
+#include <linux/math.h>
 #include <linux/minmax.h>
 #include <linux/mod_devicetable.h>
 #include <linux/module.h>
@@ -42,6 +45,7 @@
 #define ACPM_TMU_NUM_THRESHOLDS		8
 /* Threshold 7 throttles the CPUs in hardware, regardless of the INTEN mask. */
 #define ACPM_TMU_HW_TRIP_THRESHOLD	7
+#define ACPM_TMU_INTPEND_RISE0		BIT(0)
 
 enum {
 	P0_INTPEND,
@@ -68,12 +72,22 @@ struct acpm_tmu_sensor_group {
 	u8 id;
 };
 
+struct acpm_tmu_hw_state {
+	u8 thresholds[ACPM_TMU_NUM_THRESHOLDS];
+	u8 hysteresis[ACPM_TMU_NUM_THRESHOLDS];
+	u8 inten;
+	int rise_high;
+	bool unpolled;
+};
+
 struct acpm_tmu_sensor {
 	const struct acpm_tmu_sensor_group *group;
 	struct thermal_zone_device *tzd;
 	struct acpm_tmu_priv *priv;
 	struct mutex lock; /* protects sensor state */
 	enum thermal_device_mode mode;
+	struct acpm_tmu_hw_state hw;
+	bool has_hw_state;
 	bool enabled;
 	/* Protected by the thermal zone lock */
 	int low;
@@ -259,17 +273,174 @@ static int acpm_tmu_get_trend(struct thermal_zone_device *tz,
 	return 0;
 }
 
-static int acpm_tmu_update_thresholds(struct acpm_tmu_sensor *sensor,
-				      u8 thresholds[ACPM_TMU_NUM_THRESHOLDS],
-				      u8 inten)
+/*
+ * Put the previous thresholds back after a failed update. If that is not
+ * possible, disable the interrupts of the zone, so that none stays enabled
+ * on a mix of old and new values.
+ */
+static void acpm_tmu_reset_hw_state(struct acpm_tmu_sensor *sensor)
+{
+	lockdep_assert_held(&sensor->lock);
+
+	sensor->has_hw_state = false;
+	sensor->hw = (struct acpm_tmu_hw_state){
+		.rise_high = INT_MAX,
+	};
+}
+
+static void acpm_tmu_disable_interrupts(struct acpm_tmu_sensor *sensor)
+{
+	struct acpm_tmu_priv *priv = sensor->priv;
+	struct acpm_handle *handle = priv->handle;
+	const struct acpm_tmu_ops *ops = &handle->ops->tmu;
+	int ret;
+
+	acpm_tmu_reset_hw_state(sensor);
+
+	ret = ops->set_interrupt_enable(handle, priv->mbox_chan_id,
+					sensor->group->id, 0);
+	if (ret)
+		dev_err(priv->dev, "Failed to disable sensor interrupts: %d\n",
+			ret);
+}
+
+static void acpm_tmu_restore_hw_state(struct acpm_tmu_sensor *sensor,
+				      bool restore_thresholds,
+				      bool restore_hysteresis,
+				      bool restore_inten)
 {
 	struct acpm_tmu_priv *priv = sensor->priv;
 	struct acpm_handle *handle = priv->handle;
 	const struct acpm_tmu_ops *ops = &handle->ops->tmu;
 	unsigned int mbox_chan_id = priv->mbox_chan_id;
 	u8 acpm_sensor_id = sensor->group->id;
-	bool was_enabled;
+	int ret;
+
+	lockdep_assert_held(&sensor->lock);
+
+	if (!sensor->has_hw_state) {
+		acpm_tmu_disable_interrupts(sensor);
+		return;
+	}
+
+	/*
+	 * Clear INTEN before restoring a disabled state's thresholds (slot 0
+	 * at 0 C) so RISE[0] is never left enabled on an unused slot if a
+	 * failed enabling set_interrupt_enable() still took effect in firmware.
+	 */
+	if (restore_inten && !sensor->hw.inten) {
+		ret = ops->set_interrupt_enable(handle, mbox_chan_id,
+						acpm_sensor_id, 0);
+		if (ret) {
+			dev_err(priv->dev,
+				"Failed to restore sensor interrupts: %d\n",
+				ret);
+			acpm_tmu_reset_hw_state(sensor);
+			return;
+		}
+	}
+
+	if (restore_thresholds) {
+		ret = ops->set_threshold(handle, mbox_chan_id, acpm_sensor_id,
+					 sensor->hw.thresholds,
+					 ACPM_TMU_NUM_THRESHOLDS);
+		if (ret) {
+			dev_err(priv->dev,
+				"Failed to restore sensor thresholds: %d\n",
+				ret);
+			acpm_tmu_disable_interrupts(sensor);
+			return;
+		}
+	}
+
+	if (restore_hysteresis) {
+		ret = ops->set_hysteresis(handle, mbox_chan_id, acpm_sensor_id,
+					  sensor->hw.hysteresis,
+					  ACPM_TMU_NUM_THRESHOLDS);
+		if (ret) {
+			dev_err(priv->dev,
+				"Failed to restore sensor hysteresis: %d\n",
+				ret);
+			acpm_tmu_disable_interrupts(sensor);
+			return;
+		}
+	}
+
+	if (restore_inten && sensor->hw.inten) {
+		ret = ops->set_interrupt_enable(handle, mbox_chan_id,
+						acpm_sensor_id,
+						sensor->hw.inten);
+		if (ret) {
+			dev_err(priv->dev,
+				"Failed to restore sensor interrupts: %d\n",
+				ret);
+			acpm_tmu_disable_interrupts(sensor);
+		}
+	}
+}
+
+static int acpm_tmu_write_thresholds(struct acpm_tmu_sensor *sensor,
+				     const struct acpm_tmu_hw_state *next)
+{
+	struct acpm_tmu_priv *priv = sensor->priv;
+	struct acpm_handle *handle = priv->handle;
+	const struct acpm_tmu_ops *ops = &handle->ops->tmu;
+	unsigned int mbox_chan_id = priv->mbox_chan_id;
+	u8 acpm_sensor_id = sensor->group->id;
+	int ret;
+
+	lockdep_assert_held(&sensor->lock);
+
+	/*
+	 * Clear INTEN before writing thresholds when disabling interrupts so
+	 * an unused slot 0 at 0 C is never exposed with RISE[0] enabled.
+	 */
+	if (!next->inten) {
+		ret = ops->set_interrupt_enable(handle, mbox_chan_id,
+						acpm_sensor_id, 0);
+		if (ret) {
+			acpm_tmu_restore_hw_state(sensor, false, false, true);
+			return ret;
+		}
+	}
+
+	ret = ops->set_threshold(handle, mbox_chan_id, acpm_sensor_id,
+				 next->thresholds, ACPM_TMU_NUM_THRESHOLDS);
+	if (ret) {
+		acpm_tmu_restore_hw_state(sensor, true, false,
+					  !next->inten && sensor->hw.inten);
+		return ret;
+	}
+
+	ret = ops->set_hysteresis(handle, mbox_chan_id, acpm_sensor_id,
+				  next->hysteresis, ACPM_TMU_NUM_THRESHOLDS);
+	if (ret) {
+		acpm_tmu_restore_hw_state(sensor, true, true,
+					  !next->inten && sensor->hw.inten);
+		return ret;
+	}
+
+	if (next->inten) {
+		ret = ops->set_interrupt_enable(handle, mbox_chan_id,
+						acpm_sensor_id, next->inten);
+		if (ret) {
+			acpm_tmu_restore_hw_state(sensor, true, true, true);
+			return ret;
+		}
+	}
+
+	sensor->hw = *next;
+	sensor->has_hw_state = true;
+
+	return 0;
+}
+
+static int acpm_tmu_update_thresholds(struct acpm_tmu_sensor *sensor,
+				      const struct acpm_tmu_hw_state *next)
+{
+	struct acpm_tmu_priv *priv = sensor->priv;
 	int ret, restore_ret;
+	bool was_enabled;
 
 	guard(mutex)(&sensor->lock);
 
@@ -281,12 +452,7 @@ static int acpm_tmu_update_thresholds(struct acpm_tmu_sensor *sensor,
 			return ret;
 	}
 
-	ret = ops->set_threshold(handle, mbox_chan_id, acpm_sensor_id,
-				 thresholds, ACPM_TMU_NUM_THRESHOLDS);
-	if (!ret) {
-		ret = ops->set_interrupt_enable(handle, mbox_chan_id,
-						acpm_sensor_id, inten);
-	}
+	ret = acpm_tmu_write_thresholds(sensor, next);
 
 	if (was_enabled) {
 		restore_ret = acpm_tmu_op_tz_control(sensor, true);
@@ -300,18 +466,24 @@ static int acpm_tmu_update_thresholds(struct acpm_tmu_sensor *sensor,
 	return ret;
 }
 
-struct acpm_tmu_hot_trip {
+struct acpm_tmu_trips {
 	const struct thermal_trip *updated;
-	int temperature;
+	int hot_temp;
+	int hot_hyst;
 };
 
-static int acpm_tmu_get_hot_temp(struct thermal_trip *trip, void *arg)
+static int acpm_tmu_collect_trips(struct thermal_trip *trip, void *arg)
 {
-	struct acpm_tmu_hot_trip *hot = arg;
+	struct acpm_tmu_trips *trips = arg;
 
-	if (trip->type == THERMAL_TRIP_HOT && trip != hot->updated &&
-	    trip->temperature != THERMAL_TEMP_INVALID)
-		hot->temperature = min(hot->temperature, trip->temperature);
+	if (trip == trips->updated || trip->temperature == THERMAL_TEMP_INVALID)
+		return 0;
+
+	if (trip->type == THERMAL_TRIP_HOT &&
+	    trip->temperature < trips->hot_temp) {
+		trips->hot_temp = trip->temperature;
+		trips->hot_hyst = trip->hysteresis;
+	}
 
 	return 0;
 }
@@ -321,36 +493,60 @@ static int acpm_tmu_program_thresholds(struct thermal_zone_device *tz,
 {
 	struct acpm_tmu_sensor *sensor = thermal_zone_device_priv(tz);
 	struct device *dev = sensor->priv->dev;
-	struct acpm_tmu_hot_trip hot = { trip, INT_MAX };
-	u8 thresholds[ACPM_TMU_NUM_THRESHOLDS] = {};
-	int low = sensor->low, high = sensor->high;
-	u8 inten = 0;
+	struct acpm_tmu_trips trips = { trip, INT_MAX, 0 };
+	int high = sensor->high;
+	struct acpm_tmu_hw_state next = {
+		.rise_high = high,
+	};
 	int ret;
 
 	/* Exclude the trip being updated until the proposed value is considered. */
-	for_each_thermal_trip(tz, acpm_tmu_get_hot_temp, &hot);
-	if (temp != THERMAL_TEMP_INVALID)
-		hot.temperature = min(hot.temperature, temp);
-	thresholds[ACPM_TMU_HW_TRIP_THRESHOLD] =
-		clamp_val(hot.temperature / MILLIDEGREE_PER_DEGREE, 0, 255);
-
-	/* If a valid lower bound exists, set the threshold and enable its interrupt */
-	if (low > -INT_MAX) {
-		thresholds[0] = clamp_val(low / MILLIDEGREE_PER_DEGREE, 0, 255);
-		inten |= BIT(0);
+	for_each_thermal_trip(tz, acpm_tmu_collect_trips, &trips);
+	if (trip && temp != THERMAL_TEMP_INVALID &&
+	    trip->type == THERMAL_TRIP_HOT && temp < trips.hot_temp) {
+		trips.hot_temp = temp;
+		trips.hot_hyst = trip->hysteresis;
 	}
 
-	/* If a valid upper bound exists, set the threshold and enable its interrupt */
+	if (trips.hot_temp < INT_MAX) {
+		u8 hot_c = clamp_val(trips.hot_temp / MILLIDEGREE_PER_DEGREE,
+				     0, U8_MAX);
+
+		next.thresholds[ACPM_TMU_HW_TRIP_THRESHOLD] = hot_c;
+		next.hysteresis[ACPM_TMU_HW_TRIP_THRESHOLD] =
+			clamp_val(trips.hot_hyst / MILLIDEGREE_PER_DEGREE,
+				  0, hot_c);
+	} else {
+		next.thresholds[ACPM_TMU_HW_TRIP_THRESHOLD] = U8_MAX;
+	}
+
+	/*
+	 * ACPM enables both RISE[i] and FALL[i] per bit in inten, and probes
+	 * fire independently. Track whether the core is polling so IRQ
+	 * handling knows when BIT(8) may have masked a cleared RISE[0].
+	 */
+	next.unpolled = !thermal_zone_is_polled(tz);
+
+	/*
+	 * Park FALL[0] at its minimum code (threshold - hysteresis = 0) so
+	 * cooler probes do not raise falling interrupts inside the window; the
+	 * core detects cooling via passive polling.
+	 */
 	if (high < INT_MAX) {
-		thresholds[1] = clamp_val(high / MILLIDEGREE_PER_DEGREE, 0, 255);
-		inten |= BIT(1);
+		u8 high_c = DIV_ROUND_UP(clamp(high, 0,
+					       U8_MAX * MILLIDEGREE_PER_DEGREE),
+					 MILLIDEGREE_PER_DEGREE);
+
+		next.thresholds[0] = high_c;
+		next.hysteresis[0] = high_c;
+		next.inten = BIT(0);
 	}
 
 	ret = pm_runtime_resume_and_get(dev);
 	if (ret)
 		return ret;
 
-	ret = acpm_tmu_update_thresholds(sensor, thresholds, inten);
+	ret = acpm_tmu_update_thresholds(sensor, &next);
 
 	pm_runtime_put_autosuspend(dev);
 
@@ -375,12 +571,12 @@ static int acpm_tmu_set_trip_temp(struct thermal_zone_device *tz,
 		return 0;
 
 	if (temp != THERMAL_TEMP_INVALID &&
-	    (temp < 0 || temp > 255 * MILLIDEGREE_PER_DEGREE))
+	    (temp < 0 || temp > U8_MAX * MILLIDEGREE_PER_DEGREE))
 		return -EINVAL;
 
 	/*
-	 * The core can skip .set_trips() when the window is unchanged and has
-	 * not committed trip->temperature yet. Substitute the proposed value.
+	 * The core calls .set_trip_temp() before updating trip->temperature,
+	 * and may skip .set_trips() when the hot trip is outside [low, high].
 	 */
 	return acpm_tmu_program_thresholds(tz, trip, temp);
 }
@@ -428,7 +624,7 @@ static u32 acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
 	int i, ret;
 	u32 val;
 
-	guard(mutex)(&sensor->lock);
+	lockdep_assert_held(&sensor->lock);
 
 	for_each_set_bit(i, &mask, EXYNOS_TMU_SENSORS_MAX_COUNT) {
 		ret = regmap_field_read(priv->regmap_fields[i], &val);
@@ -453,6 +649,47 @@ static u32 acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
 	return pending;
 }
 
+static bool acpm_tmu_handle_irq(struct acpm_tmu_sensor *sensor, bool *notify)
+{
+	struct acpm_tmu_priv *priv = sensor->priv;
+	const struct acpm_tmu_ops *ops = &priv->handle->ops->tmu;
+	int temp = 0, ret;
+	u32 pending;
+
+	*notify = false;
+
+	guard(mutex)(&sensor->lock);
+
+	pending = acpm_tmu_clear_pending_irq(sensor);
+	if (!pending)
+		return false;
+
+	if (!sensor->has_hw_state)
+		return true;
+
+	if ((pending & ACPM_TMU_INTPEND_RISE0) && sensor->hw.inten) {
+		*notify = true;
+		return true;
+	}
+
+	/*
+	 * Ignore BIT(8) (forced enabled by firmware for slot 7) and parked
+	 * FALL[0]. clear_tz_irq() clears every pending bit of the group,
+	 * including any crossing latched after the regmap_field_read() loop,
+	 * so on an unpolled zone check the temperature to catch a cleared
+	 * RISE[0].
+	 */
+	if (sensor->enabled && sensor->hw.unpolled &&
+	    sensor->hw.rise_high < INT_MAX) {
+		ret = ops->read_temp(priv->handle, priv->mbox_chan_id,
+				     sensor->group->id, &temp);
+		*notify = ret ||
+			  temp * MILLIDEGREE_PER_DEGREE >= sensor->hw.rise_high;
+	}
+
+	return true;
+}
+
 static irqreturn_t acpm_tmu_thread_fn(int irq, void *id)
 {
 	struct acpm_tmu_priv *priv = id;
@@ -468,14 +705,16 @@ static irqreturn_t acpm_tmu_thread_fn(int irq, void *id)
 
 	for (i = 0; i < priv->num_sensors; i++) {
 		struct acpm_tmu_sensor *sensor = &priv->sensors[i];
+		bool notify;
 
-		if (!sensor->tzd || !acpm_tmu_clear_pending_irq(sensor))
+		if (!sensor->tzd || !acpm_tmu_handle_irq(sensor, &notify))
 			continue;
 
 		handled = true;
 
-		thermal_zone_device_update(sensor->tzd,
-					   THERMAL_EVENT_UNSPECIFIED);
+		if (notify)
+			thermal_zone_device_update(sensor->tzd,
+						   THERMAL_EVENT_UNSPECIFIED);
 	}
 
 	pm_runtime_put_autosuspend(dev);
@@ -562,6 +801,7 @@ static int acpm_tmu_probe(struct platform_device *pdev)
 		mutex_init(&sensor->lock);
 		sensor->group = &data->sensor_groups[i];
 		sensor->priv = priv;
+		sensor->hw.rise_high = INT_MAX;
 		sensor->low = -INT_MAX;
 		sensor->high = INT_MAX;
 		sensor->temp = THERMAL_TEMP_INVALID;

-- 
2.56.1.987.g2ec0ab4260-goog


