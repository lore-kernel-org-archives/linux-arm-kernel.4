Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1833D606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 22:39:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Psnw0941;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CL27OGkw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PJu8sl7znbShiD3LwVYoSU1FWoqz74hVePSAUA7TgX4=; b=Psnw09412REPgUzhc+7k4kmmkr
	/u74rQWtZ7BidEgghqqCT31ahFS8t1atyirIi5kQ8sO500XhhEeHUwfdybGPPJlIBdwOYV2ecMtNF
	YgPAcpm5KxBgty66G36bZqgjOI5oOvyPSVh98o7Cr8MujEWOroUiHATzSAmW3XHXML3KbGK0ijjWy
	y6nw3AjqyMwCs7p7KxnomzX5DlXptVmmEg5mkzsJmNxQGLUbF0GjnpIlARKfhI88lyDX0hdb0tIS/
	+bqb1cWN8n60HmW+l21+dpXgGF64MXblrnchmjB/PHePZzMFIH4BuLF7pSBxnnDAR1H7hXBVUlWWU
	BUm60bow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xegcC-00000003k01-3tDS;
	Fri, 18 Dec 2026 22:39:52 +0000
Received: from mgamail.intel.com ([192.198.163.19])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xegc8-00000003jzd-12tU
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 22:39:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797633588; x=1829169588;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=PJu8sl7znbShiD3LwVYoSU1FWoqz74hVePSAUA7TgX4=;
  b=CL27OGkwD7E/sWC1hzxiiLY7Y1gVdsqjj4vn5yE1PoQoqPdTKTRsRiI4
   44mvM6soMriIava9+SFkk1+Ofca+nV7THVQBx7gxcg+idNaxpjQNmxV7w
   ODrESw7iZ0zCchrFOPaAYbNqdVDyiaep2IqkZM7dqYEC7XOy6HDTeR9Yj
   g+lHa3zUNPgvhBcQRbWwcAbEexVvv8I7AMHlRQMJ91z0kj7mUgJ6K0rYE
   leyWAOpggvMsyhmB7Qj/Vq+qxfLwG3i/e9LjpDVE4XSPgW4dD2j7CKLNc
   Ug5FeM42M7XycFgjC6FE3qEm7KtxTzF0lgpQMzWgj6ZWrV/7XF4XLVz5f
   w==;
X-CSE-ConnectionGUID: z6xjmIWXS1yM0REFwHpm8Q==
X-CSE-MsgGUID: n/Nx1AhCRkm88gE2dnKxZg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6821695"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6821695"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 14:39:46 -0800
X-CSE-ConnectionGUID: yANeGqmERW2R4TB1GH19KA==
X-CSE-MsgGUID: YQZbLXBKQFODnPv51GloVQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18386959"
Received: from amilburn-desk.amilburn-desk (HELO localhost) ([10.245.244.193])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 14:39:41 -0800
Date: Sat, 19 Dec 2026 00:39:39 +0200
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
Subject: Re: [PATCH v2 07/18] iio: adc: s2mpg10-meter: add external shunt
 channels
Message-ID: <ayW2K0EplbgpHMwB@ashevche-desk.local>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
 <20261217-s2mpg1x-odpm-v2-7-662d53412758@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261217-s2mpg1x-odpm-v2-7-662d53412758@linaro.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_143949_647323_804226BB 
X-CRM114-Status: GOOD (  20.18  )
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

On Thu, Dec 17, 2026 at 10:34:08PM +0000, André Draszik wrote:
> Add support for the three external shunt-sensed rails described in
> devicetree via channel@[1-3] and shunt-resistor-micro-ohms, exposing
> their power, current and VSEN_P bus voltage channels.
> 
> The datasheet gives a 5.4 V / 4095 bus-voltage LSB and a maximum shunt
> voltage of at least 30 mV, without printing the shunt or power LSB. Use
> a 32.5 mV / 4095 shunt LSB (matching the downstream driver and fuel
> gauge load-step measurements on Pixel 6/6 Pro) and the measured 3-bit
> right shift between I*V and the 21-bit power register.
> 
> Whenever an external rail is measured, enable all three EXT_CH_EN bits:
> with only a single bit set, external load steps read 12-13 % lower and
> idle readings shift upward on Pixel 6/6 Pro.

...

>  #define S2MPG10_METER_ADC_MAX			4095
> +#define S2MPG10_METER_VSHUNT_FS_UV		32500

_uV

>  #define S2MPG10_METER_VBUS_FS_UV		5400000

_uV

> +#define S2MPG10_METER_EXT_POWER_SHIFT		3

...

>  	ret = regmap_clear_bits(st->regmap, S2MPG10_METER_CTRL1,
> -				S2MPG10_METER_CTRL1_METER_EN);
> +				S2MPG10_METER_CTRL1_METER_EN |
> +				S2MPG10_METER_CTRL1_EXT_METER_EN);
> +
> +	r = regmap_clear_bits(st->regmap, S2MPG10_METER_CTRL2,
> +			      S2MPG10_METER_CTRL2_EXT_CH_EN);
> +	if (!ret)
> +		ret = r;
> +
>  	r = regmap_bulk_write(st->regmap, S2MPG10_METER_BUCKEN1, zero,
>  			      sizeof(zero));
> +	if (!ret)
> +		ret = r;
>  
> -	return ret ?: r;
> +	return ret;

Unneeded churn. Prepare the used pattern in the previous patch. Or am I
mistaken and this code is in tree already like this?

...

> +{
> +	unsigned int idx = reg - S2MPG10_METER_EXT1;
> +	u64 num_i, num_p, den;
> +	u32 shunt;
> +	int ret;
> +
> +	ret = fwnode_property_read_u32(child, "shunt-resistor-micro-ohms",
> +				       &shunt);
> +	if (ret || !shunt)
> +		return dev_err_probe(st->dev, ret ?: -EINVAL,
> +				     "invalid shunt for channel %#x\n", reg);

> +	num_i = (u64)S2MPG10_METER_VSHUNT_FS_UV * PICO;

You can avoid casting and make these nicer.

	u64 vshunt_uV = S2MPG10_METER_VSHUNT_FS_UV;
	u64 div = S2MPG10_METER_ADC_MAX; // find a better name

> +	r->current_lsb_pa = DIV64_U64_ROUND_CLOSEST(num_i,
> +						    (u64)S2MPG10_METER_ADC_MAX *
> +						    shunt);
> +
> +	num_p = ((u64)S2MPG10_METER_VSHUNT_FS_UV * S2MPG10_METER_VBUS_FS_UV *
> +		 MICRO) << S2MPG10_METER_EXT_POWER_SHIFT;
> +	den = (u64)S2MPG10_METER_ADC_MAX * S2MPG10_METER_ADC_MAX * shunt;

	num_i = vshunt_uV * PICO;
	r->current_lsb_pa = DIV64_U64_ROUND_CLOSEST(num_i, div * shunt);

	num_p = (vshunt_uV * S2MPG10_METER_VBUS_FS_UV * MICRO) <<
		S2MPG10_METER_EXT_POWER_SHIFT;
	den = div * div * shunt;

> +	r->power_lsb_pw = DIV64_U64_ROUND_CLOSEST(num_p, den);
> +
> +	r->id = reg;
> +	r->muxsel = S2MPG10_METER_MUXSEL_EXT_FIRST + idx;
> +	r->label = s2mpg10_meter_ext_names[idx];
> +
> +	return 0;
> +}

...

> -		idx = s2mpg10_meter_find_input_idx(reg);
> -		if (idx < 0)
> -			return dev_err_probe(dev, -EINVAL,
> -					     "invalid input %#x\n", reg);
> +		if (reg >= S2MPG10_METER_EXT1 &&
> +		    reg <= S2MPG10_METER_EXT3) {
> +			unsigned int idx = reg - S2MPG10_METER_EXT1;
> +
> +			r = &ext[idx];
> +			if (r->muxsel)
> +				return dev_err_probe(dev, -EINVAL,
> +						     "duplicate channel %#x\n",
> +						     reg);
> +
> +			ret = s2mpg10_meter_init_ext_rail(st, child, r, reg);
> +			if (ret)
> +				return ret;
> +		} else {
> +			int idx = s2mpg10_meter_find_input_idx(reg);
> +
> +			if (idx < 0)
> +				return dev_err_probe(dev, -EINVAL,
> +						     "invalid input %#x\n",
> +						     reg);
> +
> +			if (seen_int & BIT_ULL(idx))
> +				return dev_err_probe(dev, -EINVAL,
> +						     "duplicate channel %#x\n",
> +						     reg);
> +			seen_int |= BIT_ULL(idx);
>  
> -		if (seen_int & BIT_ULL(idx))
> -			return dev_err_probe(dev, -EINVAL,
> -					     "duplicate channel %#x\n", reg);
> -		seen_int |= BIT_ULL(idx);
> +			r = &st->rails[idx];
> +		}
>  
> -		r = &st->rails[idx];

So the above means that from the start you need to move the body of one of this
branches to a helper.

-- 
With Best Regards,
Andy Shevchenko



