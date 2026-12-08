Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97335606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 19:12:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I2oCOHm1;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W4OLxce8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=O9bEGsU+mRxl1x38nssTmsEQZhDu2WR2rwqxaPTfhHw=; b=I2oCOHm1SZPqNZq9a4xAg5owA5
	N/AEdLsWPdJGGgxoemTc4YN53Il23yI2DmH0X98OrByUFXlpHR/pDaYLlG85ARPK7hTqQFLrNCi+X
	UOIj+OtE8GhkI3MTyMO4rNfERV4zCT0aUcY+0gJ+4IW3PiusFWW2vKeBcYbyCiWi58FO6z6wFSiB4
	6fQVYQXm45Kh4Nk93TxHdXedIgcCYT1AIKA/QJHHtFIuNGadEh2GjOOElSmmCj5FvemTDuHl4i/tB
	DeL/twdAtl5O/S8i3ZjLOkFM13rzSKbM/O5CVVeGBRguhRRyan3At96x+FZLpUFPmVB7gLTdvLjOS
	7xjbkKdg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0cA-0000000A6KG-1PFu;
	Tue, 08 Dec 2026 19:12:38 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0c7-0000000A6K7-2bAy
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 19:12:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4681F43A1F;
	Tue,  8 Dec 2026 19:12:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B6B51F0092B;
	Tue,  8 Dec 2026 19:12:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796757155;
	bh=O9bEGsU+mRxl1x38nssTmsEQZhDu2WR2rwqxaPTfhHw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=W4OLxce87+ZXKWrkfwUCbzdSpf08r7qgThbIFQw840Rx6Jc8FscCQVn9WowMXoEj3
	 FIdMAG00evhieQLEIOwFwbvCWRk0+UOXFn1a5pYgbNjnHoYbjCooy44/+TIlqXVe2Q
	 BGFjPS9q2QdbLo3pP0Q/hiJxsEyi/htqLjnMx5ldj9wFw05AG0xN6klWrj4VYCaDQM
	 u8sgmY51g08JZF5/aIJKbrg/L4T0vMuN8aDMMJbf7hQy9oYr5VVLZfSYWg+/BI9obx
	 H2fQVcG8FtfTqAxmZ3kawTYEr590slNLTOpCure5/TV2Ry2b2fTZ9Dw6QzZcwsnsb0
	 a9E42XuwdFIrA==
Date: Tue, 8 Dec 2026 19:12:31 +0000
From: Conor Dooley <conor@kernel.org>
To: Frank Obergfell <frank.obergfell@bytesatwork.ch>
Cc: Vignesh Raghavendra <vigneshr@ti.com>, Nishanth Menon <nm@ti.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alexander Forsch <alexander.forsch@bytesatwork.ch>
Subject: Re: [PATCH v3 1/2] dt-bindings: arm: ti: Add byteENGINE K3-am625
Message-ID: <20261208-anthology-relocate-1d6e1298caf1@spud>
References: <20261208135307.595603-1-frank.obergfell@bytesatwork.ch>
 <20261208135307.595603-2-frank.obergfell@bytesatwork.ch>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="UCLFuK5vkx4XjJHp"
Content-Disposition: inline
In-Reply-To: <20261208135307.595603-2-frank.obergfell@bytesatwork.ch>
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--UCLFuK5vkx4XjJHp
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--UCLFuK5vkx4XjJHp
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxhWnwAKCRB4tDGHoIJi
0sblAQDc8RA1YWIIiz5k8iBjpn2gq/uA3uDVkJu8lwQn3yj67QD9GSkQtDt5W8lf
NKs/oFuSdSd8ADTVsjEjoNsGeSP3GQ4=
=TIAh
-----END PGP SIGNATURE-----

--UCLFuK5vkx4XjJHp--

