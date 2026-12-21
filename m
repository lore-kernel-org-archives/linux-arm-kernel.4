Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 825F7606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 09:53:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t3DshtHg;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jd+ByV2E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YK9UFaSjO9B91xzlssj4XqODqzdd4VMITsI+GKsAVbs=; b=t3DshtHgQQyZRzX1C0tEqurOc0
	x3FbCRa3duNsUC1V7/LUiySF3bGE4IcfHkZKkEq2+Btwb2uHwXdMX75aAGQ3wWsrNLH+MRrDyjslO
	n75wfeVj1vBmUGhDS93gkp3skbnzVqJDNQIBfeyLWMWPD457bu7F59PF7V/Qsc0DKaBJHIwGL8SbJ
	vE2vOvqsO/0Yc1JSdc07MXDlpxc9sLqqzuTkhMsN48+GvZizDMRsScuUDxRZMNEAzqPcwLkb6VMoO
	BMzw9pqXmbig10jmDDEPyNT4BeCksEZDFbJPr4Gc0xhThnf4wEqfP15F7ha6aRBS74wP6kVaf+lxn
	RzNStmvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfa5Y-00000007fsc-2gMz;
	Mon, 21 Dec 2026 09:53:52 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfa5P-00000007foP-43IU;
	Mon, 21 Dec 2026 09:53:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6971A6155A;
	Mon, 21 Dec 2026 09:53:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE29F1F000DB;
	Mon, 21 Dec 2026 09:53:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797846823;
	bh=YK9UFaSjO9B91xzlssj4XqODqzdd4VMITsI+GKsAVbs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jd+ByV2Es0TNf7ccnVFEIvcMh/168qIFp0Zbk6wKwfeepkcY6uMJymQki+5NARqJ1
	 AQqxiOG7cygjL0dcYJ6WHpKWZ8pn4rGC/u/K+vKnWp3oqi++dv9SfvjCVK3e+WXhFQ
	 JwBkTVdCyg9UwkoQD1cll+pAyXPgNf4hJm2i5Rc57XbKADFNCI3zuxWbmb+dthJzcV
	 PgwoiKFyqEYNclC5QOjNGtP6e7BLK1YpHmhPw1BtjWH/xrYl1vTPhUcD9A9YVBvtkL
	 6rLa6jKulwKCnkIAq+v33B4Op+lsuwMZH1Yyyo5Eca6f0kh1hCbSpUojtlGWuXPZGm
	 CQfejUMb3c7Dg==
Date: Mon, 21 Dec 2026 10:53:40 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
To: xianwei.zhao@amlogic.com
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiner Kallweit <hkallweit1@gmail.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-amlogic@lists.infradead.org, Alexandre Mergnat <amergnat@baylibre.com>
Subject: Re: [PATCH v6 2/3] pwm: meson: add the PWM count driver data
Message-ID: <ayj2TFHDlpApnY5N@monoceros>
References: <20261201-s6-s7-pwm-v6-0-703cc13d4da5@amlogic.com>
 <20261201-s6-s7-pwm-v6-2-703cc13d4da5@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="eubsvsyh4nxc3g2h"
Content-Disposition: inline
In-Reply-To: <20261201-s6-s7-pwm-v6-2-703cc13d4da5@amlogic.com>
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--eubsvsyh4nxc3g2h
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v6 2/3] pwm: meson: add the PWM count driver data
MIME-Version: 1.0

On Tue, Dec 01, 2026 at 03:34:13AM +0000, Xianwei Zhao via B4 Relay wrote:
> From: Xianwei Zhao <xianwei.zhao@amlogic.com>
>=20
> To prepare adding support for S6, S7 and S7D SoCs which don't have 2
> but 1 PWM outputs, make the various loops iterate using chip->npwm
> instead of the constant MESON_NUM_PWMS. Add npwm to struct
> meson_pwm_data, and set .npwm =3D 2 for existing variants.
>=20
> Reviewed-by: Alexandre Mergnat <amergnat@baylibre.com>
> Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
> ---
>  drivers/pwm/pwm-meson.c | 20 +++++++++++++++++---
>  1 file changed, 17 insertions(+), 3 deletions(-)
>=20
> diff --git a/drivers/pwm/pwm-meson.c b/drivers/pwm/pwm-meson.c
> index 3a28c853089f..a4b5f3877607 100644
> --- a/drivers/pwm/pwm-meson.c
> +++ b/drivers/pwm/pwm-meson.c
> @@ -108,6 +108,7 @@ struct meson_pwm_data {
>  	int (*channels_init)(struct pwm_chip *chip);
>  	bool has_constant;
>  	bool has_polarity;
> +	u8 npwm;
>  };
> =20
>  struct meson_pwm {
> @@ -440,7 +441,7 @@ static int meson_pwm_init_clocks_meson8b(struct pwm_c=
hip *chip,
>  	char name[255];
>  	int err;
> =20
> -	for (i =3D 0; i < MESON_NUM_PWMS; i++) {
> +	for (i =3D 0; i < chip->npwm; i++) {
>  		struct meson_pwm_channel *channel =3D &meson->channels[i];
>  		struct clk_parent_data div_parent =3D {}, gate_parent =3D {};
>  		struct clk_init_data init =3D {};
> @@ -580,6 +581,7 @@ static int meson_pwm_init_channels_per_channel_clk(st=
ruct pwm_chip *chip)
>  static const struct meson_pwm_data pwm_meson8b_data =3D {
>  	.parent_names =3D { "xtal", NULL, "fclk_div4", "fclk_div3" },
>  	.channels_init =3D meson_pwm_init_channels_meson8b_legacy,
> +	.npwm =3D 2,
>  };
> =20
>  /*
> @@ -589,6 +591,7 @@ static const struct meson_pwm_data pwm_meson8b_data =
=3D {
>  static const struct meson_pwm_data pwm_gxbb_ao_data =3D {
>  	.parent_names =3D { "xtal", "clk81", NULL, NULL },
>  	.channels_init =3D meson_pwm_init_channels_meson8b_legacy,
> +	.npwm =3D 2,
>  };
> =20
>  static const struct meson_pwm_data pwm_axg_ee_data =3D {
> @@ -596,6 +599,7 @@ static const struct meson_pwm_data pwm_axg_ee_data =
=3D {
>  	.channels_init =3D meson_pwm_init_channels_meson8b_legacy,
>  	.has_constant =3D true,
>  	.has_polarity =3D true,
> +	.npwm =3D 2,
>  };
> =20
>  static const struct meson_pwm_data pwm_axg_ao_data =3D {
> @@ -603,6 +607,7 @@ static const struct meson_pwm_data pwm_axg_ao_data =
=3D {
>  	.channels_init =3D meson_pwm_init_channels_meson8b_legacy,
>  	.has_constant =3D true,
>  	.has_polarity =3D true,
> +	.npwm =3D 2,
>  };
> =20
>  static const struct meson_pwm_data pwm_g12a_ee_data =3D {
> @@ -610,6 +615,7 @@ static const struct meson_pwm_data pwm_g12a_ee_data =
=3D {
>  	.channels_init =3D meson_pwm_init_channels_meson8b_legacy,
>  	.has_constant =3D true,
>  	.has_polarity =3D true,
> +	.npwm =3D 2,
>  };
> =20
>  static const struct meson_pwm_data pwm_g12a_ao_ab_data =3D {
> @@ -617,6 +623,7 @@ static const struct meson_pwm_data pwm_g12a_ao_ab_dat=
a =3D {
>  	.channels_init =3D meson_pwm_init_channels_meson8b_legacy,
>  	.has_constant =3D true,
>  	.has_polarity =3D true,
> +	.npwm =3D 2,
>  };
> =20
>  static const struct meson_pwm_data pwm_g12a_ao_cd_data =3D {
> @@ -624,22 +631,26 @@ static const struct meson_pwm_data pwm_g12a_ao_cd_d=
ata =3D {
>  	.channels_init =3D meson_pwm_init_channels_meson8b_legacy,
>  	.has_constant =3D true,
>  	.has_polarity =3D true,
> +	.npwm =3D 2,
>  };
> =20
>  static const struct meson_pwm_data pwm_meson8_v2_data =3D {
>  	.channels_init =3D meson_pwm_init_channels_meson8b_v2,
> +	.npwm =3D 2,
>  };
> =20
>  static const struct meson_pwm_data pwm_meson_axg_v2_data =3D {
>  	.channels_init =3D meson_pwm_init_channels_meson8b_v2,
>  	.has_constant =3D true,
>  	.has_polarity =3D true,
> +	.npwm =3D 2,
>  };
> =20
>  static const struct meson_pwm_data pwm_s4_data =3D {
>  	.channels_init =3D meson_pwm_init_channels_per_channel_clk,
>  	.has_constant =3D true,
>  	.has_polarity =3D true,
> +	.npwm =3D 2,
>  };
> =20
>  static const struct of_device_id meson_pwm_matches[] =3D {
> @@ -699,9 +710,12 @@ static int meson_pwm_probe(struct platform_device *p=
dev)
>  {
>  	struct pwm_chip *chip;
>  	struct meson_pwm *meson;
> +	const struct meson_pwm_data *pdata =3D of_device_get_match_data(&pdev->=
dev);

I'm aware this is just moving things so using of_device_get_match_data()
is fine. If you want add converting to device_get_match_data() on your
todo list.

>  	int err;
> =20
> -	chip =3D devm_pwmchip_alloc(&pdev->dev, MESON_NUM_PWMS, sizeof(*meson));
> +	if (pdata->npwm > 2)

s/2/MESON_NUM_PWMS/ ?

> +		return -EINVAL;
> +	chip =3D devm_pwmchip_alloc(&pdev->dev, pdata->npwm, sizeof(*meson));
>  	if (IS_ERR(chip))
>  		return PTR_ERR(chip);
>  	meson =3D to_meson_pwm(chip);
> @@ -713,7 +727,7 @@ static int meson_pwm_probe(struct platform_device *pd=
ev)
>  	spin_lock_init(&meson->lock);
>  	chip->ops =3D &meson_pwm_ops;
> =20
> -	meson->data =3D of_device_get_match_data(&pdev->dev);
> +	meson->data =3D pdata;
> =20
>  	err =3D meson->data->channels_init(chip);
>  	if (err < 0)

Otherwise looks fine.

Best regards
Uwe

--eubsvsyh4nxc3g2h
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmso9yEACgkQj4D7WH0S
/k52Igf/bemJXcizDsmcCUjD01MGzlpH/0bS1Pi5czaX+vkWEgzUeMaAJUD7X2vM
I8xvJurDbcBQL0xLU+XcAlkdX+gcp8mEjC2mo0cgfvFn2kHT5Yo6eJcyFWbRBMqr
aoahb3H9w41Dd6lGjC6UozchRprfuXpQ+P+UqnQ6GxGSoUMdmGQrvTNKCuaFahPi
ApApifRxWcpxsgT989JqRItNDhn3yZrqH+pjwc853LwOTeZOyO366e4BfpDqMCZ9
+38n2m8+1Kdq9PuamBZjMkebiuzANrz6e6+oA6tGbqynMN289DGH/bkjVUDYNniE
xEftjov5Pjq3lGqYvmTxxm13H4bhVg==
=7JJt
-----END PGP SIGNATURE-----

--eubsvsyh4nxc3g2h--

