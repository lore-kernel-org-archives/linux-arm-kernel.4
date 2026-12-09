Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CBBF606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 17:56:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SD14wreT;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kCGlmJf3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AqVhV7CG9VdnvAsWdul2EYmIEkOwmo2B75rVsRgBiQ0=; b=SD14wreTzK7PrOcDyXw3Ng8pZI
	R0r6aNn7TReuSofmMlDG2Np2fR6YVfY4gcSv+XsUqsVk0vCVFWWdkzMEAsk7+QAwpE6dHj9HCAsoB
	36hHB6ldZ98w/E+f7D1yCFsRH252whepgHEPlhUjBl9S72qdczguDGJTnRth4JW5/adUSEd7Yh+bl
	c8bHfSQGmX2AVzfJsDjViCuYNrauowfTlJoy4+n2aF6bxKi7KJK/h46Iqaw6qpSLNisigPxTEsiY6
	f9TEmv8+ObGk+ztT86z5Pxp/cEkRTQ47/XEsFw+ixY+HeIRuI/p1IF0yaq4qqdlfZMR8JpKm9fPN4
	+ye5YrRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLu3-0000000CvFf-1rzR;
	Wed, 09 Dec 2026 17:56:31 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLu2-0000000CvFA-0Fsd
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 17:56:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 46880600EE;
	Wed,  9 Dec 2026 17:56:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3689C1F0092B;
	Wed,  9 Dec 2026 17:56:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796838989;
	bh=AqVhV7CG9VdnvAsWdul2EYmIEkOwmo2B75rVsRgBiQ0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kCGlmJf3aZKXhCPM8fh1t6eQ9EJmSyP4q6FxojawoNsWDaGMqB8At/DNNx9sZeBT9
	 3omKrsZmgfnjTgiFP9IgJAnQKkH5ivbImw6I/hDDHk9n2OVlP+5oWpa44g84fHQEYX
	 tJSy4JdwQ+HepRGfsWxGDvPx7gfqCr0EHx584QFliVs4SA4ev84Ixgyhy7fk+BdRzH
	 HsOaUQop34k8jI+M9WMhhy7niJNp3Gs+Ie2NcQ56cbjwwS/KXMTM7rVLB1BelNA4WI
	 Lsa5r4Q7JMi1vT25KOwyS/YkTs2voeJzMSexD69O5Wpd2bUndInCP4l3A5JUQ7gTdw
	 Y8HWkkZUqRWUA==
Date: Wed, 9 Dec 2026 17:56:24 +0000
From: Conor Dooley <conor@kernel.org>
To: Christophe Kerello <christophe.kerello@foss.st.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Russell King <linux@armlinux.org.uk>, linux-mmc@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v2 2/6] dt-bindings: mmc: mmci: Add STM32MP21 compatible
Message-ID: <20261209-parrot-crazy-9e1875f81295@spud>
References: <20261209-stm32mp21-sdmmc-remap-v2-0-590a8679074c@foss.st.com>
 <20261209-stm32mp21-sdmmc-remap-v2-2-590a8679074c@foss.st.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="XjB/wXu2L7ElSVz4"
Content-Disposition: inline
In-Reply-To: <20261209-stm32mp21-sdmmc-remap-v2-2-590a8679074c@foss.st.com>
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

--XjB/wXu2L7ElSVz4
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 09, 2026 at 05:36:28PM +0100, Christophe Kerello wrote:
> The SDMMC block found on STM32MP21 is the same as the STM32MP25 one, but
> its SYSCFG area additionally embeds an address remapping register (ARCR).
>=20
> On STM32MP21, the DDR starts at 0x80000000 while the SDMMC only issues
> 32-bit addresses. With ARCR enabled, the SDMMC addresses are relative to
> the beginning of the DDR, so that the whole 4 GB of the DDR can be
> reached. That offset is described by the dma-ranges of the STM32MP21 SoC
> bus.
>=20
> Add a dedicated st,stm32mp21-sdmmc2 compatible to identify the presence
> of ARCR, falling back on st,stm32mp25-sdmmc2 as the rest of the IP is
> the same.
>=20
> ARCR is part of the second "reg" range, along with the delay block
> registers, at offset 0xc. As ARCR is always present on STM32MP21, that
> range is required there, whether or not the remapping is used, and must
> be at least 0x10 bytes long to cover ARCR.
>=20
> Also describe the two "reg" entries.
>=20
> Require arm,primecell-periphid for STM32MP1 and STM32MP2 variants,
> which need an explicit peripheral ID for AMBA discovery. STM32MP21
> inherits this requirement through its STM32MP25 fallback compatible.
>=20
> Signed-off-by: Christophe Kerello <christophe.kerello@foss.st.com>
> ---
>  .../devicetree/bindings/mmc/arm,pl18x.yaml         | 37 ++++++++++++++++=
++++--
>  1 file changed, 34 insertions(+), 3 deletions(-)
>=20
> diff --git a/Documentation/devicetree/bindings/mmc/arm,pl18x.yaml b/Docum=
entation/devicetree/bindings/mmc/arm,pl18x.yaml
> index f3188b9feee3..fe4686cf8f5a 100644
> --- a/Documentation/devicetree/bindings/mmc/arm,pl18x.yaml
> +++ b/Documentation/devicetree/bindings/mmc/arm,pl18x.yaml
> @@ -19,6 +19,25 @@ description:
>  allOf:
>    - $ref: /schemas/arm/primecell.yaml#
>    - $ref: mmc-controller.yaml#
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            enum:
> +              - st,stm32-sdmmc2
> +              - st,stm32mp25-sdmmc2
> +    then:
> +      required:
> +        - arm,primecell-periphid

This should be a standalone patch, since it would be valid without the
addition of stm32mp21.


> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: st,stm32mp21-sdmmc2
> +    then:
> +      properties:
> +        reg:
> +          minItems: 2

else:
=2E...
  maxItems: 1


Cheers,
Conor.
pw-bot: changes-requested

> =20
>  # We need a select here so we don't match all nodes with 'arm,primecell'
>  select:
> @@ -60,6 +79,12 @@ properties:
>                - st,stm32mp25-sdmmc2
>            - const: arm,pl18x
>            - const: arm,primecell
> +      - description: Entries for STMicroelectronics STM32MP21 variant of=
 PL18x.
> +        items:
> +          - const: st,stm32mp21-sdmmc2
> +          - const: st,stm32mp25-sdmmc2
> +          - const: arm,pl18x
> +          - const: arm,primecell
> =20
>    clocks:
>      description: One or two clocks, the "apb_pclk" and the "MCLK"
> @@ -89,9 +114,15 @@ properties:
>      maxItems: 1
> =20
>    reg:
> -    description:
> -      The MMCI controller registers. On ST Micro variants, a second regi=
ster
> -      window may be defined if a delay block is present and used for tun=
ing.
> +    items:
> +      - description:
> +          The MMCI controller registers.
> +      - description:
> +          Delay block registers, or SYSCFG area dedicated to the instance
> +          embedding them and, on STM32MP21, the address remapping regist=
er.
> +          On STM32MP21, it must be at least 0x10 bytes long to cover the
> +          address remapping register. ST Micro variants only.
> +    minItems: 1
> =20
>    interrupts:
>      description: The first interrupt is the command interrupt and corres=
ponds
>=20
> --=20
> 2.43.0
>=20

--XjB/wXu2L7ElSVz4
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxmWSAAKCRB4tDGHoIJi
0tnSAQD91/k6FBTZPZdhG8WXkf+rNuu7bNp9BoOjYWoH3TcQ8QD+IerZq0XWcfU5
mri70FsADNGNJWJUmk3tbXFOd5ishA8=
=LgML
-----END PGP SIGNATURE-----

--XjB/wXu2L7ElSVz4--

