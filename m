Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4286606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 22:29:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m0VEXcvE;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IigPoYWH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=78wkNDHy9utVe9shHSaPnUGCs2cB0y6OOhVEMuEnXhk=; b=m0VEXcvEVEp5iyLhV2o+IioiGr
	T+Z0XVQepKUs3qcvr/AWqAjFzXMh3LPikj7A2sMkQ5D0hOxov1SRuCe712IVv6YuLQxDNUIcLYQyX
	R3JcAmoCEsbCMf1CxOAcBnGZKZN5Eiw131bs4n/zkR7ZP4iMZX53goCtvMaER31BfHtdcv0Db8KaO
	dDds65L4zvZnKn0/EsQMta169VpmJb783hB+cwv12NrlYM30w3fEKOFtv3sYzk2ch47VL0212YJeR
	bL7RNu4DeNXalqeChnYHS0dti/M0PkCOS250EokGkA5AdOYDvg7t09E+IlOStEdmbbZyDnT6nOss5
	ba1+ExPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xegS7-00000003jBO-3bZV;
	Fri, 18 Dec 2026 22:29:27 +0000
Received: from mgamail.intel.com ([198.175.65.18])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xegS5-00000003jB1-0Ada
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 22:29:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797632965; x=1829168965;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=78wkNDHy9utVe9shHSaPnUGCs2cB0y6OOhVEMuEnXhk=;
  b=IigPoYWHwYsiUpvqyss+uOORiRq403x34Yraou/oXk1auiK1lFUMAtob
   vfPQH/30PMJa37OC9y+nq4x1YLGo8QaZC5CNRBVbjiq0V2d2h89hzCV/+
   zZXsJtyPwYz1cw7hA9XcJAPyvUCX/dxCB6aYhrqIhlRHPRGW+alRlHdX5
   e7cgGx6vDzw7RoXyn6X4dZ34y/qfo4nit+pmULihHLxVCpFNTfyulDWUf
   NyFYbMARHsL3mYfe2ch47A5PTSDEILKY8wlvHOkzCzof9aSMGLryx4VZE
   vcnLgb5WX+/HtkjIGQxSxNKV4TeAp646L7n4qUOAXr5ljs8Jy6S6KwSN6
   w==;
X-CSE-ConnectionGUID: Ln7vWUsdSoO2l4Fyli+CPg==
X-CSE-MsgGUID: ugEgpmPdQdODm/+mOvmIHA==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6818987"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6818987"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 14:29:16 -0800
X-CSE-ConnectionGUID: jvsP97W+Qv6BksXfwEbpbA==
X-CSE-MsgGUID: hLvKXZ9BQLeD2GoAkFUFEA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18142815"
Received: from amilburn-desk.amilburn-desk (HELO localhost) ([10.245.244.193])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 14:29:11 -0800
Date: Sat, 19 Dec 2026 00:29:04 +0200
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
	Joshua Crofts <crofts@kernel.org>, Juan Yescas <jyescas@google.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	kernel-team@android.com, linux-samsung-soc@vger.kernel.org,
	mfd@lists.linux.dev, linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 06/18] iio: adc: add Samsung S2MPG10 power meter driver
Message-ID: <ayWzsNSw3ZC36dxa@ashevche-desk.local>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
 <20261217-s2mpg1x-odpm-v2-6-662d53412758@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261217-s2mpg1x-odpm-v2-6-662d53412758@linaro.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_142925_150943_C2656783 
X-CRM114-Status: GOOD (  24.23  )
X-Spam-Score: -5.3 (-----)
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 10:34:07PM +0000, André Draszik wrote:
> Add an initial IIO driver for the Samsung S2MPG10 PMIC power meter.
> 
> This initial version supports single-shot power and current readings
> for all S2MPG10 buck converter and LDO outputs, as well as the battery
> voltage (VBAT), using slot 0 and stopping the meter while idle.
> Optional devicetree channel nodes can override rail labels, and
> fwnode_xlate exposes the channels to in-kernel consumers such as
> iio-hwmon.

...

> +#include <linux/array_size.h>
> +#include <linux/bitfield.h>
> +#include <linux/bits.h>
> +#include <linux/build_bug.h>
> +#include <linux/cleanup.h>
> +#include <linux/delay.h>
> +#include <linux/device.h>

> +#include <linux/device-id/of.h>

No, this should come with bus header (platform_device.h in this case).

> +#include <linux/errno.h>
> +#include <linux/lockdep.h>
> +#include <linux/math64.h>

> +#include <linux/mfd/samsung/s2mpg10.h>

It's not generic either (since you grouped the rest, makes sense to place it
after iio but before DT).

> +#include <linux/module.h>
> +#include <linux/mutex.h>
> +#include <linux/platform_device.h>
> +#include <linux/property.h>
> +#include <linux/regmap.h>
> +#include <linux/string.h>
> +#include <linux/sysfs.h>
> +#include <linux/types.h>
> +#include <linux/unaligned.h>
> +#include <linux/units.h>

> +#include <asm/byteorder.h>
> +
> +#include <linux/iio/iio.h>
> +
> +#include <dt-bindings/iio/adc/samsung,s2mpg10-meter.h>

...

> +#define S2MPG10_METER_VBUS_FS_UV		5400000

_uV

...

> +struct s2mpg10_meter {
> +	struct device *dev;
> +	struct regmap *regmap;

So, are the duplicates? Otherwise add a comment explaining why 'dev' is here.

> +	struct s2mpg10_meter_rail *rails;
> +	unsigned int num_rails;
> +	struct s2mpg10_meter_volt volts[S2MPG10_METER_MAX_VOLTS];
> +	unsigned int num_volts;
> +	/* Protects hardware register sequences and @shutdown */
> +	struct mutex lock;
> +	bool shutdown;
> +};

...

> +static int s2mpg10_meter_start(struct s2mpg10_meter *st,
> +			       const struct s2mpg10_meter_slot *slots,
> +			       unsigned int num_slots)
> +{
> +	u8 mux[S2MPG10_METER_NUM_SLOTS] = { };
> +	unsigned int ctrl1;
> +	__le16 bucken_le;
> +	u8 lpf_mode = 0;
> +	u16 bucken = 0;
> +	int ret;
> +
> +	lockdep_assert_held(&st->lock);

Also use __must_hold(). Entire IIO has it enabled.
Ditto for other locked functions.

> +	for (unsigned int s = 0; s < num_slots; s++) {
> +		u8 muxsel = slots[s].muxsel;
> +
> +		mux[s] = muxsel;
> +		if (slots[s].lpf_current)
> +			lpf_mode |= BIT(s);
> +
> +		if (muxsel >= S2MPG10_METER_MUXSEL_BUCK_FIRST &&
> +		    muxsel <= S2MPG10_METER_MUXSEL_BUCK_LAST)
> +			bucken |= BIT(muxsel - S2MPG10_METER_MUXSEL_BUCK_FIRST);
> +	}
> +
> +	ret = regmap_bulk_write(st->regmap, S2MPG10_METER_MUXSEL0, mux,
> +				sizeof(mux));

Wrap on logical borders

	ret = regmap_bulk_write(st->regmap, S2MPG10_METER_MUXSEL0,
				mux, sizeof(mux));

> +	if (ret)
> +		goto err_stop;
> +
> +	ret = regmap_write(st->regmap, S2MPG10_METER_CTRL4, lpf_mode);
> +	if (ret)
> +		goto err_stop;
> +
> +	bucken_le = cpu_to_le16(bucken);
> +	ret = regmap_bulk_write(st->regmap, S2MPG10_METER_BUCKEN1,
> +				&bucken_le, sizeof(bucken_le));
> +	if (ret)
> +		goto err_stop;
> +
> +	/* Never write CTRL1 whole: preserve NTC_SAMP_RATE bits */
> +	ctrl1 = FIELD_PREP(S2MPG10_METER_CTRL1_INT_SAMP_RATE,
> +			   S2MPG10_METER_INT_RATE_DEFAULT) |
> +		S2MPG10_METER_CTRL1_METER_EN;
> +	ret = regmap_update_bits(st->regmap, S2MPG10_METER_CTRL1,
> +				 S2MPG10_METER_CTRL1_INT_SAMP_RATE |
> +				 S2MPG10_METER_CTRL1_METER_EN, ctrl1);
> +	if (ret)
> +		goto err_stop;
> +
> +	fsleep(S2MPG10_METER_INT_SETTLE_DEFAULT_US);
> +	return 0;
> +
> +err_stop:
> +	s2mpg10_meter_stop(st);
> +	return ret;
> +}

...

> +static int s2mpg10_meter_read_single(struct s2mpg10_meter *st,
> +				     struct iio_chan_spec const *chan, int *val)
> +{
> +	struct s2mpg10_meter_slot slot = {
> +		.muxsel = chan->type == IIO_VOLTAGE ?
> +			  st->volts[chan->address].muxsel :
> +			  st->rails[chan->address].muxsel,
> +		.lpf_current = chan->type != IIO_POWER,

Not sure if this is anyhow better than plain assignments done separately
(before calling guard()() below).

> +	};
> +	u8 buf[S2MPG10_METER_LPF_BYTES];
> +	int ret, stop_ret;
> +
> +	guard(mutex)(&st->lock);
> +
> +	if (st->shutdown)
> +		return -ESHUTDOWN;
> +
> +	ret = s2mpg10_meter_start(st, &slot, 1);
> +	if (ret)
> +		return ret;
> +
> +	ret = regmap_bulk_read(st->regmap, S2MPG10_METER_LPF_DATA_CH0_1,
> +			       buf, sizeof(buf));
> +	if (!ret)
> +		*val = get_unaligned_le24(buf) & S2MPG10_METER_LPF_MASK;
> +
> +	stop_ret = s2mpg10_meter_stop(st);
> +
> +	return ret ?: stop_ret;

I would refactor this as

	ret = regmap_bulk_read(st->regmap, S2MPG10_METER_LPF_DATA_CH0_1,
			       buf, sizeof(buf));
	if (ret) {
		s2mpg10_meter_stop(st);
		return ret;
	}

	*val = get_unaligned_le24(buf) & S2MPG10_METER_LPF_MASK;
	return s2mpg10_meter_stop(st);

> +}

...

> +static int s2mpg10_meter_read_raw(struct iio_dev *indio_dev,
> +				  struct iio_chan_spec const *chan,
> +				  int *val, int *val2, long mask)
> +{
> +	struct s2mpg10_meter *st = iio_priv(indio_dev);
> +	const struct s2mpg10_meter_rail *r;
> +	u32 rem;
> +	int ret;
> +
> +	switch (mask) {
> +	case IIO_CHAN_INFO_RAW:
> +		ret = s2mpg10_meter_read_single(st, chan, val);
> +		return ret ?: IIO_VAL_INT;

Spell if normally.

> +	case IIO_CHAN_INFO_SCALE:
> +		switch (chan->type) {
> +		case IIO_VOLTAGE:
> +			*val = S2MPG10_METER_VOLTAGE_FS_MV;
> +			*val2 = S2MPG10_METER_ADC_MAX;
> +			return IIO_VAL_FRACTIONAL;
> +		case IIO_POWER:
> +			r = &st->rails[chan->address];
> +			*val = div_u64_rem(r->power_lsb_pw, NANO, &rem);
> +			*val2 = rem;
> +			return IIO_VAL_INT_PLUS_NANO;
> +		case IIO_CURRENT:
> +			r = &st->rails[chan->address];
> +			*val = div_u64_rem(r->current_lsb_pa, NANO, &rem);
> +			*val2 = rem;
> +			return IIO_VAL_INT_PLUS_NANO;
> +		default:
> +			return -EINVAL;
> +		}
> +	default:
> +		return -EINVAL;
> +	}
> +}

...

> +	for (unsigned int i = 0; i < indio_dev->num_channels; i++) {
> +		const struct iio_chan_spec *chan = &indio_dev->channels[i];
> +
> +		if (chan->type == type && chan->channel >= 0 &&
> +		    (u64)chan->channel == iiospec->args[1])

Why casting?

> +			return i;
> +	}
> +
> +	return -EINVAL;
> +}

...

> +	st->rails = devm_kzalloc_objs(dev, *st->rails,
> +				      ARRAY_SIZE(s2mpg10_meter_inputs));
> +	if (!st->rails)
> +		return -ENOMEM;
> +
> +	for (unsigned int i = 0; i < ARRAY_SIZE(s2mpg10_meter_inputs); i++) {
> +		st->rails[i] = (struct s2mpg10_meter_rail) {
> +			.label = s2mpg10_meter_inputs[i].name,
> +			.current_lsb_pa = s2mpg10_meter_inputs[i].current_lsb_pa,
> +			.power_lsb_pw = s2mpg10_meter_inputs[i].power_lsb_pw,
> +			.id = s2mpg10_meter_inputs[i].id,
> +			.muxsel = s2mpg10_meter_inputs[i].muxsel,
> +		};
> +	}
> +	st->num_rails = ARRAY_SIZE(s2mpg10_meter_inputs);

Can you assign this first and

	st->rails = devm_kzalloc_objs(dev, *st->rails, st->num_rails);

?

...

> +	device_for_each_child_node_scoped(dev, child) {
> +		struct s2mpg10_meter_rail *r;
> +		int idx, ret;
> +		u32 reg;
> +
> +		ret = fwnode_property_read_u32(child, "reg", &reg);
> +		if (ret)
> +			return dev_err_probe(dev, ret,
> +					     "failed to read channel reg\n");
> +
> +		idx = s2mpg10_meter_find_input_idx(reg);
> +		if (idx < 0)
> +			return dev_err_probe(dev, -EINVAL,

I tend to use ECHRNG here.

> +					     "invalid input %#x\n", reg);

> +		if (seen_int & BIT_ULL(idx))

You wanted test_and_set_bit() from bitops.h.

> +			return dev_err_probe(dev, -EINVAL,

EEXIST

> +					     "duplicate channel %#x\n", reg);
> +		seen_int |= BIT_ULL(idx);
> +
> +		r = &st->rails[idx];
> +		if (fwnode_property_present(child, "label")) {
> +			ret = fwnode_property_read_string(child, "label",
> +							  &r->label);
> +			if (ret)
> +				return dev_err_probe(dev, ret,
> +						     "invalid label for channel %#x\n",
> +						     reg);
> +		}
> +	}

...

> +	st->dev = dev;

So, 'dev' is a dup. You can derive it from regmap.

> +	st->regmap = regmap;

-- 
With Best Regards,
Andy Shevchenko



