Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73C6D606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 22:34:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pkk587kb;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=oLlNbaoR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Ul2GArQXvS2s9opvMGNVgWySNcXa1kkxmnpsGd362XQ=; b=pkk587kbbXw8E9Img4HmyNjnnP
	nD6RpHPsDma895E79FJkh3MNOOSGMeTpxoLzlnWAtYOULV+S3QFc9KROfgMZGWPE3+v2oMs+lD0Ns
	5BrDvt3t+UpF2E0a+IGs4WcvmJiqvx0U3QuTXRurNrgQ5sK+vaAsev4Zsau40b6h0B0/MuOpuWSQK
	4b+Mdkx9HXVSQ5ISsO1Z4fTg0tK5GChJZ28/oyStiemnjQVBzohR8a0cm5yfKjBe5D6RhKZUZ/O3e
	Al7EJG5yv8cQiq0Z3uhcdhe0qT48vJgNu+nzxICspW6eJjNSkOucseBe+hjltKguM/RU9B2rAK5XW
	DmfRaNTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeK38-00000000bvt-0tQh;
	Thu, 17 Dec 2026 22:34:10 +0000
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeK35-00000000bub-1Zjy
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 22:34:08 +0000
Received: by mail-ej1-x635.google.com with SMTP id a640c23a62f3a-c56bf0629c1so14218766b.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 14:34:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546846; x=1798151646; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Ul2GArQXvS2s9opvMGNVgWySNcXa1kkxmnpsGd362XQ=;
        b=oLlNbaoRhCPIuZrMl/wAn2MOMUczNUqmU8MGuQrBXLwuB5ZqLWk/rqFT2MgQ5ToWgy
         jQuS36uJdwxTyPvlKhG3YO84wtJyjjLqrqPdPPG6FMM1tKIDkgjhHBqzR0jTYri6/lri
         M6d+EQP1VMRm/TKws9KdbsQTZyrC9QKiwwoaOveNRi3IeD3rfzzWiMtxmlhTrmggr8Ui
         n+VO0y8WpCGt7wjFyLQt4GN2tSUAFh4rpfWVvdAjOGlXGGIoeNlzAaJ9k7+TxtEJtVyc
         jUE8x+1RbIYYnD+gm+OpkyTpGBphBoRWEFbJIJkM7lNQVek8NRr9r5+wLlYOj1SMAClq
         SysA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546846; x=1798151646;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ul2GArQXvS2s9opvMGNVgWySNcXa1kkxmnpsGd362XQ=;
        b=FQZS/DiRbl3ya9/V3jHImHNfHlGSyIwpm9fXrzKp9IPSFgVgplpeOlGmdUgZpC8wnW
         S4kTAG1LTI0r/ozOl+PgZbhstSrZl1wOdzcZybWJTrZn8gBwGGEXuUzw2q4ulUKgqB49
         vkBBNF+VWiyyPARnGY7uFd0yZjeZkmUQi1VTX2D9ScXVZerGwdHXi2Kgg56R5/8mtgtk
         xa1Iv9wdOH/sHOWMHKULXIykPx0zo2oPkqflDsyBDph30Tr9z6O7+0ItFaD5/v93M3f7
         3mpPoLR+22UCjtKxFpsV1PFWvSCdH5y+KeJ886MU+QCKylVQ9azWyI8Ad98HAisbkZI3
         qXWA==
X-Forwarded-Encrypted: i=1; AL+hErGPRr1FH8luB74d1Ks1dxUkI63RyiVX7kKDxFgIO/xdFw+Hy57a1QCTLLs1zSEKmznAEeAUMmc4mEed9jDd+JiO@lists.infradead.org
X-Gm-Message-State: AB4q+uGzHLAaBvbrwf7CwzUsbxIcmBOgicykVpg19wx0sr5gG0mack1Y
	okAZ/NhoI2DQsAgfHJXunm8rKM7z405ca2T5l/B9Ejc2EAPZGLgsaeDCMxBx0e4atlc/OR7Bjw6
	E6Nfvz/M=
X-Gm-Gg: AZFdTZez/Xo0cdb8/OhdhFLEwoe1kJGo6UigDrvcZruq7UpM5iT+MYSd0P7fZee/P3k
	Mxw3uzS10vrAYzahNgt0tAYYSVjek2MOpB4wQjI8EzQRVlpynBaCb03mYswcf3heBPIwRwTEBNm
	jWljuY19QgN6VcFLEXtTbC6zBh5IqpwnHSPDhx+c3qcJmz2kjXMpJRkgXTfHh0cFR5/uPGLmxk0
	qszRrBHYUFnNiC2nToYyBfLa5X0Y3Mll+FRQB/C+aVUYqzEbyWwaBB2bLkTfjNgWiAnX1i8q1qR
	LyxMcnyJzHfbwqNPdW7DNlSXm1mjeUkihvD3Tk191wH0qyPlgqbQlL97LX07RNqqLdH6pRiZAqb
	nUXopPQzDG5hu7STTgt6gybRiGGZP72VIdaHIclk51tJtokw+pcnSID0lh72Hcnm49GTgTJTFWQ
	r7F/ASvuf1AqyFCDkiS9RvK7P5i1wE2uBuPC1RtdI+BarPIuBWDb411ETTDs92WfEHmEdoxfdB9
	49LMRal/xpbqDbt/n4l3K9dX7nFXyiGLA5JdQ5C8AuVUUYBnwZQs8OXTSVp3hcigvfSvU1CZVU5
	oXBnwuRKlHnUxve9V0xiUAU9Z3Vjw7o/AzFOs1hUDe8A2teSj6sQig+XdDquk1AbYcQNjzJjtAZ
	sCbOt50K2oJDhTfVcJyazVjFpbZg5c/TlwrjFzJE=
X-Received: by 2002:a17:907:1c85:b0:c2e:7fe7:2898 with SMTP id a640c23a62f3a-c56a36db35amr244945766b.12.1797546845602;
        Thu, 17 Dec 2026 14:34:05 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:05 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH v2 00/18] iio: adc: add Samsung S2MPG10/S2MPG11 power meter
Date: Thu, 17 Dec 2026 22:34:01 +0000
Message-Id: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAFljJGsC/1XMQQ7CIBCF4as0sxYDU0vVlfcwXWChdBILBAypa
 bi72Lhx+b/kfRskE8kkuDYbRJMpkXc18NDAOCtnDSNdG5CjFMhblnAJVqzM67AwbOuOkl8U76B
 eQjQTrTt3H2rPlF4+vnc9i+/6g0T3D2XBODsZPGv56PtRTbcnORX90UcLQynlAxdGR8SpAAAA
X-Change-ID: 20261203-s2mpg1x-odpm-232022609a05
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Joshua Crofts <crofts@kernel.org>, Juan Yescas <jyescas@google.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_143407_475510_F0073D18 
X-CRM114-Status: GOOD (  19.57  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Samsung S2MPG10 and S2MPG11 PMICs, used on Google Pixel 6 (oriole)
and Pixel 6 Pro (raven), contain an on-chip power meter. Each PMIC
measures the power or current of up to eight of its buck converter and
LDO outputs, and of three external rails sensed across shunt resistors,
using a multiplexed 12-bit ADC, and accumulates the power samples.

This series adds DT bindings, an IIO driver, and Pixel DT support for
the power meters, providing:
  * single-shot power and current readings for all regulator outputs
    and the external rails described in DT, the voltage of the external
    rails, and the battery voltage;
  * a triggered buffer with up to eight inputs and the accumulated
    energy of each buffered rail;
  * hwmon support through iio-hwmon nodes in the Pixel DT.

Some behaviour is not covered by the datasheets and was measured on
oriole and raven; the driver patches have the details:
  * The PMIC sample clocks are several percent off nominal (between
    -5.9 % and +7.7 % on the six PMICs of two oriole and one raven), so
    the energy uses the sample counter and the time between accumulator
    snapshots instead of the nominal sample period.
  * External rails read differently when only one external channel is
    enabled, so all three are enabled whenever one is measured.
  * The datasheets only give the maximum measurable shunt voltage as at
    least 30 mV. The driver uses a 32.5 mV full scale, as the downstream
    driver does; measurements against the battery fuel gauge favour at
    least that.
  * On S2MPG10, the downstream driver adds 28 (saturated at 127) to an
    undocumented 8-bit signed delta-sigma offset trim across registers
    0xee[5:0] and 0xf1[7:6]; on oriole and raven each step shifts
    non-zero external shunt current by about 1 LSB without affecting
    voltages or internal rails. The driver applies the same offset on
    probe and restores the original value on unbind and shutdown.

lm-sensors shows the power, current and voltage of a rail with the
rail's label and their units. A sensors.conf can name them differently
where wanted, e.g.:

  chip "iio_hwmon_s2mpg10-*"
      label in1    "vsys_pwr_modem voltage"
      label curr7  "vsys_pwr_modem current"
      label power7 "vsys_pwr_modem power"

Merging and dependencies:
  * Patches 1-3 are the DT bindings. The MFD bindings in patches 2 and 3
    reference the meter binding from patch 1.
  * Patch 4 adds compatibles to the MFD meter cells. Until the DT has
    the power-monitor nodes, the MFD core warns once per PMIC that it
    failed to locate the node; nothing else changes at runtime.
  * Patch 5 adds the IIO ABI documentation and patches 6-14 add the
    driver incrementally (base S2MPG10 single-shot, external shunts,
    DSM trim, sampling frequency, triggered buffer, energy, PM, chip
    info, and S2MPG11). The driver includes the binding header from
    patch 1, binds through the compatibles from patch 4 when present in
    DT, and falls back to platform device IDs on older DTBs.
  * Patches 15-18 describe the meters and hwmon nodes in the Pixel DT
    and need the binding header from patch 1 to build.
  One way to merge this: patches 1-14 through the MFD tree with acks
  from the IIO and DT maintainers (or patches 1-4 through MFD as an
  immutable branch for IIO), and patches 15-18 through the Samsung SoC
  tree once the bindings are in linux-next.

Runtime prerequisites sent separately:
  * A fix for a NULL pointer dereference in iio_read_channel_label(),
    found while testing unbinding with iio-hwmon [1].
  * Two sec-acpm MFD regmap cache fixes: marking METER_CTRL2 volatile
    (without which measurement data can be latched only once) and
    switching the s2mpg1x regmaps to REGCACHE_FLAT_S (so failed ACPM
    writes do not poison the cache) [2].

Tested on oriole and raven: single-shot and buffered capture, energy
against the sampled power at 62.5 to 1000 Hz, accumulator overflow
handling over 20 minutes, device suspend and resume (pm_test=devices)
with an active buffer, driver unbind and rebind with iio-hwmon
consumers, KASAN, kmemleak, lockdep.

Link: https://lore.kernel.org/r/20261209-iio-inkern-label-v2-1-93d6bb75ca0a@linaro.org [1]
Link: https://lore.kernel.org/r/20261217-sec-acpm-fixes-v3-0-4eb28709fbfa@linaro.org [2]
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Changes in v2:
- Split the sec-acpm MFD regmap cache fixes (METER_CTRL2 volatile and
  REGCACHE_FLAT_S) out into a separate MFD fix series [2].
- dt-bindings: iio: adc: samsung,s2mpg10-meter: present channel reg
  values in hex in the binding and header, and explain why no fallback
  compatible is used (Conor).
- Collect Acked-by (Conor) on MFD bindings.
- iio: ABI: also document in_powerY_sampling_frequency_available and
  in_voltageY_sampling_frequency_available (dropped v1 Reviewed-by due
  to the added entries).
- iio: adc: s2mpg10-meter: split the driver into 9 incremental patches
  starting from S2MPG10 single-shot support, shorten commit messages,
  and group/trim includes per patch (Andy).
- iio: adc: s2mpg10-meter: expose sampling_frequency via
  info_mask_separate on all voltage, current, and power channels
  instead of mixing shared_by_all and separate, and report read-only
  min(int_rate, ext_rate) on external power channels (Sashiko).
- iio: adc: s2mpg10-meter: prevent restarting the meter or re-queuing
  delayed work after .shutdown(), clear EXT_CH_EN and remaining enable
  bits on partial errors in s2mpg10_meter_stop(), retry buffered restart
  on transient PM errors, and handle DSM trim restore/re-init across
  hibernation (Sashiko).
- iio: adc: s2mpg10-meter: add a platform_device_id table so the driver
  can still bind and expose internal rails and VBAT when a DTB omits
  the optional power-monitor subnode (Sashiko).
- Link to v1: https://lore.kernel.org/r/20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org

---
André Draszik (18):
      dt-bindings: iio: adc: add samsung,s2mpg10-meter
      dt-bindings: mfd: samsung,s2mpg10-pmic: Add meter
      dt-bindings: mfd: samsung,s2mpg11-pmic: Add meter
      mfd: sec: Add compatibles to s2mpg1x meter cells
      iio: ABI: add power, current, voltage and energy attributes
      iio: adc: add Samsung S2MPG10 power meter driver
      iio: adc: s2mpg10-meter: add external shunt channels
      iio: adc: s2mpg10-meter: apply DSM offset trim workaround
      iio: adc: s2mpg10-meter: add sampling frequency control
      iio: adc: s2mpg10-meter: add triggered buffer support
      iio: adc: s2mpg10-meter: add accumulated energy channels
      iio: adc: s2mpg10-meter: add suspend and resume support
      iio: adc: s2mpg10-meter: add chip info structure
      iio: adc: s2mpg10-meter: add S2MPG11 support
      arm64: dts: exynos: gs101-pixel-common: add power meters
      arm64: dts: exynos: gs101-pixel-common: add s2mpg10 power hwmon
      arm64: dts: exynos: gs101-oriole: add power meter and hwmon
      arm64: dts: exynos: gs101-raven: add power meter and hwmon

 Documentation/ABI/testing/sysfs-bus-iio            |   17 +
 .../bindings/iio/adc/samsung,s2mpg10-meter.yaml    |  124 ++
 .../bindings/mfd/samsung,s2mpg10-pmic.yaml         |   29 +
 .../bindings/mfd/samsung,s2mpg11-pmic.yaml         |   29 +
 MAINTAINERS                                        |    3 +
 arch/arm64/boot/dts/exynos/google/gs101-oriole.dts |   51 +
 .../boot/dts/exynos/google/gs101-pixel-common.dtsi |  342 ++++
 arch/arm64/boot/dts/exynos/google/gs101-raven.dts  |   38 +
 drivers/iio/adc/Kconfig                            |   13 +
 drivers/iio/adc/Makefile                           |    1 +
 drivers/iio/adc/s2mpg10-meter.c                    | 1940 ++++++++++++++++++++
 drivers/mfd/sec-common.c                           |    4 +-
 .../dt-bindings/iio/adc/samsung,s2mpg10-meter.h    |   74 +
 13 files changed, 2663 insertions(+), 2 deletions(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261203-s2mpg1x-odpm-232022609a05

Best regards,
--  
André Draszik <andre.draszik@linaro.org>


