Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 942AD606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 17:58:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OeLszx9X;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VD6CA1CA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=t0uCYX1zOLIWKwr96oVn0zBi6KNLMYr7OsvRSFkSPtU=; b=OeLszx9XOnjB00Z4BCRF6p/0tS
	AY9R2imSvzQx/bxVlnTpM8Z7H6FMQAa077OTgvXH1Gbr8XGHsCQRU1/lSOZRuMifHpeswqM+5n8QI
	AtokltqEwGsu6sFdGEqeReQRvpKmkisXuI7B5gpAR+9X1A4uCt5dtWoFANPtZJrXbYlNw1ubGf9Fy
	SMpH6f0RFiZ7oEdswO4hjmVyh0yHvwO0iFg9R2z4+E1cmdd4Wn8KVF1w6YHbNVVtx7HZ24tTwVtc/
	hc5gK7t4LMy9Oy1pbssiBTkxCjBpPVq6BUiqxamSJgdai0b0Y7pvw9vg9VgfH5l30yCI9tv6pl2/Z
	hS3WuGGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLw3-0000000CvUR-2uzZ;
	Wed, 09 Dec 2026 17:58:35 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLw3-0000000CvUF-0WvO;
	Wed, 09 Dec 2026 17:58:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A12C343D75;
	Wed,  9 Dec 2026 17:58:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B63721F0092B;
	Wed,  9 Dec 2026 17:58:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796839114;
	bh=t0uCYX1zOLIWKwr96oVn0zBi6KNLMYr7OsvRSFkSPtU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VD6CA1CAD89ykQz43pX6aKfGS4SENeFC5PM7b/MjRFfCWZAIy6GY312byCGq0Wswo
	 Lu6ZdpSloBaSzJDe8tRuk/TNK1mh2HRDvzJ9z/xtS73mY9+o1B/DAZLVxjY3TnBYUM
	 nobF9ZXNvTQMh9TiCS5loGcomuWswCpx7u5dVsQEcGHkPUSFMqx17GE0KL0hga8tNw
	 36i/3FatnvmsUDM2tda6RJ19u4pYKFN0s/UMzUYw+Rz07oWK3CDtrBdDkm/q5REIZW
	 ogWWki09KnHXgn2737CV78364JmwEfL2kSwPHzKiTVWgY4EuJNSnIWq6BL5dUdBawd
	 5PfwJtHKJ+Utg==
Date: Wed, 9 Dec 2026 17:58:29 +0000
From: Conor Dooley <conor@kernel.org>
To: Peter Robinson <pbrobinson@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Andrea della Porta <andrea.porta@suse.com>,
	Stefan Wahren <wahrenst@gmx.net>,
	Gregor Herburger <gregor.herburger@linutronix.de>,
	=?iso-8859-1?Q?Ma=EDra?= Canal <mcanal@igalia.com>,
	devicetree@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Phil Elwell <phil@raspberrypi.com>
Subject: Re: [PATCH 6/7] t-bindings: arm: bcm2835: Document the Raspberry Pi
 500
Message-ID: <20261209-launch-heading-02feeaea0cf8@spud>
References: <20261209153639.727669-1-pbrobinson@gmail.com>
 <20261209153639.727669-7-pbrobinson@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="E3or6oDgUPhVDmtV"
Content-Disposition: inline
In-Reply-To: <20261209153639.727669-7-pbrobinson@gmail.com>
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

--E3or6oDgUPhVDmtV
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 09, 2026 at 03:36:26PM +0000, Peter Robinson wrote:
> The Raspberry Pi 500 is a Raspberry Pi 5 built into a keyboard. It uses
> the D0 stepping of the BCM2712.
>=20
> Signed-off-by: Peter Robinson <pbrobinson@gmail.com>

Missing a "d" in the subject.
Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

> ---
>  Documentation/devicetree/bindings/arm/bcm/bcm2835.yaml | 1 +
>  1 file changed, 1 insertion(+)
>=20
> diff --git a/Documentation/devicetree/bindings/arm/bcm/bcm2835.yaml b/Doc=
umentation/devicetree/bindings/arm/bcm/bcm2835.yaml
> index 7ad6583f7fae0..45b635d915bc0 100644
> --- a/Documentation/devicetree/bindings/arm/bcm/bcm2835.yaml
> +++ b/Documentation/devicetree/bindings/arm/bcm/bcm2835.yaml
> @@ -33,6 +33,7 @@ properties:
>          items:
>            - enum:
>                - raspberrypi,5-model-b-d0
> +              - raspberrypi,500
>            - const: brcm,bcm2712-d0
> =20
>        - description: BCM2835 based Boards
> --=20
> 2.56.1
>=20

--E3or6oDgUPhVDmtV
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxmWxQAKCRB4tDGHoIJi
0mZNAP9u/wQ0iR67I1TqNpsvra4q+P+bEmg8AjoLjul8NRvenQD/SC42YU+Tukxq
qeDmSzn2aUpBgaUnh4jDytVuGpv7nQ8=
=iys6
-----END PGP SIGNATURE-----

--E3or6oDgUPhVDmtV--

