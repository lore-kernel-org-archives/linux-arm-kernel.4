Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77DAE606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 20:27:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j4b9T8b9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xy8MYebd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zHKvI2DpIZFHm64hiVdQogxCuMWsb4yEmZiVhwjXtcg=; b=j4b9T8b9+PsGqCM6GVN+PZslQl
	xbXMQ9CM7W2yCsNRzjOPdtg748+hmy3alx4FTZejzomtvOfDiB4V9j5PZDcY8jGnXixxL1gTdYn8t
	JIaxO+PjVDufoKeRw5nwobNXVoGXmVZM7G6pv0HZzfDat4xD79hqjGrNwj5Gn0VDqisWlBa721exK
	YNl9qVE0tAHNmBC4Xzcvb0YQsbipVNAb75eVZpci8WbrHjuvX2rBVy9Ndm6a1g7dD249CFyKUnIww
	j38pz5pSpxUZqIVG9KQr6JnV+9Hrar7XAiJyDhwT124dJyDpC2tSEcE/4ay+Ylq5ibKpq95EQxbmP
	fDHM/yDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb1ls-0000000AGDE-09gA;
	Tue, 08 Dec 2026 20:26:58 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb1ld-0000000AGAD-2BEv
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 20:26:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EF49462016;
	Tue,  8 Dec 2026 20:26:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1A5A1F00A06;
	Tue,  8 Dec 2026 20:26:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761588;
	bh=zHKvI2DpIZFHm64hiVdQogxCuMWsb4yEmZiVhwjXtcg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Xy8MYebd58qAqMkY5bTShDbhlYiSL63W4hi3sWI2MCMC6+nbbQrZ+YXK1K6iLXPrT
	 W6EdqLw7n4ehGZZyAi8FoYVgbP6w7Tw3Yc24ShBt1+H3FrM3jPqtQpNPs0nqBv1cp2
	 XPYoUtMFa5UJRKkgE4ZsBQH/8FRPWSy6YXIlPydHQI39h4jM1RtQZEM2CgyK5MCWRD
	 ktfhr9XHSPb3Vn1+Sf70/zF0pHjWhnHN/SGyKrtlHwp9gZy/ONyt26YTM+NmvtRFxq
	 cD0fG3384j+6AskxOK3ZUdb1kVkyOrCgKAPAJdHFUWBhVB2/+4O53uuHxVz240xFRU
	 TYrk0mAIN+f9w==
Date: Tue, 8 Dec 2026 20:26:23 +0000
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
Subject: Re: [PATCH v6 2/8] dt-bindings: input: Add common HID properties
 schema
Message-ID: <20261208-snarl-unexposed-f932930fd875@spud>
References: <20261207-b4-apple-mtp-keyboard-v6-0-5981a5a9700d@gmail.com>
 <20261207-b4-apple-mtp-keyboard-v6-2-5981a5a9700d@gmail.com>
 <20261207-haven-arrive-8f07b1223590@spud>
 <CANpmGNtJeWGsoBi6C581Dug7PDz5nbJDeSg9jn71ezsET+xrVg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="BVsVK2eHraS7k4wU"
Content-Disposition: inline
In-Reply-To: <CANpmGNtJeWGsoBi6C581Dug7PDz5nbJDeSg9jn71ezsET+xrVg@mail.gmail.com>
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

--BVsVK2eHraS7k4wU
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 08, 2026 at 06:24:07PM +1100, Michael Reeves wrote:
> Hi Conor,
>=20

Please try to cull less context in the future.

> On Tue, Dec 8, 2026 at 6:32=E2=80=AFAM Conor Dooley <conor@kernel.org> wr=
ote:
> > What does "non-localised" mean? That whatever the device reports is
> > accurate, and the populating this means the device does not report
> > accurately?
>=20
> No, the device here does not report anything at all. This property is
> filled by the bootloader.

Well yeah, I wouldn't expect the property to be needed if the device did
report it. My question was about if other devices didn't require this
because they did report it.

> 0 is the default value to mean that the HID device has no specific
> localization ("Not Supported" in the spec [1]), i.e. that the specific
> localization is either unknown or irrelevant.
>=20
> In the specific case of Apple hardware, it means that the bootloader
> hasn't been able to determine the localization of the specified
> device, or that the device is not localized.

The thing with defaults is that it means that any device without the
property has the default behaviour, which you're prescribing to be
that there is no localisation or that the localisation cannot be
determined.
I think I would expect the default to be set on a per device basis
rather than globally, presumably the default for some other device could
well be something specific.

> > I dunno enough about USB HID to know why this is needed, but it is odd
> > to me that something like this has only become required now.
>=20
> This isn't for USB HID (which can report it at runtime). It is just

Well ain't that confusing.. I think you need to reword your commit
message explicitly to cover that the intended use for this is non-USB
devices that cannot report it. As-is, it looks to someone like me that
this is intended for USB HID!

> the HID country code according to the USB mapping table [1], which non
> USB HID transports (here Apple DockChannel) use but can't necessarily
> query from the hardware.
>=20
> It is needed now, because for Apple DockChannel HID devices, there's
> no way to find out the localization at runtime, and it must be filled
> in the DT by the bootloader (which Apple does for macOS, too).
>=20
> It's unprefixed in a common hid.yaml schema per Rob and Krzysztof's
> feedback on earlier versions. [2] [3] (in [3], Rob is referring to
> [4]).
>=20
> [1] Section 6.2.1 of
> https://www.usb.org/sites/default/files/documents/hid1_11.pdf
> [2] https://lore.kernel.org/all/3b5ac166-17aa-4418-bdb8-c7b9de22b991@kern=
el.org/
> [3] https://lore.kernel.org/all/20261006160049.GA2406717-robh@kernel.org/
> [4] https://lore.kernel.org/all/20260925121638.9F4B51F000FF@smtp.kernel.o=
rg/
>=20
> Thanks,
> Michael

--BVsVK2eHraS7k4wU
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxhn7wAKCRB4tDGHoIJi
0gptAPwLrtI4+2Dq8lXbmcHrAgmGtCAbT/TFhFj4f8xqyj3H7wD+IgH35p47xW/z
n6p5Vlw+toPJ0jTynX4NgenA49Ru3Q0=
=WeYA
-----END PGP SIGNATURE-----

--BVsVK2eHraS7k4wU--

