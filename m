Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09225606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 11:16:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fQRPn1QN;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OhdYisai
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+v3ZPS+yloqfoBLm9feFkSAEqM19lRStEWOllFmzfCs=; b=fQRPn1QN7buK8rdF/iGdsuIC8n
	gFCdwptCQCM5Yr3B1DhIAQlYJRk6QvHT7ijfTrCeNL6yGKK7nL/6+HOTjChmBYX0Bf92w9f53LuUn
	JGdTnibuLSyYv/VtiY3epqo33oVTsqUcVlGsFnowbA8W7G4M7h2f2N0v+tZL0rW5L7fp21XYcaD45
	XbWebNeLaDC5Fa6JvqwLOQW/iM+z7L07cF5lR7oVopZaHYs14xTkjCqwZwvcdReuJJDNsIHXCbugZ
	qsmEFLBXqmhazEyOu+B2vO6CFwzRC3+9i59N/vc8+Q7T+OovM9m9XeYhbnY2atZlw8JWqdWrcpdzX
	byoaHWMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzNG-00000004IIe-1bOg;
	Mon, 30 Nov 2026 11:16:46 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzNC-00000004IHv-1kub;
	Mon, 30 Nov 2026 11:16:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 1AF91440E8;
	Mon, 30 Nov 2026 11:16:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 000FF1F00896;
	Mon, 30 Nov 2026 11:16:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796037401;
	bh=+v3ZPS+yloqfoBLm9feFkSAEqM19lRStEWOllFmzfCs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OhdYisai7n3Ns1QxI8dyXzkPS8LaSq3IP8YrQbQUCDzpRkDRyCu91+gDguLEL63Zi
	 4aQLzh/YLARvG8N9FdsDZ86doXXF4J/tGO7lDB5BC4zElJcAhnsNr+UQ8ILrtc+fG3
	 vVLqZvyRSzl5i+HMbNx/iMW7BPWoyqiHiWikVKVrT5Wh6WVXWsDIhF58OdWrTL41LN
	 60ZAOZAq8RMWKzAc/oyBmY8F1IYCTrwC3u01+U7x+54Kz0p9CSyhBOKoC+hSxqiph3
	 6BNQW+D7Qa9ou6kA2HHgFbUkXLWofLJedmWvoL5Kx619cit4USxxJuKMHuLlWBJ+eR
	 4eMijWaEQTrPQ==
Date: Mon, 30 Nov 2026 12:16:39 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
To: Xianwei Zhao <xianwei.zhao@amlogic.com>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiner Kallweit <hkallweit1@gmail.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-amlogic@lists.infradead.org, Junyi Zhao <junyi.zhao@amlogic.com>, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, Alexandre Mergnat <amergnat@baylibre.com>
Subject: Re: [PATCH v4 1/4] dt-bindings: pwm: amlogic: Add new bindings for
 S6 S7 S7D
Message-ID: <aw1aFuuR_g4WR3dm@monoceros>
References: <20260827-s6-s7-pwm-v4-0-d28a2015177d@amlogic.com>
 <20260827-s6-s7-pwm-v4-1-d28a2015177d@amlogic.com>
 <aw00y9WBIB2ZnMcR@monoceros>
 <39e70ac3-8fd6-4c22-821c-a27f3030be8d@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="exclvaow42fssn3l"
Content-Disposition: inline
In-Reply-To: <39e70ac3-8fd6-4c22-821c-a27f3030be8d@amlogic.com>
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


--exclvaow42fssn3l
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v4 1/4] dt-bindings: pwm: amlogic: Add new bindings for
 S6 S7 S7D
MIME-Version: 1.0

Hello,

On Mon, Nov 30, 2026 at 06:10:28PM +0800, Xianwei Zhao wrote:
> > > +  - if:
> > > +      properties:
> > > +        compatible:
> > > +          contains:
> > > +            enum:
> > > +              - amlogic,s7-pwm
> > > +    then:
> > > +      properties:
> > > +        clocks:
> > > +          maxItems: 1
> > > +        clock-names: false
> > The clock doesn't have a name? It's fine for me to keep as suggested in
> > this patch, but maybe it would be cleaner to state a name just to make
> > it easier to match to the reference for a human?!
> >=20
> I get the impression that the maintainer prefers not to specify a clock n=
ame
> when there is only one clock input.
>=20
> https://lore.kernel.org/all/20230612092611.12385-1-krzysztof.kozlowski@li=
naro.org/

Agreed it's not helpful if the clock name is just "pwm17" for the 17th
PWM line. If it's "ipg" or "ahb" or something like that, I'd consider it
useful, which seem to match Krzysztof's statement.

Best regards
Uwe

--exclvaow42fssn3l
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsNWxQACgkQj4D7WH0S
/k7zdAf+N1cEzKICqHMglGbKR3ogbelSZa16MZynkg+aBHBLV0aOLH0HGN4TZ9lZ
cU+EnZNt+eHN0vnYH7lE9BWG8aw852Pc4BZz5OOsyZK8D2yErw2ySdl3Afmr9PTQ
9ecfNbkYQ/Djsr4wOBsUFoTVbnBu17SJHFdQmgAzY81z2Op0s8qCs7hwKJUoM0Ve
LqyiwlU7Wk8czRqyekxOMo61GGPvzqHUciT9NTyWTiXevIRnEqezlN86wF+sLU2z
tBX7PN5GeYLaguOkKDDAFALOXXrcSIu48l80W1qqrk1HBYzVkgd+yFouo25bACFh
6gR2K9HZMYZKxRchIVWRsUaQGJdhmg==
=nymo
-----END PGP SIGNATURE-----

--exclvaow42fssn3l--

