Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D32DC606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 18:36:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=frgsC3v+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P5icHI6v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xwPRF1SrbxX7zcxZkqScl2m18jSHFs3ZPYIQ3oG+NaM=; b=frgsC3v+yStOZS9kzON0sU+vPP
	y92bRrcJCKx3AFAou3aE0RmDKau0AthdLUZHK/jYj7SwJ354ePMixHE/QNfkSGOmOtYvBpfjCTTBd
	y3CUsgTg1RFa0IgoGfj8qLrsdG3BQqxbe4dSkeeDmcBBxsFhyDMT8knzmrHxyNMhvrVuDaV4oOZly
	YJIdHkU0GWFQEEv1Ka2TKXedzrpdCbCpvKUQIttKJHY8Gze4TJjT6DSNCSjuSGJR6VQYYpl3ZHzUi
	bCG8GR28WSlw8Tc6uDVjvP1EDVneFtr4jxQBjqMds2+8F6LNEa95uKGBxdULkVfId+t5QkXzMX+CI
	XWnoiXCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbMWu-0000000Cysd-3UwH;
	Wed, 09 Dec 2026 18:36:40 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbMWu-0000000CysN-0IPt;
	Wed, 09 Dec 2026 18:36:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 02B7C601D9;
	Wed,  9 Dec 2026 18:36:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F8821F00936;
	Wed,  9 Dec 2026 18:36:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796841395;
	bh=xwPRF1SrbxX7zcxZkqScl2m18jSHFs3ZPYIQ3oG+NaM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=P5icHI6vBa7aB76xFAn5eyFg4T3UCV8tPU8Z8HAzVMCDj3wRgPPM0VpOZ+lgMSVMu
	 DSlrRtNgz/wYLMgzOSaDi++xq8t2LFPmy85Uej9aU0KNVsATMDcpcTtH89D6G/GQ2r
	 CNesdU9x2xl3C2d0tfo7mJYg63gDBDWc42KwC3ry4jW0i5+SNgCHFCsdAwY2gGF+u/
	 lxj0Y4uCM0+i900xJdDqq7jdrhHuW9PG6crHcIl2/IbnSSpyfY93BG8L5kXjjbAZ95
	 W60VnzUzqVNIm/9Vc/t8MzrtSz1QapLNjm7h7Wy7QPpJvC1SPkZNp5BAhar+WW5Z7V
	 1ipEX5xNw6DIg==
Date: Wed, 9 Dec 2026 18:36:29 +0000
From: Conor Dooley <conor@kernel.org>
To: Damon Ding <damon.ding@rock-chips.com>
Cc: Heiko =?iso-8859-1?Q?St=FCbner?= <heiko@sntech.de>,
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <ukleinek@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Breathitt Gray <wbg@kernel.org>, Lee Jones <lee@kernel.org>,
	Amin Gattout <amin.gattout@gmail.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Michael Riesch <michael.riesch@collabora.com>,
	Alexey Charkov <alchark@flipper.net>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
	linux-rockchip@lists.infradead.org, linux-pwm@vger.kernel.org,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev
Subject: Re: [PATCH v6 1/5] dt-bindings: pwm: Add a new binding for
 rockchip,rk3576-pwm
Message-ID: <20261209-reunite-customary-0ee7bb9796ae@spud>
References: <20261207123026.2491912-1-damon.ding@rock-chips.com>
 <Ts7gRT1FR8WjMu8wwO-syA@sntech.de>
 <20261208-sharpener-shorter-987c41b2b587@spud>
 <EaL-0bImRs6JRp2icNWyxg@sntech.de>
 <5eaf4fd3-8b00-4457-99f8-516e9c5f1fb0@rock-chips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="i9C4jmq9RCVBsZ/M"
Content-Disposition: inline
In-Reply-To: <5eaf4fd3-8b00-4457-99f8-516e9c5f1fb0@rock-chips.com>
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

--i9C4jmq9RCVBsZ/M
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 09, 2026 at 10:35:20AM +0800, Damon Ding wrote:
> > >=20
> > > I assume the case where linux is the one turning on the regulator on =
and
> > > then wants it to stay on during suspend, so needs to pick !pwm or
> > > similar?
> >=20
> > right ... didn't think enough about suspend - that parts of the clock-t=
ree
> > might get turned off - and only the individual clk inputs might be
> > available then.
> >=20
> > So I guess the property in the binding is fine then?

Yeah, it (or effectively it) sounds necessary.

> >=20
>=20
> Exactly as Conor assumed: the PWM itself cannot know whether it has to
> keep working in shallow (OSC/RC source alive) or deep (RC source alive)
> suspend. This really has to be decided at board hardware design time.
>=20
> Best regards,
> Damon
>=20
>=20

--i9C4jmq9RCVBsZ/M
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxmfrQAKCRB4tDGHoIJi
0iHFAP9MCPz5YF/YuJAuCRBi9LUxfKFdIBYClr1rHdsXUeUQZwEAhCZDKDEiCEFB
SzWLf+IkKx2XKdhXEszBAQVh6P58+gA=
=MWt+
-----END PGP SIGNATURE-----

--i9C4jmq9RCVBsZ/M--

