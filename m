Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03D6A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 19:13:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=peMUknyu;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UDXBvY1G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+gByUBYOCwGlE/Xaj1i9u5QaqQpZJrdyYIH5S40tP6I=; b=peMUknyutp264Z
	zbZny6xtbKLPUbaeQ3QLa198mhTA72A4yFvku5AnQYgxN5deJR0e7QvAn4khcGhVMXhBlZpOmjUEg
	xnEa3P+M1mSmg9tf7l9wtK0Ik3hIOtWGuO1Fa0iYUK763kFE41LPEx6fDPBSv3Rs6JGyJf//sG0TP
	d5YcMLF1EYcKLikFg5ZL2W9bq5W4woB8sDUT5SrzIFXYm/SgxmpNfZC88bPrsBdV7Ojzgr9ZcfYGH
	VlE8l8ZZUuma6LYdvBkQgKHuKUIDLudp9tc7HoNQ/i74juAgHqmnoZWy2+z0DfDTIFZfDN6hlqet5
	rDMsS5aoi/BhhrM/FR2w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfMLa-00000006hNw-385z;
	Sun, 20 Dec 2026 19:13:30 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfMLZ-00000006hNq-3YeB
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 19:13:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D8C4160D1D;
	Sun, 20 Dec 2026 19:13:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 278AD1F000D9;
	Sun, 20 Dec 2026 19:13:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797794008;
	bh=+gByUBYOCwGlE/Xaj1i9u5QaqQpZJrdyYIH5S40tP6I=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=UDXBvY1GKLLGiz5WhCjRC5PQqh3XYXYIJ1gx+DmSuoS37cGlzdZHy8eCuxLzJjjda
	 Kifv5I2UE7cXhcQM3jzGaisOnLRdJSNddtwmvzK9oMjgMsXMoFK2sTEp1xgMTg7N4k
	 Ai2rw3itqqGGY4iY1ZxqZFrdzFmgL7ZXYYgnhxQL5Vo7geI1HvsrqfBl9gwVRPZTJu
	 70Zu15IiV9WfCwawIc3ZDmZ5PLJFvnYwIBPtcXEm+ev6pDty+aexvL7Hhus8Cing2n
	 p5ETBp9mZMVZLvXzAOQD4yQ6XY29PZUKObd8l1x7EY5sOd9u84nrLYiM9zt6ZQLIBE
	 zW48dGwMGB/Nw==
Date: Sun, 20 Dec 2026 19:13:16 +0000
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
Subject: Re: [PATCH v2 11/18] iio: adc: s2mpg10-meter: add accumulated
 energy channels
Message-ID: <20261220191316.55c3bcaa@jic23-hlaptop>
In-Reply-To: <20261217-s2mpg1x-odpm-v2-11-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
	<20261217-s2mpg1x-odpm-v2-11-662d53412758@linaro.org>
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

On Thu, 17 Dec 2026 22:34:12 +0000
Andr=C3=A9 Draszik <andre.draszik@linaro.org> wrote:

> Expose the PMIC's hardware power accumulators as buffered-only
> IIO_ENERGY scan elements, accumulated from the time the buffer is
> enabled.
>=20
> A delayed work latches the accumulators halfway through the 20-bit
> sample counter to prevent overflow. Because the PMIC sample clock can
> be several percent off nominal (-5.9 % to +7.7 % measured across six
> PMICs on Pixel 6/6 Pro), derive the sample period from the sample
> counter and elapsed monotonic time between snapshots instead of the
> nominal sampling frequency.
>=20
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>


> diff --git a/drivers/iio/adc/s2mpg10-meter.c b/drivers/iio/adc/s2mpg10-me=
ter.c
> index eb75d273d805..0c4624e4f1cc 100644
> --- a/drivers/iio/adc/s2mpg10-meter.c
> +++ b/drivers/iio/adc/s2mpg10-meter.c

> @@ -176,7 +201,8 @@ struct s2mpg10_meter {
>  	u8 int_rate;	/* Written under @lock; read via READ_ONCE() */
>  	u8 ext_rate;	/* Written under @lock; read via READ_ONCE() */
>  	u8 hw_int_rate;
> -	IIO_DECLARE_BUFFER_WITH_TS(u32, scan, S2MPG10_METER_NUM_SLOTS);
> +	/* Record layout: see s2mpg10_meter_cur_base() */

Can that comment go back to earlier patch. Not obvious why it comes in
now.  Also with a mix of channel sizes, using IIO_DECLARE_BUFFER_WITH_TS()
isn't that obviously correct. May not make sense to use it at all,
but at minimum I'd put some comments here.


> +	IIO_DECLARE_BUFFER_WITH_TS(u32, scan, 3 * S2MPG10_METER_NUM_SLOTS);
>  };


