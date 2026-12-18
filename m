Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47915606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 18:27:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OUNlmq4O;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gCslQqgk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aoEZUopI9Pn5nLvu95UIxi05C3OCqZfeAiDQ4WeWIW0=; b=OUNlmq4O+AA174bo8bI6PLjqbp
	EaifeylKrF6ZDFWrYGMxSd1hrHs1wxP9FNQwP9RgP2Cbog18olJKo/LGGF9x6cUzvr44LIzLjfRnH
	JqDGOPzFKHQoMRD0NO9Ysn+EcVwlSRdkFkIT8gbSZ2ICKp+aJLWjPBwyloHiFhdpImKe8Z1OK/dTn
	FUWF8ldJFeZv3nSAfvXNMVvF2Y2V7c4UmHqgCe17UmLH/DYKiLtmbXz/qxV4f8Mfbq1egwlVSnNbx
	Qf2Saks8mO84Ckz1rk8bpCSe0coUmY7e+uodehcV1lrOC/Jao8M/jSNhCDUQiX6YlVNkUYgNVdYJ5
	a19lsUYA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xecft-00000003NYL-4ApR;
	Fri, 18 Dec 2026 18:27:26 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xecft-00000003NY2-07NW;
	Fri, 18 Dec 2026 18:27:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8EC454392C;
	Fri, 18 Dec 2026 18:27:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75B1B1F000DA;
	Fri, 18 Dec 2026 18:27:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797618444;
	bh=aoEZUopI9Pn5nLvu95UIxi05C3OCqZfeAiDQ4WeWIW0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gCslQqgkdUMCjE69YFj/rhKs4YvEGER6TSx0QxNDSEdhOrnZbg+Z3D6JvzDObRV7w
	 9G/HFYYcViXIoMbprZ/9cY4mUuGJatxex+yohe/VHdPF2I7HZffCLkmJs3OVNvFdjN
	 jmXiyCviOMEsm9LlBWCtj3/uDj/P+xVtzXa5GxPptRT6A6mu9zeSr9IaftBm62J93D
	 lOT5j2zcRpwj8xpII81d8GKj5VrE7roCvVexs1QNC9vWSKgqyK9perjj1sWOt7ZsZL
	 9Jw1gX3Ar7oWb5oR70vczxmzyYDIXSnZKvOyiz6bMjnCV2luohpiUDTKau1JaMY56b
	 GZ1cyyga/nHaA==
Date: Fri, 18 Dec 2026 18:27:20 +0000
From: Conor Dooley <conor@kernel.org>
To: Arthur Saylor <me@asailor.org>
Cc: heiko@sntech.de, devicetree@vger.kernel.org, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, shawn.lin@rock-chips.com,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/3] dt-bindings: vendor-prefixes: Add NLnet
Message-ID: <20261218-elephant-scribing-a7eee8b9452a@spud>
References: <bUhPTkswQO2GM8OO86VNtg@sntech.de>
 <010001a2841020e2-34425869-1440-4c4d-90d6-2d80be2bcd80-000000@email.amazonses.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="xuNOvYrHD9SW7Gds"
Content-Disposition: inline
In-Reply-To: <010001a2841020e2-34425869-1440-4c4d-90d6-2d80be2bcd80-000000@email.amazonses.com>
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--xuNOvYrHD9SW7Gds
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 12:52:59PM +0000, Arthur Saylor wrote:
> On Thu, Dec 17, 2026 at 01:00:03PM +0100, Heiko Stuebner wrote:
> > I _think_ this could also be one of these cases, where just an existing
> > thing was copied.
>=20
> Hi Heiko,
>=20
> Thanks, that's a fair point.
>=20
> I looked a bit further into the history of the board. XiGuaPi appears
> to be a community-driven DIY hardware project in China, originally
> offered through small group buys [1]. There may not be a conventional
> company or commercial brand behind it.
>=20
> One possible explanation for the name is that the organizer's online
> handle contains "=E5=8A=AA=E5=8A=9B" (Nu Li in Mandarin), whose initials =
are "NL".
> The same name also appears in the project's official QQ group (a
> Chinese messaging platform), where the firmware repository [2] was
> shared as the official source.
>=20
> This is only a possible explanation, though, and I haven't been able
> to confirm the origin of the name directly.
>=20
> The NLnet name dates back to the original board support in April 2023
> [3]. I'd prefer to retain the existing compatible for consistency with
> downstream users, provided the prefix is appropriate.
>=20
> Given the community-driven nature of this project, how would you
> suggest we handle the vendor prefix in this case?

To be quite honest, I don't know. Geert suggested using the Mandarin
characters when I mentioned this on the dt irc channel but I dunno
about that precedent. Maybe just use "nuli"?


>=20
> Thanks,
> Arthur
>=20
> [1] https://www.right.com.cn/forum/thread-8302811-1-1.html
> [2] https://github.com/6ang996/lede/tree/rk356x-xgp_support
> [3] https://github.com/6ang996/lede/commit/55e5e8244f668e983ece3891b2c6d2=
9aabd02922

--xuNOvYrHD9SW7Gds
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayV7CAAKCRB4tDGHoIJi
0kftAQDcsvTknYQrk24sVbhNdEzKi3GmWDYPpA3M4IVXdtcXFwEA9U4oBlRwEyeL
ANQ0B7tzg3mOcsO7PzbMWGM2YgBJjAI=
=maMn
-----END PGP SIGNATURE-----

--xuNOvYrHD9SW7Gds--

