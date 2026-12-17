Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31E4F606A6AE
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 19:30:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GwmdzrrP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZQo/BszE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=52A7q/vI0grNIaIaoWNpDkgMKM5QfrlEDbwrVrdntDI=; b=GwmdzrrPkyKElQzD96Gt/eTGxe
	0+ft+2ZoBv4aFixMzSKhZlHCTXihjsYO+n9ve8l4k/ZmZgqelSplkc0U4upTutQ3Akfke9+OR/1bG
	sHjgY4J7h+VStFaL/46T5nPsULok5Yls6zS0FGvR833wI8zquMM6qcSHLfTtxi8EAl2s36jy4xUxP
	nPZ6nMPO1WNZYNTRImVDu2twmlJ/cdSlA4fjW1+gPcdczxQG+CjNHR0KdtfEHdLKPCzRUUVB1myVf
	HL6w7E9clda7Jm7F+NBXJ6smZK5M4ROkdF7cysxFgqzZq3W/CuiOVRCrxlKyBVX5tw3Fnj36yMUr9
	fgdAUlkg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHAn-00000000FiK-01gb;
	Thu, 17 Dec 2026 19:29:53 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHAi-00000000Fh4-0izP;
	Thu, 17 Dec 2026 19:29:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9E680618D2;
	Thu, 17 Dec 2026 19:29:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AAEE1F000DA;
	Thu, 17 Dec 2026 19:29:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797535787;
	bh=52A7q/vI0grNIaIaoWNpDkgMKM5QfrlEDbwrVrdntDI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZQo/BszEgo6hzsgpOvHT0UG4CIgBQy0EYjR1K3NNIrqKcHgW6DQRv1p8Na6RyGIWZ
	 je+fHuwLJrR8VuHegb8dAnw/AY60H5ay+IzKtINvs+uCyFr9M1saAUBGAj5OaRowxt
	 z7q+Ize00wm3dNqC1/y8Kny9iZPs9BEPGB2BYP2fxs149eu3GP37CSa3l6vG3STOfl
	 YfaN3kSvSBGRh7CqO5Kokqvl859ifwY77qtxKKjsoKijM14NnnXgaPEkC36LoK3yrz
	 tMgALRM1i4SqUKhCkhtYFUcpkNZQK1kCiOB0X9acNBswHbSnXFMt+3VxRpBpobcN5p
	 nf+xtglEEJwYw==
Date: Thu, 17 Dec 2026 19:29:43 +0000
From: Conor Dooley <conor@kernel.org>
To: Weihong Guan <weihong.guan@gmail.com>
Cc: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Zhang Yinkui <yinkui.zhang@nanocode.cn>, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/3] dt-bindings: vendor-prefixes: Add Gedu
 Information Technology
Message-ID: <20261217-catalog-hull-721d611d9232@spud>
References: <20261217165244.2284702-1-weihong.guan@gmail.com>
 <20261217165244.2284702-2-weihong.guan@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="fOWFXfWK9MbKaJpF"
Content-Disposition: inline
In-Reply-To: <20261217165244.2284702-2-weihong.guan@gmail.com>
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

--fOWFXfWK9MbKaJpF
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--fOWFXfWK9MbKaJpF
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayQ4JwAKCRB4tDGHoIJi
0tnrAQCFWxvChOEbbAbkHdC63ZTxrMJJsdIgzDQCBnVO6tM1kwEAsGqkWoQSy8sE
HmX0/FAOMtYIeuSK0NW4av1Urlk8YQ8=
=AK7n
-----END PGP SIGNATURE-----

--fOWFXfWK9MbKaJpF--

