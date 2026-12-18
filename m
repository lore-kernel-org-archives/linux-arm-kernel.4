Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABB3E606A333
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 18:33:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t67aXSGu;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FTtzNgh1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5W2xYtpIHJSqWgfI5MH9D/CHPxgaemnvpHHux9uvDs8=; b=t67aXSGu1rwhWSGokwtHEelTXi
	JyyrLug57y7ItcCEKYwK5RQx5aS48oUAW02SIXei4Hp/ddsWl2xUl3Ny701NdMN4wTjbU7BJ907YJ
	pfhyHqHTqNKGfHDtRHoi3kNbApAdpDSVchr/b0sImWaTlxYC+g++56Nqdwxz5SKmlYoLifG8zxojg
	GZ20D6aXr1fSxGkZg1mYxqBVgWOeRh0ZpFohUO3k7i3SBZghmCTD4Mw2pj77T/Ndc28uD0y4QoHdd
	1Fl8TZC7hgoZE/4IwsKkyoeFbl1cFdJGHga/GwqM9jX69Z/IK61H7MZWL4GK8W/Edq91Ng5LqA19Z
	Y7E36ANQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeclL-00000003Or5-1nrR;
	Fri, 18 Dec 2026 18:33:03 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeclJ-00000003Oql-2PXQ
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 18:33:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 217AC40745;
	Fri, 18 Dec 2026 18:33:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8905A1F000DA;
	Fri, 18 Dec 2026 18:32:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797618781;
	bh=5W2xYtpIHJSqWgfI5MH9D/CHPxgaemnvpHHux9uvDs8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FTtzNgh1lsJYC20HWL1ikL3dbSnExqY5AHohwsmjk+Ovxd5AT+hboClW6OgidLK/r
	 SKzu2hStEuylaI/OAbkVLCzJFhBr37/c0AtXf/VwvbhDhD45WAwX2rnz38eUYlVml/
	 fPIODsmzAC4WtAr8yZUHszuzo2/Khm4dJ7kfX+i5PJ+RLu2bCR2Ofae3oeZdGcbC5+
	 HpXdHvtBqYvlVndskzMlngWxx76QUvcsjbOR5QJ0IJp+xaTDjk5LnCq2soXJoZMhel
	 3IEyrjkqdPpBEhH5MIsje+b2DYsYZcA4uP1fdlxJk7ZDn2zK/e3DsePiuz+I2lmpj1
	 XIvESO7vreoFg==
Date: Fri, 18 Dec 2026 18:32:56 +0000
From: Conor Dooley <conor@kernel.org>
To: Kordian Chmielewski <kudzo51@gmail.com>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?utf-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: arm64: bcmbca: Add TP-Link Archer
 AX11000 v1 based on BCM4908
Message-ID: <20261218-deceit-charter-950cdc8161f0@spud>
References: <20261218154217.559880-1-kudzo51@gmail.com>
 <20261218154217.559880-2-kudzo51@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="ZymxZoLrBlstM99f"
Content-Disposition: inline
In-Reply-To: <20261218154217.559880-2-kudzo51@gmail.com>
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--ZymxZoLrBlstM99f
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--ZymxZoLrBlstM99f
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayV8WAAKCRB4tDGHoIJi
0vMCAP0X89vuCW22twEFcnOaslNNN/8s/16pEKCwLXgtAcA5RQD+OqzcxbPKBsj9
9G2rq6lK/3L3MX4NA3H06mu9yeFhogc=
=YahA
-----END PGP SIGNATURE-----

--ZymxZoLrBlstM99f--

