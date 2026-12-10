Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05E14606A330
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 18:59:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Usx7nr1G;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=biUTzJVH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8tlQBi75WURtkRYwtyt850GpXn4MxM3F1fsoVU2RN2w=; b=Usx7nr1GNzKYC34rjpKQ793nTb
	oCuMqgQF4wSDbIqsUkPVJkVOOXmOL7cCeUSPV6xFdkhmaujUwkSyNqFrTmDPRLTJhpsCz+C5XiQEm
	EtKwpQQPdDx3nr3JcBQDmGJukuFKzaUx1KXoKEtDWR0V1odYKZn6y4L2hYrx62w30ZjCeNJ+sQEj7
	9IzK6elAiGBV0+6SwL5mJysLp9uZ7wxeFvOOiO++sjNQ73n7Y4iONAIW5PulxieUP+luLU8l3nBF0
	ZjD2nZlVsOggLdWW15vJNWoLtC89ATL9MGM9UK5CwCsWZW7oRutrpbLPOsNuqgn2CBLu21XiUBUlg
	v9/s8yNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbjM0-0000000GMGP-0R9w;
	Thu, 10 Dec 2026 18:58:56 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbjLy-0000000GMGB-1hUX
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 18:58:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EC33442286;
	Thu, 10 Dec 2026 18:58:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6430E1F00936;
	Thu, 10 Dec 2026 18:58:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796929133;
	bh=8tlQBi75WURtkRYwtyt850GpXn4MxM3F1fsoVU2RN2w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=biUTzJVHkia2uTDTJeQtzWsdFpeKpbUdfgKv412ucAWAjv99AlmJgK/K0YUFbNYzz
	 0jUtGmr3dxrboWNeQI4wX+SD4OrPa3QJ4EppHy0g/UBEpWZGkiUP4y6jlpng2ymfvM
	 x45K9/P4dJVpcoRXx1F8mf5i+f13H7HrMFro9BYbFbhxE16XG+4wPcuXj78AGQlwBf
	 6bzoAqKSHpPXsSLo0DJqjMnChfq1vcEbj/Z5svyUNRFGZ8ialqi/DVWdr4WNiM+IiQ
	 J82iuQoa5EQGuNuOXhB06g2vmnm8XIxbG2NzSCgkKnA4aJ7hzEV7aWon4POg10XICa
	 gTD/2HpVBLTjw==
Date: Thu, 10 Dec 2026 18:58:48 +0000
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
Subject: Re: [PATCH net-next v6 1/2] dt-bindings: net: Add Synaptics SL2610
 DWMAC
Message-ID: <20261210-language-plaza-69dffdc9c1c3@spud>
References: <20261210004105.7311-1-jszhang@kernel.org>
 <20261210004105.7311-2-jszhang@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="Uj64DjFqbgfMzMPF"
Content-Disposition: inline
In-Reply-To: <20261210004105.7311-2-jszhang@kernel.org>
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--Uj64DjFqbgfMzMPF
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--Uj64DjFqbgfMzMPF
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxr2aAAKCRB4tDGHoIJi
0sXIAQCCvcLJQdNYnYmuk3GX9ker//c5uAz5mIRcEYKD0vQxagD/Yl3jdGFM4W91
ejXSmUJSgW6hUBMFbziqU0/OwMeY2wg=
=jld6
-----END PGP SIGNATURE-----

--Uj64DjFqbgfMzMPF--

