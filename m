Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88113606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 19:12:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Eazl35wN;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OYDrqDqL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pA3wvJY9pgntebjkZCJRlf0LNF0zIH/RK5N1g6gR2EQ=; b=Eazl35wNBn0V8yxiiNB1HE1Qsb
	S5/jQrda4qGpLTHMYo1gQPkjEc6/XyU3bsKkWU2ZA0XuSmXSvoEXI+u8WgRqbw4nABWBajpG6jqe6
	Rudh0Yh78oksQe3mg/lcTyY6NmHMz8K0ZtmgEccbiYdJg6d2mlMYrjQLeifUG9SPktQBosyWUFYiv
	Jpm6YZUnU0ccxq4JHqd8GJDcykUqumVF4vngmyqN/Si3hK2dmugb75DPMwoqM+eQ+zA6OU2u9I+xa
	xC2bO9GyjCvhGVy9FiAlv9xLxWSPcKMyNmtmEBdBfuLKg2KehoUI7JDEYuCWMMuof/Hqun4YDku/C
	chysDoDQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduPs-0000000Es2B-14AQ;
	Wed, 16 Dec 2026 19:11:56 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduPq-0000000Es1b-1Aeh;
	Wed, 16 Dec 2026 19:11:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B5C0160612;
	Wed, 16 Dec 2026 19:11:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47CC51F00936;
	Wed, 16 Dec 2026 19:11:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797448313;
	bh=pA3wvJY9pgntebjkZCJRlf0LNF0zIH/RK5N1g6gR2EQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OYDrqDqLcd02iBcgBvHsL5Yr4cxyBCZr4Cb6FndLGFk4U3yYHiWi9Wd1tZuVm0T9K
	 iPR0gowVv+Cp7zmiRQE9NLoZC95J35hV+HDYrLH8UDPl0Bd3Z3oEzebHmMEgfxqrwO
	 qfWu/7rmqRo1joPgjbgKrDa3xVhLPgSD5+4OGy52A3d6CTn7bbQWN33czvnRpL918t
	 ow2nAnslvyJqFJXteo8noZm8KJRvHYDilO7j3+0UjQUsGIlZYo/TxPOxJDzE/Vk6jW
	 n+x21mqxX6JVMg24XrJx8COlci5kxihXwKNaU/tOg14iDqsxBLVa8mXoQ5kbMfS6Oo
	 2jnx0ETeQIzvg==
Date: Wed, 16 Dec 2026 19:11:49 +0000
From: Conor Dooley <conor@kernel.org>
To: Lucas Tanure <tanure@linux.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: Re: [PATCH 1/3] dt-bindings: soc: amlogic: clk-measure: add the T7
 bus clock
Message-ID: <20261216-ambitious-sculpture-a7cbc5c9d874@spud>
References: <20261216161258.1715473-1-tanure@linux.com>
 <20261216161258.1715473-2-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="P08YDmzPyrE8iCRN"
Content-Disposition: inline
In-Reply-To: <20261216161258.1715473-2-tanure@linux.com>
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--P08YDmzPyrE8iCRN
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 04:12:56PM +0000, Lucas Tanure wrote:
> On the T7, the clock measurer registers sit behind a bus clock gate.
> The binding has no clocks property, so the gate cannot be described,
> and it is turned off at the end of boot as an unused clock. After
> that, every measured clock reads 0 Hz.
>=20
> Only the T7 is known to have this gate, so allow the clock only there.
>=20
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>  .../soc/amlogic/amlogic,meson-gx-clk-measure.yaml | 15 +++++++++++++++
>  1 file changed, 15 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-=
gx-clk-measure.yaml b/Documentation/devicetree/bindings/soc/amlogic/amlogic=
,meson-gx-clk-measure.yaml
> index 16893f427532..be5955e14559 100644
> --- a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-clk-=
measure.yaml
> +++ b/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-clk-=
measure.yaml
> @@ -36,10 +36,25 @@ properties:
>    reg:
>      maxItems: 1
> =20
> +  clocks:
> +    items:
> +      - description: bus clock of the measurer registers
> +
>  required:
>    - compatible
>    - reg
> =20
> +allOf:
> +  - if:
> +      properties:
> +        compatible:
> +          not:
> +            contains:
> +              const: amlogic,t7-clk-measure
> +    then:
> +      properties:
> +        clocks: false

Sounds from the commit message that this clock should be made required
on t7, not just disallowed elsewhere. The device doesn't function
without the clock.
pw-bot: changes-requested

Thanks,
Conor.

> +
>  unevaluatedProperties: false
> =20
>  examples:
> --=20
> 2.56.1
>=20

--P08YDmzPyrE8iCRN
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHQEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayLidQAKCRB4tDGHoIJi
0jmYAPjSGKZWnHEBRNDBhV76HLUPPPRBV6kcfQzxluyiSm9yAP9XjFleYP9e+jxT
cEqUzL6ndSc7zDuvRgCR6QHRdL7oBQ==
=Wypw
-----END PGP SIGNATURE-----

--P08YDmzPyrE8iCRN--

