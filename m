Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06BA5606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 18:58:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f5HYTqjS;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CBpCwiYB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CqYIx/17nk4/vO+9ilRPheiIQp/3oP94gGO+qPcoeic=; b=f5HYTqjSGAwhA9PSdi6hRwOWP9
	FNSdgJ4oUvXkS/x2TXglLKx+8byKZm44fGcgWT7fwpDW+0F7PT/9fR8KtecqISd08pJB3txphyOq3
	7Hz9CRsYNYxDPqCGCH0/R3O72u8GcEEc5iztQBTAYlrQBaa7Vo+QDq5Ou48yfFBP199bA+of295Ra
	qfu9SiGb66AMzKEkap9S49aOt+kXBZOOLFQpew2JUbBn+qK3agmZFbcZM1Fpk0ceQiGEM2D93DG3z
	32IPz/2LKsCIU2ogm5nNJqXUFvGZRMh5/DwLDL7J6nx4vosi6e3X/2LECQ9psLC2qjQQb5Ni7H0tL
	8H06jdyA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbjL6-0000000GM3y-3Nkg;
	Thu, 10 Dec 2026 18:58:00 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbjL5-0000000GM3f-1v5v;
	Thu, 10 Dec 2026 18:57:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DA6F46110B;
	Thu, 10 Dec 2026 18:57:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD3041F0092B;
	Thu, 10 Dec 2026 18:57:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796929078;
	bh=CqYIx/17nk4/vO+9ilRPheiIQp/3oP94gGO+qPcoeic=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CBpCwiYB8ck4i5+N4Vfoax5tSeyfIoy4fn8Zh/juaxf1tRMwVE+o+H2XF+bk+nYw6
	 wuo2XhPdNiynpf+JcerpO71YDDWijrtC63xyasDtA8EAycACYe4kQw2Zy1035Bax27
	 43LJ8LqSqRIoeuxv6e1CSUZB08c6aT7VxSt6N2CgG+j+D9gux6PtpIdVf7gKBiH1lx
	 dHAvQR+iNFInv6K9IpYeLuqTQ7y5edWWjLzOz7QYMzIaAcfrJDh5uxXm5rEd1775he
	 zoW7LDlI5YoZnmc30cvBqVUT2NRhTUKp5O7Nh3JFrlYQsRCaAI1KLS1+EfKWsKqVTw
	 Io0k6+p4sdulg==
Date: Thu, 10 Dec 2026 18:57:54 +0000
From: Conor Dooley <conor@kernel.org>
To: Jiaxing Hu <gahing@gahingwoo.com>
Cc: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: arm: rockchip: Add LCKFB TaishanPi 4M
Message-ID: <20261210-theft-manmade-92b06c84d761@spud>
References: <20261210034624.430113-1-gahing@gahingwoo.com>
 <20261210034624.430113-2-gahing@gahingwoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="n948IkJg0t5DoPCk"
Content-Disposition: inline
In-Reply-To: <20261210034624.430113-2-gahing@gahingwoo.com>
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

--n948IkJg0t5DoPCk
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--n948IkJg0t5DoPCk
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxr2MgAKCRB4tDGHoIJi
0qVtAP4s7KLbgqV+X0+Dsi0jJOqBcMfLusjHIcAKjG4OO+q6GgD/avuMQWYuushJ
Jdbj3QQQBDKcjcebCqHggAWARnRaUQ4=
=MYxh
-----END PGP SIGNATURE-----

--n948IkJg0t5DoPCk--

