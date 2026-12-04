Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E0B2606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 08:59:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GVaO4kze;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f7lOJbO7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K4RTgX6N
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qOcdz5nSsDWW/TgcEE5jRohi6qeuE0x7zuYp6dDizQU=; b=GVaO4kzeWiCmk/QbI0rUHUgTMs
	xUCf5P5PHSZZ2fd2KFkxQtW0oSPVPZptjbS8TXdmOyAXRIa0SXuE6mpbXe63vWnXKlJCSeY8A2Y28
	FRAFtxNMGwDUEXvhr5BjHBF6876H1dcES5zIAuQfKs/OwJYl0uT/+dMSLR3ZpKCyxKiK27YBuQzJG
	Q8MqHDggHn4t2oqOIj21AN8j4cbWNyWElqGRjyREYFzj0RqlOHeFEqE7mWuGSLaQJHUMgftXZ+d3y
	a9hKhaJGooTmCqNTXTfRuSElk/TbSJcOth1r9DYsj5G/BNIdATDbxQ50CksF24YAMWwhKKm7v/raP
	7YVYQdkA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZP8X-0000000HFWq-1sg4;
	Fri, 04 Dec 2026 08:59:25 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZP8V-0000000HFVO-0Iq2
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 08:59:24 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45KGB61547021
	for <linux-arm-kernel@lists.infradead.org>; Fri, 4 Dec 2026 08:59:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=qOcdz5nSsDWW/TgcEE5jRohi
	6qeuE0x7zuYp6dDizQU=; b=f7lOJbO7bkxMviB+aPO6FLzVojPitLvrOOAlzz59
	9zaXVf6e54aL48pxzKtVyxhvPOfqgxpdQiv+lmFbG3VD7W4IVZ3ZIaZqRy+mPwUy
	LIxazsghUMlaS5MjEowzzurqV8FJlcN+fP6UVKw/wkyHRksT48FMHozx5lCBzOgg
	Dib0DVOwxDUgEi2y+LRzCICe2wQihafnwlvlxxnIHWH110VHKIiPl/R02ZaXqVC9
	BZ7sk90BtaYdPB550QU06zlE6EJVqirgT/AeoRQshDSHr4R2hmZN/AsnkMV7Tl3E
	node4Je54fR3uA1lfWhDWqV2abkioFmpR55kUecCu2RwVQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq8ngngm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 08:59:21 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d7544d113so14628501cf.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 00:59:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796374761; x=1796979561; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qOcdz5nSsDWW/TgcEE5jRohi6qeuE0x7zuYp6dDizQU=;
        b=K4RTgX6NoOwYSrp5ab0qNF6ky8gDgmkoc4yAFiu0C3joVQtKoSjcNhyk+VDXCWzMlA
         gQgX0YwQsySnK1Bew+OMqmZXlaNCwb/LayuTBFheK+KFyMxEG+amQhk1hBcdfvLcaQgF
         4cNNnUo5eUL+PxX6Xn8/MftouDtgrJICGmwu8wDjNRhjnh3pCILbRrWZPS8J7xNo1CeS
         kWP2Cr6rJqXjQ8HFqiV/eZPl62mvljMwsl0O9Y4nfKuRl3wlvc0J9c6is2ogMctD88YS
         V395wWcfz/j34EA7ctFNhAVRnZnupN58Te5nDVdxEGpBojUQAEKGwqncFSbDWkJY1ZKG
         qTPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374761; x=1796979561;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qOcdz5nSsDWW/TgcEE5jRohi6qeuE0x7zuYp6dDizQU=;
        b=JOs7zLe+37a5SdC8fjUWs8bPE1O0G49gEbHFR0tdLIfmzlPqar0uCbmNppEKWNaP5c
         uRK7GIvBrXgpYnn3scpwoOUDoEEvs8Jo0oELgnSMFMEf5G0YX2kuSDKxIcNx69kOtO8f
         Kuzlh2lcULHN64aD932c31kaGKuQESZNbBw9Cp1QbCdO/t/HBSHFCOlp/Aetg12HUgf8
         qT/viFvCDH63KZ3Bhgqg+oZZ9Clrd9DnaNrwNSHE5KIvib0X8aVJ3YXSNCvpCM00RvMP
         RiAdKpQnAC5/RVepk97xF1Qs424sQY72g3ecelyLBO1u0k8LoA9TVRo80AHfriCNjX0M
         tCrQ==
X-Forwarded-Encrypted: i=1; AL+hErEXKL64wvPDOINXtWsX2/SlCNOYQvtGw55gWPiXzBJNzdqsMDU5aaUPDXh7oieFU1XYkVPkVY6UkasUMplpD5fR@lists.infradead.org
X-Gm-Message-State: APuU4Z9kTfNYSg7/PG+VkkOEQMFAMtJRlXyrfS5MSHXOfKW+F3fbPejA
	niv1R+P55INAYGk0KvMq1qhnxclmAi21fXZ+ivHuO8ys9MPTUeGeT2HnK8FdSUrhkvhbX6Jym/b
	dVOG9drjp/L2zSSs/1qKJA6IOy3Y1+mgBkImN84IMXsVL/Jsni2XVCsTetewvfLmJq8EELtJL/D
	ax2w==
X-Gm-Gg: AZFdTZcdk03i8FhE0QUanlN+SvAFFcGQZFKkbLCQVjXrK0zx2yS7evi7ICABp5MJU9N
	3SSzzHie92XjZXWwiAnhr9qqgXowFOLWasEBZDPGenbbX0MEEEeilZDBngPtk0gGsMBr2dwhoyo
	qw4dOPKagLSULk0ubRzXbiqFgLWGdubHmdlp8ccQbM7avacYpZi+k2sxyaJDzbt9VPAuRlgTsMp
	aFxqOO7ZMNu/9VBkPlyAuT+KHD0I1yT46rJ2zYAcZkXcGvmLxQTAddVigMaoNE/YgeOY5z/33rZ
	RgJER0PkQhhEV8HiDLPi4DuRgcsJwkLe3cLjJfZnhflrFVG6c8s2IR3tRESLyc4xrPtfddxFaNm
	htlw20ab1MvDyJTPYgE9sPKgO6AmLgLAixLq7DJMppmzytSf352A7xeHI2t9q0w==
X-Received: by 2002:a05:620a:4413:b0:93f:1936:b20a with SMTP id af79cd13be357-94a82e15f0cmr193843485a.76.1796374761158;
        Fri, 04 Dec 2026 00:59:21 -0800 (PST)
X-Received: by 2002:a05:620a:4413:b0:93f:1936:b20a with SMTP id af79cd13be357-94a82e15f0cmr193840885a.76.1796374760566;
        Fri, 04 Dec 2026 00:59:20 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2886f6sm43059995e9.8.2026.12.04.00.59.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:59:19 -0800 (PST)
Date: Fri, 4 Dec 2026 09:59:18 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, Jakub Kicinski <kuba@kernel.org>,
        davem@davemloft.net, Eric Dumazet <edumazet@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
        Willem de Bruijn <willemb@google.com>, Chen-Yu Tsai <wens@kernel.org>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Samuel Holland <samuel@sholland.org>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Russell King <linux@armlinux.org.uk>,
        Nicolai Buchwitz <nb@tipi-net.de>, thomas.petazzoni@bootlin.com,
        Alexis =?iso-8859-1?Q?Lothor=E9?= <alexis.lothore@bootlin.com>,
        netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev
Subject: Re: [PATCH net-next] net: stmmac: dwmac-sun8i: set the RX FIFO flow
 control in the RX mode setup
Message-ID: <axKA5ry_y6xtxw7F@lore-desk>
References: <20261203073137.958539-1-maxime.chevallier@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="6VChsmVOFxTgW2WY"
Content-Disposition: inline
In-Reply-To: <20261203073137.958539-1-maxime.chevallier@bootlin.com>
X-Proofpoint-ORIG-GUID: ZHdcf8Vqe1JK2Kc8MwqNryPmdsVvU-h2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzNSBTYWx0ZWRfX26orxhRE3rtp
 iBeaiEyi9fO/1+7SDyZWg9NagEXQIIfQInIfe7rM/RQhnGp7pxpV7ZPw+jzcCkPfY2nIDT2Na0o
 NiKb7QNWKGu/3cwEW4NGfnXYG6VrXjk=
X-Authority-Analysis: v=2.4 cv=dqdOmFg4 c=1 sm=1 tr=0 ts=6b1280e9 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=P-IC7800AAAA:8
 a=EUspDBNiAAAA:8 a=7nEZQZkm6ugbmrWLwcwA:9 a=CjuIK1q_8ugA:10
 a=LvgjJtUaS5z5E0CIcmMA:9 a=dawVfQjAaf238kedN5IG:22 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzNSBTYWx0ZWRfX4LbSFMt3SmvI
 Ec1dRtYtj6fMd9EsU73VTvG1Tgi1c9Amv9HA7ycnudJvOZGp2o2kxEGxFqJzL3mT1P08thjvy4c
 8QAP8YJLEdS363eqsxdDm7hRhZ7kQFUrP5ArSSrr2gjAhGl1Quq/uHKmJqWw4MPDlWK7wunU4EZ
 pGmbZ2ygS/L23zA/c5tjsIG5aCg4wTnVTdTciGogkF0JTC1KD0CKCcYISPyws9G6v0fHcM0B4+S
 yqRCQDyWJjNomInvI+/7LzOJxoTrxlwAl694YpDFq11wam2GK3ViY5FbKjAsY822Q7rJvJBycAR
 QQF380VwMxZP0x0Mjk6a99t40KO7MB0EAqRZYZvERRURC/Ca1xl2tz7wZqwZu5hOLI5VmRDacm3
 V67RAp80vYrquL93hjvsSiDM8mxQv0IbCf53ydDqvfZX5+nHS6nkW7DGdJoXx3FX1c/UNrDnHWX
 adZg+uBlpzB/syejpdA==
X-Proofpoint-GUID: ZHdcf8Vqe1JK2Kc8MwqNryPmdsVvU-h2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 spamscore=0 clxscore=1015
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040035
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_005923_240325_A57D9908 
X-CRM114-Status: GOOD (  31.17  )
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--6VChsmVOFxTgW2WY
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> On dwmac sun8i, the TX pause behaviour is controlled via 2 registers:
>=20
>  - TX_FLOW_CTL_EN, to enable/disable TX pause and set a few extra pause
>    params,
>=20
>  - EMAC_RX_CTL1, that configures the fifo thresholds to start/stop
>    sending pause frames
>=20
> EMAC_RX_CTL1 also configures the DMA engine, to enable/disable it as
> well as start/stop it. There's a chance for a race if we trigger an
> action that starts the DMA engine at the same time as we configure
> pause.
>=20
> Let's move the threshold setup in the DMA configuration path, making it
> the only piece of code that touches this register. This is OK, as we
> just set the thresholds, we don't change the FC status. That's also
> what's done in other glues.
>=20
> The thresholds are now configured unconditionnally, that's also OK as
> it doesn't affect anything else that TX FC, and only if it's enabled in
> HW.
>=20
> This didn't happen before, as we didn't configure the thresholds up
> until:
>=20
> commit 22fc89783468 ("net: stmmac: dwmac-sun8i: emit pause frames when th=
e RX FIFO fills")
>=20
> This was reported by Sashiko when submitting the above patch. I've
> tested this on Allwinner H2+, but only to make sure FC still works, I
> haven't tried to reproduce the race.
>=20
> Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

> ---
>  .../net/ethernet/stmicro/stmmac/dwmac-sun8i.c   | 17 ++++++-----------
>  1 file changed, 6 insertions(+), 11 deletions(-)
>=20
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/=
net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> index 613199da57c1..5a660d22b219 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> @@ -562,6 +562,12 @@ static void sun8i_dwmac_dma_operation_mode_rx(struct=
 stmmac_priv *priv,
>  		else if (mode < 128)
>  			v |=3D EMAC_RX_TH_128;
>  	}
> +
> +	v &=3D ~(EMAC_RX_FLOW_CTL_TH_ACT | EMAC_RX_FLOW_CTL_TH_DEACT);
> +	v |=3D EMAC_RX_FIFO_FLOW_CTL |
> +	     FIELD_PREP(EMAC_RX_FLOW_CTL_TH_ACT, EMAC_RX_FLOW_CTL_TH_2K) |
> +	     FIELD_PREP(EMAC_RX_FLOW_CTL_TH_DEACT, EMAC_RX_FLOW_CTL_TH_4K);
> +
>  	writel(v, ioaddr + EMAC_RX_CTL1);
>  }
> =20
> @@ -774,17 +780,6 @@ static void sun8i_dwmac_flow_ctrl(struct mac_device_=
info *hw,
>  		v &=3D ~EMAC_RX_FLOW_CTL_EN;
>  	writel(v, ioaddr + EMAC_RX_CTL0);
> =20
> -	v =3D readl(ioaddr + EMAC_RX_CTL1);
> -	v &=3D ~(EMAC_RX_FIFO_FLOW_CTL | EMAC_RX_FLOW_CTL_TH_ACT |
> -	       EMAC_RX_FLOW_CTL_TH_DEACT);
> -	if (fc & FLOW_TX)
> -		v |=3D EMAC_RX_FIFO_FLOW_CTL |
> -		     FIELD_PREP(EMAC_RX_FLOW_CTL_TH_ACT,
> -				EMAC_RX_FLOW_CTL_TH_2K) |
> -		     FIELD_PREP(EMAC_RX_FLOW_CTL_TH_DEACT,
> -				EMAC_RX_FLOW_CTL_TH_4K);
> -	writel(v, ioaddr + EMAC_RX_CTL1);
> -
>  	v =3D readl(ioaddr + EMAC_TX_FLOW_CTL);
>  	v &=3D ~(EMAC_TX_FLOW_CTL_EN | EMAC_TX_FLOW_CTL_ZQP_FRM_EN |
>  	       EMAC_TX_FLOW_CTL_PAUSE_TIME);
> --=20
> 2.56.1
>=20

--6VChsmVOFxTgW2WY
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxKA5gAKCRA6cBh0uS2t
rNqFAP9vesUQtdoCeyt4SkuGGL8ZpvviHFXElUaUOlWtjPmWHQEAoGhdppBi6Kai
UiqScDdBz8ILL1u+JrN2dzHTcgxziAQ=
=my/4
-----END PGP SIGNATURE-----

--6VChsmVOFxTgW2WY--

