Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27957606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 14:49:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oE1adh9W;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iSN7NQ6C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Pzn30Zsx/i59l2Xm2o/6+QfptyNZ+0LaGvchi412ZaY=; b=oE1adh9WvUHSgFs3d4ZqMVojum
	ZeRm7eMJIlEBbR4lEmMaTY3kTOi3lX1+lWZaDiJ0zlZh9uahiIIIrjtPw3PCSnX/otZmbRCQlH5Oa
	wrrsnyYrnbyCPJu0zWG2JuKAaXOHm9mreeCZFJQVye9uGAUZYLgjHfA28BZJNqPc1zgycvcfGrpa5
	JP2AMWsW8tHQXa7vLcaOYlKfLiPXqWC/s7YxwBTqjdAKeRR+LzLEn9kAxTlPxbnvI73wJOiLNd11w
	6jo3lYo97I4RHSgBAi/lCQl4XbMgyTwctIOAGSSjGAnDF/uGmxXt/0+biT4loT7ro/L7g4eLbqirs
	EHI869Rw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiC2h-00000002TZD-3jB0;
	Mon, 28 Dec 2026 14:49:43 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiC2g-00000002TZ5-0KCX
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 14:49:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3481B60574;
	Mon, 28 Dec 2026 14:49:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00B3C1F000D9;
	Mon, 28 Dec 2026 14:49:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798469380;
	bh=Pzn30Zsx/i59l2Xm2o/6+QfptyNZ+0LaGvchi412ZaY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iSN7NQ6CkUUxjGVNYay7UNIh2OGbsOv9ptCxRC0h5DaLsoNU/HDvQYSXsyqyOdJBQ
	 dDXPecMe8BBe5eEUQOJtW9FkzjxE4tHK4BYyQk7aqxNDggURdYBsPkgmT4jUM0hfRd
	 tvIndMELMz4ON9k30tYY+J1VFwTCwloMMHfsqz1VCenK5uNrc3NBlFUC20z5+iGN17
	 mn8+NKsIrLhIrTnXnr26o+UCyl7+QLPENRYVet6HpZyYL4taR9uGgVH+EGyZHouWJP
	 0cO7QXNiuUSFjG7Qf92rEFIzfdRzYZBleN15cXYnEoKVHfo2ItUU2cedtfMv8W8ouQ
	 mdjzOuST7BKUw==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id 8FBE9427A557; Mon, 28 Dec 2026 14:49:27 +0000 (GMT)
Date: Mon, 28 Dec 2026 14:49:27 +0000
From: Mark Brown <broonie@kernel.org>
To: xingjian.du97@gmail.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: regulator: add Intersil ISL6271A
Message-ID: <8c1d3532-6fe3-408a-a730-11d44c403ba0@sirena.org.uk>
References: <20261227-b4-series-2-isl6271a-v1-0-5854436b4ab5@gmail.com>
 <20261227-b4-series-2-isl6271a-v1-1-5854436b4ab5@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="U8E+KHzIRhII+ok4"
Content-Disposition: inline
In-Reply-To: <20261227-b4-series-2-isl6271a-v1-1-5854436b4ab5@gmail.com>
X-Cookie: Phasers locked on target, Captain.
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--U8E+KHzIRhII+ok4
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 11:38:52PM -0500, Xingjian Du via B4 Relay wrote:
> From: Xingjian Du <xingjian.du97@gmail.com>
>=20
> Add a YAML Device Tree binding schema for the Intersil ISL6271A I2C
> voltage regulator used with Intel/Marvell PXA27x SoCs.

Please submit patches using subject lines reflecting the style for the
subsystem, this makes it easier for people to identify relevant patches.
Look at what existing commits in the area you're changing are doing and
make sure your subject lines visually resemble what they're doing.
There's no need to resubmit to fix this alone.

--U8E+KHzIRhII+ok4
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCazJ29wAKCRAv73Ows9A4
ie2uAQDW7HOWcz4UKjO0XvUNHLNcEpGHk3mbumFq1VjtHMBpLQD9GGPxo68R/JNA
/2a3D6fAwaHv6GI3yATyZeIRJZMAdwI=
=uSaD
-----END PGP SIGNATURE-----

--U8E+KHzIRhII+ok4--

