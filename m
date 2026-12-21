Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CDD9606A338
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 10:44:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eM4D+4o0;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=dHiFfTYp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=b4rBEI8nh6c6rjZGMinCJYNuOrsxSPfTJaJV1JZGyeE=; b=eM4D+4o0mtI5UtRG9FMgWPZkJ8
	7gkM5uPQ5hQaf1HmdgxUIEy9GaIzr5n/rHZ31mnPWsznER0Ig3dJreqPe1giJIsb5VSI5ZBaJhHGw
	S1Nv8OWLAk/Sac0x6Ev/OiOFXTibxW5rhT26VwGA9LIZNL9zD0IKbfXvJfzdRd9v04Abj0iZcQJDy
	A8gytR/Mht1fzbMvzb1EZmZJeAX+CI1u+7IniZb51DEhnaBGzxL0N5r3HKBmel66JBsyv7Xxz0gnH
	5JPsT3zd0y8KOI0cCew+k7Fgli/tfUi814Pbah9do9F8V5gyYfIwnixOz7s/KPXqjORhA0iznBl1l
	fzvBMe3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfarx-00000007kTl-42Q3;
	Mon, 21 Dec 2026 10:43:53 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfars-00000007kLc-0Bea;
	Mon, 21 Dec 2026 10:43:51 +0000
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 3A7CF2016D9;
	Mon, 21 Dec 2026 11:43:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797849825;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=b4rBEI8nh6c6rjZGMinCJYNuOrsxSPfTJaJV1JZGyeE=;
	b=dHiFfTYp7iFHkmQ/ewHJE2/O041MJMbON8fb3lkO6FIScEQvKAL5EEDpP2TPyCZFeBSQT4
	Gzt6WCj0O9d/kcR9BfuoUNE1PhkuaM22vrLsh34b5z4c4IUkVarBCBSP+Q2a42jPAEuXPd
	duFDcf81ubxd87Qq4sToGktX5X6siE7xrUSuDEG6eFIQDIXSGyfkW+ybkLTcPStvE6iWFe
	KMql+rLahMBkW/e8NfeLN6WDKTEnG+VBItAyRV9NV8e6DZ1kmu/HC/lg5xM+43WW0mBeeq
	o4XiRZqy8nu02RSULCJhPbmT4H4bMSlz0J8OBMI9fG0Lg7eWt7V6s21FOZzwGA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797849825; a=rsa-sha256;
	cv=none;
	b=YIWxPOigX/KCcnC7hzQm9OIbzPLvCUt9nO96VV/ilBCBdMgOXpvxJslHFPl2Vs2goN4kr7
	7Lx3drEDjCPl4jElgk2/SLi+PcijnbOnkvHzVcyWfkDrXHpnqqbGDv+PCVYK+nMtAHepJB
	z6ihE2eA0lMbQ+CB3HOCSBklSI5aKxfTzHkjVRRZZPacuV5/nbfFgK48OHkA5M+AJXSZuv
	vVamGLlHrUS14Vqa+aG26BLWH/9RxoNrngGBam8J+ducpADzYGHWuw+gWef0ZpQBqM8Th2
	UCDQ6u3rk/kWzUZVrn/1BaAzShvJf3+RS3/UPAjK3qeX5F4Ladcmx6ShV/oeRQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797849825;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=b4rBEI8nh6c6rjZGMinCJYNuOrsxSPfTJaJV1JZGyeE=;
	b=Gb1YRUyb/8YV7bGpf4/gRntuEo0aDHbEJBOPOUxrleMRciHAHf37+3lrP2b5OfMmuoqQ+Z
	leADoD2YQg3MAuR+zKyYFTrklNAGjvKDk8Y0ZvF6eC9FQW8WIzcmX7MgO2Z9m3XCOSbxCd
	gqaLTB/Q6L3jOiJybskeYVXEmWxSVXegmO7PiTE3kROnu2aDgun16gsYt6V/mpQZIWi+NT
	vGP+i3JIBjkl0Sklj8UkWzErgwZqlg5ixwDjN5Jqmbwpm48s9ATc5KXCKBQWK/rEOWfWB5
	d1mnYYED1+p2DNttJ/uPv0DKXs3POKSJUU+M7dcpLMqLo922lKbsBlih2tThwA==
Date: Mon, 21 Dec 2026 11:43:44 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: zelong dong <zelong.dong@amlogic.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Rob Herring <robh@kernel.org>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, Vincent Mailhol <mailhol@kernel.org>, 
	linux-kernel@vger.kernel.org, linux-amlogic@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, linux-can@vger.kernel.org
Subject: Re: [PATCH v1 1/3] dt-bindings: net: can: flexcan: add amlogic a9
 support
Message-ID: <20261221-massive-brass-tuatara-ab378d-mkl@pengutronix.de>
References: <20261208064513.857997-1-zelong.dong@amlogic.com>
 <20261208064513.857997-2-zelong.dong@amlogic.com>
 <20261221-lurking-sticky-tortoise-aeaa7e@quoll>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="o3qmsyiq6yci7hgm"
Content-Disposition: inline
In-Reply-To: <20261221-lurking-sticky-tortoise-aeaa7e@quoll>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_024348_245557_6FCA9E34 
X-CRM114-Status: GOOD (  10.69  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--o3qmsyiq6yci7hgm
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v1 1/3] dt-bindings: net: can: flexcan: add amlogic a9
 support
MIME-Version: 1.0

On 21.12.2026 11:27:11, Krzysztof Kozlowski wrote:
> On Tue, Dec 08, 2026 at 02:45:11PM +0800, zelong dong wrote:
> > From: Zelong Dong <zelong.dong@amlogic.com>
> >
> > Document the amlogic,a9-flexcan compatible. Besides the regular
>
> Why in FSL file? Your have entire commit msg to explain an oddities...

Yes :) - FTR:

The flexcan IP core [1] is used in the amlogic SoC.

[1] https://www.nxp.com/products/nxp-product-information/ip-block-licensing=
/flexcan-controller:FLEXCAN-CONTROLLER

Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--o3qmsyiq6yci7hgm
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaykC3gAKCRDMOmT6rpmt
0mu8AP9D7lBC+BFxvHc9du7CBo3yPd8R5Pfbvi/B4wISGwcixQD/WH8zY+byc0YL
qZ4Ny03XUYCLKAMHRQCmR7jikMXZwQg=
=1WXy
-----END PGP SIGNATURE-----

--o3qmsyiq6yci7hgm--

