Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 525E9606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 23:44:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=voo8lNyE;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZgzXrwTc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xKGSqiXWt5ysq+PDqKN3OzV258tjwgyF42OfO9pWrEc=; b=voo8lNyEqBSus7Xut4hf8r4JOo
	yIn45x9Zj2yUIEXezESpExm3HpvZznvYv0jlIZcu9WeicD+6Awux9xw2/CQNG1pYqABvjCfzWq4j6
	mZSAZYlr8F9b6D3mLj3MZg3fJT5LjDPga+TjcWwujLDv7NHmDN44ceyzetJS4uzi0xGMP/w4SvFwT
	MbIACjwm4OwHMO8fxSXfJGq+DsAg7HAW4wHvF8uSPgLFdJDiaxktKe97JuUFYZtrinxMvku0HfBdF
	niLsJbGGuyvMSJGwT13y7ujvKQfrkZvI6vJZcMo9QIOXTVNjHBsIyQu2UYYRNwcXuKTxxTYc8XmN7
	KswxJ5zQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcC7-0000000Bqvv-1oGN;
	Tue, 15 Dec 2026 23:44:31 +0000
Received: from mgamail.intel.com ([198.175.65.18])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcBx-0000000Bqsb-0ysL
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 23:44:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797378261; x=1828914261;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=xKGSqiXWt5ysq+PDqKN3OzV258tjwgyF42OfO9pWrEc=;
  b=ZgzXrwTcVCf8V4YKJbKrtoPJXEXBbwm/LHO97J+CppFgZkMHUneuUCVA
   HYZVN1KeD/gPO5crS0Jo3A1vIe9x2OrRGpWX8V5UFI1XRAQk5mjIrn32A
   lQ4U6qzt/lNbboLocFvkxJJ3NI6lZKGxlg4/e2dV7TEDXwWjsts3r5K4q
   ivPkfzzNxEvp7D1GNlA0Wfi7N/+wV3E9M8i+YQpf5lkfMv4O7z5fwGCkb
   dKzwcW6EAtoh7qPp9hFzkWTPHTjtFAdamoh+1OskPy4PdmhVsfKG1xeLf
   9o6hT2mA1qjdfvhAYrutPMkj029hQnHyJ1WsdDnd0pTOIQafefPXmN0UN
   Q==;
X-CSE-ConnectionGUID: PuTeTBctQq24vRrngKX0NQ==
X-CSE-MsgGUID: JPptM9DwSi6RosZxkmZ46A==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6475735"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6475735"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 15:43:47 -0800
X-CSE-ConnectionGUID: yNyxY4UIQZeOScKto7T2eQ==
X-CSE-MsgGUID: McI60CCFTG+Qnki1xy/Uig==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17088354"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.244.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 15:43:43 -0800
Date: Wed, 16 Dec 2026 01:43:40 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: =?iso-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
Cc: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Juan Yescas <jyescas@google.com>, kernel-team@android.com,
	linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	Vincent Guittot <vincent.guittot@linaro.org>
Subject: Re: [PATCH 07/11] iio: adc: add Samsung S2MPG10/S2MPG11 power meter
Message-ID: <ayHQrCAtM1DkzFXJ@ashevche-desk.local>
References: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
 <20261215-s2mpg1x-odpm-v1-7-4e28d6b77caf@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261215-s2mpg1x-odpm-v1-7-4e28d6b77caf@linaro.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_154421_329824_9F3CD018 
X-CRM114-Status: GOOD (  39.26  )
X-Spam-Score: -5.9 (-----)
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 03:44:17PM +0000, André Draszik wrote:
> The Samsung S2MPG10 and S2MPG11 PMICs contain a power meter that
> measures up to eight inputs at a time using a multiplexed 12-bit ADC.
> Inputs are the outputs of the PMIC's buck converters and LDOs, and three
> external rails per PMIC that are sensed across shunt resistors. For each
> slot the PMIC provides the latest current or power sample, and it
> accumulates the power samples.
> 
> Add an IIO driver for the power meter that exposes channels for all
> regulator outputs and for the external rails described in DT:
>   * in_powerY_raw and in_currentY_raw perform a single-shot measurement
>     using slot 0; the meter stays stopped while idle.
>   * in_voltageY_raw reads the voltage on the VSEN_P pin of each
>     external rail described in DT, numbered like that rail, and the
>     battery voltage (in_voltage0_raw). The datasheet gives the VSENP
>     LSB as 5.4 V / 4095 and no VBAT LSB; VBAT uses the same LSB.
>   * Buffered capture supports up to eight inputs selected through the
>     scan elements, with power and current of the same rail mutually
>     exclusive because one slot reports only one of the two.
>   * Energy is exposed only as a scan element, accumulated from the time
>     the buffer is enabled. A delayed work latches the accumulators
>     before the 20-bit sample counter overflows. The sample period for
>     the energy is measured from the sample counter and the time between
>     accumulator snapshots, because the PMIC sample clock can be several
>     percent off nominal: between -5.9 % and +7.7 % on the six PMICs of
>     two oriole and one raven.
>   * A triggered buffer is used because the PMIC has no data-ready
>     interrupt. Buffered timestamps are captured after acquiring the lock
>     and checking that the meter is running, right before the ASYNC_RD
>     latch and bus reads, so they align with the accumulator latch
>     without fsleep or bus-read jitter. A top half such as
>     iio_pollfunc_store_time() is not used for them, because it does not
>     run when a trigger is polled with iio_trigger_poll_nested().
>   * sampling_frequency sets the internal ADC rate for all inputs, and
>     in_currentY_sampling_frequency sets the delta-sigma rate for the
>     external rails. Writes are only allowed while not buffering.
> 
> The datasheets give the bus-voltage resolution as 5.4 V / 4095 and the
> maximum measurable shunt voltage as at least 30 mV, but do not print the
> shunt or external power LSB. Measurements on Pixel 6 (oriole) confirmed
> the 3-bit right shift between the I*V product and the 21-bit power
> register against the battery voltage. For the shunt LSB, the driver uses
> 32.5 mV / 4095 (0.7936508 mA per LSB with a 10 mΩ shunt), about 0.01 %
> above the downstream driver's 0.7935698 mA. On-device measurements
> favour a full scale of at least 32.5 mV: computed with a 30 mV full
> scale, display load steps on the display rail were 0.897 (95 %
> confidence interval 0.866 to 0.930) of the steps measured by the battery
> fuel gauge on oriole, with all three EXT_CH_EN bits set, and 0.875
> (0.848 to 0.904) on Pixel 6 Pro (raven), with two bits set, against
> 0.923 expected for a 32.5 mV full scale. All other PMIC rails together
> changed by less than 0.3 % (oriole) and by 1 to 2 % (raven) of the
> display step. The fuel gauge's accuracy and the shunt tolerance are not
> known.
> 
> The external inputs are not accurate at small currents. The S2MPG10
> datasheet specifies an input-referred shunt offset voltage of up to
> 100 µV RMS (about 13 LSB) and a shunt gain error of up to 3 %, and
> marks these values as based on simulation. With a 10 mΩ shunt, the
> offset alone corresponds to 10 mA.
> 
> On S2MPG10, the factory delta-sigma modulator (DSM) offset trim split
> across S2MPG10_METER_DSM_TRIM_OFFSET[5:0] and
> S2MPG10_METER_BUCK_METER_TRIM3[7:6] sits too low, clipping low external
> shunt currents to zero (measured as -26 at boot on oriole, where each
> step shifts S2MPG10 external shunt current by about 1 LSB while leaving
> voltages and internal rails unchanged). Following the downstream driver,
> add 28 (saturated at 127) to the 8-bit signed trim on probe, and restore
> the original value on unbind and shutdown so rebinding or kexec does not
> apply the shift twice.
> 
> With a single EXT_CH_EN bit set, an external rail reads differently than
> with all three bits set. On oriole and raven, display load steps with a
> single bit set read 0.87 to 0.88 of those with all three bits set, and
> black-screen readings were 285 to 475 mW higher. Against the battery
> fuel gauge, the steps read 3 to 4 % low with all three bits set. With a
> single bit set, three load cycles on raven read between 12 and 25 % low,
> 18 % on average. The driver therefore enables all three external
> channels whenever it measures an external rail. This does not hide the
> other rails: on oriole, a load step of about 5 mA on the WLAN/BT rail
> read 0.90 as much with only that rail's bit set as with all three bits
> set.
> 
> After an increase of the internal sampling rate, the meter reads zero
> for a while, regardless of the previous rate (seen on 7.8125 -> 1000,
> 500 -> 1000 and 125 -> 250 Hz). On 500 -> 1000 Hz, waits of 130 ms and
> 132 ms after setting METER_EN still gave zeros, while waits of 134 ms to
> 146 ms gave none. Writing INT_SAMP_RATE before setting METER_EN does not
> avoid this. The driver therefore waits 2 sample periods after starting
> the meter, plus 140 ms after a rate increase. When an external rail is
> measured, it waits at least 150 ms plus 6 periods of the external
> sampling rate, which covers startup of the external rails and rate
> increases from 7.628125 to 122.05 Hz.
> 
> The power meter is stopped during system suspend if a buffer is active,
> because the driver can not latch the accumulators then, and on system
> shutdown. Energy consumed while suspended is not counted.

Nice, but please, split this most likely AI generated code to a few phases.
Start with bare minimum to support one type of the device (I see there are at
least two supported) and add feature-by-feature in a form of a patch series.

1700 lines is hard to review from scratch.

Also make a commit message readable, and not a Dostoevsky novel.

...

> +#include <dt-bindings/iio/adc/samsung,s2mpg10-meter.h>
> +#include <linux/align.h>
> +#include <linux/array_size.h>
> +#include <linux/bitfield.h>
> +#include <linux/bitops.h>
> +#include <linux/bits.h>
> +#include <linux/build_bug.h>
> +#include <linux/cleanup.h>
> +#include <linux/delay.h>
> +#include <linux/device.h>
> +#include <linux/device-id/of.h>
> +#include <linux/devm-helpers.h>
> +#include <linux/iio/buffer.h>
> +#include <linux/iio/iio.h>
> +#include <linux/iio/trigger_consumer.h>
> +#include <linux/iio/triggered_buffer.h>
> +#include <linux/iio/types.h>
> +#include <linux/interrupt.h>
> +#include <linux/jiffies.h>
> +#include <linux/limits.h>
> +#include <linux/lockdep.h>
> +#include <linux/math64.h>
> +#include <linux/mfd/samsung/s2mpg10.h>
> +#include <linux/mfd/samsung/s2mpg11.h>
> +#include <linux/minmax.h>
> +#include <linux/module.h>
> +#include <linux/mutex.h>
> +#include <linux/platform_device.h>
> +#include <linux/pm.h>
> +#include <linux/property.h>
> +#include <linux/regmap.h>
> +#include <linux/string.h>
> +#include <linux/time64.h>
> +#include <linux/timekeeping.h>
> +#include <linux/types.h>
> +#include <linux/unaligned.h>
> +#include <linux/units.h>
> +#include <linux/workqueue.h>

It's way too much. Read the mailing list archives of linux-iio@ to find the
usual comments given against AI-generated contributions.

...

While deleting the code for this email to be shorter I briefly looked at it and
it is not so bad, but due to length it's hard to review.

-- 
With Best Regards,
Andy Shevchenko



