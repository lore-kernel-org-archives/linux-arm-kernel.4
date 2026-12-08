Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53CA7606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 20:28:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wZnJtmwj;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OabQ7BVf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xgxl88Jtz8knEl88KMFZuBKgYvmMnJBjXOjmoA5Kq30=; b=wZnJtmwjRKP6s9dA0Oht4Hhf02
	YYCQtZjJUtTM8TomwWgLz/ShGKEeGzKAZJfQbg4YhsPhTAL3+0paSZHtLlABtt1KTLDS/B9r+DZqq
	s68cjn79vPlend8WUn3slXhfA9CPXijP7r+BRbP1kZDesWGRzDVQHCGN93MwfWHvxYDTryWFEncHR
	/ivDy+EHhsUqUz6QnWoBy9z8IOKnysbZaMy/oDfYKvayXyKLp5ruI6agmBMjoGTbNxFKC9ussJ1zF
	SIUGtvz0r4j0BYbR10unev6fpompcJlpx7dVJakVSKEDowsyM1wqJBDTWLcCnLKZvtTqDoY8+TS5s
	ka7Ra3Cg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb1na-0000000AGZC-3K6Z;
	Tue, 08 Dec 2026 20:28:38 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb1nZ-0000000AGYZ-2fwg
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 20:28:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F2268435C9;
	Tue,  8 Dec 2026 20:28:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEAED1F0092B;
	Tue,  8 Dec 2026 20:28:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761708;
	bh=xgxl88Jtz8knEl88KMFZuBKgYvmMnJBjXOjmoA5Kq30=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OabQ7BVfrtaXZTiICtpa7gdUUvtUL4uNIS0NSImXlGAKUQoiZb8d6opIwmuHaAAmW
	 CPgPLb3CKbmInro74GGtzmxRg/Op0gD8mRQLJM0QIbldWTIhboGfUfdijtx2hkFPtf
	 N2cppCKaur0kxhnVh94GHHDrIItzaGqB+L0yZQear/b47EcXftz3TcvfzxUD419vRK
	 xsd36s8iwVzokhZFLBFRXKcSQqAsCcLjlRpSFe+uQV2kNCmX46YDJWJKqII43bZato
	 OtUq7WCUMPbfCED2mvc/FWWJStiuPWCE4xmyEV1d///HeTrVt25EC81rcDJtw9Cvfr
	 69V/XHpDyePRA==
Date: Tue, 8 Dec 2026 20:28:23 +0000
From: Conor Dooley <conor@kernel.org>
To: Michael Reeves <michael.reeves077@gmail.com>
Cc: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>, Jassi Brar <jassisinghbrar@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>, asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org, linux-input@vger.kernel.org
Subject: Re: [PATCH v6 3/8] dt-bindings: input: apple: Add DockChannel HID
 transport
Message-ID: <20261208-endorse-bazooka-046a83f79a0b@spud>
References: <20261207-b4-apple-mtp-keyboard-v6-0-5981a5a9700d@gmail.com>
 <20261207-b4-apple-mtp-keyboard-v6-3-5981a5a9700d@gmail.com>
 <20261207-untrimmed-justice-525cc8fe8bed@spud>
 <CANpmGNsQdrXprW226x5-kJAuZV-GwvrCaeuZD2fy1ZCB5LdXmg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="A/tCulgK5j80ZAq0"
Content-Disposition: inline
In-Reply-To: <CANpmGNsQdrXprW226x5-kJAuZV-GwvrCaeuZD2fy1ZCB5LdXmg@mail.gmail.com>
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--A/tCulgK5j80ZAq0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 08, 2026 at 06:40:45PM +1100, Michael Reeves wrote:
> Hi Conor,
>=20
> On Tue, Dec 8, 2026 at 6:35=E2=80=AFAM Conor Dooley <conor@kernel.org> wr=
ote:
> > I'm curious here, where is the actual variance seen here?
> > e.g. what causes a, for example, t8122-dockchannel-hid to see both trac=
kpads
> > with STM and without? Different SKUs of the laptop?
>=20
> Yes, it depends on the laptop model/SKU. Specifically, whether the SKU
> has a haptic touch trackpad (exposes STM and found in MacBook Air,
> MacBook Pro) or traditional trackpad (does not expose STM and found in
> MacBook Neo).
>=20
> So, the SoC alone (i.e. t8122) isn't enough to tell, because it is a
> device external to the SoC and Apple could pair any SoC with any
> trackpad depending on what they want to do.
>=20
> Their current lineup pairs less performant SoCs with the "cheap"
> (non-STM) trackpad and more performant SoCs with the haptic (STM)
> trackpad for business reasons, but this is just a heuristic and not
> reliable enough, as a discussed by me with Krzysztof [1] and Yureka
> with Rob [2].

Yeah, I figured it was going to be something like that.

This patch seems fine, but I would like the country code default moved
in here I think.

Cheers,
Conor.

>=20
> [1] https://lore.kernel.org/all/CANpmGNufv4_PM=3D1D1E-KRNQOuCPj8k+sGUJ1Y2=
HkkAtoSuL0Ow@mail.gmail.com/
> [2] https://lore.kernel.org/asahi/20260925-apple-mtp-keyboard-final-v4-0-=
304c267518f4@gmail.com/T/#mc53edc016ef1484c18e217b941b927bbf86f2cea
>=20
> Thanks,
> Michael
>=20

--A/tCulgK5j80ZAq0
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxhoZwAKCRB4tDGHoIJi
0iDwAQDwdtyX5Q2FQaEsvM5/Fzv9nB3B/4g04Qw9uQQYDCAmxQD/dHL9Ya9V60Nv
yYm0yZp1AvsblcjcBv5x8OZmXc41/g8=
=r4iH
-----END PGP SIGNATURE-----

--A/tCulgK5j80ZAq0--

