Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C79AB606A330
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 19:36:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NAsLwOqG;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b57GRX0a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JFV4tx2YWWN07Q3DszVheYSAPh93zsaMeg4K5toRMEk=; b=NAsLwOqGeHOOc/L/qd/wGE/QhJ
	YMiLtO3nNypmT9EzfI7tTIbDl+McTytrBYzlLWr1fBKbEnHJyE0fGRmYyNM3Y85swlwFZcZ4/kscx
	obQgoZv8AZa+SRbB4gQBs4locMRKPrEHnxju4IePfKYX46PTqQQQa/yg5yKgAAeRGQ2UR+daJk4Ug
	D05o6PL7s7Va001tiTok84zPD50YxLcvF9eiWUoBMBhCwPzoq+jIJUB4h8QU98txe8iqj2+av7Jfo
	TiiEOJZlg21CMHS4RVSujkoPQZQ7YSwPxCuiKK+h2i/mGTCLULNTnsCJo5sKKTGpe/p1BxGDbXeuU
	Q6JMh+/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfjBc-000000097WK-1hVp;
	Mon, 21 Dec 2026 19:36:44 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfjBa-000000097W5-46aP;
	Mon, 21 Dec 2026 19:36:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B8371446F4;
	Mon, 21 Dec 2026 19:36:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5CF71F000D9;
	Mon, 21 Dec 2026 19:36:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797881802;
	bh=JFV4tx2YWWN07Q3DszVheYSAPh93zsaMeg4K5toRMEk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=b57GRX0azsqas/l+o/ZhE4wRL1ipojua3dDXNTOXabGFclGOzVSjA9vSRz+qOY9DM
	 75/E+3UMWjxzoEtNwyxNqsrFWqADq2L4A86Fr8U384JA5GTVI6k7Xd6t6gUh0q9Had
	 /okKNOnBncA09rWcskARqTSXKbJvqmYzvcbMjr/5FmZnf2uPCmZXUGd8ALCmMULa1f
	 q2zo0mxOgBhS5R4aetuxGRts4ZCHRpAFP4lsqazQxMCR4TBGj/QzsFm0FoDNOQt5FV
	 c3XkR9ayhl30yP8448EC6HhoEfqMPai/pxdWYOIUOM7vCWIZdmJHhfJd2Y8m1Vz7eu
	 h4YY5W7OcdlRA==
Date: Mon, 21 Dec 2026 19:36:37 +0000
From: Conor Dooley <conor@kernel.org>
To: msingh2127@gmail.com
Cc: Olivia Mackall <olivia@selenic.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-crypto@vger.kernel.org, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: rng: amlogic,meson-rng: Add Amlogic SC2
Message-ID: <20261221-moodiness-splashy-97c414ab4065@spud>
References: <20261221-sc2-rng-v1-1-e62de520b593@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="DDJPuRK1U1HV2pks"
Content-Disposition: inline
In-Reply-To: <20261221-sc2-rng-v1-1-e62de520b593@gmail.com>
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--DDJPuRK1U1HV2pks
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--DDJPuRK1U1HV2pks
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayl/xQAKCRB4tDGHoIJi
0plQAQCXvdokhdC1p66keyB+0v/JJwrvS89LnJ9zh6TzyaPjdAD/VyZV44U+CU4W
OX6Nguofz2Zg8uqct9G/S6+tB5IKRQk=
=Z9zc
-----END PGP SIGNATURE-----

--DDJPuRK1U1HV2pks--

