Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 168A3606A339
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 20:15:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=He89GtAr;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y1SVIpem
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UmG70z7sYrrcFCy+5nfQ2lhLRlHWzZjztajEhd4s0UU=; b=He89GtAr9YnXoisBy3myn8SUIr
	eymgix+X9pPWh69fYXXWqQYGjSpakibDq+bmk6MjvUN34VLAo+Bg+r1O7dmOv3GcTalbGMVT3hCXK
	s9holVU3WGTS6jCGXwU0xvzL8z3h3lEDatW1HKQQjjmiPTUzRz6cUCxAUihWlUB8i2hAJb/mVO7oS
	J6d1ImPZ+9T22326Nzcu0yBvfIXE1y0YsDaadjrYlALBvFdJGq8OTALIbQXkz08nrIajKA/iQoZpj
	0/ZF48aiTQoElOOtzTrK5zq3yF1Sf9jkcSkgCZr87R7c0nzUJKi2kdih8D+sfHHRQ5IlQ00/dtlBZ
	1PFhLwyA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaf6z-00000007C7m-3Mpy;
	Mon, 07 Dec 2026 20:15:01 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaf6x-00000007C78-47xu
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 20:15:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2B09962040;
	Mon,  7 Dec 2026 20:14:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EFA01F00936;
	Mon,  7 Dec 2026 20:14:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796674498;
	bh=UmG70z7sYrrcFCy+5nfQ2lhLRlHWzZjztajEhd4s0UU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Y1SVIpemTDu62UrndKQk7sZPfgDV8tQX4kTaforbTbYxdeS6Bb32+O9+Co9FzUL6f
	 RMWQ7VDOCaVLIQOXthAhciKc8WRfbMoEZidPjay3YKgnTtKWx65+0kIr9cXqFi4sTi
	 JWf3Bm4fYbVUbKIS8P/5qj2bJbuVDWncdvsFCnNGYJofmF+3Yml2RpMvTeCVwWTbLj
	 XSJaRDCIkbiNXuYr2KeeBw7SfX4m/OefNocVNqUPCZet03J/di2imCcc6ZWqPdC2XC
	 21Gtq/iBdySqkzcYuwPGQc89rM/wkPbcWfHg/kEP8MxUwYdzDJkQnNBzsPXlYp2vON
	 OossX0eHGXouQ==
Date: Mon, 7 Dec 2026 20:14:53 +0000
From: Conor Dooley <conor@kernel.org>
To: Wadim Mueller <wafgo01@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?utf-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Linus Walleij <linusw@kernel.org>, Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org,
	mfd@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/4] dt-bindings: arm: bcmbca: Add ASUS RT-AX56U
Message-ID: <20261207-cavalier-dwelling-b30716cb98b2@spud>
References: <20261206193528.136838-1-wafgo01@gmail.com>
 <20261206193528.136838-4-wafgo01@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="ePN9kbmJmuDgyaIA"
Content-Disposition: inline
In-Reply-To: <20261206193528.136838-4-wafgo01@gmail.com>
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

--ePN9kbmJmuDgyaIA
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--ePN9kbmJmuDgyaIA
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxcTvQAKCRB4tDGHoIJi
0hs4AP4uMwVlmWhAK3ZS91Dr8xd9PliGvGUp8BeTMdyaeOVqdQD9FXzMhg3+l9qB
5LuVISxWoGycTlm2odwMCnablR7eDw0=
=/r1k
-----END PGP SIGNATURE-----

--ePN9kbmJmuDgyaIA--

