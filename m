Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56003606A321
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 17:40:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T3/+gNxF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oE7T1ocd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EF/dWOi+r5J12FkWNcyKOFZQfzW2kWIEGlS/FEQYTU0=; b=T3/+gNxF5tjN1Xr0LDqrxqlBTE
	aquRyn972qgQKqKZzSW+btN8pyxMoyNQyhEb6DhuGmkLcx0hC8Vy0zwAcGYMWdSFqAQ0aOQS8+uM/
	DFU/kN6baSLWva3Sd4RmHbmmOK2ppey2oD4oJVa0fNpLnnJ6/KqqZ5GiqTO0hUTQbdIW0LzBWcP69
	BupiDuzJ6q/bEI1qz9IdPZEpWVAtU0M11yVx+5qyA8dnEbupQJuAOAYYydZ2QViYV4oar78vTJ0AB
	rgX36xxzw82NlaAquCcFZ8nMvnRlLjMJAN5j9FEC7omS4/Dit5Bg1hziyR5+7MI51TNSpkfuqGjKN
	BbdQZ1FA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWVY-0000000BJCc-2ZQw;
	Tue, 15 Dec 2026 17:40:12 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWVT-0000000BJA5-0eV3;
	Tue, 15 Dec 2026 17:40:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 59B3C625DA;
	Tue, 15 Dec 2026 17:40:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0C2F1F00936;
	Tue, 15 Dec 2026 17:40:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797356406;
	bh=EF/dWOi+r5J12FkWNcyKOFZQfzW2kWIEGlS/FEQYTU0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oE7T1ocd1jLGjQVFwYVW6td7KS9XvdYnFl/RVCQhrgNn6+aJ1dlPrDZ9mPopiNwGI
	 L/dVR6xBz9WpzO23GSqdIa4bdQ/1nbzQt9Fn5vIZQzbZYjtIhr+Pqs2u/DW3fb4b2r
	 9ykR/soVAUIhhHh4WXvCHVUfT7tu57yshcl9NzMtQ9X9EFkGhZ/z5KLzQOXEAdc3t6
	 LuME+4XsQJBFAWyWs0t5E0+61Qb2OsRmVnm4GJxNXxvlgDtvpJTWujNKLeySEtIFm+
	 Ql4RDMesLTAa486TIRZs1AFtzypAVtzFVRqLErqr9GUYI8tf632Wmo1kDCAZohpBFf
	 bUT5PCKdQ/4Cw==
Date: Tue, 15 Dec 2026 17:39:59 +0000
From: Conor Dooley <conor@kernel.org>
To: Damon Ding <damon.ding@rock-chips.com>
Cc: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <ukleinek@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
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
Message-ID: <20261215-tycoon-object-35a3ee149be4@spud>
References: <20261207123026.2491912-1-damon.ding@rock-chips.com>
 <20261207123026.2491912-2-damon.ding@rock-chips.com>
 <20261207-reenter-headwear-dfdcc44f6ab3@spud>
 <575c8c31-c2ef-495e-bf1f-eee11fbc3b19@rock-chips.com>
 <20261208-friction-crabbing-cd2dc56b2358@spud>
 <ee472afd-265c-4bce-993b-422949a8d34b@rock-chips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="qRGHXyVWpm3a/5M9"
Content-Disposition: inline
In-Reply-To: <ee472afd-265c-4bce-993b-422949a8d34b@rock-chips.com>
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--qRGHXyVWpm3a/5M9
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 09, 2026 at 11:37:12AM +0800, Damon Ding wrote:
> Hi Conor,
>=20
> On 12/9/2026 3:42 AM, Conor Dooley wrote:
> > On Tue, Dec 08, 2026 at 02:54:37PM +0800, Damon Ding wrote:
> >=20
> > > > > +
> > > > > +  interrupts:
> > > > > +    maxItems: 1
> > > > > +    description: Used by the individual functions to signal even=
ts.
> > > > > +
> > > > > +  "#address-cells":
> > > > > +    const: 0
> > > > > +
> > > > > +  "#size-cells":
> > > > > +    const: 0
> > > > > +
> > > > > +  pwm:
> > > > > +    type: object
> > > > > +    allOf:
> > > > > +      - $ref: /schemas/pwm/pwm.yaml#
> > > > > +    additionalProperties: false
> > > > > +    description: PWM generation function.
> > > > > +
> > > > > +    properties:
> > > > > +      compatible:
> > > > > +        const: rockchip,rk3576-pwm-output
> > > > > +
> > > > > +      "#pwm-cells":
> > > > > +        const: 3
> > > > > +
> > > > > +    required:
> > > > > +      - compatible
> > > > > +      - "#pwm-cells"
> > > >=20
> > > > Why is this not just part of the parent node?
> > > > There's no conflict of resources, it looks like a convince to probe=
 a
> > > > driver rather than some actual property of the hardware.
> > > >=20
> > > > > +  capture:
> > > > > +    type: object
> > > > > +    additionalProperties: false
> > > > > +    description: PWM capture function, exposed through the count=
er framework.
> > > > > +
> > > > > +    properties:
> > > > > +      compatible:
> > > > > +        const: rockchip,rk3576-pwm-capture
> > > > > +
> > > > > +    required:
> > > > > +      - compatible
> > > >=20
> > > > Same here, no properties at all so this looks like it exists just to
> > > > probe a driver conveniently.
> > > >=20
> > > > Why can't you drop the child nodes entirely and do your pwm v
> > > > tach/counter decision based on whether or not there is a #pwm-cells
> > > > property in the node?
> > >=20
> > > Agreed. Will follow your suggestion in v7.
> > >=20
> > > I think the boards can use /delete-property/ to make that choice, sin=
ce
> > > there are only two functions now.
> > >=20
> > > For the future: when we add more functions (say an A/B phase counter =
or
> > > IR transmit), would a "rockchip,pwm-mode" property selecting the
> > > function be acceptable, similar to "atmel,usart-mode" in
> > > drivers/mfd/at91-usart.c and "atmel,flexcom-mode" in
> > > drivers/mfd/atmel-flexcom.c, where the MFD core probes the matching
> > > function driver based on the mode?
> >=20
> > It's going to be hard to add this after the fact though, because what is
> > the default that no property represents? The current binding brings in
> > two modes - counter and PWM.
> >=20
> > This kind of thing is why we like having bindings complete from their
> > addition, even if the drivers don't make use of the features.
> >=20
> > A/B phase counter sounds more like a counter mode than a PWM mode. IR
> > transmit on the other hand does seem like a PWM-ish thing, but how does
> > it actually work? Seems like something that would require more
> > properties than just a mode in order to use properly, like a carrier
> > frequency or similar?
>=20
> Let me list all PWMv4 IP functions, all mutually exclusive. This series
> only implements the first two:
>=20
> 1. PWM TX: standard PWM output
> 2. Capture: measure pulse durations on input
> 3. Frequency meter/Counter: measure input signal frequency or count
> input edges
> 4. A/B phase counter: quadrature encoder, motor control
> 5. IR TX: infrared transmit
> 6. IR RX: infrared receive
>=20
> #pwm-cells is fine for PWM TX vs capture. But 3/4 all fit the counter
> subsystem and are mutually exclusive with capture; a generic counter
> mode would still need extra properties to differentiate them. IR RX
> works with the standard `linux,rc-map-name`, while IR TX has no matching
> standard binding.
>=20
> So I'm wondering whether a dedicated `rockchip,pwm-mode` property to
> select the mode up front would be a better fit.

Oh god, I let this get away from me - sorry.

I think doing something about this up front is the right idea, yeah.
foo,pwm-mode doesn't seem all that far from having different
compatibles, but we much prefer things to be done that way.

Having a mode for pwm itself feels redundant, so maybe you have

foo,pwm-mode:
  type: string
  enum:
    - pwm
    - bla
    - blah
    - blagh
  default: pwm
or just made it mutually exclusive with pwm-cells (in which case my OCD
objects cos foo,pwm-mode then can't do the thing it is named after!)


--qRGHXyVWpm3a/5M9
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayF7bwAKCRB4tDGHoIJi
0ii8AP0V08XD8rG0m4btecu9+AchxVZcnhMoZOJAv9aoNwoXngEA/9nDbHyDsJP1
3S1nk3h1n88i11AgzKT579nlEVBPDQ8=
=Nt+J
-----END PGP SIGNATURE-----

--qRGHXyVWpm3a/5M9--

