Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4895606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 11:41:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f/FnR2Is;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=FmsOuJkB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iVCikDlqPUSOgX8jYwluc8esegjnS2JI63C9ckiyJ/w=; b=f/FnR2Is789/e22qM+CXpnApFO
	nehbkiMpf4vqDj+pwGVpLwaaF3um6vwaMjoiP5efuCRswJCasp1oJK4LY4qQNepS3KBcK3fThrmkm
	/HA/2jRlrWHzpVt4ZLDSo5Mju7sk37Gh6ulW/OU2weyRn4JLPFQ/eFvgVz899AbZwCIm0PXi66NxH
	HJehOuBNPPPs5gWwk83GAILkC8TkYfoxHu/fuQzHd26p61fIJeh9fQfGU1XuJ2Z56JK3fCi9u8+C1
	E/rR/htEVuzaTVB5dZ3TU5x//M61AzIC20JJnB6Hg0dPnFdMl74uN5cIr3p4cemMjyaH0es8hfB5P
	llSL59ew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbG2y-0000000BtI6-0CaF;
	Wed, 09 Dec 2026 11:41:20 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbG2u-0000000BtGH-0aRQ;
	Wed, 09 Dec 2026 11:41:19 +0000
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id A0066202BA2;
	Wed, 09 Dec 2026 12:41:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796816473;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=iVCikDlqPUSOgX8jYwluc8esegjnS2JI63C9ckiyJ/w=;
	b=FmsOuJkBqzAf5taRE61qL7LEgO+qs9OKH1kmfoXxUd1FP2N1zFob0Y/6AYIPM9UQLth4TI
	OssnBQduJhkg1gJW5p1Fx3NeVGllEtfvQn+iXanjzyhiKW+/s6e1j07BsKRv4nbiQh0o0Z
	KxqxZWiMvgV6b/5JKTTBlCliiHgHUFzSf10am4E82zopTaKfsiYulhhlCkSHKFSiNerjpW
	+incmGhpLMyvqhW/DEzpdyLPh5AYKLh9h2d/pdWJQbYd/weBONvb/wJSqbahXTIzO/Wa2H
	TK4LAptFY0qnMKRP913BMzUn/ztaVaolPCEU02QKLBqiH4E02hOtEz6ya6/cFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796816473;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=iVCikDlqPUSOgX8jYwluc8esegjnS2JI63C9ckiyJ/w=;
	b=hAwL+LN6P1/83HO1SPM9vTvRR2z0LemRQPsMbWtmPpFpRQt1TtSnu9taLXH2MhL0PqUIPr
	I4NT298mZgZKG3Ndp5/NyaFXJKlqM7LSaesGWkwTlifTO7RyivXOupTXde+pjntLNtPD6l
	CA0aRCrW2Esqqvrus9KsFqTQu95SYje2D0Ip5w84An3mKRsqEMYxhJc/jJCvSX3w3UTh+i
	gm83w/gjc/Crnyy4aqETQhaRENGGx4kE8l5JoIgqxsTiGObYEB+jkT1t+nWVs1+UnEG+mh
	Z3655DTEDFhfZk8XvkGmD/Aygr5fB+wppyvsRpc2/uGZ717+3WTRio7CiOTjCA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796816473; a=rsa-sha256;
	cv=none;
	b=XE2JG9u1FjWSxxU2zqapM4PLnFS8TSX4OnpOCGX/VMmhV3zM6gCT4WHUoe6LqVlwkqCoGC
	kk8Z7nXOnQiT/quckrsh2Ihe82EJpF/clFdy0W7rR+32twkxLqgBogHJV1387PrnL1NsFs
	AapN1nrooL4I2WrAaUBy0PdXvDKGlq7SvgZtNUViL0dqnyf2HyI4f8qA/4HRDntwHIl2cD
	oZr3kSjOvrFxRjzo+Xdcx9kjb4syPL/Lqt3IFoEbaZmfHq1z+couOfffXSEZoj+4MZmQYp
	eqsEYdnMQcRm5M0ipfmTPA+Cz9xp4QmMduJ+h6DQX6RTyv/zyleyKGL0oLM6cw==
Date: Wed, 9 Dec 2026 12:41:13 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: Zelong Dong <Zelong.Dong@amlogic.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, Rob Herring <robh@kernel.org>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Vincent Mailhol <mailhol@kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"linux-amlogic@lists.infradead.org" <linux-amlogic@lists.infradead.org>, 
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>, "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>, 
	"linux-can@vger.kernel.org" <linux-can@vger.kernel.org>
Subject: Re: [PATCH v1 0/3] can: flexcan: add support for Amlogic A9 SoC
Message-ID: <20261209-psychedelic-saffron-urchin-7dc55b-mkl@pengutronix.de>
References: <20261208064513.857997-1-zelong.dong@amlogic.com>
 <20261208-enlightened-stalwart-trout-9a49e9-mkl@pengutronix.de>
 <20ea5705-88a4-4eb3-9fb6-ec7c8b2c3acb@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="7a3ey6lh4nu3w4hv"
Content-Disposition: inline
In-Reply-To: <20ea5705-88a4-4eb3-9fb6-ec7c8b2c3acb@amlogic.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_034117_291712_C0F2EC6D 
X-CRM114-Status: GOOD (  16.40  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--7a3ey6lh4nu3w4hv
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v1 0/3] can: flexcan: add support for Amlogic A9 SoC
MIME-Version: 1.0

On 09.12.2026 11:16:59, Zelong Dong wrote:
> =E5=9C=A8 2026/12/9 3:27, Marc Kleine-Budde =E5=86=99=E9=81=93:
> > On 08.12.2026 14:45:10, zelong dong wrote:
> >> From: Zelong Dong <zelong.dong@amlogic.com>
> >>
> >> The Amlogic A9 SoC integrates a FlexCAN controller. Besides the standa=
rd
> >> FlexCAN register set it has a second register block holding the top-le=
vel
> >> controls (version, DMA configuration, timestamp and glitch filter), an=
d it
> >> needs a dedicated "core" clock in addition to the "ipg" and "per" cloc=
ks.
> >>
> >> Changes in v1:
> >> - update FlexCAN driver rather than a new driver
> > Please rebase your series on top of
> >
> > https://git.kernel.org/pub/scm/linux/kernel/git/mkl/linux-can-next.git/=
log/?h=3Dflexcan-spacemit
>
> Neither linux-can-next or net-next/main include A9 clock & power patch-se=
t.
> but flexcan driver rely on them.
> can I remove DTB patch from flexcan patch-set, until clock & power driver=
 is ready?

=2E..or you can mainline the dts changes via the ARM SoC tree, after the
dt-bindings are accepted.

Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--7a3ey6lh4nu3w4hv
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaxk+VQAKCRDMOmT6rpmt
0p8cAQC3YE8sMjbonQMgkFNf7+KmeZRl2VC/1Ii7cTc+E4v4WQD/cwAFm0FBz6a3
8WQhByx/PyC8FML06c6KmQFeERloeA4=
=vMgf
-----END PGP SIGNATURE-----

--7a3ey6lh4nu3w4hv--

