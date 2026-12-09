Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4AD6606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 08:27:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=isbKVXxE;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VAjjY6sW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=i/f4Ike2mpj1558pwyPs9Jg/YmkqtmleL7VkTLIFAJM=; b=isbKVXxEcDoJVj+BxnlG67oBNB
	HPZ+lu1xmBITfIFgjM9HrW1DrHe7VFaUsJw0LnZFNBkrpiPAgJMCP//BtyUAhOjSl5EVXnRIg16UW
	XYV/t70OP8T5aEAjOqbPSH1yAnqKjkLVdjUqzE00jVXgkExhp4uh2AqEnJPhu3V/4szQ9cFkE9rLe
	NOVi5C/5MxeuGuOgW75zHh9mbMN0+pwgCvfHhqeW+iHDJzToYNjDrrJz5nOXb8PJM7Efu/Z1saV/+
	4nKBy48sJP6GxEQBifPZl2BVsVoAjzKI+SLs/rfcZqqvP6QSD3qa1blk9UTv4zJCAI4sHt18TiGvE
	+Ua/+AwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbD1b-0000000BF0e-2QMN;
	Wed, 09 Dec 2026 08:27:43 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbD1L-0000000BEvj-3cwI
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 08:27:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 39C8860E23;
	Wed,  9 Dec 2026 08:27:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 691E71F00936;
	Wed,  9 Dec 2026 08:27:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796804846;
	bh=i/f4Ike2mpj1558pwyPs9Jg/YmkqtmleL7VkTLIFAJM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VAjjY6sWpkrjFD3GhWyOx8nObhh5Sxa8ciNTyHsXXJ+hFyw58PKW4kgd+jmZhjEb4
	 /VJhrXWlZHiJFVt5rYsGRTIha53B49wBSpBLVhIYwS9dqfgnZ0e6whqRLikh93inXv
	 jNX4cNsaG2FEMLZohHxSo3e3lkqtgJNs/ZSKFxOoxxTMOXhQxfF3prHBbgVor6+qNU
	 vB/YPlBy5molYbuRmznnc1yh+dZ+a3NGz0G5ujeCE7j0EedBpgyAZENAR+mwhmBlzD
	 qBEVbBRGIc4EB+zxgKZ3ZSlqVXIDIq4WKUY3nCm+VjZ6qMGdI4jADEJVzRuF8gmVgt
	 Dw6NlBBDfdSCg==
Date: Wed, 9 Dec 2026 09:27:24 +0100
From: Lorenzo Bianconi <lorenzo@kernel.org>
To: John Crispin <john@phrozen.org>
Cc: Ray Liu <ray.liu@airoha.com>, Mark Brown <broonie@kernel.org>,
	Christian Marangi <ansuelsmth@gmail.com>, lei.dong@airoha.com,
	Linqi.zhang@airoha.com, linux-arm-kernel@lists.infradead.org,
	linux-spi@vger.kernel.org, Rajeev.kumar@airoha.com,
	upstream@airoha.com, Weifeng.xu@airoha.com,
	zhengping.zhang@airoha.com
Subject: Re: [PATCH] spi: airoha: rename the upper DMA address register
Message-ID: <axkQ7FkEPTa-s8ml@lore-desk>
References: <20261208172315.714522-1-john@phrozen.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="gj69zyckCCZQQqcS"
Content-Disposition: inline
In-Reply-To: <20261208172315.714522-1-john@phrozen.org>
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

--gj69zyckCCZQQqcS
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Name the register that holds the upper bits of the DMA address
> REG_SPI_NFI_STRADDR_HIGH and its field SPI_NFI_STRADDR_HIGH. Split the
> combined error and address width check of airoha_snand_set_dma_addr()
> into two checks. No functional change.
>=20
> Suggested-by: Lorenzo Bianconi <lorenzo@kernel.org>
> Signed-off-by: John Crispin <john@phrozen.org>

Reviewed-by: Lorenzo Bianconi <lorenzo@kernel.org>

> ---
> Lorenzo reviewed v2 of the AN7589 series [1] after it was applied to
> for-7.5 as commit 87992caa3f3b ("spi: airoha: add support for AN7589").
> This patch has the two changes he asked for.
>=20
> [1] https://lore.kernel.org/r/axQVXfr1cDKrTYtx@lore-desk
>=20
>  drivers/spi/spi-airoha-snfi.c | 13 ++++++++-----
>  1 file changed, 8 insertions(+), 5 deletions(-)
>=20
> diff --git a/drivers/spi/spi-airoha-snfi.c b/drivers/spi/spi-airoha-snfi.c
> index aa4b56d1d5cb..46b31112662f 100644
> --- a/drivers/spi/spi-airoha-snfi.c
> +++ b/drivers/spi/spi-airoha-snfi.c
> @@ -132,8 +132,8 @@
>  #define REG_SPI_NFI_STA				0x0060
>  #define REG_SPI_NFI_FIFOSTA			0x0064
>  #define REG_SPI_NFI_STRADDR			0x0080
> -#define REG_SPI_NFI_STRADDR_2			0x0088
> -#define SPI_NFI_STRADDR_2_ADDR_HI		GENMASK(3, 0)
> +#define REG_SPI_NFI_STRADDR_HIGH		0x0088
> +#define SPI_NFI_STRADDR_HIGH			GENMASK(3, 0)
>  #define REG_SPI_NFI_FDM0L			0x00a0
>  #define REG_SPI_NFI_FDM0M			0x00a4
>  #define REG_SPI_NFI_FDM7L			0x00d8
> @@ -239,11 +239,14 @@ static int airoha_snand_set_dma_addr(struct airoha_=
snand_ctrl *as_ctrl,
> =20
>  	err =3D regmap_write(as_ctrl->regmap_nfi, REG_SPI_NFI_STRADDR,
>  			   lower_32_bits(dma_addr));
> -	if (err || as_ctrl->data->dma_addr_bits <=3D 32)
> +	if (err)
>  		return err;
> =20
> -	return regmap_write(as_ctrl->regmap_nfi, REG_SPI_NFI_STRADDR_2,
> -			    FIELD_PREP(SPI_NFI_STRADDR_2_ADDR_HI,
> +	if (as_ctrl->data->dma_addr_bits <=3D 32)
> +		return 0;
> +
> +	return regmap_write(as_ctrl->regmap_nfi, REG_SPI_NFI_STRADDR_HIGH,
> +			    FIELD_PREP(SPI_NFI_STRADDR_HIGH,
>  				       upper_32_bits(dma_addr)));
>  }
> =20
>=20
> base-commit: eb24b7bb307a3f2d63dba3d89c5758f2fe44ea1f
> --=20
> 2.34.1
>=20

--gj69zyckCCZQQqcS
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxkQ7AAKCRA6cBh0uS2t
rHo0AP9pS9Z8LUXtO/S5mvA+fGy7dBxa+KP1TXMT/KLCoMRMQAD/Wb26Rsn+uufn
fhlLyZXxcUxzi36aoZYOkUw46Bq0uQo=
=W4YZ
-----END PGP SIGNATURE-----

--gj69zyckCCZQQqcS--

