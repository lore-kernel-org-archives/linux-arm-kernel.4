Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4786606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 19:57:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0n0uhn6P;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aTw0UqTX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=es8Olezvk1HxiB+CmUMJVPbm8TYfWLky6h7aCBG4Yqw=; b=0n0uhn6POjGajEo206Ole/8mjR
	IjioKFsN1s+kgvJLFe1ICtr8J5nWoXQswCiCjE1KPwCs8GJ6JX57WJM66f6LWr8jAJAezzV8lWXG9
	YEEootHWO2vlCOj/N7HQ6Eg/ddijZSy6tG1x+ewwWJr9RNyZzIL4/Dj1/+wwuNvUpTbe9ZizCeE7K
	Zpiqm6f7UriC6qCRVJyWK83PQ7Pv958oGzl3f7TQumwKlcLySONE2GeG8iJWiJ4Vre93UxFfOqPv4
	M5mO1CtBIduAA/7Jp786GcGzIKdZ/un42qcbUWYx3FNTGNjQBAWTVwsknVm8W/osLmlP5sb2VAcKl
	/L+9iLIg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHb7-00000000JdT-3WT7;
	Thu, 17 Dec 2026 19:57:05 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHb6-00000000JdK-3GZp
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 19:57:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3B930437D9;
	Thu, 17 Dec 2026 19:57:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE7A11F000D9;
	Thu, 17 Dec 2026 19:57:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797537424;
	bh=es8Olezvk1HxiB+CmUMJVPbm8TYfWLky6h7aCBG4Yqw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aTw0UqTXILUjaCYhPX7ZFUZcONH85ktBWK3ifvzpEsdACSoMDULEpeojTh2bRdipq
	 3lNBENbGzJhz08B/5QpwEKVWXdDJ+m/LozWpwdtnx6i1RE9GF+CGK9T8Httwuifg9H
	 /+8Rou1N6bIHqUK10OJEZXw43AfCXahlXad6AX0bLIHSlVAHFVzih3B+BrpiUrWK97
	 HzX6+yYynTKXsaTEBSQyL23u6Yp+TgzPtlre/h03VW024q3L+1lUDa8YvB/t8z6O1X
	 kfXDPTi17z+qEs6oysprvvM16P8o5Q88ozWYA9UYAnA6o5oKYsFx0C0iXp8NxPV0YV
	 sArQG0YvdRhHQ==
Date: Thu, 17 Dec 2026 19:56:59 +0000
From: Conor Dooley <conor@kernel.org>
To: Ilko Iliev <iliev@ronetix.at>
Cc: Frank.Li@nxp.com, s.hauer@pengutronix.de, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, kernel@pengutronix.de,
	festevam@gmail.com, devicetree@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: arm: fsl: Add Ronetix RNX-iMX93-SMARC
Message-ID: <20261217-unhelpful-mouse-5c1974fc99ec@spud>
References: <20261217170004.835405-1-iliev@ronetix.at>
 <20261217170004.835405-2-iliev@ronetix.at>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="IC3fKtIwHoslLSyi"
Content-Disposition: inline
In-Reply-To: <20261217170004.835405-2-iliev@ronetix.at>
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--IC3fKtIwHoslLSyi
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--IC3fKtIwHoslLSyi
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayQ+iwAKCRB4tDGHoIJi
0qq4AQD+90dBr/nUnuovUHvEcIc6BRPeDKkQAQxxW960yPz/LAEAwLThG4AUW8KQ
f01ox1hgjmjAZsDERz2jwcGxv1bMpQo=
=vX5u
-----END PGP SIGNATURE-----

--IC3fKtIwHoslLSyi--

