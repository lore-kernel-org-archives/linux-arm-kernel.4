Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95B81606A334
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 19:45:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1+PKNxw+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lHsquEJI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vpy8YZRx3Sy4JL9nL29ZsypnNAt1Ga2cioTmI96jPbQ=; b=1+PKNxw+qyzvQaamOC2/0rI8YC
	hFJFrLMJ+71eqlXhYjmrRupWJ84TxIQGMDBilAndyfJillUg75mXj6ox0KSNQ60ku2c1mkpj2qO+h
	f+M1gycqavpwzU3iQsD+MuyWuBSyc5o1VXKE7jvKHFQj6cdJJDBJ925D/WQnagQwDyGO2bH8tfhfQ
	CdZWwYwf37/e7FqUsUmu1uFvx8LCJzqseBcaAfqcXkymVt+/UXxwq+DyXp8wlTdW9OaKx8I9w4ITm
	FgBL9OAKdHLX7x6xgxXUDbGO+RJ8V9RBOlFnuY2TVydtQMFSrkMyCQ8Q+iw8aax6+DMLcXLjXh0bi
	MGOYqGoA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfjJW-000000098Sc-2ju9;
	Mon, 21 Dec 2026 19:44:54 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfjJV-000000098SO-0PMg;
	Mon, 21 Dec 2026 19:44:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D2CD1409CC;
	Mon, 21 Dec 2026 19:44:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 893891F000D9;
	Mon, 21 Dec 2026 19:44:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797882292;
	bh=vpy8YZRx3Sy4JL9nL29ZsypnNAt1Ga2cioTmI96jPbQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lHsquEJI1Ys5E3G9VcrQNaNzQJKlOGHYVkx3VhUWZvjoTPnaizDnx8KwxzdGBjacu
	 YE1KHF+qtKW5P1EfyMrsxDp54IvAaPMGFGmOio4PSx4bHshczokt5/Qu3F1ar9E9P3
	 U1MZ85uFT3Bz9VXe70NpwekV91PToywvAFQ0fOOlyb8anUjeY//k4cjO+UMgHyXzl7
	 chbGlJEIV+0/SqrY9cSGqXPLaIl7r1Unrgok1v4eUGxXz+ftNs+qyNq91hM8zFYA1v
	 dU+DwJdJ9s65ZH68CfEArLYq9mb5Gb7zEZUTi68g6U1ysqflR7c8/MP/XJ3NHsQV/V
	 OvAWLJ0OD37+g==
Date: Mon, 21 Dec 2026 19:44:47 +0000
From: Conor Dooley <conor@kernel.org>
To: msingh2127@gmail.com
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: iio: adc: amlogic,meson-saradc: Add Amlogic
 SC2
Message-ID: <20261221-hangup-rectify-c4287cb3925d@spud>
References: <20261221-sc2-saradc-v1-1-f442aebbc00a@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="ZSyCLqfsfn83AsNX"
Content-Disposition: inline
In-Reply-To: <20261221-sc2-saradc-v1-1-f442aebbc00a@gmail.com>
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--ZSyCLqfsfn83AsNX
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 11:56:57AM +0000, Mayank Raut via B4 Relay wrote:
> From: Mayank Raut <msingh2127@gmail.com>
>=20
> Amlogic's SC2 (S905X4) device tree identifies the SAR ADC as a G12A
> controller and supplies the same four clocks. Document amlogic,sc2-saradc
> with amlogic,meson-g12a-saradc as the fallback, as on S4.
>=20
> Link: https://nest-open-source.googlesource.com/manifest_repos/kernel/+/3=
826944a9160b6e9b8cc883d9696bc516f4cf019/arch/arm64/boot/dts/amlogic/meson-s=
c2.dtsi#398

Again, meaningless link that proves nothing here.
It doesn't even match the setup you implement in the patch.


> Signed-off-by: Mayank Raut <msingh2127@gmail.com>
> ---
> The Amlogic SC2 (S905X4) is a sibling of the S4 (S905Y4/S805X2) with the
> same peripheral register map for most blocks. Mainline has no SC2

The info in this sentence has more value than your entire commit
message.

What you should say, in your commit message, is that the programming
model is the same for this block on sc2. Citing downstream dts files
neither proves anything or is even a reliable source.

pw-bot: changes-requested

Thanks,
Conor.

> support yet; this is part of a set of small series adding it, ending
> with the SC2 SoC and Jio JMSC200A board device trees.
>=20
> Testing: Built on next-20261217 with the combined SC2 series.
> The revised device tree has not yet been booted on the board.
> The Jio JMSC200A leaves the SAR ADC disabled. ADC conversions
> were not tested.
>=20
> Tool use: Claude (Anthropic) and GPT (OpenAI) assisted with porting,
> builds, hardware tests and drafting these notes.
> ---
>  Documentation/devicetree/bindings/iio/adc/amlogic,meson-saradc.yaml | 4 =
+++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>=20
> diff --git a/Documentation/devicetree/bindings/iio/adc/amlogic,meson-sara=
dc.yaml b/Documentation/devicetree/bindings/iio/adc/amlogic,meson-saradc.ya=
ml
> index 535213ba0c5e..863146a98155 100644
> --- a/Documentation/devicetree/bindings/iio/adc/amlogic,meson-saradc.yaml
> +++ b/Documentation/devicetree/bindings/iio/adc/amlogic,meson-saradc.yaml
> @@ -30,7 +30,9 @@ properties:
>            # Usage of this generic fallback is not allowed for new devices
>            - const: amlogic,meson-saradc
>        - items:
> -          - const: amlogic,meson-s4-saradc
> +          - enum:
> +              - amlogic,meson-s4-saradc
> +              - amlogic,sc2-saradc
>            - const: amlogic,meson-g12a-saradc
> =20
>    reg:
>=20
> ---
> base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
> change-id: 20261221-sc2-saradc-fbe7e089c26f
>=20
> Best regards,
> -- =20
> Mayank Raut <msingh2127@gmail.com>
>=20
>=20

--ZSyCLqfsfn83AsNX
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaymBrwAKCRB4tDGHoIJi
0mPZAQCN+CX00OHoVYKGFVdndpk6TXtjMI11t3q/93L+NsgGvwEAz71JFskLgUdx
1M6yusEAwXH81/8mB+OqKDIDG71+tQ8=
=DpoN
-----END PGP SIGNATURE-----

--ZSyCLqfsfn83AsNX--

