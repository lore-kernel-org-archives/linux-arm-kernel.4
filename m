Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54CED606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 08:30:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qT/yvgDZ;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Gi6etfMh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ba3X0YVN19zmka6nkIwqFzSoemQXYM2g1R8L6mz+UlA=; b=qT/yvgDZuL3nCj1ev2uJAaTPuD
	hegkURi7QczQr/2CiHNu8Dd+D9WjJGJ4JcwPsenNSPvywgjEadxKbzcO/0kmfvawFfNamunQTRQmz
	H6yyGhq336fia9l0+FQ4XiwtcnUbGBqWVj3AZs4CqmPubTpdpwN866c8o5nSSsGnRi5HqLfvsZCmQ
	0csseCEEnfHJBSAraf9eHH2lPs6en3ZjsvpfhjPFkvyCPf+tDpVBX5asu6fZ3QVyu0TtcUxxTYV92
	JswpQTiEG4pWmI++QRSXNYLPt81MEoE7lgEevjU3qSxqhQSsaBRkDWzoCPsx7G+5O0xedNIi82C6V
	kGtzwa1w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwm7-00000003lPh-22ws;
	Mon, 30 Nov 2026 08:30:15 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwm4-00000003lOq-0v78;
	Mon, 30 Nov 2026 08:30:14 +0000
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id CF5C4201783;
	Mon, 30 Nov 2026 09:30:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796027410;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ba3X0YVN19zmka6nkIwqFzSoemQXYM2g1R8L6mz+UlA=;
	b=Gi6etfMhcb84CLAu+pfbS4Uys6ldyesI/GIAQgODiAwjLx4kWpZX2kNYm/h3MCKwDoBEPF
	B9uD0r+et02IG4MdOfKw/aD1kLW3UfIUSLDr1eM1+UWgUIRT6xqt1njED//vF7Z8hEUo+X
	aqU/1+6B0vVXKAx7PgYrHjxFE01yOI8NpwcfNt5oz6hVb4MupGdqdlZgVkakBbbJr/4Jdj
	9H8wxyeEHmFBmD6p5IRNsAfWMrRX3WIQUIZNOQfDUxej6WYnfBI/CsIBeG/j4TOqbKHE3d
	58zvrhnvlnGQzEmlVRSMyIZ/gvf+khSSVM4NVYPpSHropYQbd164Pns4rJrIQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796027410;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ba3X0YVN19zmka6nkIwqFzSoemQXYM2g1R8L6mz+UlA=;
	b=el/NJOXZ6Oe7scNOlMgjet7I9KlpX0W1rsKy4xQDt+x7/DOgbMnxTri81BREw5vfWv43AR
	MjoG3wg2dKLbWWwTe7iFEhcMmwuBN/l4rXSVbI/AHEleDlyqWudYeTOnTHXJqkaOSssf+f
	selOlISZS+TCTFbMdDxHoKk5Wsw59tD1X11LYOWgoCIbXhPcwslvhfCjcdKap3JuJiA+Xy
	9DfJaecO627O2CdbjwgOzr5RmRwWbe1aVsapQxIVV9jXCH6w9JjKT8Sx6wc7uqHVbBMqo3
	8Be3tcylAURRFhdjW6/nofPrW1luorbOtFnUFQMR95MHVXbR9hF8QmOHz7qTKA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796027410; a=rsa-sha256;
	cv=none;
	b=TUvZgKLkwwjf1IeORbCiWLPaLHh9M4tWWVI/Qcw14QeFI1sYpM1pkstpsO06pljQ0hw15F
	61Ni2f79969Y1GwUCtxaUMgLfTaBme58Ib29gXOPm/qf5vpDS3L+KTkbmu69LaQz2ljdZJ
	1I7d6fxwzw0IwdXoEASk8uEm0E1+5171IqDDqowse/FPmkhlfM1XPDVpw+frHmYBKNpKbb
	BJg0oVTOlYUs9btlG/9aqSbGJubbzYLTGpLNuP1zloojD2Jlys9p/7FGNhtlQEl9+s74GS
	e07DJM8xAfj8l6JdMQdqKg7BvD++p+zrUBS4A66V2/lmjM9QgNYD7jUa9OoxtA==
Date: Mon, 30 Nov 2026 09:30:09 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: Zelong Dong <Zelong.Dong@amlogic.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, Rob Herring <robh@kernel.org>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Vincent Mailhol <mailhol@kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"linux-amlogic@lists.infradead.org" <linux-amlogic@lists.infradead.org>, 
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>, "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>, 
	"linux-can@vger.kernel.org" <linux-can@vger.kernel.org>
Subject: Re: [PATCH 0/3] can: amlogic: add support for Amlogic A9 CAN-FD
 controller
Message-ID: <20261130-wakeful-rainbow-wyvern-dbdfec-mkl@pengutronix.de>
References: <20261120080820.3340646-1-zelong.dong@amlogic.com>
 <20261120-positive-strong-rooster-bb80bf-mkl@pengutronix.de>
 <6dd79fd6-1504-42f7-9600-d915162acf53@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="jx4m7vhszl7o6ff7"
Content-Disposition: inline
In-Reply-To: <6dd79fd6-1504-42f7-9600-d915162acf53@amlogic.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_003012_426925_0B66FBA1 
X-CRM114-Status: GOOD (  13.03  )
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--jx4m7vhszl7o6ff7
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 0/3] can: amlogic: add support for Amlogic A9 CAN-FD
 controller
MIME-Version: 1.0

On 27.11.2026 12:09:54, Zelong Dong wrote:
> Yes, A9 CAN Bus Controller is base on FlexCAN, but some registers are
> appended, and not for NXP chip,

Was this done by amlogic or is this a newer FlexCAN core?

> #define CAN_VERSION          0x3800
> #define CAN_TOP_CTRL                            0x3804
> #define CAN_DMA_CFG                             0x3808
> #define CAN_TMTIK_CFG                           0x380C
> #define CAN_TWRAP_INT_CLR                       0x3810
>                                                  /* 0x3814 - 0x3818 */
> #define CAN_TIMESTAMP                           0x381C
> #define CAN_WARN_INT_STS                        0x3820
> #define CAN_MB_INT_STS0                         0x3824
> #define CAN_MB_INT_STS1                         0x3828
> #define CAN_MB_INT_STS2                         0x382C
> #define CAN_MB_INT_STS3                         0x3830
> #define CAN_STS_REG                             0x3834
> #define CAN_ECC_ERR_ADDR                        0x3838
>
> In my opinion, FlexCAN driver is only for NXP chip.

No - spacemit K1 support is currently added.

> Do you think I should update FlexCAN driver rather than a new driver?

Yes, please go ahead.

regards,
Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--jx4m7vhszl7o6ff7
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaw00DwAKCRDMOmT6rpmt
0rvlAP9Q168HWGGA6poz11FGERCXWY029QIu/3TYseNbmr5oNAEAuwBRrLtBGIkT
SO1/+9YnXoW61OFZ2/UJbSTseieObwc=
=BSU6
-----END PGP SIGNATURE-----

--jx4m7vhszl7o6ff7--

