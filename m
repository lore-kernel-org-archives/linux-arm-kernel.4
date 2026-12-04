Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A238C606A681
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 10:09:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LxE/wa+t;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qvdlVcUN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=RGVqplUZjyLgpQaKMDlwTkul8I3uNDCwPMCacNQbqyI=; b=LxE/wa+tF/IqrEkYNDyDYUpRKU
	apDj2PTARTECIJR/t+23OSE+GUb2PjvqxAptyemxYjFW6an9HcBCrtZu6kP9jmKVqbTVrp/nVfRxG
	8VeMirG1BQGOIpQrk6t5KOeFfSnj6YqMLlpiwnyYWFEMrci47+/jdXD6YYquuSmsXWq10h1uSdMNb
	x34EcCK6yQqhmO+FuRj9ytE21IPk6oeVo/Z04s/TTcz7yuW/fqtNzf/dhBa7BR0Oo5gzsswyqBVbt
	wuwoV35fAPJAI9/Hv886bvuF4Y6sbCPb5TdH43j8iIcfkav8bjNlb+AhjB/GGlzGFZrxxNted8e0f
	i+fgp2Fg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQAY-0000000HTNq-159H;
	Fri, 04 Dec 2026 10:05:34 +0000
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQAR-0000000HTKL-2eUX
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 10:05:32 +0000
Received: by mail-ej1-x629.google.com with SMTP id a640c23a62f3a-c521de65d01so130915866b.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 02:05:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796378725; x=1796983525; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RGVqplUZjyLgpQaKMDlwTkul8I3uNDCwPMCacNQbqyI=;
        b=qvdlVcUNIQQ0xLEnm66tQrev0eB1gJYl3sstfq9WgItDacuJCmVxhI6bAufiK6dG/y
         /fLnsbfNZHD9ndfAfhyNeT7VKiMPsZFsV+PrS2VnOo6fpIFHdh/D4SyIBhQqrMx3sJHK
         +z7aguDnJlaOQQsmx9EP317JFpxYBUcrCPm+b/+tAggTgug0mGGza+brhXgyhQEc+Oo9
         lCb6lp4QMhS/2BrRVVcrhuAnHHpSPlFTe1x9aUDt2oAdFFU92mQR/wSDSuWVrvG04omz
         lPeCxP+uksdutHWoCQQmVbxC2E6V/q4s1t2y56spdePRscV8UEG76WauPkvWowh5NVl8
         N+cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378725; x=1796983525;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RGVqplUZjyLgpQaKMDlwTkul8I3uNDCwPMCacNQbqyI=;
        b=bzvBRKy/HRX7nzykiCYmQP2H3HTCO+Oc1xxM0WYXDRv4ZMEb6IuIDAJ+20JdIJ4L/z
         rP3BYu6couv42CDBmgiPawQXvV1zdMdx7F8BidTUclBHOPfRMahgJC+H0s67mFW5komP
         KD69LOM3iG67YPxkkL5ue7YWiSIe/tQ69vXp1hAiRDw8ViZ6Ox8u9tnFxKWGMOzDNGDe
         /B7Dp8qP7kZwz4s8GTsc1GjkxUXUrfOtnmeaXKEM+xTI1sK37e7SHKG2YzrSP4sMIYfs
         plJG6DvfvTeiHmKkrYVrstGeSknuAdzqa91x+aNZY3Ib+m7/c+ygj4bEnQOtK9ohXMJW
         UJUg==
X-Forwarded-Encrypted: i=1; AL+hErHBnivCcWXOHuUIvKV4lx0ttIZ8H6ZeywjHaCQz1uTdL/pTWcqEuyDcQHw/iRMetyq86u4S7wt7iMA7s6VDywJM@lists.infradead.org
X-Gm-Message-State: APuU4Z+VFGXurGEx9842RE5CIEgHxBP2XgEIKad76pCgN2EQlW8on8+/
	gUOTfQSsPpBoEHQ8nzweBqgmoX4MD+7g7ENuwvYUKd0SBAZy/7/XaQASZamJ0IMlPqg=
X-Gm-Gg: AZFdTZf0xgQlbBHekDcXwyZGLKMDoltFDySd6nPd61Cdw+Qy30NTE/Cm22gmzlQAMdU
	sg8BvnJdA265BhFNCnlHq+a9m+Qih7TH735Rfidbi9GDTTXJy+a6qSFSmALp+lpNIXekGApI//f
	mG/B8jSCouID8g1Zko8Jo4mEdcBIL8AcN/+Ca+YP9lzBs4Pn43flrWvhbIdmtPVHysouazxwbv3
	SU77gmFgPVgJGgF3Aj3uIjZgJFj5OA5ZC0n/xOEuM1Q0SWRBbrY0xSdlwvIZgQAM1UH+VWEUnEo
	SwIdprEYgQtpcBgiyWLIADTSj5kYqOj5CmJIcuis0uGU0LdnsczmG62Nn9OJwzJP7JIov6uh8f0
	0GkIG/9NkDmDSo5wu+ztJrvXzXUlmItqaaLDwqQrwCE+rVuRiAGo2jj9lzDmGbljwYvrduBZJLI
	ZboUJW8EZmwZd580QZd3Y5Rt+q72Sx6Ij7ZEBNhiwyVg7/smKCf5sv6FnG4qLPAZqiJHHdj9Bgw
	Qfbw4c1sFIbUBxG43yHTtN5jEeuWC+sauzCMVoc+iFbuxCzQEqG2rdnR4CpE75HmW2yyj7m07hI
	sQmtIyqnuzSWTMlOjHmmECurd4mwTFfG+7AIFgI2QmQSm5EeZUEiylB+YuNvmNAFAKaJ/FgKCNk
	aBri46IyqlxnXRkUNzA==
X-Received: by 2002:a17:906:c109:b0:c52:4eb6:3a7b with SMTP id a640c23a62f3a-c52624d33camr92277966b.24.1796378725367;
        Fri, 04 Dec 2026 02:05:25 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b42be89sm96229666b.59.2026.12.04.02.05.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:05:24 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH v2 0/6] thermal/drivers/samsung: acpm-tmu: fix IRQ storm
 and tune GS101 DT
Date: Fri, 04 Dec 2026 10:05:22 +0000
Message-Id: <20261204-b4-acpm-tmu-irq-storm-v2-0-614fe39140ce@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAGKQEmsC/3WPy26DMBBFfwV53UF+xBijqMp/VFkYewiWME5sB
 7WK+PcC6bbLO9Kce+6LZEweM+mqF0m4+OzjvAX+URE7mvmG4N2WCae8YYwr6E9g7D1ACU/w6QG
 5xBTAWTqYvpcoWkW233vCwX8f3K/rOyd8PDd8eR9JbzKCjSH40lVKa+e0aKQUrOVukEpR51ANo
 nX6ZFshlBuUNDs6YM7m8Oqq85+WZEpoqWvOdMtYAwzsmHwu3sz1FHGc8GJSqLe6T7LrjH7X/jl
 WL+zwOUicsn8GLgwo8EZSoRG5cPIy+dmkWMd0I9d1XX8B1z3tc0oBAAA=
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
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_020529_108429_DAE1CCC1 
X-CRM114-Status: GOOD (  23.54  )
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

Hi,

The acpm-tmu driver wakes the thermal core in a storm of interrupts
whenever a GS101 CPU thermal zone is inside its trip window or at its
hot trip: on Pixel 6 that is up to 330 interrupts per second while
power_allocator throttles the two Cortex-X1 cores. This series stops
the storm and adjusts the thermal zones in gs101-tmu.dtsi.

- Raise the critical trips from 105 °C to 115 °C; today a loaded phone
  comes within 3 K of an emergency shutdown.
- Poll the CPU zones every 10 ms while throttling, give them
  sustainable-power, and align switch-on and little-mitigate with the
  vendor DT.
- Add the ACPM TMU set_hysteresis op, which the storm fix needs.
- Collect the pending bits of all probes of a sensor group, stop the
  interrupt storm, and report the trend of a zone relative to its trip
  so that step_wise does not depend on the storm (three patches).

Pixel 6, non-debug kernel. Columns are TMU interrupts, peak temperature
of the big cluster zone and the throughput of a busy loop on the two
Cortex-X1 cores in million iterations per second. "base" is
next-20261123 with the prerequisite below applied, as ranges over
several boots ("patches 1-2" and "patches 3-6" are from a single boot
each).

Both Cortex-X1 cores loaded for 8 s:

                 step_wise                   power_allocator
  base           49-694  99-100 °C 1.02-1.23 0-2650  58-85 °C 0.23-0.72
  patches 1-2    187-223 99-100 °C 1.14-1.22 125-142 88 °C    1.05
  patches 3-6    3-5     96-99 °C  1.07-1.18 28      81-83 °C 0.49-0.52
  patches 1,3-6  2-6     96-99 °C  1.01-1.12 29-30   81-89 °C 0.48-0.52
  patches 1-6    3-4     93-95 °C  1.08-1.18 4-6     89-91 °C 1.03-1.14

(In one base power_allocator run the big cluster stayed at 500 MHz and
58 °C for all 8 s, below the 80 °C switch-on trip, with 0 interrupts.)

First 110 s after boot: 91 TMU interrupts on base, 7 with patches
1,3-6.

All eight cores loaded for 60 s, step_wise:

  base           101-102 °C within 22 s; the test stops the load there
  patches 1-2    598-793 99 °C      0.84-0.89
  patches 3-6    8       98 °C      0.81 (run 0); 101-102 °C in 0.9 s*
  patches 1,3-6  11-75   100-101 °C 0.68-0.74
  patches 1-6    5       91-93 °C   0.70-0.79

* Two warm back-to-back runs stopped at the 101 °C safety limit (32
  and 30 interrupts), 3 K below the unpatched 105 °C critical trip.

All eight cores loaded for 60 s, power_allocator:

  base           165**   75 °C    0.46
  patches 1-2    44      92 °C    0.75
  patches 3-6    272     82 °C    0.44
  patches 1,3-6  368     84 °C    0.42
  patches 1-6    4-5     91-92 °C 0.69-0.77

** Single base run: the big cluster stayed at 984 MHz (<=75 °C, below
   the 80 °C switch-on trip) for 59.98 s and the mid cluster only hit
   80 °C for ~6 s before staying at 799 MHz (67-71 °C). On patches 3-6
   and 1,3-6, the 272 and 368 interrupts are repeated 80 °C crossings
   without sustainable-power (~4.5-6/s), not a comparator storm.

The vendor kernel polls these zones every 50 ms; 50 ms suffices for
step_wise, but power_allocator oscillates at 50 ms and 20 ms with its
default gains (see patch 2 for numbers).

Merging across maintainer trees:
The series is ordered so that patches 1-2 (DT) and patches 3-6
(firmware + thermal) can be merged in parallel for the same merge
window:

- Patches 1-2 via the Samsung SoC DT tree: no build dependency on
  patches 3-6; gs101-tmu.dtsi is only in linux-next so far, not
  v7.4-rc1. Alone, patches 1-2 match or improve on base across all three
  tables above and saw 35 boot TMU interrupts at 120 s uptime vs 91 at
  110 s and 113 at 62 s on base. The only trade-off while waiting for
  patches 3-6 is noisier moderate load in 70-79 °C as switch-on drops
  to 70 °C: 30 s mid-cluster load peaking at 75 °C saw 91 interrupts and
  259 ms kworker time vs 26 and 7 ms on base.
- Patches 3-6 together via the thermal tree, with an Ack on patch 3 from
  the Samsung/ACPM maintainers or via an immutable branch; patch 5 does
  not build without patch 3. Alone on the unmodified DT, patches 3-6
  stop the storm (3 boot interrupts at 105 s uptime, 0 during 30 s
  mid-cluster load), while power_allocator stays throttled hard until
  patch 2 lands.
- Patches 1,3-6 without patch 2: step_wise is no worse than base with
  the 115 °C critical margin, and power_allocator keeps throttling hard
  until patch 2 lands.
- Patch 6 (.get_trend()) changes step_wise behaviour and can be taken
  or discussed separately, as patches 3-5 do not depend on it; without
  it, step_wise overshoots more once the storm is gone (numbers in
  patch 6).

Prerequisites:
- thermal/drivers/samsung/acpm-tmu: Fix spurious CPU throttling (v3)
  https://lore.kernel.org/r/20261125173959.2198116-1-christian.loehle@arm.com
  Patch 5 builds on its slot 7 handling. It is not in next-20261202.

This series is based on next-20261202. The comparison tables above are
from next-20261123; the acpm-tmu driver, thermal_core.c, the step_wise
and power_allocator governors, the ACPM TMU interface and gs101-tmu.dtsi
are identical in the two. The three driver patches were measured one
after the other in one boot on next-20261202 (non-debug, with patch 1
only in the DT); those numbers are in patches 4-6.

The full v2 series was then verified on Pixel 6 (Oriole) on
next-20261202 with step_wise and power_allocator (8 s dual-X1 and 60 s
all-core loads, plus .set_trip_temp(), .change_mode() and hwmon reads):
- Non-debug kernel: 2-5 TMU interrupts per run, peak big-cluster
  temperature 90-95 °C (0 hot-trip crossings), 1.16-1.21 M iter/s
  (step_wise) and 1.04-1.05 M iter/s (power_allocator) on dual-X1.
- Debug kernel with KASAN and lockdep (debug_locks: 1, zero splats):
  5 TMU interrupts per run, peak big-cluster temperature 91-94 °C
  (0 hot-trip crossings). The debug kernel needs these pending series
  on top:
- usb: typec: tcpm/tcpci_maxim: lockdep, wakeup and vbus regulator
  fixes (v3)
  https://lore.kernel.org/r/20261130-max77759-wait-v3-0-1ee9034dd228@linaro.org
- phy: samsung-ufs: fix gs101 OOB read and use counted config tables
  https://lore.kernel.org/r/20261127-gs101-ufs-phy-oob-v1-0-144b0e04c3a8@linaro.org
Without them, a lockdep report in tcpci_maxim or a KASAN report in the
UFS PHY driver switches lock debugging off during boot. On
next-20261123 the debug kernel also needed "pinctrl: samsung: keep bus
clock enabled", which is in next-20261202.
Not tested: suspend/resume, Pixel 6 Pro (Raven) and probes colder than
about 10 °C.
Known limitation: while a zone sits at its hot trip, the TMU still
raises about 100 interrupts per second (see patch 5); they no longer
wake the thermal core.

Cheers
Andre'

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Changes in v2:
- Rebase onto next-20261202 and update the prerequisites.
- Split the driver fix (v1 patch 4) into three: OR the pending bits
  (patch 4), fix the storm (patch 5), add .get_trend() (patch 6), with
  tightened comments and no functional change to the combined code. Each
  state was measured on its own; patches 4-6 carry their own numbers.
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
André Draszik (6):
      arm64: dts: exynos: gs101: raise critical trips
      arm64: dts: exynos: gs101: tune CPU thermal zones
      firmware: samsung: acpm: add TMU set_hysteresis op
      thermal/drivers/samsung: acpm-tmu: OR pending bits
      thermal/drivers/samsung: acpm-tmu: fix IRQ storm
      thermal/drivers/samsung: acpm-tmu: add .get_trend()

 arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi   |  23 ++--
 drivers/firmware/samsung/exynos-acpm-tmu.c         |  29 ++++-
 drivers/firmware/samsung/exynos-acpm-tmu.h         |   3 +
 drivers/firmware/samsung/exynos-acpm.c             |   1 +
 drivers/thermal/samsung/acpm-tmu.c                 | 133 ++++++++++++++-------
 .../linux/firmware/samsung/exynos-acpm-protocol.h  |   3 +
 6 files changed, 135 insertions(+), 57 deletions(-)
---
base-commit: 799dd936553182df5770dde7f38d94c8337df75a
change-id: 20261127-b4-acpm-tmu-irq-storm-dc0fabb5e387
prerequisite-message-id: <20261125173959.2198116-1-christian.loehle@arm.com>
prerequisite-patch-id: e76cca78612886c74f766e2724c499e67208fcae

Best regards,
-- 
André Draszik <andre.draszik@linaro.org>


