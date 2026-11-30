Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65399606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 08:39:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ln8KlWJ4;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJwUZCC8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2pUglxqN0jOk49+B1nBueaQaK5yq9t+MXp5MHiEsHnI=; b=Ln8KlWJ4UM8NvLrbLjdAs8xpGf
	kxmgtOvLIO1mt0I9KPWSTfrKk/+ztqVa62/gGYJaoMN7TvWJAbn6yEj1bvsfsPoge4NsuTyHr2FVy
	d3zbleByqtVnBXihPSEBKRMA4DGoffHBcn1XRV0ma0IAXOQkdhaNDLg7CYdT5+OW/hjVVH9GERaEA
	BCeU0naqY9s5BPrO5XVjKXgagCOd2Z4MWUFHFwwoVp8s9Dv2DHPN4qXKpZsqFfXJMXJ96PYiGwcw3
	3hQ2BHYuArDQZ9b+6jDTN+0Plh0x3EoxspccjXkNdtfrSDiYc30UOggneP9VG7lWAWLactbTlkhTR
	LYVKFCxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwv4-00000003nM8-3zoK;
	Mon, 30 Nov 2026 08:39:31 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwud-00000003nAl-45Ko;
	Mon, 30 Nov 2026 08:39:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 6205E4326C;
	Mon, 30 Nov 2026 08:39:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 55AB01F00897;
	Mon, 30 Nov 2026 08:39:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796027942;
	bh=2pUglxqN0jOk49+B1nBueaQaK5yq9t+MXp5MHiEsHnI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GJwUZCC8gkpCgaefCMmiabWGSGSBx3eCY9HVnJHorMZOTrKiJOIpM2P78Ip2ZYA2g
	 aEkwwFYYA8LD/eFO6Iu2zOSBvxN/pDJ5dZTAiuWI4FkY0jcPgOo6Ky97rhJcBOSkOX
	 xxMh68ylYN51qkHh2ucioqa9oD3bypHFeG9r3Q6Q1bmG8oPp+wY1SmEnTBhw+18WN+
	 4eHpg7jpn4HszQ3aq0CV5OG8eX2MgbqCXoTNw5J3h11rCsJ/0aRIYEpZV/AmI3edTf
	 eLg9Op2SKNekwndH5DX8IrRZirNckxv8MRRH3FeZeCFF+msqQrV6mmBxCLf95Gca51
	 3Xj1cb8OEXOCw==
Date: Mon, 30 Nov 2026 09:39:00 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
To: xianwei.zhao@amlogic.com
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiner Kallweit <hkallweit1@gmail.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-amlogic@lists.infradead.org
Subject: Re: [PATCH v4 2/4] pwm: meson: add the PWM count driver data
Message-ID: <aw01OAIy4gGjXvDI@monoceros>
References: <20260827-s6-s7-pwm-v4-0-d28a2015177d@amlogic.com>
 <20260827-s6-s7-pwm-v4-2-d28a2015177d@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="ejs77byl64nwz5xc"
Content-Disposition: inline
In-Reply-To: <20260827-s6-s7-pwm-v4-2-d28a2015177d@amlogic.com>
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


--ejs77byl64nwz5xc
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v4 2/4] pwm: meson: add the PWM count driver data
MIME-Version: 1.0

Hello,

On Thu, Aug 27, 2026 at 08:40:11AM +0000, Xianwei Zhao via B4 Relay wrote:
> From: Xianwei Zhao <xianwei.zhao@amlogic.com>
>=20
> Add .npwm fill the  existing entries, use it in probe, and switch the loop
> in meson_pwm_init_clocks_meson8b() and meson_pwm_init_channels_s4() to
> chip->npwm. No functional change.

I'd write:

	To prepare adding support for XYZ which doesn't have 2 but 17
	PWM outputs, make the various loops iterater using chip->npwm
	instead of the constant MESON_NUM_PWMS.

I would expect that MESON_NUM_PWMS can be dropped in this commit?

Otherwise looks fine.

--ejs77byl64nwz5xc
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsNNiIACgkQj4D7WH0S
/k4q2gf/U7dpqPXwHZ6GX6akAVt6+rlrhO7rq5sS+xno595KwSRhenrvb8kraZGW
ihiw9A/mUGJAnV1WnxRyXmaG0+c3luGFcruRhm8D7mJTpwmKzLKcLWisGyc1copu
H2eNhUNwL7icndp8Htojtd/xLz7eTtkk8Fk/aIeo0jofoxr0pUNJ+94Q21eConD4
z8phZjuPAZcoNblj5wR5DgVlRqb2og8BfBghOCiu/s0vIy0b5TGf4ijbQ60a1KXd
BRQgBxJyEavUagcBPgigzANs/cnla12sAvtKciDL9IxZo159/Cp6Ya1OSfg/yrYQ
l5kG7/qbjOPZ+gae56C2WNAtld8plg==
=o67Z
-----END PGP SIGNATURE-----

--ejs77byl64nwz5xc--

