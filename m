Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2358606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 20:17:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o/ucMzAj;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I1BCB0iM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+3j/up2yA+9aPVlHg51/VG0Ih1F6mYtX+jnxmfz+a1M=; b=o/ucMzAjsuMmImeZOAg6udDQK/
	g33ILy7wcbmY2iGrTqea9MAoVM18M6daHHs8YFUrJzdp4HvYB+lxL1lULo46tvSsglXc4ZMYsF9Xe
	tz8j5p7nCUB+oW+1zrnPF4jM+0CHIJI5eDJ279nXHp8vlBs/Uvh4Ci7Ejw7pIgNRiYf6WenkCd1xI
	Fvpc7JbS6cKGEylq/q+OdcfoNi1iy/NfWO1DbJsvZ0zmGUbSnFjKYNSpwy6GK7LlMKtp/nEWmQ/QS
	+U48zIGElrNoUn+LPz/Pf4Jp+rqYwcdT2bCpo3taaeFJNGA+3qUZCvTcQh3rGT1iNbEigO4k52Bf3
	ZT+7vYPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaf9f-00000007CYl-2jng;
	Mon, 07 Dec 2026 20:17:47 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaf9e-00000007CYR-14mP
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 20:17:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6470F62464;
	Mon,  7 Dec 2026 20:17:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41DDE1F00936;
	Mon,  7 Dec 2026 20:17:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796674665;
	bh=+3j/up2yA+9aPVlHg51/VG0Ih1F6mYtX+jnxmfz+a1M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=I1BCB0iM7V+UVutdVZYwiMHr73/E/dwJ57x3R2EnbeUHfjKlmrzwGilvKfFkA5N4K
	 wgwLgPGhlGpJbVLl4DPP3MeU2XoxX1dXn0dZVLaGj69eZvv7k/AwOTp3JXb0RbkoZ5
	 yyZzJ4tgylNQvpR9IoFs3hdNQnq+iNYUZP4t+gC1q9YnyK7JTOGsav6gYINFDciuGD
	 oDz5jXKoI19xVNJc5eNjiLe+aDzjIgnl3RASyWInY/hNuN5ZpBzr4vuC+ZvPP6bmEZ
	 i7tywmdipd7afZwjx/q+nzfYtW0pRjkcJlasrqnxuuQafeK2RyMLWLX5wxMnMlpOcD
	 xj/wE3VphnbkA==
Date: Mon, 7 Dec 2026 20:17:39 +0000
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
Subject: Re: [PATCH v2 1/4] dt-bindings: mfd: brcm,twd: Add BCM47622
Message-ID: <20261207-mystified-vagrancy-be5d5e57ec1b@spud>
References: <20261206193528.136838-1-wafgo01@gmail.com>
 <20261206193528.136838-2-wafgo01@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="gHbOrN9hkmeWqBgZ"
Content-Disposition: inline
In-Reply-To: <20261206193528.136838-2-wafgo01@gmail.com>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--gHbOrN9hkmeWqBgZ
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 06, 2026 at 08:35:25PM +0100, Wadim Mueller wrote:
> BCM47622 has the same timer/watchdog block as BCM4908 but a larger
> register window (0x100 instead of 0x4c), so it cannot fall back to
> brcm,bcm4908-twd.
>=20
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
> ---
>  Documentation/devicetree/bindings/mfd/brcm,twd.yaml | 4 ++++
>  1 file changed, 4 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/mfd/brcm,twd.yaml b/Docume=
ntation/devicetree/bindings/mfd/brcm,twd.yaml
> index e5136a37b0a3..793b1949d41f 100644
> --- a/Documentation/devicetree/bindings/mfd/brcm,twd.yaml
> +++ b/Documentation/devicetree/bindings/mfd/brcm,twd.yaml
> @@ -19,6 +19,7 @@ properties:
>    compatible:
>      items:
>        - enum:
> +          - brcm,bcm47622-twd
>            - brcm,bcm4908-twd
>            - brcm,bcm7038-twd
>        - const: simple-mfd
> @@ -35,6 +36,9 @@ properties:
>    "#size-cells":
>      const: 1
> =20
> +  reboot:
> +    $ref: /schemas/power/reset/syscon-reboot.yaml

If only this device has the reboot, then the schema should conditionally
only allow it for this device.

> +
>  patternProperties:
>    '^timer@[a-f0-9]+$':
>      $ref: /schemas/timer/brcm,bcmbca-timer.yaml
> --=20
> 2.56.1
>=20

--gHbOrN9hkmeWqBgZ
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxcUYwAKCRB4tDGHoIJi
0tnnAPwKOd4QRBiD9V9pJPScu4rd34fgNezmEM2Msu9oA7OKCQD8DTJ2pQ7jJhnv
aBCnOsjcw79V3/iW13ILrV2US9m6AAk=
=Q/V2
-----END PGP SIGNATURE-----

--gHbOrN9hkmeWqBgZ--

