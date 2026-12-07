Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 019CD606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 16:01:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BtmamITL;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=x09LD4Nu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FbEmLegihIUPTfWZG5rbFYvSRISqJKkOf2kACu0ADcY=; b=BtmamITLomgd1V7DbtT7db2uP2
	rqi8U8a0hSDbYHlRn4U7VXVVyP5MhIyCgH/3tQh1IQSEvE43bNRUqIeyZFejldB72WaT8RcQ269KJ
	ZfVaZvDmj+q9DdtAy/e7VyWWYqoQSrHoIyK9LHnoXmWDNrHC6TcBgIR1pAsBr1QGF2kvWmIlA22e7
	UzKlUnTpB+3HJ2v/vvLWGq9a7anXT88NCa1/TUThAmRH5psbtu7BNfe4oy6paznUrQLtRlygCLI52
	lAMR70twS9/m8ohWd30Aw664BiQyvRN56YtTwTDBI73HP9qN+zsV9boM6gStBDNtwO7LgIIcU6Em1
	hNBUXJvw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xab9g-00000006L83-0Hhd;
	Mon, 07 Dec 2026 16:01:32 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xab9d-00000006L5s-06ls;
	Mon, 07 Dec 2026 16:01:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=FbEmLegihIUPTfWZG5rbFYvSRISqJKkOf2kACu0ADcY=; b=x09LD4NuONP4afLKA69tJm5lSe
	fD8AHeTnw2IaPAUkzEETlj6jooTj4LO1J1PgwvVewwxfcgdTIdoxJ3ViqjULnt4EFyzDJkbG1tlUK
	tF9h2W/RSuGMmnvdod+PbPs5cNMC6svumtq9r8hyPyQyNDfOJpMIItVhOrKBqNem2NJkFVu6R/3eV
	3BrY73lQZoKS6FmuKDb8VZkQcrx03aP8/dOcnrTTotSv3Bo4jHcjprvpK+bU84/khkzMUDsddQZ3y
	dvT1aPhOTXo1rEU2wh/yPSHoxezELvZR7TL6MIXCzHrLq4I5v/MvIQ4W3quRU5zS0zRO7/USS3U2+
	BqLU4QbA==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Shawn Lin <shawn.lin@rock-chips.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Ricardo Pardini <ricardo@pardini.net>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 Kevin Zhuang <kevin.zhuang@focalcrest.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>
Subject: Re: [PATCH 3/4] arm64: dts: rockchip: Add Mixtile Blade 3
Date: Mon, 07 Dec 2026 17:01:11 +0100
Message-ID: <8IeTV-QQQyyjx-y6fVOHOA@sntech.de>
In-Reply-To: <0543a8a1-b303-4268-8545-5fb0494b7f12@pardini.net>
References: <20261206-rk3588-mixtile-blade3-v1-0-49e5e73f3968@pardini.net>
 <90471fd0-37eb-4d5f-ae81-297077ef5db5@rock-chips.com>
 <0543a8a1-b303-4268-8545-5fb0494b7f12@pardini.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_080129_353142_35D5896E 
X-CRM114-Status: GOOD (  20.09  )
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

Hi Ricardo,

Am Montag, 7. Dezember 2026, 16:42:19 Mitteleurop=C3=A4ische Normalzeit sch=
rieb Ricardo Pardini:
> Hi Shawn, thanks for the review.
>=20
> On 07/12/2026 10:41, Shawn Lin wrote:
> > =E5=9C=A8 2026/12/07 =E6=98=9F=E6=9C=9F=E4=B8=80 1:38, Ricardo Pardini =
via B4 Relay =E5=86=99=E9=81=93:
> >> From: Ricardo Pardini <ricardo@pardini.net>
> > ...
> >> +
> >> +&sdhci {
> >> +    bus-width =3D <8>;
> >> +    no-sd;
> >> +    no-sdio;
> >> +    non-removable;
> >> +    mmc-hs200-1_8v;
> >=20
> > This is redundant, as the sdhci driver already reads the supported bus
> > speeds from the capability register, except for HS400.
>=20
> Indeed; this was meant as a "HS400 doesn't work" marker from a while ago.=
=20
> I forgot about it until your review.
> The vendor kernel (6.1-rkr7.2) works with HS400.
>=20
> So I investigated a bit; in the vendor kernel, Yifeng Zhao (in ed08d01ec6=
a94)=20
> changed the RK3588 HS400 TX DLL tap from 0xA to 0x9.=20
> That was only a few months before the mainline port, which has 0xA to thi=
s day.
>=20
> I've just tested, and on Blade 3, HS400 works fine with 0x9 in mainline.
> Unfortunately, the driver ignores rockchip,txclk-tapnum DT property for H=
S400.
>=20
> Do you think I should submit a separate mmc series for those (0x9 by defa=
ult,
> allow for DT override)? I suspect it might help with other boards too, eg,
> Armbian has downgrade-to-HS200 patches for Rock 5B and ITX, and I think
> Sebastian/Collabora has the same (added him to Cc: here).

The difficult part is, to not bleed controller internals into the DT.
Similar to the gmac's tx_delay+rx_delay values, the "tap" value seems to
denote "delay element number"s of some unspecified unit.
(and the gmac delays get flak for that exact reason)

So for the DT you'd need a value with some sort of unit that you then
could convert into that register value. Just having "random" settings
of "0xa" or "0x9" in the DT won't fly.


Heiko



