Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F24C606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 23:10:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ys9f0llO;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Polvs79Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Z3PfBVfrdX+P0EQXJv0md9pdkI/V/FfccxkI/TQg1sQ=; b=Ys9f0llOBS9hZ3Z5cycJQKs5BF
	NJOH6Xhcm4qH3FjeefdLbBkuZSyMx7ytkqpjDFcP46I5sJ0PXKXJKW3Oog6I6PJJLh4XVX9Z+ld+h
	4kvO4EOZVHsu79aDgWnPWLgtKLYT2RvevELY+/OXs1tDpxjHYT8UiT5ljyyLjpHy90ZzdDmCD1BOq
	QasOKUYZyVhS0L1ROoc8cH23yX7vbfEH+eIOAyA/8wpDurq16V5zO2PxePmjUf2npthv54F/AkFxw
	ObVM5OgHfVmdqNB4GLXdgCJaHx0iC3DvlYamiHEYx3GaySTX1tZAfU3tEzix4RALWwqSEBJ4OAb8g
	pwf6i3mQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgVTp-0000000EBQy-3eps;
	Wed, 23 Dec 2026 23:10:45 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgVTp-0000000EBQf-0BYA;
	Wed, 23 Dec 2026 23:10:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 80A9960DF6;
	Wed, 23 Dec 2026 23:10:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDBC71F000D9;
	Wed, 23 Dec 2026 23:10:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798067444;
	bh=Z3PfBVfrdX+P0EQXJv0md9pdkI/V/FfccxkI/TQg1sQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Polvs79YyGxGrh0+gnN/EduI4xb92Y6qfWF1GbElmR0HRZYa0N2oz+nLBf8myPARn
	 SISXp8EUXqDM6v/LWXjEITIaebLb2aObgxRwuEH6mfUYIQMI+qRgcB6Tdm6UgVmxdX
	 lGm/XvaWxqX1MIG1b62/2WhyQZqYs5rurXl3JZT5MguomgB/lVA/w603fR9dyjzBrV
	 N7KrXjE9fjVZB3PMKUnj2+OJeuQNeFLPQnDhPgp25gFY7nfmRUrDL3PGXimuoXI0ez
	 pEQCLP7MaY4atJxfGb8fFD7UO+Dkcv/R23zzy8cRSoLHmdPZsf6DQsi68943cSrPxM
	 zgHzEbrwryKzg==
Date: Wed, 23 Dec 2026 23:10:39 +0000
From: Conor Dooley <conor@kernel.org>
To: msingh2127@gmail.com
Cc: Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] dt-bindings: reset: amlogic,meson-reset: Add SC2
Message-ID: <20261223-overdress-reversing-6701b201f514@spud>
References: <20261219-sc2-reset-v1-0-74419932c585@gmail.com>
 <20261222-sc2-reset-v2-1-e9f9bf2457d6@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="FNeItIoKHObGmppT"
Content-Disposition: inline
In-Reply-To: <20261222-sc2-reset-v2-1-e9f9bf2457d6@gmail.com>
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--FNeItIoKHObGmppT
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--FNeItIoKHObGmppT
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayxU7wAKCRB4tDGHoIJi
0voKAQCH7iDc+YSTvDvZfeaChbzBp/j4k+6yGlsKMpGubqXY5AEAyw2RQYuKvaYi
yNrcmb2B5lUq0iemdD+tcca0PLOQlw8=
=SJcw
-----END PGP SIGNATURE-----

--FNeItIoKHObGmppT--

