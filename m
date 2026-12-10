Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF9A8606A687
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 16:06:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r4GOBTU3;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bRBqJELI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=W2DBR0MsLYUgoXgrkpqaF1X/EotPj34cre974eeXDZ0=; b=r4GOBTU3GZyvFInomMfflHWiiU
	vPtdkqRChqOzBx/c7aIBqqAa7Dlln4ETXokYePHyq3EtziJQL6GiFPwgJiNcr3ZkYUthFShg5QkAl
	02N9GWRr57r7hnOlwMRE+iBagNeqJE8NXlbwMMEl0hLfNq6Wx1a0ju9wZs+cZYVSRFG6Y2Ikjcozc
	h+XDwZQ2S+oHrT93+iGP2QSbfaOBTFQZBo47lr61ZpE4TA0YgVVRI7kK2PeQ94zA86OwnPXhh3nhj
	gpZbhcwPsC2qkMX0maB1Q1GlCKsjf6pN6xQbu5oFUOdQ1N19bGjw+uqnnCb/JwDc4nAjWlnhgGbLA
	JFQPXx3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgek-0000000Ftk4-2wgp;
	Thu, 10 Dec 2026 16:06:06 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgej-0000000Ftjk-28MY
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 16:06:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 10936446DD;
	Thu, 10 Dec 2026 16:06:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BFCD1F00A06;
	Thu, 10 Dec 2026 16:06:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918765;
	bh=W2DBR0MsLYUgoXgrkpqaF1X/EotPj34cre974eeXDZ0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bRBqJELIsKQZP8XMG1ZG4vUo4dEk02nIy67TYcIwHigtgGgvG83CYyURKkkINc0z8
	 ew3b3D1vhULXtWw5/gVvS+gyMTHi5ZrkNwm+Qo/UVp5LGB58yTZXBkpv86wt4CXM8d
	 ySGW5UJQnJkJnXjNeOMF9FwwAAQSEnXVY92jRqLcE/c29uTLGKKql7BxNeC+LqLlPt
	 HBZQETNMCFmcbQUDciCMjVqmCRKnHg04yrlMzYdeJRfdd/nsy9nS25z3hFEq5PsNpo
	 dIbukxELcNT7REFpcocnVvEaF0nLJu1lUOMZ15vkmtQa3Q3i/NTnGkpxXljkDmAfoy
	 Tk7NvW8Rlsy0A==
Date: Thu, 10 Dec 2026 16:06:00 +0000
From: Conor Dooley <conor@kernel.org>
To: "Rob Herring (Arm)" <robh@kernel.org>
Cc: Nicolas Ferre <nicolas.ferre@microchip.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Steen Hegelund <Steen.Hegelund@microchip.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	UNGLinuxDriver@microchip.com, linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: microchip: sparx5: Drop SPI "reg-shift"
Message-ID: <20261210-provolone-unraveled-c0bae76fc38c@spud>
References: <20261208212726.2578180-1-robh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="jh6bGWaZlqwbBGDO"
Content-Disposition: inline
In-Reply-To: <20261208212726.2578180-1-robh@kernel.org>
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

--jh6bGWaZlqwbBGDO
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 08, 2026 at 03:27:26PM -0600, Rob Herring (Arm) wrote:
> Remove "reg-shift" from the Sparx5 DesignWare SPI controller node. The
> controller uses reg-io-width and num-cs, but reg-shift is not part
> of the binding.

Huh, copy paste from serial maybe?

>=20
> Signed-off-by: Rob Herring (Arm) <robh@kernel.org>
> ---
>  arch/arm64/boot/dts/microchip/sparx5.dtsi | 1 -
>  1 file changed, 1 deletion(-)
>=20
> diff --git a/arch/arm64/boot/dts/microchip/sparx5.dtsi b/arch/arm64/boot/=
dts/microchip/sparx5.dtsi
> index fd3311b22ebc..f4c4a6c13dcb 100644
> --- a/arch/arm64/boot/dts/microchip/sparx5.dtsi
> +++ b/arch/arm64/boot/dts/microchip/sparx5.dtsi
> @@ -178,7 +178,6 @@ spi0: spi@600104000 {
>  			reg =3D <0x6 0x00104000 0x40>;
>  			num-cs =3D <16>;
>  			reg-io-width =3D <4>;
> -			reg-shift =3D <2>;
>  			clocks =3D <&ahb_clk>;
>  			interrupts =3D <GIC_SPI 13 IRQ_TYPE_LEVEL_HIGH>;
>  			status =3D "disabled";
> --=20
> 2.53.0
>=20

--jh6bGWaZlqwbBGDO
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxrN5QAKCRB4tDGHoIJi
0koXAPwLK+eQIaz/yz3OLm+f1vVt+wVKjTn9qh8PoBqsWpFwngEA/B7nDtYnYvEE
d0kUstOW4kykXJKErO9c8evM/IfYHQo=
=I8wK
-----END PGP SIGNATURE-----

--jh6bGWaZlqwbBGDO--

