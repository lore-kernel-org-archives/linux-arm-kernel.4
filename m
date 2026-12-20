Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 809EE606A338
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 18:58:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dwI3w7ru;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RXpTkDBQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ddg+24q9EIipngKLanJiemHTGH/RsL5TgHmXsbmeB0c=; b=dwI3w7rudeT6mW
	d/ay6XU+nLoDb7fDRJ3yLeGOg46TrOPXrW/lcfvRN30vo3Xc+n07uWSPr3KswCN/PWSs8WRp+nhQg
	uWHpG7132rNYc/UXC0Ra3Ffak1sw2o7CiVWk0FKUkw9J9D1S7rguzUXEwWQbmj9ZwOJtKJjAVDOtU
	EkfMcVFJJFphvdY+rDjDhHYvtlNHsLR290oY3H2TP225KHnyS1A6xWbPIyORAdUjjnFv/nO//1a5R
	KXq31ou1nBA//uQbCd/URT2YUMdpWnpc8igkXhp7uep8V3c1yq+kbSnqQ+8rLBJlN7lufs64mi1yN
	+GgiqvtRE2EoC5H3/+DA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfM6b-00000006fxe-25lr;
	Sun, 20 Dec 2026 18:58:01 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfM6Z-00000006fxY-3qD3
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 18:58:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F1A7F600FC;
	Sun, 20 Dec 2026 18:57:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF0841F000D9;
	Sun, 20 Dec 2026 18:57:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797793078;
	bh=Ddg+24q9EIipngKLanJiemHTGH/RsL5TgHmXsbmeB0c=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=RXpTkDBQBzAtMFnaR1V3vEttzj6JtyCbvzyslWUWvEjtZryyhSYXX1GrHBHEO1XNi
	 ox5sRLL8Khgpk/7KM56X7tmR4cl0m273u5JPtYhjaSxDL3+eacgho7AfL89uJ+g2Ez
	 SDheFFptPTubeTCjllH3kd9D1Yfr6FPO0zA5rHdf54FsL9SQZo7f/0+Iu/XC5VBLY1
	 bs0yB+7Hcyyn6z0UmSKxTeXRT1d6yPedih4cffvS5Q7yDA4A+sHOCpz/rBXk+mH6GD
	 PVHm7CuWode1879NpIiO44iEYHvT12mBmshWbJcNZ7cg+OSFnR11s6LQbKMSuN2Kws
	 0SiqV5f0EIqUQ==
Date: Sun, 20 Dec 2026 18:57:46 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: =?UTF-8?B?QW5kcsOp?= Draszik <andre.draszik@linaro.org>
Cc: Lee Jones <lee@kernel.org>, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Peter Griffin
 <peter.griffin@linaro.org>, Tudor Ambarus <tudor.ambarus@linaro.org>, Alim
 Akhtar <alim.akhtar@samsung.com>, Joshua Crofts <crofts@kernel.org>, Juan
 Yescas <jyescas@google.com>, Vincent Guittot <vincent.guittot@linaro.org>,
 kernel-team@android.com, linux-samsung-soc@vger.kernel.org,
 mfd@lists.linux.dev, linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 09/18] iio: adc: s2mpg10-meter: add sampling
 frequency control
Message-ID: <20261220185746.4660f74c@jic23-hlaptop>
In-Reply-To: <20261217-s2mpg1x-odpm-v2-9-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
	<20261217-s2mpg1x-odpm-v2-9-662d53412758@linaro.org>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 22:34:10 +0000
Andr=C3=A9 Draszik <andre.draszik@linaro.org> wrote:

> Expose per-channel sampling_frequency attributes via info_mask_separate
> because the internal ADC and external delta-sigma modulator use two
> different rate domains: internal rail power/current and voltage channels
> configure the shared internal ADC rate (7.8125 to 1000 Hz), external
> shunt current channels configure the shared external delta-sigma rate
> (7.628125 to 122.05 Hz), and external power channels report the slower
> of the two as a read-only effective rate.
>=20
> Track the active internal rate in hardware: after an increase of the
> internal sampling rate, the meter reads zero for up to ~132 ms on
> Pixel 6/6 Pro even when INT_SAMP_RATE is updated before METER_EN is set.
> Wait 2 sample periods plus 140 ms after a rate increase, and at least
> 150 ms plus 6 periods of the external rate when measuring external
> rails.
>=20
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
Various small things inline.

Jonathan

> ---
>  drivers/iio/adc/s2mpg10-meter.c | 192 ++++++++++++++++++++++++++++++++++=
++----
>  1 file changed, 177 insertions(+), 15 deletions(-)
>=20
> diff --git a/drivers/iio/adc/s2mpg10-meter.c b/drivers/iio/adc/s2mpg10-me=
ter.c
> index 2929c02472f3..1bed1bf27f90 100644
> --- a/drivers/iio/adc/s2mpg10-meter.c
> +++ b/drivers/iio/adc/s2mpg10-meter.c
> @@ -13,13 +13,13 @@
>  #include <linux/bits.h>
>  #include <linux/build_bug.h>
>  #include <linux/cleanup.h>
> +#include <linux/compiler.h>
>  #include <linux/delay.h>
>  #include <linux/device.h>
>  #include <linux/device-id/of.h>
>  #include <linux/errno.h>
>  #include <linux/limits.h>
>  #include <linux/lockdep.h>
> -#include <linux/math.h>

Why remove it here?

>  #include <linux/math64.h>
>  #include <linux/mfd/samsung/s2mpg10.h>
>  #include <linux/minmax.h>
> @@ -71,15 +71,9 @@
>  #define S2MPG10_METER_INT_RATE_DEFAULT		3	/* 62.5 Hz */
>  #define S2MPG10_METER_EXT_RATE_DEFAULT		3	/* 61.025 Hz */
>  #define S2MPG10_METER_INT_SETTLE_PERIODS	2UL
> -#define S2MPG10_METER_INT_SETTLE_DEFAULT_US \
> -	(S2MPG10_METER_INT_SETTLE_PERIODS * 16000UL)	/* 16 ms @ 62.5 Hz */
> -/* Measured external rail startup settling: 150 ms plus 6 sample periods=
 */
> +#define S2MPG10_METER_INT_RATE_INC_SETTLE_US	(140UL * USEC_PER_MSEC)
>  #define S2MPG10_METER_EXT_SETTLE_BASE_US	(150UL * USEC_PER_MSEC)
>  #define S2MPG10_METER_EXT_SETTLE_PERIODS	6UL
> -#define S2MPG10_METER_EXT_SETTLE_DEFAULT_US \
> -	(S2MPG10_METER_EXT_SETTLE_BASE_US + \
> -	 S2MPG10_METER_EXT_SETTLE_PERIODS * \
> -	 DIV_ROUND_UP(USEC_PER_SEC * KILO, 61025))

Perhaps move this inline in earlier patch so that it becomes more obvious
what the change made here is (parameterizing that last element).


> +static bool s2mpg10_meter_is_ext_rail(const struct iio_chan_spec *chan)
> +{
> +	return chan->channel >=3D S2MPG10_METER_EXT1 &&
> +	       chan->channel <=3D S2MPG10_METER_EXT3;

Maybe good to make this take simply a number as then you can use it
for patch 7 where there is a very similar check - assuming you don't follow
my advice there to just use a switch statement.

> +}


> @@ -500,11 +556,106 @@ static int s2mpg10_meter_read_raw(struct iio_dev *=
indio_dev,
>  		default:
>  			return -EINVAL;
>  		}
> +	case IIO_CHAN_INFO_SAMP_FREQ: {
> +		const int *freq;
> +
> +		if (s2mpg10_meter_is_ext_power(chan)) {
> +			const int *int_freq =3D
> +				s2mpg10_meter_int_freqs[READ_ONCE(st->int_rate)];
> +			const int *ext_freq =3D
> +				s2mpg10_meter_ext_freqs[READ_ONCE(st->ext_rate)];
> +
> +			freq =3D s2mpg10_meter_freq_uhz(int_freq) <=3D
> +			       s2mpg10_meter_freq_uhz(ext_freq) ?
> +			       int_freq : ext_freq;
> +		} else if (s2mpg10_meter_is_ext_current(chan)) {
> +			freq =3D s2mpg10_meter_ext_freqs[READ_ONCE(st->ext_rate)];
> +		} else {
> +			freq =3D s2mpg10_meter_int_freqs[READ_ONCE(st->int_rate)];
> +		}
> +
> +		*val =3D freq[0];
> +		*val2 =3D freq[1];
> +		return IIO_VAL_INT_PLUS_MICRO;
> +	}
>  	default:
>  		return -EINVAL;
>  	}
>  }

> +
> +static int s2mpg10_meter_write_raw(struct iio_dev *indio_dev,
> +				   struct iio_chan_spec const *chan,
> +				   int val, int val2, long mask)
> +{
> +	struct s2mpg10_meter *st =3D iio_priv(indio_dev);
> +	bool ext =3D s2mpg10_meter_is_ext_current(chan);
> +	int idx;
> +
> +	if (mask !=3D IIO_CHAN_INFO_SAMP_FREQ || s2mpg10_meter_is_ext_power(cha=
n))
> +		return -EINVAL;
> +
> +	if (ext)
> +		idx =3D s2mpg10_meter_find_freq(s2mpg10_meter_ext_freqs,
> +					      ARRAY_SIZE(s2mpg10_meter_ext_freqs),
> +					      val, val2);
> +	else
> +		idx =3D s2mpg10_meter_find_freq(s2mpg10_meter_int_freqs,
> +					      ARRAY_SIZE(s2mpg10_meter_int_freqs),
> +					      val, val2);
> +	if (idx < 0)
> +		return idx;
> +
> +	guard(mutex)(&st->lock);
> +
> +	if (ext)
> +		WRITE_ONCE(st->ext_rate, idx);

Might be worth a comment to say why the lock isn't sufficient, which is bas=
ically
where is it not taken when these are accessed?

> +	else
> +		WRITE_ONCE(st->int_rate, idx);
> +
> +	return 0;
> +}

