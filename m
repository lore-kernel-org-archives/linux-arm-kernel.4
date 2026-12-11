Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA2A4606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 22:59:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JH6mFAM/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Crilh1C9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5lQw8nCevFszTNrBKmTrLrzu+CpZ4o+S80Ge5N+L3L0=; b=JH6mFAM/BLAosiUekNlgdVS81A
	T/oH36iE2vT7vkqSh91POHoNHLbbxxL9Ic0Aop74cnbNrpy8YNkAmq3jlZgrH3PqnRLj463PCqm2o
	IF1kh0JC6KVgSPWCKVQO+kaouWmvpZa2WADTR9jk0F/ZfS09YPAMihmw63+5zUMAaxIB2zwUXhbYo
	beWePR8MCAUvf7z1mvCHdtW9NcMHTpXrNx9VYTFPDD1EPmxWX0j5u0VAwBduGL6SB15YLR3fqn5Ms
	FrQ6L475nzoruAnF+ec3nwMwqx0GH+ps4DWzCX/lQ3VtAPAqj8p+Ju1ZG1enbc1HY177ZlT5Zrp2N
	d1Yak/zQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc9a2-000000028pr-1Ewp;
	Fri, 11 Dec 2026 22:59:10 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc9a0-000000028pf-1vTD
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 22:59:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 88C1060D25;
	Fri, 11 Dec 2026 22:59:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F318F1F01562;
	Fri, 11 Dec 2026 22:59:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797029947;
	bh=5lQw8nCevFszTNrBKmTrLrzu+CpZ4o+S80Ge5N+L3L0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Crilh1C9PtvFpxY0eiCixLHNX3aYb5z9+X3TWyvQ/9J8gPqNTFgVt0GbnXPGQeyEB
	 XihPGT3ZVJNiVFCXLc1aWFYKw94wyL32hs96iTyYMrnujNT9JyjcAIN2w7ziXVh+t7
	 gJ0k3aLx7vxLBQRkFKFSlktitUJNu6ceFex6OrYe9MwzRm9i8xKlkAXQxsyQAUcKLX
	 qIvpVH0BKIzx+B/ENPDgWzreolHDHLKRVaNqmX049W8kjoNS9ovhRf9BBeC5YOKYvp
	 my+80bebu8FzeW38NytVs8c2lu+yKCseooxDsnYApXo+/8dw1lbdV9SfNvQKN/XHWB
	 7SfncSpAVmCHA==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id D851736B93AC; Fri, 11 Dec 2026 22:59:01 +0000 (GMT)
Date: Fri, 11 Dec 2026 22:59:01 +0000
From: Mark Brown <broonie@kernel.org>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>, linux-spi@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: spi: Add SigmaStar SSD20xD QSPI
Message-ID: <650adb16-4fb7-45aa-bb10-025333d2a0ea@sirena.org.uk>
References: <20261211204902.2497797-1-angelo.compagnucci@gmail.com>
 <20261211204902.2497797-2-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="PZUm8b91y5rAs5u4"
Content-Disposition: inline
In-Reply-To: <20261211204902.2497797-2-angelo.compagnucci@gmail.com>
X-Cookie: A watched clock never boils.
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


--PZUm8b91y5rAs5u4
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Fri, Dec 11, 2026 at 09:49:01PM +0100, Angelo Compagnucci wrote:
> Add the binding of the controller of the boot SPI flash of the
> SigmaStar SSD201 and SSD202D.

Please submit patches using subject lines reflecting the style for the
subsystem, this makes it easier for people to identify relevant patches.
Look at what existing commits in the area you're changing are doing and
make sure your subject lines visually resemble what they're doing.
There's no need to resubmit to fix this alone.

--PZUm8b91y5rAs5u4
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCaxyANQAKCRAv73Ows9A4
iU9fAP447XdCbynwEPaqJC1YcaXjqlLqgwRwSg7Yq6aYxgBDWgEAtaEc7ZJfjg2o
6SHe/GCxgtY6NHcEgCnqRu0Sf0IlBQ8=
=2N87
-----END PGP SIGNATURE-----

--PZUm8b91y5rAs5u4--

