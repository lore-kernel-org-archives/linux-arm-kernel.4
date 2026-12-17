Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29152606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 17:08:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Pbj13mIx;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z4EgFPbR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Re0mwGnp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pPUKy235KPYWvLU/j5qh9NdZKcdh7OxKEdaNjZ47aV4=; b=Pbj13mIxWdJxS1ZTW+ji5v8/IM
	QCJ5F7S2F6QKZQJOxu34A7QXeu2F4LLh02CXdXmqAOPN7SMpqFZQzQUETCjcFu4QzBc88f5TglvMW
	jvY5v7cipjxClUBQdDUUagcNbLPMBFoYsX+LU87SIQMhKu3f6Fb6UOu3GumK5ejVBdUJTGknPec8q
	LUOXkTo3aCyiEqPdkjv7n6P/n7fRwSmDbdcgcAX56axf5R4ATMC+pGYkfxy7i4EVc7ctshyxl2oot
	72+/fYfrkeUMrfhgGKKDdFbRFIRVtf+OXqO45rwIzZ4ar1tOCCfYVqlbmJ9306fN8kXLkYclF3Foy
	WsYGpfNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeExi-0000000HVGV-3nVM;
	Thu, 17 Dec 2026 17:08:14 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeExg-0000000HVFc-1SBD
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 17:08:13 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFccEp1021911
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 17:08:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=pPUKy235KPYWvLU/j5qh9NdZ
	Kcdh7OxKEdaNjZ47aV4=; b=Z4EgFPbR3LJA/ZNR9opecJKfthaUec61mm/xMYKW
	5IUimUejlVwBJIppkabuGSqKvljfjDM+pwgxZETNreKI96AD24AFQrUctQXGnaYU
	JMxhUvezQIpUq7hCzpWdsB+uoguIrcLACgZpCNFUThxkRHOtGCBvnMmYvUHV3ZQ5
	u7hXvpO/OgkSTWOZlYbWe7ozXYxEqLPDJt/lY28vYpje5pXKIU2kIPZma/9kr3EN
	NjhyAdKjXcg6LI5RC4VGXWSoudJ0+Hz1KeOZUQQVWZyYtTFoaiwya/T3Yd8DuH/7
	efxt0YuoME9I3baapMUgBDyd647p2gm53iwk+IG+1qxajg==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmbb2ta39-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 17:08:10 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7db153cacb6so445748137.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 09:08:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797527290; x=1798132090; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pPUKy235KPYWvLU/j5qh9NdZKcdh7OxKEdaNjZ47aV4=;
        b=Re0mwGnpJ/VoKtqQd3v/vF1LgmzV3PzDhCmdsjysefksGOxfaAD6gkV69JC+6i7PSP
         FX3QUmjLDiggEgIKtuWfUEyGVmvHbu1rSM59g881lUZWT4NJmp2S92/0b9CaWb0zL6UX
         QwpJiSvsqPozllRzqg4rB9h6SXcBxN/s1hOEhEssjqms2eUTaYtjNlzymgCkLpqsG+gy
         di/hnKLYmYPyTxgkWthQlyNOeAVAWQG199IDYfXWCQ5/XdeiM2udDftmZhh1DsLL9MJK
         mkNJ/rfS7xvUopUsGKaHCPTaS7fyHo+REhY0vDJtYjZG8ex4RlxDgq//N13hoNngi/Z0
         L+jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527290; x=1798132090;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pPUKy235KPYWvLU/j5qh9NdZKcdh7OxKEdaNjZ47aV4=;
        b=CWY6UgS9prihwMh1v14nF8BlDtwpt9sXGfE7HZYMzNvWbF+ZNG7EQ8MpZJHqfIJFot
         athGvN3S07REiyyzX2xWJrKb8o4QszxMK8kZ/Gf7AGs8w6fRv8TmbsJU4IZCWq9D2Eiq
         zf8SOCnbU6Wg+/cgC4iF3Np3BcWOiTzL4PcxZ1Ulns6Y+Oy6+m2AlS+TpxZfbqAIj+nx
         LPBCH75SjlTCjroaI0OPYhL+w/0RSycvjrQVUwHxLuNj1x5KMflCLHSQ4cJW5T7Wcstv
         Aodb8EDf5Fw+XwI8dGrw87m6BVVG14eBSqF00ecGgZRfW/s7W04QsWSMvhlYKNqbjA/q
         2ZAg==
X-Forwarded-Encrypted: i=1; AL+hErFaCHym726ZYNoiljSk5VLMMKfmbSWZOPKiGjuM8tW7Nvk7w1TT4c0rVd1zAqch19/6yF8Ia6ctvlEvkXhrWByW@lists.infradead.org
X-Gm-Message-State: AB4q+uHWaNagfrABGOOPbR1So+n7y03XkNZKd9wIEKLa8wMgEMV1n1FE
	qKx74IIJ5AVHcX62keovaUD/Tvkwt3pyIDSRBBRXB28qsxDeh63qhjw7mlD1EM5aVJTDaQrmV0a
	oT0/My2ppLqI+j/Evp6k+6BMYfzx9sQuG8Dr/IwMJDoh1yIXsWOrwiMycW6nM9o9uzIwlk8mwKd
	+1OQ==
X-Gm-Gg: AZFdTZfDdQz0nc3MyRQKu9KNV3wjY5LqhR2vThrRifn0FqPczzrpwfnbVFLrmeXww42
	TWgc5qW//i4muws3bxEhYqoXiUDu7TFKk/4AFgwREdoYT03rC2OwyomgZTdiRI9KsfbdTgC2fRl
	Bn6TQFpEHwfkb6jP93fKZzDnGA+kXHzzycm9iA9x9JQ32XK4/Xa3cJK4LRoFo1g6WwsKv8R+0ZP
	68JQmqqAboRzNiWqC+lEUb/ya4VJDdfu3ETNjTT/xbyAm4sSNelvnhCXB+KF9iqi1mk8pbzfZIn
	0gwR1383r9diNcGb2YFn03rwQ0pQyp/1GiLQAori+QZMhijgdPNm72n/5riKwvrl6ksPfQp4zz2
	vGnGog078R2bDPz+EQk0IX5GJonRIAs1okhBdFs7yKxK+GRl7I6pSJT3uTjP9htvZsLogU1Vg/m
	o=
X-Received: by 2002:a05:6102:3ec7:b0:7db:13da:e31f with SMTP id ada2fe7eead31-7dd6c387c7cmr1391630137.28.1797527289576;
        Thu, 17 Dec 2026 09:08:09 -0800 (PST)
X-Received: by 2002:a05:6102:3ec7:b0:7db:13da:e31f with SMTP id ada2fe7eead31-7dd6c387c7cmr1391546137.28.1797527288923;
        Thu, 17 Dec 2026 09:08:08 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb891csm208548965e9.3.2026.12.17.09.08.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:08:07 -0800 (PST)
Date: Thu, 17 Dec 2026 18:08:07 +0100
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
Subject: Re: [PATCH net-next v5 07/10] net: stmmac: qcom-ethqos: share common
 GMAC4 address table
Message-ID: <ayQW9416qGGyGTMD@lore-qca>
References: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
 <20261214-shikra_ethernet-v5-7-ea0221089a80@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="47WHX3y7ulNXw6+s"
Content-Disposition: inline
In-Reply-To: <20261214-shikra_ethernet-v5-7-ea0221089a80@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: UVzuLhuQMJbGHC5gpstxE8ObNiCPfE6v
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2OCBTYWx0ZWRfXxMB+tDX8hHAS
 2+LHdbYRDvDR+eKfGjrVHOdFo6qFLzpZ7ywUKMRe239l9eTL/iuwKQEshpI6GU7EwGvcXfsxMjQ
 5DPcTVfSBE3sRmBoBAkDklwr2NV1pEE=
X-Authority-Analysis: v=2.4 cv=WrW+otfv c=1 sm=1 tr=0 ts=6b2416fa cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=zKwOmMrpyJZTHoPfYYEA:9 a=CjuIK1q_8ugA:10 a=lqJ5xS2B0M4b1lEahjgA:9
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2OCBTYWx0ZWRfXxjhaWaOH8YHI
 IQSYFa3BrN/+7rA8E1oqkUw7tzTBro9DGoepI07OcibyCe4zOZSlh3U2sgsuxiSaPoB53EqpomG
 mThb9ldyeyOJMKdr+Mm8h2lNUBz3oY9cf+QODBHpDfSgMjkbNxDHeLu85fOnDQ/tmOsWH7TyE5Y
 xSRxjgryzZ4F3vWBPpFtmkWawKUJ8XM4CsfcBk+HBodobtz1Vxzdb0QxLX/xKQttu7uB3fggRrn
 NLowoApxAOtQOnhLQLLwuUW11bylOJHuPW0hBr7ilF7GU8/bd4ScBelZXV9vj7mYIqVDneE62MH
 brFK5H2mKnI9tPKYRT1sQl4HsfdecZ0ycZmY+F/BR2/S0mwVGl7eskwV/4aWyHt64o3fXVGo1hj
 pHbf+CI14MJ/7hMCK5deuLxCjS+uALVeRvGqxc/m3fQZlg2GoyDZQJdPwkJx4WK6uvaX+oWIwIv
 79/tntDD24kLS0m7Qxg==
X-Proofpoint-GUID: UVzuLhuQMJbGHC5gpstxE8ObNiCPfE6v
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 suspectscore=0 bulkscore=0 spamscore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170068
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_090812_509722_2FAEB8E0 
X-CRM114-Status: GOOD (  25.14  )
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

--47WHX3y7ulNXw6+s
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Several ETHQOS versions use identical GMAC4 DMA and MTL address offsets.
> Store the descriptor once and let per-compatible data reference it.
>=20
> Use its presence, rather than has_emac_ge_3, when passing it to stmmac
> core. This keeps address-table ownership independent of the feature
> flag.
>=20
> No functional change intended.
>=20
> Suggested-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

Acked-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> ---
>  .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 74 +++++++---------=
------
>  1 file changed, 23 insertions(+), 51 deletions(-)
>=20
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/dr=
ivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> index 3c5b0acbb2dd..0d626247c61f 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> @@ -100,7 +100,7 @@ struct ethqos_emac_driver_data {
>  	bool has_emac_ge_3;
>  	u8 dma_addr_width;
>  	const char *link_clk_name;
> -	struct dwmac4_addrs dwmac4_addrs;
> +	const struct dwmac4_addrs *dwmac4_addrs;
>  	bool needs_sgmii_loopback;
>  	/* Fixed PTP reference clock rate, used on SCMI platforms where
>  	 * firmware does not implement the clock protocol allowing linux to
> @@ -263,6 +263,23 @@ static const struct ethqos_emac_driver_data emac_v2_=
1_0_data =3D {
>  	.setup =3D ethqos_hlos_setup,
>  };
> =20
> +static const struct dwmac4_addrs ethqos_dwmac4_addrs =3D {
> +	.dma_chan =3D 0x00008100,
> +	.dma_chan_offset =3D 0x1000,
> +	.mtl_chan =3D 0x00008000,
> +	.mtl_chan_offset =3D 0x1000,
> +	.mtl_ets_ctrl =3D 0x00008010,
> +	.mtl_ets_ctrl_offset =3D 0x1000,
> +	.mtl_txq_weight =3D 0x00008018,
> +	.mtl_txq_weight_offset =3D 0x1000,
> +	.mtl_send_slp_cred =3D 0x0000801c,
> +	.mtl_send_slp_cred_offset =3D 0x1000,
> +	.mtl_high_cred =3D 0x00008020,
> +	.mtl_high_cred_offset =3D 0x1000,
> +	.mtl_low_cred =3D 0x00008024,
> +	.mtl_low_cred_offset =3D 0x1000,
> +};
> +
>  static const struct ethqos_emac_por emac_v3_0_0_por[] =3D {
>  	{ .offset =3D RGMII_IO_MACRO_CONFIG,	.value =3D 0x40c01343 },
>  	{ .offset =3D SDCC_HC_REG_DLL_CONFIG,	.value =3D 0x2004642c },
> @@ -277,22 +294,7 @@ static const struct ethqos_emac_driver_data emac_v3_=
0_0_data =3D {
>  	.num_rgmii_por =3D ARRAY_SIZE(emac_v3_0_0_por),
>  	.rgmii_config_loopback_en =3D false,
>  	.has_emac_ge_3 =3D true,
> -	.dwmac4_addrs =3D {
> -		.dma_chan =3D 0x00008100,
> -		.dma_chan_offset =3D 0x1000,
> -		.mtl_chan =3D 0x00008000,
> -		.mtl_chan_offset =3D 0x1000,
> -		.mtl_ets_ctrl =3D 0x00008010,
> -		.mtl_ets_ctrl_offset =3D 0x1000,
> -		.mtl_txq_weight =3D 0x00008018,
> -		.mtl_txq_weight_offset =3D 0x1000,
> -		.mtl_send_slp_cred =3D 0x0000801c,
> -		.mtl_send_slp_cred_offset =3D 0x1000,
> -		.mtl_high_cred =3D 0x00008020,
> -		.mtl_high_cred_offset =3D 0x1000,
> -		.mtl_low_cred =3D 0x00008024,
> -		.mtl_low_cred_offset =3D 0x1000,
> -	},
> +	.dwmac4_addrs =3D &ethqos_dwmac4_addrs,
>  	.setup =3D ethqos_hlos_setup,
>  };
> =20
> @@ -313,22 +315,7 @@ static const struct ethqos_emac_driver_data emac_v4_=
0_0_data =3D {
>  	.link_clk_name =3D "phyaux",
>  	.needs_sgmii_loopback =3D true,
>  	.dma_addr_width =3D 36,
> -	.dwmac4_addrs =3D {
> -		.dma_chan =3D 0x00008100,
> -		.dma_chan_offset =3D 0x1000,
> -		.mtl_chan =3D 0x00008000,
> -		.mtl_chan_offset =3D 0x1000,
> -		.mtl_ets_ctrl =3D 0x00008010,
> -		.mtl_ets_ctrl_offset =3D 0x1000,
> -		.mtl_txq_weight =3D 0x00008018,
> -		.mtl_txq_weight_offset =3D 0x1000,
> -		.mtl_send_slp_cred =3D 0x0000801c,
> -		.mtl_send_slp_cred_offset =3D 0x1000,
> -		.mtl_high_cred =3D 0x00008020,
> -		.mtl_high_cred_offset =3D 0x1000,
> -		.mtl_low_cred =3D 0x00008024,
> -		.mtl_low_cred_offset =3D 0x1000,
> -	},
> +	.dwmac4_addrs =3D &ethqos_dwmac4_addrs,
>  	.setup =3D ethqos_hlos_setup,
>  };
> =20
> @@ -337,22 +324,7 @@ static const struct ethqos_emac_driver_data emac_v4_=
0_0_scmi_data =3D {
>  	.needs_sgmii_loopback =3D true,
>  	.dma_addr_width =3D 36,
>  	.ptp_clk_rate =3D 230400000,
> -	.dwmac4_addrs =3D {
> -		.dma_chan =3D 0x00008100,
> -		.dma_chan_offset =3D 0x1000,
> -		.mtl_chan =3D 0x00008000,
> -		.mtl_chan_offset =3D 0x1000,
> -		.mtl_ets_ctrl =3D 0x00008010,
> -		.mtl_ets_ctrl_offset =3D 0x1000,
> -		.mtl_txq_weight =3D 0x00008018,
> -		.mtl_txq_weight_offset =3D 0x1000,
> -		.mtl_send_slp_cred =3D 0x0000801c,
> -		.mtl_send_slp_cred_offset =3D 0x1000,
> -		.mtl_high_cred =3D 0x00008020,
> -		.mtl_high_cred_offset =3D 0x1000,
> -		.mtl_low_cred =3D 0x00008024,
> -		.mtl_low_cred_offset =3D 0x1000,
> -	},
> +	.dwmac4_addrs =3D &ethqos_dwmac4_addrs,
>  	.setup =3D ethqos_scmi_setup,
>  };
> =20
> @@ -1006,8 +978,8 @@ static int qcom_ethqos_probe(struct platform_device =
*pdev)
>  	plat_dat->bsp_priv =3D ethqos;
>  	plat_dat->ptp_clk_freq_config =3D ethqos_ptp_clk_freq_config;
>  	plat_dat->core_type =3D DWMAC_CORE_GMAC4;
> -	if (data->has_emac_ge_3)
> -		plat_dat->dwmac4_addrs =3D &data->dwmac4_addrs;
> +	if (data->dwmac4_addrs)
> +		plat_dat->dwmac4_addrs =3D data->dwmac4_addrs;
>  	plat_dat->pmt =3D true;
>  	if (of_property_read_bool(np, "snps,tso"))
>  		plat_dat->flags |=3D STMMAC_FLAG_TSO_EN;
>=20
> --=20
> 2.34.1
>=20

--47WHX3y7ulNXw6+s
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayQW9wAKCRA6cBh0uS2t
rIs/AQDZLU6pge2Nr9a+Xrxlvf1AIJ8EWmcq2YpclGPttVGx1QD/Xd+YVHXiAEFd
bX8oze/wpQJjI52+jkBzb8WvzXd2oA0=
=A5o9
-----END PGP SIGNATURE-----

--47WHX3y7ulNXw6+s--

