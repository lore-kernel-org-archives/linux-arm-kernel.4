Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD562606A330
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 18:21:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hxk01TaC;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YoVwdGGP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hZrO+FTmIH5HtuT4iE566V27+L3BNpFYVD3LJkOMXLI=; b=hxk01TaChw+c3U6oTqO91NkUU4
	T4vuUDwStX3MuWb7YGvIIvaurRMawPkadP5H0WxkDlyhgKEsaC6opLXieslRyREJucf2WEXkuF923
	BINmd6ZnUMYRqd4S1znz0V5QBZHCwVvjbMlLwxYmCuH12J1+7QAP0wNCwVNfrQgUzbN+kf6NFDg0t
	YzewDGVrwiKivaw1x2DatT4+ucFj+evQa4z4s8BL69jIhgTWVGMmyOBPjxkOlErxvdytNL1RmfCPP
	cpJCCFzAdXZmerNJ4lWYKxkAsyhbLOcnvsAO90h8uvafgMWTpcEKY2Wvg0y5gbGbKtDSWR4FKWsFa
	ERdsU39A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbMHy-0000000CxRe-0QOQ;
	Wed, 09 Dec 2026 18:21:14 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbMHw-0000000CxRK-3OpP
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 18:21:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 905AF423D9;
	Wed,  9 Dec 2026 18:21:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB8EC1F0092B;
	Wed,  9 Dec 2026 18:21:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796840472;
	bh=hZrO+FTmIH5HtuT4iE566V27+L3BNpFYVD3LJkOMXLI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YoVwdGGPe+RFc0R/qv4mVl5mE5xzl6J0Lqa6Ah3zMJRIUiLTZrl027Ki60GpOckQp
	 XBes6f+0dhFYGd+DFb6LdsdVQPDpRPaEJbBhiIw7I72plASU515oHsYnReIqiwss7P
	 1+pZJnIXa7D7jbya+osR3v++0ZW1cbMnLAMzdc+jjSqMkvdoFypIuSfm4rL9yKKG00
	 Ec1w+F25ePrU3E+CCbfXSR+MRUphLmolIPHHVtekudyUaVr4LhTCpeSsB7V2/QUB31
	 Mjq1WGfOIYGTx5x2lV7rg1YuY4H0qYlLMuGoMOhwyCF+LbdUCVFnFyNpa5IxxtlVUO
	 M1VoTbh/ui07w==
Date: Wed, 9 Dec 2026 18:21:06 +0000
From: Conor Dooley <conor@kernel.org>
To: Wadim Mueller <wafgo01@gmail.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Jie Feng <hjf3108@gmail.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?utf-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Russell King <linux@armlinux.org.uk>,
	bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v3 1/2] dt-bindings: net: Add Broadcom BCMBCA
 SYSTEMPORT
Message-ID: <20261209-scouring-deviation-0ab4e37730d4@spud>
References: <20261209080642.24787-1-wafgo01@gmail.com>
 <20261209080642.24787-2-wafgo01@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="83ehQzHqCRl8wwJl"
Content-Disposition: inline
In-Reply-To: <20261209080642.24787-2-wafgo01@gmail.com>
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

--83ehQzHqCRl8wwJl
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--83ehQzHqCRl8wwJl
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxmcEgAKCRB4tDGHoIJi
0iqiAP9BBOVJEeN/qmWKQt4rzsRpQf4nBiaVexYXvc/Una6F3wEA81ifSiIMEHyO
tUgAvzkc/hWNjwn/NlY+6y+nILfqhQw=
=4YzX
-----END PGP SIGNATURE-----

--83ehQzHqCRl8wwJl--

