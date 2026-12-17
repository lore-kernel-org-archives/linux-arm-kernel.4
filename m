Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CE67606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 17:13:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I6ejn6wq;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p4gCwN5+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SOk7LiMR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Vdum7kno89dgrt08OmCeLdmnRmmAyUkJEIpuiBOB7jE=; b=I6ejn6wq0PRr+V7ba4KD/LjlYy
	W4MXJVTFXxIy+dlawc2nCK/Dzu89szrRRTaJZ7rtu4pbDXqVhIN7dfpLQEmutzLGklWEHqLdzc9MW
	82/U6q++V85LxnqPyh3SaGDNJ4QORg9+u0NiXeWgy4uG8dPKSMx1XpGg9nmNLUBfb+IS8gwTNAG6G
	MuK4h9l291tr1vRp6hQhVmo/4sW1kFfBQPos4DC01tpYbOIN6tWpLw3fURqyXHcwQGXXzSAX2iQb0
	HM5AGeiOwulfqdo3IRKjdNfhIr+46yyCMbyrvWtAHOtfRQ+PKy8vZqUHBAvbAqj8TQZywUbW4jFxv
	HNs6g1Lg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeF2M-0000000HWGa-0Mn9;
	Thu, 17 Dec 2026 17:13:02 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeF2J-0000000HWF7-1HjF
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 17:13:00 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8Ric2100903
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 17:12:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Vdum7kno89dgrt08OmCeLdmn
	RmmAyUkJEIpuiBOB7jE=; b=p4gCwN5+DZ0A53+85qcFA5GzX/sT3PCiQewvZh/y
	YWn+sB47iKJkeJz5ga0wFowSfYo5ELjv8S/TPV4eP7uEKbCKm48myqVvYKwmRW1q
	LhwjyNs0k+DvjTDTd+8Xp0hUc/aegSDbXgb4jD378ldXPWwwWdZi4Du9w9FoMfpF
	y3BxN/koRNEKSC/3zBJ/KaQWxGWIzcdeXcbCJR+5Qc0WHfnn0b3m1VaX3X0QBunM
	MPBrH19t+KGcEWLl1AAv4sdDi8avSXv+JgyjUXZxTcMVjKo1A6Agn1quZCGfaTyk
	nx4a+Zg5yxCJHJGNJv21+oVhySf0PBOikG+AcLYgcChoDw==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcvehvt3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 17:12:58 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7dd7794a8f0so124581137.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 09:12:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797527578; x=1798132378; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Vdum7kno89dgrt08OmCeLdmnRmmAyUkJEIpuiBOB7jE=;
        b=SOk7LiMRSLgQwlLrGzdM+W0aJlOoNO7p7pYGe51AHqQITLT2Kyn0LuXFOV7mf/A6XZ
         tOMn71q4nWGp8CQ+OGjGwanoa9GdO2gPzrjSiIFy170dxSDRybF6zFeZbki/rboJW6sB
         6MlWQ6iTKRGifE0/yvC/fMHvKmNbUYjmdvLdWcF6iftrzztC8WvY5X/p0fuGjPJW6KSN
         fiqwoyxWvVuUbGRpncwWBLwc/x4xlJyOdjvHS35ouGq2SrsS+2oud40Ot8Q5LUZxM1SI
         1OX3h/aTOfM0MVrguTXfFwA1CVPnstEHs8/mR6XBgTypD336k0rtEEHVPU3oV0jHKE0v
         RA8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527578; x=1798132378;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vdum7kno89dgrt08OmCeLdmnRmmAyUkJEIpuiBOB7jE=;
        b=MZdlsDs72GfR7dHHsS4f9ESnSFAuwOc0MzQz1zw1Om1GEbaznwkHREFsKaqw361jVz
         /5EtWvoigDj8qoIL1SHshmALhGcyu4WnwnGm7hV2T0HdY32/qiOnAn/f2CTNG5q5DZC/
         P3DvkD/PmV4T3J92dLqeM6lF6agdLrIvwmVISJdJ4akOfaTUn4Qty8ys8HvHZerMrJN5
         JNj1SKJIigXaNYGN7A0MH56/K1oKIPNX3qRRE1tdoawAsjdxHAUCFW1iOE6NPsAjhnmf
         ap2pcf2X+wzXYCTW5ORkLGQhddeUbCnNF0ezAbYl3ff9UQFcHI6OdjQBabtUYD27mJqh
         W0bA==
X-Forwarded-Encrypted: i=1; AL+hErEWOTCFSeztBH9PFBTFjZ0b2rdy2eVW20MYr3LIDULoY7bbzrxZfByyd8Ccjl7JWr89+u+ABxVVy9NfDQlLMwHq@lists.infradead.org
X-Gm-Message-State: AB4q+uFnFgVwxyo2RGT6z8qUeU6opbnBFdDSUF+jKL+Uy55JEZKcTeR5
	Ij1NlsvvGdaBUZEujHvVHfBLNF4EDQAlF2Rd60C7Te20YnCgdTYO80VE7+00eKezAPzm3y9dYZU
	wvsJTsrhbdUKWqYXN9pP8zjaiwkfI62vPfFX+RRkckgMVBtlieLkGd33QCliGA31Wm6XcuRsLqW
	sLHg==
X-Gm-Gg: AZFdTZd0biU09rfmq29ovELjZtZnNYOboXDCpjuzNwUHXm5IqD8ouNfXiI+FrRLS+ly
	9eDw87MG/lkK/KF2pXUh3QOlzb9FDnlJ/ii4/0vc8lYnvIIvaAoKDIyJRxlb/qWqehXTQfpMZZQ
	ub16HWUunNjKFYOlomGYyTtsJPikfPHXe10hBWZXFSZ2CXz6BRWvLznklMCpV9dNYAzYcCoABLg
	fURjiMtQ34Cp+FSXDj0mGxuJGeeLEwcljXh4ONiHTWvawzGHttPJ6iWUvpfO4ci5M2CoWK/8/6t
	+SAQYShoCaSJbMGMdAxE547Ugrl6qqff7ga9pxfHjuUFBUQ1YQLHf0iJLbyqaO7PnziVe7sspcs
	cGdiBNyk6r5TWTW7cyPx1M0FgIJ/H0ueOLnQj1vKymzTkCYTyU+rj6QI+Hsd4ZkCdzHImItwej/
	c=
X-Received: by 2002:a05:6102:1481:b0:7a1:f951:664f with SMTP id ada2fe7eead31-7dd6c356fc8mr1381719137.22.1797527577658;
        Thu, 17 Dec 2026 09:12:57 -0800 (PST)
X-Received: by 2002:a05:6102:1481:b0:7a1:f951:664f with SMTP id ada2fe7eead31-7dd6c356fc8mr1381653137.22.1797527577015;
        Thu, 17 Dec 2026 09:12:57 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1b24sm242464055e9.11.2026.12.17.09.12.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:12:56 -0800 (PST)
Date: Thu, 17 Dec 2026 18:12:55 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andrew Davis <afd@ti.com>,
        Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>, netdev@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next v5 09/10] net: stmmac: qcom-ethqos: add Shikra
 EMAC support
Message-ID: <ayQYF-WF9mq2gcs_@lore-qca>
References: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
 <20261214-shikra_ethernet-v5-9-ea0221089a80@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="k67b6VAZddAezzxA"
Content-Disposition: inline
In-Reply-To: <20261214-shikra_ethernet-v5-9-ea0221089a80@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2OCBTYWx0ZWRfXwKPudVEi6uCY
 i6a6QA04Yl4UQT79ksAN2UUb/oadGmzKmq53AdSSJA7YP38SJMGliVsNbs6JXQkn/pnQL556RHo
 C2ANUq8MtIwTZfm5vSDhTfkrDDFenmI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2OCBTYWx0ZWRfX1qN9zdH6EGLK
 9f068NXHwaI+vcueGyL7awjRGYTeL2VesyiUTZOUreijyshTq9G0niMttx1hip9NPInKXggNFAG
 9z9zRowxIqyoCv2zwSfX0lJxf2uvbBU4A00hOovFbwPr8PcJ2cDPXJGlNePc0LmmtZCfKDN5dNS
 U8NN9RcdP3uoc8iAufsqbu/A6moJz4UysGsdIxgdT8NWPNMMSB/1VLJ7ynOZYiQuzueqtJuy4Nj
 ctY0ZZ3T7y3J7u2pf8uRpHfvhUnvuZyd9LY9UIZXPnrh+0Eybdy04SnfuDMXBpZ5Ox+qUkDqano
 47tx5UKPJaqLRroAzvgHSexT2sZ17iEkuZoLBEONsGC9Hpr7lfpVn3cJcpQwpkMW9Ysm9mVqwfU
 AWLpLojCS2xDPyo8EwdaLA+cy9nt5xURwhHkakZa6XhFZ50Pm2QyUt7IIhBLZvqUt4BAfGh6noh
 UJrRKr36ggFe93ZxZiw==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b24181a cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=-f9DuFLVxWfUW0TeItQA:9 a=CjuIK1q_8ugA:10 a=G2emDI0Jf_Pwz7Czb5QA:9
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-GUID: -ceOZtdpcvrcAKY4avxIx7LmkYYycfgV
X-Proofpoint-ORIG-GUID: -ceOZtdpcvrcAKY4avxIx7LmkYYycfgV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170068
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_091259_364179_DB5FC1AF 
X-CRM114-Status: GOOD (  26.58  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--k67b6VAZddAezzxA
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Shikra integrates two Qualcomm ETHQOS controllers based on the Synopsys
> GMAC IP, similar to previous platforms. Register qcom,shikra-ethqos
> backed by a new shikra_data descriptor that enables the three NOC clocks
> required for DMA memory access (stmmaceth, axi-noc, pcie-tile-axi-noc),
> and the 36-bit DMA address width.
>=20
> Set the NOC clock rates through an OPP table to ensure proper voting of
> the VDD_CX power domain. The stmmac core enables stmmaceth before the
> glue driver applies the OPP vote, both at probe and on resume. The
> glue driver selects the OPP before enabling its link and NOC clocks,
> and releases it after disabling those clocks.
>=20
> Shikra's rgmii-id configuration supplies both TX and RX delays in the
> PHY. Therefore, enable phy_managed_delays to select the DLL-bypass
> sequence. This descriptor supports RGMII_ID; no POR table is needed
> for that bypass operation. Other RGMII modes produce the shared probe
> warning and are not supported by this descriptor.
>=20
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

> ---
> v5: describe the OPP sequence in detail in the commit message and clarify
> the implemented RGMII_ID support to address queries raised by Sashiko.
>=20
> v4: set phy_managed_delays to true for Shikra and reworded the commit
> message to clarify concerns raised by Sashiko.
> ---
>  .../net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c   | 19 +++++++++++++=
++++++
>  1 file changed, 19 insertions(+)
>=20
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/dr=
ivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> index 1da727fb8c59..0201ba2e3158 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> @@ -333,6 +333,24 @@ static const struct ethqos_emac_driver_data emac_v4_=
0_0_scmi_data =3D {
>  	.setup =3D ethqos_scmi_setup,
>  };
> =20
> +static const char * const shikra_noc_clk_names[] =3D {
> +	"stmmaceth",
> +	"axi-noc",
> +	"pcie-tile-axi-noc",
> +	NULL,
> +};
> +
> +static const struct ethqos_emac_driver_data shikra_data =3D {
> +	.dma_addr_width =3D 36,
> +	.has_emac_ge_3 =3D true,
> +	.noc_clk_names =3D shikra_noc_clk_names,
> +	.num_noc_clks =3D ARRAY_SIZE(shikra_noc_clk_names) - 1,
> +	.rgmii_config_loopback_en =3D false,
> +	.phy_managed_delays =3D true,
> +	.dwmac4_addrs =3D &ethqos_dwmac4_addrs,
> +	.setup =3D ethqos_hlos_setup,
> +};
> +
>  static int ethqos_dll_configure(struct qcom_ethqos *ethqos)
>  {
>  	struct device *dev =3D &ethqos->pdev->dev;
> @@ -1109,6 +1127,7 @@ static const struct of_device_id qcom_ethqos_match[=
] =3D {
>  	{ .compatible =3D "qcom,sa8255p-ethqos", .data =3D &emac_v4_0_0_scmi_da=
ta},
>  	{ .compatible =3D "qcom,sa8775p-ethqos", .data =3D &emac_v4_0_0_data},
>  	{ .compatible =3D "qcom,sc8280xp-ethqos", .data =3D &emac_v3_0_0_data},
> +	{ .compatible =3D "qcom,shikra-ethqos", .data =3D &shikra_data},
>  	{ .compatible =3D "qcom,sm8150-ethqos", .data =3D &emac_v2_1_0_data},
>  	{ }
>  };
>=20
> --=20
> 2.34.1
>=20

--k67b6VAZddAezzxA
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayQYFwAKCRA6cBh0uS2t
rERDAPwLy8Wtzs/w5MUPLPY8vYylnUlm9OOzg2hczcqLEXITQwD/RRGRZn4ZPs89
pIKjEa/r7GlbNx5z9cA34CLQDAe51QQ=
=dxgR
-----END PGP SIGNATURE-----

--k67b6VAZddAezzxA--

