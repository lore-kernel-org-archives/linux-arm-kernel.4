Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99458606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 11:17:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QdT4z57e;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=YqluGjCe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sdmckifOBXHJUYGebPh1fDFtB9VNkASD1XWeDoCfK60=; b=QdT4z57eEKMrXUpFDGefaJEzcl
	k2vp5u1q8BELdjQq1UKygnYXoYyqe8bQrfq/ztiLqmxWzEcDYH6Z7zYeG4kvjwRMq5NMqHvSc/5cB
	zJDfDboH1BLfW0UWiucOOuwZNVPlzTFkedpUBOfTdd3gxMEgdXdnjmWpqAE6U30WMiIYThFXn9R6B
	pcQthRiotlkYm1wvZdWjzpLdygmmaWSz4XaXoQsQn5xVeaMth0wSHH636imGvw9VYxVNm9eXsZahp
	xyIJxYAm8Zxa6LvEl+N0l0u33hsMDy6PK1fEH5oLoksUtX6fIUzBK5uhGMkdNUNXkFqv/0bKBTCIp
	b2pMpyXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbc9K-0000000Ei7T-1fTw;
	Thu, 10 Dec 2026 11:17:22 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbc9H-0000000Ei62-3wTc;
	Thu, 10 Dec 2026 11:17:21 +0000
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id D38EF20065B;
	Thu, 10 Dec 2026 12:17:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796901436;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=sdmckifOBXHJUYGebPh1fDFtB9VNkASD1XWeDoCfK60=;
	b=YqluGjCeubsOPl7UrWmA0Yn7zgNT0OkVr4rK8JAuuPI+DrmvCAfDtyWKSAskhyPnmvfObK
	eVKVkpFL4Y3Cc/b1gI3mQW5hbCQJW2qjwko1L26+hkfYWvWZ0XVc1sq6ymqOmDwRMyvFic
	mnWRZikSgI4YmcL9lfyEH4EZVPzdSZcgzgDkqWmclsvxsfcjOpedcA0v8hvNlRAYGcZzkP
	APb6APpOoWA/de59bwGIx8PrMFN3vPxzn8s4ZpMu8dUS2yZFnYbfaM3Ez7bfI4QYXlSU6R
	oWveMfD3JHbUYMkPpxKNrFSePZ2YtRT9KQAxg8ENHK7TwfS7S5RKA97zli09Vg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796901436;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=sdmckifOBXHJUYGebPh1fDFtB9VNkASD1XWeDoCfK60=;
	b=Jo2BOTaMfZIqFsLYZBaPvRoL/MN8r0zzWNAoJ8I9ClHwe8h9h9pLBOfdriAK4nseocOTJz
	X61H1GTr4PY4nyD4TVA22dOPdbfec1pzyX59/kLO5hUaJll7z7g/Tu40Yh+UJZACdxFkM/
	QoVpVka1mJuu8ZbJyJpXOTjyElD8+TuEdxGCfrKjsxWyKvYp8bLq7OuEq4EJ6EfnLbbU7v
	ghI3qx8wLku3Hg9ZdYLlurupx8MfMlQWWVIr1uXDmDD2aOM16FlmVGMJRu81tkeWlF6S/2
	xEkYRPP2MvL5mZnlKt8PNJ5+pm18qRuEwsXsL/viCN/P6CRn7EveIgxXdJmC6g==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796901436; a=rsa-sha256;
	cv=none;
	b=c75Km1O/cd64w2N3gSUokvG/CGWk7a53focsr0/oe8RSIWXj6S/ZYR4dMemytcKR4O/jkF
	SXMRjxr4SBm8S7M7axFrou35JxN2J6V95qOPQ/6fFDNjpr8pCh3HXR9P+T9aHc6CdVxrLm
	ODgyhjAO9diBKCePZc9vwWMOvPok3K1FyHsyYVn8rSAj1eRemMowHGQ4fukiHmj1zm3s/g
	Tbk0uJmt0QtIonFhhAVCG9etMuFSCW8JRANd8BWF+nGno0QkP5vb6HkpT5UNt2jdLc82kc
	6y5nVi48he0YvfJEZUg3IDzcvnKy01sCZQdUGBTDIob38g/Y653GUQ8VafPqqw==
Date: Thu, 10 Dec 2026 12:17:15 +0100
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
Message-ID: <20261210-solemn-benevolent-zebu-ee0538-mkl@pengutronix.de>
References: <20261208064513.857997-1-zelong.dong@amlogic.com>
 <20261208064513.857997-3-zelong.dong@amlogic.com>
 <20261208-masterful-juicy-roadrunner-d840ae-mkl@pengutronix.de>
 <aa11fa0b-6539-4cf7-9449-f731c61e1afc@amlogic.com>
 <20261209-serious-bumblebee-of-competition-f732c9-mkl@pengutronix.de>
 <8bd70600-dd5e-4c01-9753-ef2f7944c0c2@amlogic.com>
 <20261209-courageous-auspicious-hound-9ec504-mkl@pengutronix.de>
 <c1cf4239-3f44-49ff-9e5f-cf21d949820a@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="uiyqk36e3pk3oim2"
Content-Disposition: inline
In-Reply-To: <c1cf4239-3f44-49ff-9e5f-cf21d949820a@amlogic.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_031720_138082_A81D4871 
X-CRM114-Status: GOOD (  18.40  )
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


--uiyqk36e3pk3oim2
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v1 2/3] can: flexcan: add support for Amlogic A9 SoC
MIME-Version: 1.0

On 10.12.2026 02:51:41, Zelong Dong wrote:
> >>>>> Please define a constant for the "2"
> >>>> sorry, this is a bit misleading, it should mean a count for glitch,
> >>>> which is a pulse width which will be filtered.
> >>>> so I update this macro name to FLEXCAN_TOP_CTRL_GLITCH_FILTER_CNT.
> >>> That makes sense. How did you come up with the value 2 here?
> >>   =C2=A0count =3D <3n * filter_clk_period>
> >>
> >> For example, filter clock is 80Mhz, filter_clk_period =3D 12.5ns, coun=
t =3D
> >> 2*3*12.5ns =3D 75ns.
> >>
> >> value 2 is a typical value.
> > So the value depends on the filter clock rate?

> yes.

Then you should calculate the correct value depending on the filter
clock rate.

> > At 8mbit/s a 75ns glitch filter would be half the bit time, right?
> > Should it on the bit rate, too?
> yes, at 8m bit/s, the half of bit time is 62.5ns (125ns / 2), they are
> close.

I'm not an expert, when it comes to glitch filtering, but I think a
glitch filter >=3D half of the bit time is to big.

So should the filter width also depend on the (data) bit rate?

Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--uiyqk36e3pk3oim2
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaxqKOAAKCRDMOmT6rpmt
0h7eAQC0c+Jh5kCfaDmK/Fg5C9pkYs8OJIzr9/uerw7BXsRJhAEAz/kVA0lEYBxh
Oa3FL/9bI1oG3HsiihNJwL3QHmNIHwE=
=/vI7
-----END PGP SIGNATURE-----

--uiyqk36e3pk3oim2--

