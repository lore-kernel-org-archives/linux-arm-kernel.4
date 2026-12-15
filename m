Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D802A606A683
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 19:23:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zF/HkX58;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SiGv5ACT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BdKRX8X9DdXlUdrcXq8hVF3Bab/InDSh0LBHanMgHbM=; b=zF/HkX587T04pFw8sFO5hxJvJY
	bwQO7NNKe/JjnYsm2n+LMjDlW/4qHu3JPJ1A2on6jlQhxbJnEL3+dSsTCHIdmzwiByyPnMrQcM7ge
	3wvQdmtomHy166PNQj8v1I2ngXUWQOrSAyvN0II8CJbZNpOWHVqBWz1psqaituGJUNM/1vZTv/Gqb
	VQR4eeYks24PFFKkNaNobE4M8D8pPDbV/7aNl2VdCAzJkgj8G32YHW6ohusmDNY6u5/q3ZRI9pNhb
	CHbWIhCaT5HrdqhWWe+O+6JedTK/I0nCPQ4no7/D5K+gDGDYhHZmKaGdtg7EdGVfcFVa4XPZum4ed
	QkMuKBYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdY7a-0000000BSYD-27g4;
	Tue, 15 Dec 2026 19:23:34 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdY7V-0000000BSWx-00x9
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 19:23:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BD66A44871;
	Tue, 15 Dec 2026 19:23:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFB841F01564;
	Tue, 15 Dec 2026 19:23:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797362608;
	bh=BdKRX8X9DdXlUdrcXq8hVF3Bab/InDSh0LBHanMgHbM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SiGv5ACTqXlf1/pSV36rRFIAFPA2RDdhPWW/Cs8BPGXi9Igo+wOpYphdzPw9q1adX
	 dBxms+vipxTQI8AG+4K39LXaV2vjSupSN+b9vaH8udtT4eZkxIS5J2I+u9oZvKyNRH
	 QUSAPMSfeljzpNFXfQwN4UGhgYs8ii+CH1mK61gUcECs9lBvAvMB2l3avToCk4bybI
	 ytAKbWwgMn31aSr7aynqujwTPewy0njigjFO8L3iWtE8tv17vCGK3o3SdP4vzEiE0K
	 95eofnxrmCLaoSKBKqdLc8OH9AT1ba0+emhmEmQM18Wi3MeYWtzqzE5IIyiif3k6gK
	 sAKhB0r1xaafA==
Date: Tue, 15 Dec 2026 19:23:22 +0000
From: Conor Dooley <conor@kernel.org>
To: Jisheng Zhang <jszhang@kernel.org>
Cc: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	netdev@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	richard.genoud@bootlin.com
Subject: Re: [PATCH net-next v8 1/2] dt-bindings: net: Add Synaptics SL2610
 DWMAC
Message-ID: <20261215-sprung-devourer-e269335e6e79@spud>
References: <20261215130541.17085-1-jszhang@kernel.org>
 <20261215130541.17085-2-jszhang@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="SIOqFyIcLmTym0fp"
Content-Disposition: inline
In-Reply-To: <20261215130541.17085-2-jszhang@kernel.org>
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--SIOqFyIcLmTym0fp
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--SIOqFyIcLmTym0fp
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayGTqgAKCRB4tDGHoIJi
0qmJAQDiSF+hUOsr47ZLOsXvapJtXvW2ace/9KTFLCpUqv6CnAD9EmHhOx9Lmxg3
LZpJrmEeC61UE349k0eVLW3jNf9e3wE=
=VRLm
-----END PGP SIGNATURE-----

--SIOqFyIcLmTym0fp--

