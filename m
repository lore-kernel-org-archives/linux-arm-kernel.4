Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB761606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 18:46:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=USJS0Plm;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QqGmbrGv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jrTUDQSM6eWCl8aFEmTC6Q35zsS9gkBlGXePcAfGi/o=; b=USJS0PlmGdrbIDym6/Eio1e0rl
	jY7HF2JxsUSvitUyuYU8QxilR2PQ2acHKf+GUgwaz4E92qFJhcRsvtw+fX1FHFFw8DAIfg88ZtaDU
	Tk1UOX583SwWyE6xYa5Ia4xEKmYX0QKg5JXF/HcvizyjB0uEL3UdWTyXRFP8ucD7QthTqLmZDwBCP
	Ehya7NVU9U3xJQrK898mdprYBaeaVLS45mrSdq5RR0ksAZs+4csDlACev5byAhT1cg3tJZFsIh0Ct
	YAjhDx8lR94Fy/bk0xnvPLcgvBY8JlCDq4Nx8Pkv8KWJPkYSTjakXGLu3cEyKKSH5CuA1PxLjcn6J
	u7bplm7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbj9c-0000000GKoh-1ZAB;
	Thu, 10 Dec 2026 18:46:08 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbj9a-0000000GKoV-194E
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 18:46:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C65D444523;
	Thu, 10 Dec 2026 18:46:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6582B1F0092B;
	Thu, 10 Dec 2026 18:46:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796928365;
	bh=jrTUDQSM6eWCl8aFEmTC6Q35zsS9gkBlGXePcAfGi/o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QqGmbrGvLsOwac2wZ6R+aM7YSoLr1HNFQSOIb6OaN3CooR2BaRPDcBtIGH7WZFWS3
	 BzVh5bBMHSF+8ov0898ve+unmvG7yKiMKMw2P0fssc5zKTXu87abOMdsT+8+pher1E
	 pwyykSJkyP3CIPsoGeObUBhf/iKnTB0In5u3T3Rg0GFebRLCEPj9h/vWS6mwPrK6iE
	 +sJKb6+zgegEtlLRD80Pqms9kOgIdqnC7R3qLVyn9//2u0h2rzK1Lajijz0eNX4nnt
	 F1MbESCgZX7su+RjxqEaztxcw6t/driURSCQZZtHe0Q4KhY+9gkgCybRZJPmKaRcRg
	 F7SS9K4gQ9MGg==
Date: Thu, 10 Dec 2026 18:46:01 +0000
From: Conor Dooley <conor@kernel.org>
To: Emfox Zhou <emfox@debian.org>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-watchdog@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: watchdog: mstar,msc313e-wdt: add the
 M7642
Message-ID: <20261210-punctured-babied-2c38426a65c0@spud>
References: <20261210115236.7-1-emfox@debian.org>
 <20261210115236.7-2-emfox@debian.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="fFZTthrItrZZUrJo"
Content-Disposition: inline
In-Reply-To: <20261210115236.7-2-emfox@debian.org>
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

--fFZTthrItrZZUrJo
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 07:52:35PM +0800, Emfox Zhou wrote:
> The M7642 watchdog is the same block as the MSC313e one: 0x00 loads the
> counter, 0x10 and 0x14 are the two halves of the timeout, and it sits at
> +0x6000 in both SoCs.  Add the compatible.

Please either note in the commit message why a fallback cannot be used
or use one.

pw-bot: changes-requested

Thanks,
Conor.

>=20
> Signed-off-by: Emfox Zhou <emfox@debian.org>
> ---
>  .../devicetree/bindings/watchdog/mstar,msc313e-wdt.yaml          | 1 +
>  1 file changed, 1 insertion(+)
>=20
> diff --git a/Documentation/devicetree/bindings/watchdog/mstar,msc313e-wdt=
=2Eyaml b/Documentation/devicetree/bindings/watchdog/mstar,msc313e-wdt.yaml
> index 33794711c594..67509adb8c2d 100644
> --- a/Documentation/devicetree/bindings/watchdog/mstar,msc313e-wdt.yaml
> +++ b/Documentation/devicetree/bindings/watchdog/mstar,msc313e-wdt.yaml
> @@ -17,6 +17,7 @@ properties:
>    compatible:
>      enum:
>        - mstar,msc313e-wdt
> +      - mstar,m7642-wdt
> =20
>    reg:
>      maxItems: 1

--fFZTthrItrZZUrJo
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxrzaQAKCRB4tDGHoIJi
0qgDAQCta3d6KTxnnmhrbSnwVsTzaXh45MmoiUk8bveQwm0AFAEAswm6MwRPWejC
rX+OmkqQrQfWPW+J4vOGNvvHVCUDaQo=
=2svJ
-----END PGP SIGNATURE-----

--fFZTthrItrZZUrJo--

