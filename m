Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9366F606A325
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 21:03:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JzYiwd84
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RhnrJF4g1KtRTAwNPnhOKb+/BE6Na7/H4p1KgsFz6AY=; b=JzYiwd84BzL92tp8NMntqA7nEH
	+2NWesByeJIAkyX/2/lQ6ANZYHkidiAw5A7cpZ7lzpiyJgqFb0YAkGiLZ3mgq+lyGNGmLpEjiDM6U
	rjd5yVswWi+LjD8/tq8insrFZ8anS4RfB53UydwsSNZmpSQZ1z+cMlGHbUcmsgUtzZe8orHsP/liD
	VMjbkvJwhOf1Pcgwtrp3A3nKf7yQp8x4yc3qoMRlA5S3mJhxZ/rPgoRWRW1XDb6c57Gd0dy6IBbAu
	O0lpaSi8wOx0c5mefCQL536rNW0Zi1G/v/gKy3akyS+qUBsIf3439oTVnpBv/HcX5CFvUgbMDMfrQ
	POhiqSlQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblIf-0000000GdAr-29oQ;
	Thu, 10 Dec 2026 21:03:37 +0000
Received: from leonov.paulk.fr ([185.233.101.22])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblIc-0000000Gd9L-3Rgc
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 21:03:36 +0000
Received: from laika.paulk.fr (12.234.24.109.rev.sfr.net [109.24.234.12])
	by leonov.paulk.fr (Postfix) with ESMTPS id 6A7B73700F70
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 21:03:32 +0000 (UTC)
Received: by laika.paulk.fr (Postfix, from userid 65534)
	id 62F3BB8AE2E; Thu, 10 Dec 2026 21:03:31 +0000 (UTC)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
Received: from shepard (unknown [192.168.1.1])
	by laika.paulk.fr (Postfix) with ESMTPSA id B219FB8AE19;
	Thu, 10 Dec 2026 21:03:30 +0000 (UTC)
Date: Thu, 10 Dec 2026 22:03:27 +0100
From: Paul Kocialkowski <paulk@sys-base.io>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>, Jernej Skrabec <jernej@kernel.org>,
	Samuel Holland <samuel@sholland.org>, linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org,
	Andre Przywara <andre.przywara@arm.com>
Subject: Re: [PATCH v2] pinctrl: sunxi: Implement function_is_gpio
Message-ID: <axsTn5SO6khi4OgE@shepard>
References: <20261205114659.1111076-1-wens@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="5TV+65pXESBzPCya"
Content-Disposition: inline
In-Reply-To: <20261205114659.1111076-1-wens@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_130335_190854_4BBBC245 
X-CRM114-Status: GOOD (  22.83  )
X-Spam-Score: -1.9 (-)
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

--5TV+65pXESBzPCya
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi Chen-Yu,

On Sat 05 Dec 26, 19:46, Chen-Yu Tsai wrote:
> From: Paul Kocialkowski <paulk@sys-base.io>
>=20
> The function_is_gpio pinmux op allows the core to find out whether a
> GPIO can be safely requested from a pinctrl property and requested as a
> GPIO at the same time.
>=20
> This is especially useful to request a GPIO with a particular drive
> strength, which would otherwise not be possible on strict sunxi pin
> controllers.
>=20
> Match the "gpio_in" and "gpio_out" function names explicitly.
>=20
> Signed-off-by: Paul Kocialkowski <paulk@sys-base.io>
> [wens@kernel.org: Match explicit function names]
> Signed-off-by: Chen-Yu Tsai <wens@kernel.org>

Thanks a lot for picking this up!

All the best,

Paul

> ---
> Changes since v1:
> - Match explicit function names
> - Link to v1:
>   https://lore.kernel.org/r/20260517171405.3697469-1-paulk@sys-base.io
> ---
>  drivers/pinctrl/sunxi/pinctrl-sunxi.c | 10 ++++++++++
>  1 file changed, 10 insertions(+)
>=20
> diff --git a/drivers/pinctrl/sunxi/pinctrl-sunxi.c b/drivers/pinctrl/sunx=
i/pinctrl-sunxi.c
> index bf4ec4665e2b..4c37769d4226 100644
> --- a/drivers/pinctrl/sunxi/pinctrl-sunxi.c
> +++ b/drivers/pinctrl/sunxi/pinctrl-sunxi.c
> @@ -828,6 +828,15 @@ static int sunxi_pmx_get_func_groups(struct pinctrl_=
dev *pctldev,
>  	return 0;
>  }
> =20
> +static bool sunxi_pmx_function_is_gpio(struct pinctrl_dev *pctldev,
> +				       unsigned int function)
> +{
> +	struct sunxi_pinctrl *pctl =3D pinctrl_dev_get_drvdata(pctldev);
> +	const char *name =3D pctl->functions[function].name;
> +
> +	return !strcmp(name, "gpio_in") || !strcmp(name, "gpio_out");
> +}
> +
>  static void sunxi_pmx_set(struct pinctrl_dev *pctldev,
>  				 unsigned pin,
>  				 u8 config)
> @@ -974,6 +983,7 @@ static const struct pinmux_ops sunxi_pmx_ops =3D {
>  	.get_functions_count	=3D sunxi_pmx_get_funcs_cnt,
>  	.get_function_name	=3D sunxi_pmx_get_func_name,
>  	.get_function_groups	=3D sunxi_pmx_get_func_groups,
> +	.function_is_gpio	=3D sunxi_pmx_function_is_gpio,
>  	.set_mux		=3D sunxi_pmx_set_mux,
>  	.gpio_set_direction	=3D sunxi_pmx_gpio_set_direction,
>  	.request		=3D sunxi_pmx_request,
> --=20
> 2.53.0
>=20

--=20
Paul Kocialkowski,

Independent contractor - sys-base - https://www.sys-base.io/
Free software developer - https://www.paulk.fr/

Expert in multimedia, graphics and embedded hardware support with Linux.

--5TV+65pXESBzPCya
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEAbcMXZQMtj1fphLChP3B6o/ulQwFAmsbE58ACgkQhP3B6o/u
lQzZkw/+L84UkqimFkXgO09WpFtDN5pfIyz2Y1ecSHbs9x7juk3vZLy6OaNf23vz
3Hrgxah8aZHTSk8FigvbO34pA53P/8hmPrW9QDwuha/wy4AzfgCiaBY1AbvIoklk
8pEq5TkUvJi68vtC+rl3lN2jdDfFCPmUujKIZMqSVbVrpn+2ycNGcNz+KBLDSTXK
3rIj9SO/vDqS2E3Qgsl/6+CvHMN2wuJNFL7aY6H3jRKig+6fRsZnewpxTk0xblsW
xU5JbzpR38wXvPOQCAior6oEWyOZt6sfv9VedfUuOmWZk/QlcmW6PDd0zF1J6m+4
okknHcsQwU+f3e6tidYoNmOt0tDl+mYgQBZiHzyLZqhBvd9OCyFH5Te+qWXP5JVY
W+RRvJx/l65ukagsuttc2gUQhBNC/vO6nyPCkDu2ulLdlPbRhosXO2W/ofcbRuA7
RHPumz5SSh73Hi5Au3HtSZ0H7C43BglmZ4k6oeEpPSCCfWFS1JZrHzTCKHlNp4WR
K7jxRrmfiIqyqiMZUxENX4d7bMPiVss54tAalkd135duyFBMjv+bbRunbv7pQvsX
mC0no648sL8Pv/d1ualACfPeJKweIZztjuAMpPM7w2vakDgjUp+LVPyvQjKqLrwW
o2TcQ97YaBG0dSZZIse71kfa7+kSNrxtkxIYna/wa2F6zADjD4k=
=/Fr5
-----END PGP SIGNATURE-----

--5TV+65pXESBzPCya--

