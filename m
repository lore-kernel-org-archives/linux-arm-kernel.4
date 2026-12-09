Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7A5F606A68B
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 16:39:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yX8JzhI3;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q3iSlQkQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=igz2mJwVjF615ifDXsgGTyL+nR/+NkxA1F3ZD+5XVaU=; b=yX8JzhI3h8OAegS1IQOJDU10id
	l2VclLJXvNNnIEzFBMJZOSkrkpp/6lI1KugAdI3zclWX2oIvi9MUYet4alWtwODBhu49PdAfNeI5o
	G6Nxy28nX8BsQ+6FmVly7yrFkYh6LaGVhTJVLqMbx6wr1Dsf1ao9a8kjTt8gQtB0ZGjUM0nsdcNYd
	+gbYTmfU0C+FrYOvDh1M/baBwqmPo4gbRIfVpsl3QPHitC912PyC1mBd4bxgiwip/lR9TSSjIf6o+
	Vv5r4ed9pTScJbE4QsldxWGpx7XJlVXb6muCgWxVSgiQ4MySFyGWM0GbvaXYSwjztikCuezN7eaMM
	TkWEpTqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKhD-0000000Cewz-3bLW;
	Wed, 09 Dec 2026 16:39:11 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKh2-0000000CeqL-2Mvn
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 16:39:06 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso10102385e9.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 08:39:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796834339; x=1797439139; darn=lists.infradead.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=igz2mJwVjF615ifDXsgGTyL+nR/+NkxA1F3ZD+5XVaU=;
        b=q3iSlQkQGgn2nl90ifgFEWJSkNw/MKtdqS5De2QJPZTVkInsZ/j3RozbbKIFdHqY/N
         OANizcrwuqKd4R9rXKKJNeAeFi/P0qPArQFQnboH4Na/qNFtcd0CyL/zTGcK6me04U6C
         h2Wh70k8hGCWQuK/qPkOOU3lElqnIzly9RT8P8z7qbqHxIV/22jZIpf3kiOHih3lAdIK
         PJi7B0mKkvWxW1J54jU5qh43EMKB9zfgjVlAF/lB1exJYFzt+yaGK6Rk32CySthSIgjs
         vOhulsLwIB4K5/G3nsvWR+mkpDTIiyHlsGwIWPeHLQOLR6H3GgQmsvhA5SCJjK7UP7vJ
         25rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834339; x=1797439139;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=igz2mJwVjF615ifDXsgGTyL+nR/+NkxA1F3ZD+5XVaU=;
        b=JXK1ZPhfDwfjCKxlA0ZQqbz1lADjmH9iY0p/NV7bGPP6IckhUF5TzIWTG4KFld0G11
         3n8/qrgGR/k0Cz33LAbRvh65vUdPlTFVkOMDbvSsEePcfq9tS+RCUNJNyNBVb84FZ7nR
         IA558/a58U3yCF/vVrJtdakhRWQ1+5Sg9l02Ccfceh1+JtbjLf3BqyUSm06g53jYlRgv
         u+7vFrxxNNSk+DhW84ys3GJzVhz9b6kF14jZpidNfSzaBZk48qtHHYoGI1l8DaSIRacY
         oGethT7GmYDAPZleHeYSL2XAPn3a5NLGmnf73zLWvAiLalZ6BFmYpecMe2M2lMVZ8qH8
         uXBg==
X-Forwarded-Encrypted: i=1; AL+hErGfX0JRv3qFICwukMJtBJi+yqzw2ijpnjMqxVsX+Nt6hPLVw8oTozvABwKSbeKCerbl8ibqitKT/KIJXOlNPSQl@lists.infradead.org
X-Gm-Message-State: APuU4Z9omohKlVKe2QUj8Yr8AU9osTrZwZ1zy2tpjSjW74dO9CNrVfc8
	gisSBIryBSdnqFhMJJjJhEJN6vql5kAMN3UHSBlaCzNT42uPumN3OvlE
X-Gm-Gg: AZFdTZcNKIjkg+j5lpXHb3C2UuIswSvdMCusyC23HyNiI4au4/PACpz/2hq1UXE9Lls
	FSlZ/4X1YxHqi2y1Sy+Oe3eDd2zGj5zE/2EtvzmXdjIkGfncfBGHx6ONIovnScnPxT3b9+sRQxO
	24CgYfAreQASMObhcOeUyaZl1BPhCdiBTUh99slSTyKkN7Bg0b2TcsSDqJ6i+tFlgTFg3ZsQ+wg
	UzFc2HwiWGOjcwKmyEbv2WgR80VvgJEOFjGwxMsBpENd59+biHuKbaXJj82HgdW28B9DBBjKTo5
	STVAWTGVsf5nAQ4NNP4SXLu/9UV0rgqXXV4Pxq/lh/l41KTap1k1wbZMiG6/27mjIyCo+pLgWB1
	h7t6It0YZxoIwdGC1I+DiWlZV5hiq2Uh0rXA60+oqaISRAQ8Jx9i40NjWqN7MjjXoNxT/piF993
	wMRUc71ZYFBw57OnBWreP6iGVkmPxRHelO2zJen+oS71ZZSTIuFTMddMpo/LxRgqPl3HyUTHNny
	HVcAH+EE/Zp3uJv9iG2v/wVDg1+m+NZqdDgC+jEb/rO3A4VfVVcGl706wH3PtDflejoV+UCO4ij
	Z75slRoJLrz2NxGzMWqrXAID/5AGr4Ba/tKkXe3+yXKCPNuMcPnYYVyJmE0fqQX2r7RRdV8hDd+
	L4PQYlFad2i92KlsVyTdm9Ee+v6VlTVtM212RmRpCLmJlCvTog8qQYCFPNtKpUKx7MJfQ/4TE3I
	SawZshdTz/03vtQ9rVQvUIpD3p0U+Hq2WACy2D6qFLZ7okR974WA7THmMDWebPdKW2yK1fD0gjl
	bh51YE2rACVL3TTDIVVhQncj++zAtpVizrfOcN9jFTeVJ91czg1XXJZpqk12QIXMA==
X-Received: by 2002:a05:600c:8b56:b0:4bb:875b:3d91 with SMTP id 5b1f17b1804b1-4bc0ed447dfmr66342465e9.30.1796834338563;
        Wed, 09 Dec 2026 08:38:58 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5d60sm7822270f8f.16.2026.12.09.08.38.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:38:58 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Linus Walleij <linusw@kernel.org>, Chen-Yu Tsai <wens@kernel.org>
Cc: Paul Kocialkowski <paulk@sys-base.io>, Chen-Yu Tsai <wens@kernel.org>,
 Jernej Skrabec <jernej@kernel.org>, Samuel Holland <samuel@sholland.org>,
 linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-gpio@vger.kernel.org, Andre Przywara <andre.przywara@arm.com>
Subject: Re: [PATCH v2] pinctrl: sunxi: Implement function_is_gpio
Date: Wed, 09 Dec 2026 17:38:57 +0100
Message-ID: <cQ-tPVhYRU2bL40NujAbmw@gmail.com>
In-Reply-To: <20261205114659.1111076-1-wens@kernel.org>
References: <20261205114659.1111076-1-wens@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_083900_650047_E2F85CF3 
X-CRM114-Status: GOOD (  17.20  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dne sobota, 5. december 2026 ob 12:46:58 Srednjeevropski standardni =C4=8Da=
s je Chen-Yu Tsai napisal(a):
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

Acked-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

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
>=20





