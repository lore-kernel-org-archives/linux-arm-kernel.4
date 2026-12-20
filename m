Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0E61606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 00:54:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PMqikKfA;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GyCzFOx2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WuZ5OZh0IaN2hNvOSfYykGSZZ4W9aiKaKJaaeXzxB+8=; b=PMqikKfADLcv82BpGq1F/tYo+W
	CaOmKoHhw9rp+0yjc8mptFl0PAiKW6CEJ5Ycdii4bA1Fyq4X8L00m+HSO9H0r3W21MUvTYRQtcIoh
	bRWdeDU4cELQzunncrE9RATRa4JrkOfxLzJa0Jk9YEqlsbhDV2p8V2a2q6l5SACszqZCdXKUsRxgm
	1AY5gGpwmyGGlitNyAUotk1u+MNHeIOnCfuOxFLLGRBpX3lRxPux9OcOZT8e9mXuaJtyDjyGaOwS/
	QUDdDOVLmZIyyzZN6f+h/yU+WS3f2rhfOMfgYvo/82LK4sVlQzo0R0ZNQlE/eV+MNDNssrFtfXWvr
	Keb5XcSQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5Bk-00000005VPW-0XnI;
	Sun, 20 Dec 2026 00:54:12 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5Bi-00000005VPN-3NP1;
	Sun, 20 Dec 2026 00:54:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 267166144F;
	Sun, 20 Dec 2026 00:54:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4E5C1F000D9;
	Sun, 20 Dec 2026 00:54:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728049;
	bh=WuZ5OZh0IaN2hNvOSfYykGSZZ4W9aiKaKJaaeXzxB+8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GyCzFOx2majTkVX96WT1BXS5m8AW3QJPFX1zPAuUxE77reBCuXrBFnCjpXdyTRSNe
	 bkI5Fs2sp6mZF/+USEg8EtprhWWLsz/4V9mm67vra5kqnHZmRfHhe3WBqfb2klWSV+
	 pfjsL43F0ywpI8yAReLz2WKTB2BZ3B7ziMQL7Ze1YRMXwZ6w3w8Sybdd8QuRKhHVGl
	 36IOJZh8TtbKhw4jC9Bag/uOLw6yVub7klqour4BEak6cfB8H1aVlnG01Zdn/yGI2j
	 szQY8EgLSljUFODnSWo5zX2hvoy9YkwPoNIXlb1CguwiqZ4kPznIm1Vp2bVcrr4H9o
	 CetH3gP58c81w==
Date: Sun, 20 Dec 2026 00:54:05 +0000
From: Conor Dooley <conor@kernel.org>
To: Arthur Saylor <me@asailor.org>
Cc: heiko@sntech.de, devicetree@vger.kernel.org, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, shawn.lin@rock-chips.com,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/3] dt-bindings: vendor-prefixes: Add NLnet
Message-ID: <20261220-impose-yam-f3a8ffb9b3d7@spud>
References: <bUhPTkswQO2GM8OO86VNtg@sntech.de>
 <010001a2841020e2-34425869-1440-4c4d-90d6-2d80be2bcd80-000000@email.amazonses.com>
 <20261218-elephant-scribing-a7eee8b9452a@spud>
 <010001a28e417cef-9165a227-d00c-4988-b409-6b262f9c0844-000000@email.amazonses.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="rt3eQNL5gGPzpsWM"
Content-Disposition: inline
In-Reply-To: <010001a28e417cef-9165a227-d00c-4988-b409-6b262f9c0844-000000@email.amazonses.com>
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--rt3eQNL5gGPzpsWM
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 12:23:06PM +0000, Arthur Saylor wrote:
> On Fri, Dec 18, 2026 at 06:27:20PM +0000, Conor Dooley wrote:
> > Maybe just use "nuli"?
>=20
> Hi Conor,
>=20
> Thanks for looking into this and discussing it with Geert. I really
> appreciate it.
>=20
> As a Chinese developer, I'm fairly confident that the "NL" in "NLnet"
> comes from the Pinyin initials of "=E5=8A=AA=E5=8A=9B" (Nu Li). Using the=
 Pinyin
> initials of an online handle is quite common in Chinese online
> communities, although I haven't been able to confirm the origin of this
> particular name directly.
>=20
> My only hesitation about using "nuli" is that I haven't come across it
> being used as a name for the project itself.
>=20
> "NLnet" may well have started as an informal name chosen by the project
> organizer based on their online handle. It has, however, been in use
> since 2023, across multiple generations of the hardware [1].
>=20
> Both ImmortalWrt and iStoreOS, two downstream OpenWrt projects with
> large user bases in China, have also adopted the name. ImmortalWrt
> already uses "nlnet,xiguapi-v3" for board-specific network
> configuration [2].
>=20
> Given the existing downstream usage, would it make sense to keep the
> "nlnet" prefix and clarify the description in vendor-prefixes.yaml
> along these lines?
>=20
>   "^nlnet,.*":
>     description: NLnet (XiGuaPi hardware project)

Uh, you know what, sure. Go for it.

Please note this stuff in the commit message though about where the name
comes from.

Cheers Arthur,
Conor.

>=20
> We could also include the Chinese name in the description if that's
> what Geert had in mind.
>=20
> I'm open to other suggestions, of course.
>=20
> Thanks,
> Arthur
>=20
> [1] https://github.com/6ang996/lede/commit/55e5e8244f668e983ece3891b2c6d2=
9aabd02922
> [2] https://github.com/immortalwrt/immortalwrt/blob/78eb1c4aeb24ef3f48676=
a682255beb7fa31bc8b/target/linux/rockchip/armv8/base-files/etc/board.d/02_n=
etwork#L114-L118

--rt3eQNL5gGPzpsWM
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaycnKgAKCRB4tDGHoIJi
0sETAQDPlW/aXkMijZWC1nqBpcMRa4uQDKDdsMtssB1c9+A0DwEAxQV7rJgclhoi
msDQM7nSCI5GQW02uRDEsq8M/2RPLwM=
=MAld
-----END PGP SIGNATURE-----

--rt3eQNL5gGPzpsWM--

