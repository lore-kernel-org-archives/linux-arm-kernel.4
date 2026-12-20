Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B850C606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 20:18:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G6cfJL+r;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iZ0HFpLI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zsi4Ku4WDZuTFFtQIgIOspajm+D4jd7/Vf3PPHv5h68=; b=G6cfJL+rcmWWfX
	KOVbVOeXjRzxH7eo6sLjb/Oy+bYZElyFaZquk0iUNpbuBvsm58vcuxUTFydj61yXWc9gAPkQLxxgh
	cNLYs8YwYVXCTOIghrKu6O3aNKXfo4LNPIETQ6xQkuXXhYDQotFDDTZVRm5weWaaUvb60YXJbN3KV
	VjapTyfPz1a/6+4HSyGDMs7vCOG4aNKhAcq/gGhNNnoCuldUd7GZhFe6FmPogqDzJ4u0ITcxTEvZ/
	1D/wy/o0XEYW3IiXrLb3jXAo1RyKCiGHrKKg0oC/QaIOA2k04unLGVQK2BjIR9Nekj915hF+mNoKM
	qbQhdfACikgcVb0ag7xQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfNMD-00000006m8U-3RNW;
	Sun, 20 Dec 2026 20:18:13 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfNMC-00000006m8K-1Yqj
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 20:18:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B518560148;
	Sun, 20 Dec 2026 20:18:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC74D1F000D9;
	Sun, 20 Dec 2026 20:18:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797797891;
	bh=zsi4Ku4WDZuTFFtQIgIOspajm+D4jd7/Vf3PPHv5h68=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=iZ0HFpLIoHgIp/DU8DwD3HMAUxATDfAzjm2Tr7MN251tzy/PQnztxSU4O1qU+fPMP
	 p40Sl5hgBMtPWfh1YVSPnP5to5q6xYV8OnC4HXzspJcrG71Dnel+T6EfAOaNh2pVaW
	 ZwgzFrZbXxemlav6f6bEVW9Cpqlq0DVYczWq8kXY6udw28lssB2obFlPjfDkr5OHuj
	 YW0XD71dvahJTp1n3sfI4K6TpU5cF7sUsXMqD9yb3Y39AWQ4ixNorZH3Ewf94x5ooF
	 vhRIsD+yI8JBgDpT5avp93P4KyrDuEXNoqN425agoxf6mOJJehbAmx3qsLhCLIQcin
	 wSD/1I9jHI/hg==
Date: Sun, 20 Dec 2026 20:17:58 +0000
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
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, Fabio
 Forni <development@redaril.me>
Subject: Re: [PATCH v2 13/18] iio: adc: s2mpg10-meter: add chip info
 structure
Message-ID: <20261220201758.2560acb6@jic23-hlaptop>
In-Reply-To: <20261217-s2mpg1x-odpm-v2-13-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
	<20261217-s2mpg1x-odpm-v2-13-662d53412758@linaro.org>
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

On Thu, 17 Dec 2026 22:34:14 +0000
Andr=C3=A9 Draszik <andre.draszik@linaro.org> wrote:

> Move S2MPG10-specific regulator inputs, external rail names, register
> addresses and DSM trim offset into a chip info structure matched via OF
> or platform device ID data, preparing the driver for additional S2MPG
> variants.
>=20
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>

In my ideal world, this would have been rolled into all the earlier patches=
 rather
than changing lines only recently introduced, but in practice it is fairly =
compact
so I don't mind that much.

> ---
>  drivers/iio/adc/s2mpg10-meter.c | 89 +++++++++++++++++++++++++++++------=
------
>  1 file changed, 64 insertions(+), 25 deletions(-)
>=20
> diff --git a/drivers/iio/adc/s2mpg10-meter.c b/drivers/iio/adc/s2mpg10-me=
ter.c
> index 0a3fc465315f..b92e9c3ac076 100644
> --- a/drivers/iio/adc/s2mpg10-meter.c
> +++ b/drivers/iio/adc/s2mpg10-meter.c

> @@ -1561,12 +1588,23 @@ static int s2mpg10_meter_build_channels(struct s2=
mpg10_meter *st,
> =20
>  static int s2mpg10_meter_probe(struct platform_device *pdev)
>  {
> +	const struct s2mpg10_meter_info *info;
>  	struct device *dev =3D &pdev->dev;
>  	struct iio_dev *indio_dev;
>  	struct s2mpg10_meter *st;
>  	struct regmap *regmap;
>  	int ret;
> =20
> +	info =3D device_get_match_data(dev);
> +	if (!info) {
> +		const struct platform_device_id *id =3D platform_get_device_id(pdev);
> +
> +		if (id)
> +			info =3D (const struct s2mpg10_meter_info *)id->driver_data;
> +	}

https://lore.kernel.org/all/20261128-iio_rescale_platform_ids-v2-1-4c35f16c=
4f77@redaril.me/
should proved helpful once it lands.

+CC Fabio.

> +	if (!info)
> +		return -ENODEV;
> +


