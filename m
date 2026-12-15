Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93BF2606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 12:58:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PxwJhP7x;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=j41DKy3N
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Es6njbl0QKkZTsoDBtyR98100Wizst3cYEYLfBbQgL8=; b=PxwJhP7xjRlhO+7ciKcsBLrY+x
	yvtTJI19PGRflKCwetlSMuUsGC4+k9yDcTxywlU206PAi5nm3pES7Gn0ntYX8PtSVI+tw5+aeoIGZ
	TyDHlWb8p7/pjQFTFc8OmZEYYrbNlZdBw38mm3vsK0Q42dZDoMNgRGFpuIBQjjWkmSrfZSmAdDPkW
	YDuD06vosXN9YepIUtvJLkMxrcnPOo3rqGboZvdcTDc48bYywwwwl4bLB5RTO4w3xQECciE4PxuxS
	FEGechjT0maZrNYbl3olxNLC3xGQlav+x1joHrlHDjprnGPPmIyyA9gEVRDllihVZYhI9ckINVSw2
	jYuNAzZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdS64-0000000AZVw-1TDs;
	Tue, 15 Dec 2026 12:57:36 +0000
Received: from mail-ed1-x531.google.com ([2a00:1450:4864:20::531])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdS60-0000000AZUH-0xVk
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 12:57:34 +0000
Received: by mail-ed1-x531.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so754718a12.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 04:57:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797339450; x=1797944250; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Es6njbl0QKkZTsoDBtyR98100Wizst3cYEYLfBbQgL8=;
        b=j41DKy3NRf+1bgkCxD3H1Y+Rbfqf8/q+nuEXRUHmADs4TDqvzWZfbt4o3p4AM2wR2q
         jB+JArpTIRAZM6Ik9FCtgimT64Gxbqk8spywqeMWH5gQpDNviI9L2jXT8YUMJgEpcQjh
         EVmMp4brifQMWibNq11iM9owldWCn3qu0/MV7dUacW6FmVku7EUN0gcYbq8yK+zLSWbQ
         xxGEMmddwk7U+PxlR1dpe69BX0BnnZWWH+f1ksi31VkNOw56QWR2oUb/5XBkw7fCF7sv
         34Pbyn2J6sMAAGrvUGrON87l1FMDiszE6tYCnkI6jaANRK+TvEPt4d8VqXEk7HmTBys/
         bvIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339450; x=1797944250;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Es6njbl0QKkZTsoDBtyR98100Wizst3cYEYLfBbQgL8=;
        b=l1hvCPLYu803yoZH9YeB0euTJbbdaTvt9k7UUxEGtCyqjraq0xpto7pWPwkI3hmjq3
         XkPyGFBqGfOCTV0yUP11/LjZ1f871ZWo8IBTxmuG9EuSa0tWSw1YZcjP2XZNAf3xP0cG
         c1heVIyFOdfVV13lURHE8Ek3cAg5mMaHKi+LbVXlktyaQUm8p/oBL1WtVPdMBAOI6MtX
         64KcqJnM2Hwyw6xj6XJPH4ilICNYVsg0sA2AaVopEUjqZ18MXp8i7wmxTpd7VHClYGVr
         dc6sDMTPZC5rlo1PZg77yoWmooI1tCpcua1jJ9nLLS81c6weu+M0PDHU2A/yp6ZcvcNi
         UYRg==
X-Forwarded-Encrypted: i=1; AL+hErEXpZ6vb2C7EvSX7a93HO8UIYbNgDqgwfoMW1Db3L2rJ8CgbKLpb7oGscxMd+nx8u/ACMOWfLkECCr0cYE9xptN@lists.infradead.org
X-Gm-Message-State: AB4q+uGUd/i0cMnmFha7x6YCgb1nwsYhhM0aaf3UgxBIS9NOMkIh85TI
	DHmuaYbGCNeH1HoeCt1nLU74jN0EgA/Rxm/sVdK0+xIMvTwrAhhtjET9PasFY21MI/Q=
X-Gm-Gg: AZFdTZfoc0n16b6ag76/FwuTQQmKewx4BkEsRbBg2Por9ktNwJ0vfsIyaxFPfrJj02Z
	Hj7u7klQSE6FvQsZ6jlPm1V/ULSBDI2oXHM6BZoiphtl4pylKcrNMCwPY6kO+EIRbwtADAAURa6
	R+Jv5NdGwMODVZHW+waVYSkTaxGyckfp5DAuu6mJrLY+gjC68WwUmQTRcjHeMExuWXrWCNSQ9y5
	2/hCI8tbUaBCf54KJkAvTJ6OBKL3lwx76jo+G8R1vstMTnkc5R7PjS216yWrM8vHttn6AWFRb9j
	eN5BuKsuptVj//ZSTOODdetBZPUfEQpNdEDwdNWLeHeAprLqA40wgnUIYsKLJNSCCQUCNTOzCMH
	ndSdnwIY63tfs4X7Tv8tH0zyQSjs9MMMh01iTMtkNVeWCwoUcbdTiCmjJGiL96evVET6iEnzJ8s
	gpAGXBB+Hmgi14piUxeeDJVE4vdulp08hnt9f13pHGXzYGiCsn/kO68lsg9rhyENV8ZfrAqQmYZ
	SQn3JScaHR/EIm94Jc7y0AYdzDF0F3n/8ONUemX2Km+Es6qv1a9efCIu46susq/g7ndXj7EJOQL
	P0UBcj2Dn7t+GwLyKsqX2EgmupblzL1Y6/+x0OA1lOGc1NYTRXGnYqEyVi6Xe7O1MbX26kovrgU
	aC4chfGccW/+EBujMkLb8pxQ5pLQcJymX/ASA300=
X-Received: by 2002:a05:6402:c4c9:10b0:6c3:5e28:16c0 with SMTP id 4fb4d7f45d1cf-6c7f77a680bmr944668a12.1.1797339449738;
        Tue, 15 Dec 2026 04:57:29 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650f89sm617405a12.12.2026.12.15.04.57.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:57:28 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH v4 0/7] thermal/drivers/samsung: acpm-tmu: fix IRQ storm
 and tune GS101 DT
Date: Tue, 15 Dec 2026 12:57:25 +0000
Message-Id: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIADU5IWsC/33Ry2rDMBAF0F8JXneK3rJCKf2P0oUkjxJB/IikO
 C0h/17Z2ST0sRyBDnfuXJqMKWJutptLk3COOY5DHcTTpvF7O+wQYlfnhhGmKGUanADrpx5Kf4K
 YjpDLmHroPAnWOYm81U39OyUM8XN13z9uc8LjqfLl9tg4mxH82PexbDfOoELJhJLeKE1dIERxK
 oig1oQ2dJJpHYyjC91jznbNtd28rLEYFUusXaaEgk+xRG8PUFKcMswCKLQcTQhaSmbo2yEONo3
 PY9q9/suVPaa+OrngBOdY056GDlM4jGeYaVU9c1Io55hx/kFdFt7HpZivtdeZrhvf8Brx9wqrS
 YApSbhBZLyTd+ZKzuyeEX8xrDKKioDc1AY9/mD4PfPXQWdeGR+0ZW3bUe3dA3O9Xr8BmfBDdTo
 CAAA=
X-Change-ID: 20261127-b4-acpm-tmu-irq-storm-dc0fabb5e387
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
X-CRM114-CacheID: sfid-20261215_045732_363185_61A48C4D 
X-CRM114-Status: GOOD (  23.48  )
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

Hi,

On GS101, the acpm-tmu driver wakes the thermal core in a storm of
interrupts whenever a CPU thermal zone is inside its trip window or at
or above its hot trip: on Pixel 6 on next-20261208 with 115 °C critical
trips, all-core load under step_wise sees 1555-10789 TMU interrupts in
60 s (up to ~180/s, sitting at 94-97 °C with 13-67 hot-trip hits), and
8 s dual-X1 load under power_allocator sees 208-1304 interrupts (up to
162/s). At the same time, the default 250 ms polling delay and lack of
sustainable-power keep power_allocator throttled at 851-984 MHz.

This series stops the comparator IRQ storm, adds trip-relative
.get_trend() so step_wise stays at ~90 °C without relying on the storm,
exposes the core polling state so acpm-tmu does not duplicate DT
parsing, and tunes the GS101 CPU thermal zones in gs101-tmu.dtsi. With
this series, Pixel 6 peaks at 91-99 °C under load (settling at 88-91 °C
with 0 hot hits) and 4-11 TMU interrupts per run:

- Poll CPU zones every 10 ms while throttling, add sustainable-power,
  and align switch-on and little-mitigate with the vendor DT (patch 1).
- Add the ACPM TMU set_hysteresis op, which the storm fix uses
  (patch 2).
- Expose thermal_zone_is_polled() (asserting @tz->lock) and record
  tz->prev_polled in thermal_zone_device_init() and
  thermal_zone_set_trips() so .set_trips() runs on polling transitions
  even if [low, high] is unchanged (patch 3).
- Report trip-relative trend in acpm-tmu (.get_trend(), returning
  THERMAL_TREND_STABLE at equality) so step_wise does not depend on the
  interrupt storm (patch 4, Fixes: 50a2c5d4062a).
- Collect the pending bits of all probes of a sensor group (patch 5).
- Stop the interrupt storm using slot 0 alone with unified INTEN,
  threshold and hysteresis rollback on IPC failure and a post-clear
  check for unpolled zones (patch 6, Fixes: 50a2c5d4062a).
- Keep the lower bound of the trip window working via FALL[0] while a
  zone is not polled (patch 7, Fixes: 50a2c5d4062a).

Merging across maintainer trees:
- Patch 1 via the Samsung SoC DT tree (stacks on "arm64: dts: exynos:
  gs101: raise critical trips"; no build dependency on patches 2-7).
- Patches 2-7 together via the thermal tree (with an Ack on patch 2
  from the Samsung/ACPM maintainers, or patch 2 via an immutable
  branch). Patch 4 depends on "thermal: gov_step_wise: avoid cur_state
  underflow"; patch 6 depends on patches 2, 3, 4 and 5; patch 7
  completes patch 6 for unpolled zones.
Patches with Fixes: carry Cc: stable+noautosel@kernel.org because they
depend on new ACPM/thermal helpers and unmerged prerequisites.

Prerequisites (sent separately):
- arm64: dts: exynos: gs101: raise critical trips (v4)
  https://lore.kernel.org/r/20261214-b4-gs101-critical-trips-v4-1-83e9ff755291@linaro.org
- thermal: gov_step_wise: avoid cur_state underflow
  https://lore.kernel.org/r/20261214-b4-thermal-step-wise-underflow-v1-1-c2b546bb29bc@linaro.org

This series is based on next-20261211 (which includes
"thermal/drivers/samsung/acpm-tmu: Fix spurious CPU throttling") plus
the two prerequisites above.

Measurements on Pixel 6 (Oriole):
Columns are TMU interrupts, peak temperature of cpucl2-thermal and busy
loop throughput on the two Cortex-X1 cores (M iter/s). Unless noted as
next-20261123/next-20261202 (earlier v2-v4 sweeps), runs below were
collected on next-20261208 (non-debug kernel):

Both Cortex-X1 cores loaded for 8 s:

  step_wise:
    base (next-20261208)      104-154  100-101 °C*  1.07-1.17
    + critical 115 °C         133-195  101 °C       1.08-1.16
    + .get_trend() (250 ms)   56-123   98-99 °C     1.01-1.11
    + storm/fall (250 ms DT)  2-21     94-100 °C    0.98-1.09
    Full Series (10 ms DT)    4        92-95 °C     0.97-1.08

  power_allocator:
    + critical 115 °C         214-464  83-90 °C     0.27-0.32
    + .get_trend() (250 ms)   208-1304 84-91 °C     0.27-0.52
    + storm/fall (250 ms DT)  28       80-82 °C     0.44
    Full Series (10 ms DT)    4        91-92 °C     0.88-0.90

* One base run stopped early at the 101 °C safety limit (105 °C critical).

All eight cores loaded for 60 s:

  step_wise:
    base (next-20261208)      4259 IRQs, stopped 101 °C at 30.1 s (18 hot)
    + critical 115 °C         1555-10789 102-103 °C 0.76 (steady 94-97)
    + .get_trend() (250 ms)   75-252   95-97 °C   0.61-0.65 (steady 89-91)
    + storm/fall (250 ms DT)  35-65    100-101 °C 0.59-0.63 (steady 89-91)
    Full Series (10 ms DT)    5-11     92-99 °C   0.57-0.61 (0 hot hits)
  power_allocator:
    Full Series (10 ms DT)    5        91-92 °C   0.55-0.57 (steady 88-91)

First 105-120 s after boot (non-debug): 31-77 TMU interrupts before the
storm fix, 6 with storm/fall on 250 ms DT, 19 on full series (10 ms DT).

On KASAN+lockdep (next-20261208 with pending gs101-ufs-phy-oob fixes;
max77759-wait-v3 is already in next-20261208, debug_locks: 1, splats=0):
- Boot TMU interrupts dropped from 2313 (with .get_trend()) to 124.
- Dual-X1 8 s (step_wise): 4-5 IRQs, 92 °C (94 °C trace), cdev_update
  transitions 225/510 and 236/497, 0.95-1.01 M iter/s.
- All-core 60 s (step_wise): 5 IRQs, 91 °C (100 °C initial trace spike,
  steady 89-91 °C), cdev_update transitions 791/3428, 0.54/0.56/0.41 M
  iter/s.
- Dual-X1 8 s (power_allocator): 4 IRQs, 91 °C (93 °C trace), 0.87.
- Live thermal core prev_polled check + unpolled FALL[0] pulses (hot
  69 °C, passive 88/92 °C): raising passive above [low, high] without
  changing the window re-invoked .set_trips(), armed FALL[0], and caught
  cooldown below 64 °C; 3 of 3 unpolled pulses updated 63 <-> 69-71 °C.
- User-space netlink thresholds (52.5 & 55 °C, CONFIG_THERMAL_NETLINK=y
  on non-debug): 3 of 3 cool-downs delivered THRESHOLD_DOWN (52 °C).
- Error paths: 6144 pass/fail firmware IPC combinations (both
  fail-before-apply and fail-after-apply/-ETIME) + prev_polled model
  verified in a host-side test harness.

Earlier v2-v4 sweeps on next-20261123/next-20261202 additionally checked
DT polling delays (250/50/20/10 ms; see patch 1) and 3 cycles of s2idle.
Not tested: suspend to RAM (deep), Pixel 6 Pro (Raven), and a parked
FALL[0] with probes colder than 10 °C (firmware floors at 10 °C).
Known limitation: while a zone sits at its hot trip, the TMU still
raises about 100 interrupts per second; they no longer wake the thermal
core on a polled zone.

Cheers
Andre'

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Changes in v4:
- Split the standalone emergency fixes ("arm64: dts: exynos: gs101:
  raise critical trips" and "thermal: gov_step_wise: avoid cur_state
  underflow") out into separate submissions, and drop Cc: stable from
  this series.
- New patch 3 ("thermal: core: track polling state and expose
  thermal_zone_is_polled()"): expose thermal_zone_is_polled() (with
  @tz->lock asserted and a !CONFIG_THERMAL stub) and track
  tz->prev_polled (initialized to !!tz->polling_delay_jiffies) in
  thermal_zone_set_trips() instead of parsing /thermal-zones delays from
  DT in acpm-tmu.
- Patch 4 (was v3 patch 7, "add .get_trend()"): moved ahead of the storm
  fix and updated to return THERMAL_TREND_STABLE when sensor->temp ==
  trip->temperature to avoid flapping the cooling state on every poll.
  (Thanks Alexey Klimov and Sashiko AI review.)
- Patches 6-7 (were v3 patches 5-6): clear INTEN first when disabling
  interrupts, unify rollback in acpm_tmu_restore_hw_state() (including
  clearing INTEN before restoring a disabled state's thresholds if an
  enabling set_interrupt_enable() fails after firmware applied it),
  gate acpm_tmu_handle_irq() on has_hw_state and hw.inten, check
  !thermal_zone_is_polled(tz), and read temp after clear_tz_irq() under
  one sensor->lock acquisition.
- Rebase onto next-20261211 (which now includes
  "thermal/drivers/samsung/acpm-tmu: Fix spurious CPU throttling";
  all touched thermal/ACPM/DT files are identical to next-20261208).
- Re-verify measurements, prev_polled transitions, FALL[0] pulses, and
  netlink thresholds on Pixel 6 on next-20261208.
- Link to v3: https://lore.kernel.org/r/20261207-b4-acpm-tmu-irq-storm-v3-0-cf7a288d17cb@linaro.org

Changes in v3:
- New patch 6: use FALL[0] for the lower bound of the trip window
  while no passive trip can be crossed, and tell the thermal core only
  once the zone itself is at or below it. Without it, a trip that is
  moved below the lowest passive trip stays crossed after the zone
  cools down. It also keeps struct acpm_tmu_sensor::enabled away from
  the comment about the thermal zone lock. Both were reported by the
  Sashiko AI review.
- Patch 5: no code change; name what the thermal core misses while a
  zone is not polled.
- .get_trend() is patch 7 now, rebased onto patch 6.
- Patch 6 carries the Fixes: tag of patch 5, so that stable takes both.
- Patches 3-6: Cc stable, as patch 5 needs patches 3 and 4 (without
  patch 4 it builds, but every interrupt still wakes the thermal core).
- Patch 1 and cover letter: start with the thermal shutdown that led
  to this series.
- Cover letter: move the merging notes and the prerequisites before
  the measurements.
- Link to v2: https://lore.kernel.org/r/20261204-b4-acpm-tmu-irq-storm-v2-0-614fe39140ce@linaro.org

Changes in v2:
- Rebase onto next-20261202 and update the prerequisites.
- Split the driver fix (v1 patch 4) into three: OR the pending bits
  (patch 4), fix the storm (patch 5), add .get_trend() (now patch 7),
  with tightened comments and no functional change to the combined
  code. Each state was measured on its own (before/after numbers now
  in patches 5 and 7).
- Patch 5: the TMU raises an interrupt once per threshold crossing of
  each probe, not for as long as a probe is beyond a threshold; correct
  the commit message and two comments accordingly.
- Patch 5: state that the BIT(8) interrupts at the hot trip remain, and
  that user-space thresholds below the current temperature rely on
  polling.
- Patch 2: say that power_allocator recomputes its power budget on
  every zone update instead of claiming that its control loop runs at
  the polling period; give the heating rate per sensor reading instead
  of "within 8 ms".
- Refer to the other patches of this series by subject instead of by
  number in commit messages, as the patches go through different trees.
- Link to v1: https://lore.kernel.org/r/20261201-b4-acpm-tmu-irq-storm-v1-0-265039ee23d5@linaro.org

---
André Draszik (7):
      arm64: dts: exynos: gs101: tune CPU thermal zones
      firmware: samsung: acpm: add TMU set_hysteresis op
      thermal: core: track polling state and expose thermal_zone_is_polled()
      thermal/drivers/samsung: acpm-tmu: add .get_trend()
      thermal/drivers/samsung: acpm-tmu: OR pending bits
      thermal/drivers/samsung: acpm-tmu: fix IRQ storm
      thermal/drivers/samsung: acpm-tmu: honour low if unpolled

 arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi   |  17 +-
 drivers/firmware/samsung/exynos-acpm-tmu.c         |  29 +-
 drivers/firmware/samsung/exynos-acpm-tmu.h         |   3 +
 drivers/firmware/samsung/exynos-acpm.c             |   1 +
 drivers/thermal/samsung/acpm-tmu.c                 | 382 ++++++++++++++++++---
 drivers/thermal/thermal_core.c                     |  21 ++
 drivers/thermal/thermal_core.h                     |   2 +
 drivers/thermal/thermal_trip.c                     |   7 +-
 .../linux/firmware/samsung/exynos-acpm-protocol.h  |   3 +
 include/linux/thermal.h                            |   3 +
 10 files changed, 401 insertions(+), 67 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261127-b4-acpm-tmu-irq-storm-dc0fabb5e387
prerequisite-message-id: <20261214-b4-gs101-critical-trips-v4-1-83e9ff755291@linaro.org>
prerequisite-patch-id: aeeb0fa4c441f01ab11df02ef05685085f8093d3
prerequisite-message-id: <20261214-b4-thermal-step-wise-underflow-v1-1-c2b546bb29bc@linaro.org>
prerequisite-patch-id: 2bb50a521fee4e95155076b8a16667b6a4ce5d33

Best regards,
-- 
André Draszik <andre.draszik@linaro.org>


