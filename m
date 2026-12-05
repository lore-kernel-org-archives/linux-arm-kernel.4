Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A782606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 13:45:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ztCp+pTH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GV4SBhF2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gXLiMowl62QLVVEvFfTQ6OsPiakI/lvGP9C+AtokR2M=; b=ztCp+pTHVDOx/1PhjUQz31J4zb
	mW4Muoz2jQimcEHueP77YtdCXUq5vpQtTG0XVV1IsOiRtMEP7RwWtfBf110tgWW8aZPErVG+3nn1I
	WDJqltMAdVRtdm2KqKiguLskevcTYX7G0g0tzMj1oGfsSxiFjcViUlSV8eE1RlmHW4MeDfbEByMbN
	+aVrwuWNqbIXtP01/D+hWAThDfh/FSQkua3yyXjnmyu6aKWICI7tqCLFEmATksO/aNC4JQQxYuju6
	Wynd8OmfIkYX2KjBloJH3QcUsbzyJMbt5ipw8xkq5WGL4Lg7SedbAfqydcOq/gScTcRIRgZtyKcoz
	SAQX1KtA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZq4Z-00000002UdZ-01Zq;
	Sat, 05 Dec 2026 13:45:07 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZq4W-00000002UdG-3Eun
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 13:45:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B23AD611AE;
	Sat,  5 Dec 2026 13:45:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E490A1F00936;
	Sat,  5 Dec 2026 13:45:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796478303;
	bh=gXLiMowl62QLVVEvFfTQ6OsPiakI/lvGP9C+AtokR2M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GV4SBhF2UiquuqTU02wzXmTjcIYUXJ3i84LH7B5LmBQLsFx+mWnZYhyBPpAdDiLmn
	 r4/A+z1hmjItBCB4nvOawEnvuxK4lZE/k9z7cNaZa4e0HoOwdiRjVULsPaY/yvJevK
	 XwpXQCJe/xs/NUPiDFw2FohfMlTyx68aoUQ9W3eYOf2/6Zr+5AcECCepCjRcUif1oB
	 w4e+cslCQNjOdmHs6rOGnttJQtgHmDLVCaXNmDzPpaKST3QLMY8KIkKt1To8aoF/ZP
	 qNPqXmAC7Y9yG/LytbXbGh8UQpKhlzJjpT+22yDHxNn/NdW0CFky86ywmV9gt7DXIF
	 uZaGZr/xXOTug==
Date: Sat, 5 Dec 2026 14:45:01 +0100
From: Lorenzo Bianconi <lorenzo@kernel.org>
To: John Crispin <john@phrozen.org>
Cc: Ray Liu <ray.liu@airoha.com>, Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	devicetree@vger.kernel.org, lei.dong@airoha.com,
	Linqi.zhang@airoha.com, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, linux-spi@vger.kernel.org,
	Rajeev.kumar@airoha.com, upstream@airoha.com, Weifeng.xu@airoha.com,
	zhengping.zhang@airoha.com
Subject: Re: [PATCH v2 2/2] spi: airoha: add support for AN7589
Message-ID: <axQVXfr1cDKrTYtx@lore-desk>
References: <20261204185823.3797250-1-john@phrozen.org>
 <20261204185823.3797250-3-john@phrozen.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="XUkczMemohhoLdLL"
Content-Disposition: inline
In-Reply-To: <20261204185823.3797250-3-john@phrozen.org>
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
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--XUkczMemohhoLdLL
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> The AN7589 NFI takes a 36 bit DMA address: the upper 4 bits go into a
> second register at 0x88. Add match data with the width of the DMA
> address, use it for the DMA mask and write the upper register only on
> the AN7589, so the EN7581 and EN7523 never touch an offset they do not
> document.
>=20
> Signed-off-by: John Crispin <john@phrozen.org>

Hi John,

just a couple of nits inline. Fixing them:

Reviewed-by: Lorenzo Bianconi <lorenzo@kernel.org>

Regards,
Lorenzo

> ---
> Changes in v2:
> - Fail the probe when there is no match data (Mark).
>=20
>  drivers/spi/spi-airoha-snfi.c | 53+++++++++++++++++++++++++++++------
>  1 file changed, 45 insertions(+), 8 deletions(-)
>=20
> diff --git a/drivers/spi/spi-airoha-snfi.c b/drivers/spi/spi-airoha-snfi.c
> index 95bfde7c8e7f..aa4b56d1d5cb 100644
> --- a/drivers/spi/spi-airoha-snfi.c
> +++ b/drivers/spi/spi-airoha-snfi.c
> @@ -132,6 +132,8 @@
>  #define REG_SPI_NFI_STA				0x0060
>  #define REG_SPI_NFI_FIFOSTA			0x0064
>  #define REG_SPI_NFI_STRADDR			0x0080
> +#define REG_SPI_NFI_STRADDR_2			0x0088
> +#define SPI_NFI_STRADDR_2_ADDR_HI		GENMASK(3, 0)

nit: REG_SPI_NFI_STRADDR_HIGH		0x0088
     SPI_NFI_STRADDR_HIGH		GENMASK(3, 0)

>  #define REG_SPI_NFI_FDM0L			0x00a0
>  #define REG_SPI_NFI_FDM0M			0x00a4
>  #define REG_SPI_NFI_FDM7L			0x00d8
> @@ -218,13 +220,33 @@ enum airoha_snand_cs {
>  	SPI_CHIP_SEL_LOW,
>  };
> =20
> +struct airoha_snand_data {
> +	u8 dma_addr_bits;
> +};
> +
>  struct airoha_snand_ctrl {
>  	struct device *dev;
>  	struct regmap *regmap_ctrl;
>  	struct regmap *regmap_nfi;
>  	struct clk *spi_clk;
> +	const struct airoha_snand_data *data;
>  };
> =20
> +static int airoha_snand_set_dma_addr(struct airoha_snand_ctrl *as_ctrl,
> +				     dma_addr_t dma_addr)
> +{
> +	int err;
> +
> +	err =3D regmap_write(as_ctrl->regmap_nfi, REG_SPI_NFI_STRADDR,
> +			   lower_32_bits(dma_addr));
> +	if (err || as_ctrl->data->dma_addr_bits <=3D 32)
> +		return err;

nit: I guess it is more clear doing:

	if (err)
		return err;

	if (as_ctrl->data->dma_addr_bits <=3D 32)
		return 0;

> +
> +	return regmap_write(as_ctrl->regmap_nfi, REG_SPI_NFI_STRADDR_2,
> +			    FIELD_PREP(SPI_NFI_STRADDR_2_ADDR_HI,
> +				       upper_32_bits(dma_addr)));
> +}
> +
>  static int airoha_snand_set_fifo_op(struct airoha_snand_ctrl *as_ctrl,
>  				    u8 op_cmd, int op_len)
>  {
> @@ -647,9 +669,7 @@ static ssize_t airoha_snand_dirmap_read(struct spi_me=
m_dirmap_desc *desc,
>  	if (err)
>  		goto error_dma_mode_off;
> =20
> -	/* set dma addr */
> -	err =3D regmap_write(as_ctrl->regmap_nfi, REG_SPI_NFI_STRADDR,
> -			   dma_addr);
> +	err =3D airoha_snand_set_dma_addr(as_ctrl, dma_addr);
>  	if (err)
>  		goto error_dma_unmap;
> =20
> @@ -836,9 +856,7 @@ static ssize_t airoha_snand_dirmap_write(struct spi_m=
em_dirmap_desc *desc,
>  	if (err)
>  		goto error_dma_mode_off;
> =20
> -	/* set dma addr */
> -	err =3D regmap_write(as_ctrl->regmap_nfi, REG_SPI_NFI_STRADDR,
> -			   dma_addr);
> +	err =3D airoha_snand_set_dma_addr(as_ctrl, dma_addr);
>  	if (err)
>  		goto error_dma_unmap;
> =20
> @@ -1051,8 +1069,23 @@ static const struct regmap_config spi_nfi_regmap_c=
onfig =3D {
>  	.max_register	=3D REG_SPI_NFI_SNF_NFI_CNFG,
>  };
> =20
> +static const struct airoha_snand_data airoha_en7581_snand_data =3D {
> +	.dma_addr_bits =3D 32,
> +};
> +
> +static const struct airoha_snand_data airoha_an7589_snand_data =3D {
> +	.dma_addr_bits =3D 36,
> +};
> +
>  static const struct of_device_id airoha_snand_ids[] =3D {
> -	{ .compatible	=3D "airoha,en7581-snand" },
> +	{
> +		.compatible	=3D "airoha,an7589-snand",
> +		.data		=3D &airoha_an7589_snand_data,
> +	},
> +	{
> +		.compatible	=3D "airoha,en7581-snand",
> +		.data		=3D &airoha_en7581_snand_data,
> +	},
>  	{ /* sentinel */ }
>  };
>  MODULE_DEVICE_TABLE(of, airoha_snand_ids);
> @@ -1073,6 +1106,9 @@ static int airoha_snand_probe(struct platform_devic=
e *pdev)
> =20
>  	as_ctrl =3D spi_controller_get_devdata(ctrl);
>  	as_ctrl->dev =3D dev;
> +	as_ctrl->data =3D device_get_match_data(dev);
> +	if (!as_ctrl->data)
> +		return -ENODEV;
> =20
>  	base =3D devm_platform_ioremap_resource(pdev, 0);
>  	if (IS_ERR(base))
> @@ -1114,7 +1150,8 @@ static int airoha_snand_probe(struct platform_devic=
e *pdev)
>  		}
>  	}
> =20
> -	err =3D dma_set_mask(as_ctrl->dev, DMA_BIT_MASK(32));
> +	err =3D dma_set_mask(as_ctrl->dev,
> +			   DMA_BIT_MASK(as_ctrl->data->dma_addr_bits));
>  	if (err)
>  		return err;
> =20
> --=20
> 2.34.1
>=20

--XUkczMemohhoLdLL
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxQVXQAKCRA6cBh0uS2t
rOP9AQC5TlV4zt6v8PJnTIfLh0NUi5kBbPS8yFU9QzmAr7Kz0wD+Jer3KeutLWGk
aqtSslR/APkLsuaRe+doNV67+gh80Qo=
=+BPL
-----END PGP SIGNATURE-----

--XUkczMemohhoLdLL--

