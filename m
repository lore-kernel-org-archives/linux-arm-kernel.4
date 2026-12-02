Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00E42606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 18:27:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qzPBUkCx;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=byMV3bdY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Y2eMZafeIBMm2gp3YvXq7VzVEzrezQG9bKUVewKmog4=; b=qzPBUkCx76r2ys5X0HCgkdRMpK
	Shemn8AUHQpS4s1ejTUPKSpUgnvCttPW5KiIH3Jp3QD5Fx8TL9xQiGtExsCp4E0/cH1Nkh7yevTjb
	SoDZLXULYkmCJoIANnvZk9uohnOUtr2bSfQm6t9HaOjHDXCG/q16dGcZYIqoT0F+Q0UKtKp+milzY
	AxTsOPpvbsaamcKuy6Y0E2lk2y5mTZy5kCzx7H4n62XKomsXLPln4oR5BIwGFuJL3yVoC1AjokDar
	NgCw3q0EQ3KJx6IZi04XGrmpPJjWVNTS94nU4gO2+jFF44NZiHSw3VCGXzeJ5pGblXZv9Wu9Cfc70
	886Ak0DQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYp2X-0000000CXHH-2RBE;
	Wed, 02 Dec 2026 18:26:49 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYp2W-0000000CXH2-26NY
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 18:26:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B58F060137;
	Wed,  2 Dec 2026 18:26:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5DB61F00899;
	Wed,  2 Dec 2026 18:26:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796236007;
	bh=Y2eMZafeIBMm2gp3YvXq7VzVEzrezQG9bKUVewKmog4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=byMV3bdYBGtVq6dPRwerIxnl4+SxpXKVc5RHN/rbFrY3Y/D+3nLjIzNzfX2HhnEgb
	 hv7hg77DHtxgLl8YGduvIbCC/aK4vFP4gQWiVrQ80cu/s1o5FFSI/yFz7y9eiSna0k
	 LBYPH5ZvgO+CFoLeGgcex2NMSgY7xCD3lacCQcTQCmrusDsBYRa20gb+Zktis6uYxn
	 VW3fNrT8mj2P62oQwUsKuq35VnQeAEJ4sgrSCUDSNadKONWg6LRIyrKyrBxop2VJIO
	 qrVaKxJxTJCFcIFEJOP7GF94MnBHK5bnu1urLBPY0xElmAOshVhzVvd9hnu+UCwuxy
	 UJuKvUFEhWPLw==
Date: Wed, 2 Dec 2026 18:26:41 +0000
From: Conor Dooley <conor@kernel.org>
To: Varshini Rajendran <varshini.rajendran@microchip.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	Srinivas Kandagatla <srini@kernel.org>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Eugen Hristev <ehristev@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 02/18] dt-bindings: iio: adc: at91-sama5d2: document
 nvmem-cells
Message-ID: <20261202-flight-showman-7458b6dfb342@spud>
References: <20261202070458.87970-1-varshini.rajendran@microchip.com>
 <20261202070458.87970-3-varshini.rajendran@microchip.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="6USztwgKYPQ8pPIB"
Content-Disposition: inline
In-Reply-To: <20261202070458.87970-3-varshini.rajendran@microchip.com>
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--6USztwgKYPQ8pPIB
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--6USztwgKYPQ8pPIB
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxBi4QAKCRB4tDGHoIJi
0kT4AP9o4G5pxbsEu5PWg9xprDsJCRRH6nZWUY/WU3KjDF1sRAD/TGzOXxxq/XDD
lMo8wEyIqwyRFYnnhOBc+24dAsc6mAk=
=0a/2
-----END PGP SIGNATURE-----

--6USztwgKYPQ8pPIB--

