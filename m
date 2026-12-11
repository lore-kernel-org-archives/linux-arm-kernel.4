Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEE4A606A329
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 07:53:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gsiq2CAv;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=KxQP4BTS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kHk3nc6i5RX5PWXB8Z7/Yzf9hr5uMVV1GBcowlhsqOo=; b=gsiq2CAv9bkS8fdAMdzD82Wglk
	DFoLwSk+8mu+fJzwsBbjr7pggUW8eZngl/bOJ/xqQ8VFqg+fv3KwSHLWaMR9alY9vaOScHiX9Qh4R
	KPhkkvd9tYiQ/VYsroUXOmRF4bHDiX79ymHR6S52kFuLs4WxPpwvW6U2sheESgpSzBHo9DzFQWXgY
	FN6OdAsNuDahnUjBWi0RdNmvfAORAIVdfS5oHtZHyS6SP2zlXtabiSQGjsZ8ehSHy/tw7XTFD0cue
	jJIdhcKx4rXtUmfbu4AJew99N0toFA4b+5A7d48WQdo5cwmIUa2S24rKtQFKHr2dVPzyG2AIcf7el
	Ou20IBqA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvRa-0000000HaPV-2FU6;
	Fri, 11 Dec 2026 07:53:30 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvRX-0000000HaOl-1FAx;
	Fri, 11 Dec 2026 07:53:29 +0000
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 88C32200B8F;
	Fri, 11 Dec 2026 08:53:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796975604;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=kHk3nc6i5RX5PWXB8Z7/Yzf9hr5uMVV1GBcowlhsqOo=;
	b=KxQP4BTSIZtBuwnV2KHL3MgG8HAq5Pyl3U69rSiHde0G6U9E+ReGd9RbCcMcpzFfvpW7Ys
	I9OEKqO6hSxmUKvwrWYsifj3rO0q2P+B1ZER0vmxjyF3bkuxWPNKbsVbobOKO/obE4uPuH
	CndV+w3GTIFO3c2ORP45OnjNlLWb1+pf2tzbabKeGTr5TJxAvJdP9PfOzmKM8my8wOCUEk
	DlU3INiCzyun+sSfMl+W0MuAzzjGpjKMczQZHuT2C6dRlrLwZnbvqjk+Z+GMX2tzHhM/ym
	LyeVY07z1YC7BJ4erqGqj5eJh5glXLrZdDxZ3K54qP3o09LScszWLHCORKVdxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796975604;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=kHk3nc6i5RX5PWXB8Z7/Yzf9hr5uMVV1GBcowlhsqOo=;
	b=O1IKUU4XG6XFkQUqNLJhnwvU7eUA9CaK/Q6tc4Ymiju5CocdFJeSpWoOMvSEL80UP1VwYv
	j2zB8zfR2n2X2yWLqnJ5lumQj9aZV9PMJUNARdjhEKsiZg/kt0RkgT/WdZpwFGyN9PJeL7
	uOrH0ArZZZso/EZn5mTcP2FfPOGRSb2w9zrSy3eIbfxU8PdPOVqSNzJjX+tgLpbiPEyO03
	cSwafsNdTuyb23sQ8J3yLKBPftu56Rb4WxhaJEx121LONCVstzRQMGvedAVlMk9x0yRb0P
	8mpyxPAx4qQ+VAaF+GO3n5I62sbzRaPA9weCEr0AbShdX7nHizsGsYuEIzCJdg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796975604; a=rsa-sha256;
	cv=none;
	b=ZzBWmpFqm3CfBt5v9mr6sAyuP/zmPSx3adNkNNnPg5Bo4vwdEOuoyfkmHXdSlZgFJYJR+X
	qMu9kRXGkWanaNBpGiRFUa0+ykWNWtxmmYoDACXT6Vu7sVxbs4gzlcxVzpyfcgfT0eUVnG
	ThMJRDgCYMy7lqWEZwOZ7+pJaHFv47TDxLPY2TfznOZGcSLMTF7LSsOoJ9n8Oo6FGeG0GO
	kcXJji0rwxA2nY/hTFCsVrx1BoY3qh/y1uF1s4cMhJxg3GlsOPe5qYEYlixBJmwu2WWWX0
	XSNZcKHYDf8QsYzgrwztRWWRzAv+nmTkiLW2melHTJRkSqT+zzJ7uiaShWH0xQ==
Date: Fri, 11 Dec 2026 08:53:23 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: Zelong Dong <Zelong.Dong@amlogic.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, Rob Herring <robh@kernel.org>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Vincent Mailhol <mailhol@kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"linux-amlogic@lists.infradead.org" <linux-amlogic@lists.infradead.org>, 
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>, "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>, 
	"linux-can@vger.kernel.org" <linux-can@vger.kernel.org>
Subject: Re: [PATCH v1 2/3] can: flexcan: add support for Amlogic A9 SoC
Message-ID: <20261211-amphibian-giga-bloodhound-2f73c8-mkl@pengutronix.de>
References: <20261208064513.857997-1-zelong.dong@amlogic.com>
 <20261208064513.857997-3-zelong.dong@amlogic.com>
 <20261208-masterful-juicy-roadrunner-d840ae-mkl@pengutronix.de>
 <aa11fa0b-6539-4cf7-9449-f731c61e1afc@amlogic.com>
 <20261209-serious-bumblebee-of-competition-f732c9-mkl@pengutronix.de>
 <8bd70600-dd5e-4c01-9753-ef2f7944c0c2@amlogic.com>
 <20261209-courageous-auspicious-hound-9ec504-mkl@pengutronix.de>
 <c1cf4239-3f44-49ff-9e5f-cf21d949820a@amlogic.com>
 <20261210-solemn-benevolent-zebu-ee0538-mkl@pengutronix.de>
 <8b53db4f-678d-48c4-8740-6dd627833bbd@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="bxpf5nu6a6a5impc"
Content-Disposition: inline
In-Reply-To: <8b53db4f-678d-48c4-8740-6dd627833bbd@amlogic.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_235327_802986_F6C5E1B1 
X-CRM114-Status: GOOD (  24.22  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--bxpf5nu6a6a5impc
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v1 2/3] can: flexcan: add support for Amlogic A9 SoC
MIME-Version: 1.0

On 11.12.2026 07:27:42, Zelong Dong wrote:
> =E5=9C=A8 2026/12/10 19:17, Marc Kleine-Budde =E5=86=99=E9=81=93:
> > On 10.12.2026 02:51:41, Zelong Dong wrote:
> >>>>>>> Please define a constant for the "2"
> >>>>>> sorry, this is a bit misleading, it should mean a count for glitch,
> >>>>>> which is a pulse width which will be filtered.
> >>>>>> so I update this macro name to FLEXCAN_TOP_CTRL_GLITCH_FILTER_CNT.
> >>>>> That makes sense. How did you come up with the value 2 here?
> >>>>    =C2=A0count =3D <3n * filter_clk_period>
> >>>>
> >>>> For example, filter clock is 80Mhz, filter_clk_period =3D 12.5ns, co=
unt =3D
> >>>> 2*3*12.5ns =3D 75ns.
> >>>>
> >>>> value 2 is a typical value.
> >>> So the value depends on the filter clock rate?
> >> yes.
> > Then you should calculate the correct value depending on the filter
> > clock rate.
> >
> >>> At 8mbit/s a 75ns glitch filter would be half the bit time, right?
> >>> Should it on the bit rate, too?
> >> yes, at 8m bit/s, the half of bit time is 62.5ns (125ns / 2), they are
> >> close.
> > I'm not an expert, when it comes to glitch filtering, but I think a
> > glitch filter >=3D half of the bit time is to big.
> >
> > So should the filter width also depend on the (data) bit rate?

I think that in the medium term, we'll need a user-space interface to
configure this - but that change is outside the scope of this patch.

> The filter width only depend on filter clock.
> so, should I update the value to 1 (37.5ns) ? or close it?

Why do you think now that "1" is correct, when you said previously "2"
is correct?

If you say, the filter width depends on the filter clock rate, you
cannot use a fixed value, but calculate it on the rate of the filter
clock.

regards,
Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--bxpf5nu6a6a5impc
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaxur8QAKCRDMOmT6rpmt
0pr5AQDxDi1rDytsaTAFgvp6XShx16ez+jV4wSpNyG7kEW+QwgEAw8+Y7L7s4k43
HVbO1iXnaS2sOzB8WQHkEYlV0rsOQQw=
=iCw0
-----END PGP SIGNATURE-----

--bxpf5nu6a6a5impc--

