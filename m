Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4459606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 16:35:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2oW8KNE0;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MuUxPVue;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DOWv/DYa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=korXERwHIsoTb6HNUZLDLa9aSOeJZ1A4p7dwW99Oub4=; b=2oW8KNE0nGoGI/q7FADyZNvpUx
	B6QSwOX/tde3OjPM+pAprkZWo4T3vNA/8/sNELr1lyy9Z/CbRDmGlg0nKeaxO2+XmLexPKR87tMa7
	BiSvuKUYC8EuehfdWLni5q9Ljfff0ONJ5m/AB+YqgyMiGBd78OOemOVbrNX01IsYQbV/WMSMGZPvo
	+kAlzTBiUuLltSXNHQ7pk06gge4B8AsCxBMYuO1N7W4q5gGGUecIfkmUDtjYcPPzjEWlqFV5frOIM
	4r35FBk+qlfDFbfCRIlPDrFlC0cvlvjGVUqDr++DL5+g/e0wCrL7QgyW+CkxrJBqa61zl39b1lPOp
	d6J2oEPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPJ7-0000000Dp5V-380Y;
	Wed, 23 Dec 2026 16:35:17 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPIx-0000000Dp2I-039X
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 16:35:08 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNFpfxH2701367
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 16:35:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=korXERwHIsoTb6HNUZLDLa9a
	SOeJZ1A4p7dwW99Oub4=; b=MuUxPVueaExbFtnWR8LlAiN3yS+sgM/zTmy1bkgm
	NbHPW/dXh2KGvmXMq6dev7G4Ra+ROjyQuBsocH1Tya82lpOmF+nq4iYDfLCQuj5V
	ezFm+UX2Wdci7rUz4o/pdqXyjSDXBjKt0dzixrdlduisLqEI1Y2xRSl3ITPmH5ZK
	9g6hPofzy7DPWDnCNMXnKPb9JVGF9p1Lmmd84gpF71Lg6DJeGzD0YnoM/rcJuV62
	NepnF+KQhi3zTJ+eBAJnb+UPonrE6H0iZT/TGItwnEZ9fPbEx+YRMKuBGwwO7p+a
	yI7UOAIcrhbnYm0QY5P35luXrnb1PXAFTGAnzD+8WZItLg==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbax9eq7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 16:35:02 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9247b11e0f3so14874526d6.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 08:35:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798043702; x=1798648502; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=korXERwHIsoTb6HNUZLDLa9aSOeJZ1A4p7dwW99Oub4=;
        b=DOWv/DYaBbcPuxtRa7W1maezDxRcCIQ5zw1S7xb7tzJYzlsmHuhgtAAiDPt4KouAwP
         NZZkHHu1hRppwrSh5Ua+/ngmWct89fwnP0oLV+M0hTzhP6h4n058LnztIYkqoF4uMKaL
         Sto2isVWljqLp0RcePJ1JZSyKj2qNLmLyA9knFku2xYPW51sYK3OTWThPw/TBc8c7TnN
         /NQ9PlcjxPJxvGumD+S8myVPtKCQx2SUakTkRjhRgrmBmaSlfueE1G92QcX3wL3GIQSC
         C7jB+pfB1VdQK6fCoAwg6BgbQViWfPoDM78WM+6aFFUMOWAzWRR/HrHOgA0WLAzoUxUy
         yBMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798043702; x=1798648502;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=korXERwHIsoTb6HNUZLDLa9aSOeJZ1A4p7dwW99Oub4=;
        b=WU/1Tr04tIyxk67vQiVCCI2O00DwxEPvzdfoEqqMlyoirDWJ6euMiUtojOjaIfRDP4
         /J6qXFYzGkXnQ+AkfKP3tG6AiDDUzSU2B915clm3rCTys/Ikd2+Yh2+gq2u90jnsznj2
         LmDCzSWUpRshatTsIsbbdzZV7xEiFNb9kknQ8LsvkPbd+ZJdB/DvDy5MgrYqnHz+LXHT
         0Qop3lPyHGQb3itvcnJAAzo1KY5cAwVmeyHJvmp5IkRCgDVHb520JXCe+r8OjGAuz/i5
         Elxe6DADxu+hSTVRXfHGLo9kxo4BOD1bZjUblCajgmTafHAdKWxv12788fDMQ6OgnEze
         giyA==
X-Forwarded-Encrypted: i=1; AL+hErF8m0D5V0XV41T6ffg9bJKFUZmWM2OFQupbqgMJ/3mV1Dw9PebiVTOjmZPHuo1OoQetfUTIf6jNu1hRISGPT33G@lists.infradead.org
X-Gm-Message-State: AB4q+uEkeaooRk7BLiIuBY/kT5FyHRRRMttucPYzYJvU9/TUbyGBw93E
	94BWdZIb1TbL10eiVWuQ8XzAOPZBIFFifgP3w0Wqmcj3qq7W5mXPwWIs50ijEw2LciD4cGYpAVE
	m913bA7za6emFT4CzzmHhufhsCiIAXIYJiR04sWUrqgFbjBEofplvlcAOHvb8MPwnkXKveDmtJs
	zGLw==
X-Gm-Gg: AZFdTZcjTeE5Qo4Cq2O4TJ1BTPWv1W8GEnMgeqMMvUTyJOYzfzPHpT9UH1iq6+/PsGq
	hEHhPS0c9hjnv4ZbpSj6iykaO6HIrhefutL7x8t7kwMtTTC9ww0G3ScGz2FNuq7gBT7/XyXrx/p
	GQlREDwW3saPOdhnWLPBxsnwvOWGop7X3TImT+UVAQEnQV/n6DLwuh069we/OsLGxPYvDI0Iwfm
	LC/JT1nVcEcrANhZvFEtOKQOC/i0KOWfp6yuZUDW639oRXn9nZQAgPCRA/9eG/0SgnAfNnWueTn
	VCbZZZhZSU4bk0ttx6ztMOauXhXy7mt7mAYHMgqrrqEi31F3XgGpgC3vdx/4h2vR6TRqilhDSEc
	Go0B0/QOMhBszNK3hPYTT8mafY1uYvaKny53lWI2ebfdQsxiuaTUDOtAsanjWCy9/Gza3N6mg7H
	Y=
X-Received: by 2002:a05:620a:9486:b0:94f:c26b:22e7 with SMTP id af79cd13be357-95629264347mr796150685a.10.1798043701960;
        Wed, 23 Dec 2026 08:35:01 -0800 (PST)
X-Received: by 2002:a05:620a:9486:b0:94f:c26b:22e7 with SMTP id af79cd13be357-95629264347mr796144885a.10.1798043701315;
        Wed, 23 Dec 2026 08:35:01 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4bb3c43dsm31982561fa.34.2026.12.23.08.35.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 08:35:00 -0800 (PST)
Date: Wed, 23 Dec 2026 17:34:59 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Serge Semin <fancer.lancer@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Eric Dumazet <edumazet@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
        netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>,
        linux-rockchip@lists.infradead.org,
        bcm-kernel-feedback-list@broadcom.com
Subject: Re: [PATCH RFC net-next v2 04/11] net: pcs: xpcs: Support Clause 37
 USXGMII instances
Message-ID: <ayv4M2W6rakxBf5U@lore-desk>
References: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
 <20261222-qcom_xpcs_nord_emac-v2-4-8c0578d96f8a@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="0HBhAv0KCbIEbDXg"
Content-Disposition: inline
In-Reply-To: <20261222-qcom_xpcs_nord_emac-v2-4-8c0578d96f8a@oss.qualcomm.com>
X-Proofpoint-GUID: Ba2-05ncKJNSX3lbzw_02eAOiNYbhuPR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA2MyBTYWx0ZWRfX3KGfqxF+NtsQ
 lKq2UpTSAoFHzE1HB0OeBvTlpEZh/spcc6t3qdACL5R2nNVym1ZjwTChxqM+w4BcrnX9Cc+ZCGL
 bfK/TDmPuGJDUS/lbJyof1Uw/mQBtmU=
X-Authority-Analysis: v=2.4 cv=Q+NHcI2a c=1 sm=1 tr=0 ts=6b2bf839 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=SJNnPqh5OXEXLPdt9bcA:9 a=CjuIK1q_8ugA:10 a=BqqrYFKHUzRFBZ41s8UA:9
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-ORIG-GUID: Ba2-05ncKJNSX3lbzw_02eAOiNYbhuPR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA2MyBTYWx0ZWRfXxbNZ7RgbhGZC
 nGOLKE7apkN0MJf8OOA+UEmvbjGglp5RxATzsco39iGas/nONWud3Q4WJFMa2E4mcgJUI4HYkNH
 bgpLgZZhY2KRgmadFmtx7pVprAsBpKW9wHCpc9HDAu11KCIJilQMdcA6z1GcgaBa/hr4LyIqE9c
 bvE7tysHMcSS85ZHTVl/AskiGCGTUXW5e0/c+/La391SohYfLtiFC9ey2CxKp/t2+bUh3O91guf
 daAGUIXCptqj/ald2dDqoL28raTZUsaUkW+pqCPH7kGpzLY1KTueRyno9ZRg7gKSsHjAmcGYy4Y
 IGgPW0xoer/eVP5JTT6Lf/lFhvtyTNvaIBs4CSVysE7GW+Xle2FaiULkz+ifD6+xndCg/04j+jr
 7Iut3dcnf5zI5vD047sp8QVeFBLX84yoJUuOetGJNccoaGk7ac/cOc9DUcFR6Gm+HSOnETQipuj
 iUqWYs76wGi0Kv7KmEQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 adultscore=0
 priorityscore=1501 phishscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230063
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_083507_197006_239F7D06 
X-CRM114-Status: GOOD (  31.52  )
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0HBhAv0KCbIEbDXg
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Some DesignWare XPCS integrations use vendor MII Clause 37 control and
> status for USXGMII. Select that programming model with a platform flag
> supplied by the provider and use a USXGMII-only descriptor without
> applying the normal descriptor-list ID match. Keep Clause 73 users
> unchanged.
>=20
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> ---
> Again a change I am not very happy about. Please let me know if there's
> a better way to use CL37 instead of the existing CL73 USXGMII
> implementation.
> ---
>  drivers/net/pcs/pcs-xpcs.c   | 141 +++++++++++++++++++++++++++++++++++++=
++++++
>  drivers/net/pcs/pcs-xpcs.h   |  18 ++++++
>  include/linux/pcs/pcs-xpcs.h |   1 +
>  3 files changed, 160 insertions(+)
>=20
> diff --git a/drivers/net/pcs/pcs-xpcs.c b/drivers/net/pcs/pcs-xpcs.c
> index 3ecba4c57a9a..4fc0cd819064 100644
> --- a/drivers/net/pcs/pcs-xpcs.c
> +++ b/drivers/net/pcs/pcs-xpcs.c
> @@ -288,6 +288,7 @@ static int xpcs_soft_reset(struct dw_xpcs *xpcs,
>  	switch (compat->an_mode) {
>  	case DW_AN_C73:
>  	case DW_10GBASER:
> +	case DW_AN_C37_USXGMII:
>  		dev =3D MDIO_MMD_PCS;
>  		break;
>  	case DW_AN_C37_SGMII:
> @@ -360,6 +361,54 @@ static int xpcs_read_fault_c73(struct dw_xpcs *xpcs,
>  	return 0;
>  }
> =20
> +static int xpcs_config_aneg_c37_usxgmii(struct dw_xpcs *xpcs)
> +{
> +	u16 mask, val;
> +	int ret;
> +
> +	/* Select BASE-R PCS mode. */
> +	ret =3D xpcs_modify(xpcs, MDIO_MMD_PCS, MDIO_CTRL2,
> +			  DW_PCS_TYPE_SEL, MDIO_PCS_CTRL2_10GBR);
> +	if (ret < 0)
> +		return ret;
> +
> +	/* Enable USXGMII before accessing the MII MMD registers. */
> +	ret =3D xpcs_modify_vpcs(xpcs, DW_VR_XS_PCS_DIG_CTRL1,
> +			       DW_USXGMII_EN, DW_USXGMII_EN);
> +	if (ret < 0)
> +		return ret;
> +
> +	/* Select single-port 10G-SXGMII mode. */
> +	ret =3D xpcs_modify_vpcs(xpcs, DW_VR_XS_PCS_KR_CTRL,
> +			       DW_USXG_MODE_SEL,
> +			       FIELD_PREP(DW_USXG_MODE_SEL,
> +					  DW_USXG_MODE_10G_SXGMII));
> +	if (ret < 0)
> +		return ret;
> +
> +	/* Disable Clause 37 AN before changing its configuration. */
> +	ret =3D xpcs_modify(xpcs, MDIO_MMD_VEND2, MII_BMCR,
> +			  BMCR_ANENABLE, 0);
> +	if (ret < 0)
> +		return ret;
> +
> +	/* Configure USXGMII per XPCS databook section 7.6. */
> +	mask =3D DW_VR_MII_AN_CTRL_8BIT | DW_VR_MII_SGMII_LINK_STS |
> +	       DW_VR_MII_TX_CONFIG_MASK | DW_VR_MII_PCS_MODE_MASK |
> +	       DW_VR_MII_AN_INTR_EN;
> +	val =3D FIELD_PREP(DW_VR_MII_TX_CONFIG_MASK,
> +			 DW_VR_MII_TX_CONFIG_PHY_SIDE_SGMII) |
> +	      DW_VR_MII_SGMII_LINK_STS;
> +
> +	ret =3D xpcs_modify(xpcs, MDIO_MMD_VEND2, DW_VR_MII_AN_CTRL,
> +			  mask, val);
> +	if (ret < 0)
> +		return ret;
> +
> +	return xpcs_modify(xpcs, MDIO_MMD_VEND2, MII_BMCR,
> +			   BMCR_ANENABLE, BMCR_ANENABLE);
> +}
> +
>  static void xpcs_link_up_usxgmii(struct dw_xpcs *xpcs, int speed)
>  {
>  	int ret, speed_sel;
> @@ -690,6 +739,7 @@ static unsigned int xpcs_inband_caps(struct phylink_p=
cs *pcs,
> =20
>  	switch (compat->an_mode) {
>  	case DW_AN_C73:
> +	case DW_AN_C37_USXGMII:
>  		return LINK_INBAND_ENABLE;
> =20
>  	case DW_AN_C37_SGMII:
> @@ -751,6 +801,16 @@ static void xpcs_pre_config(struct phylink_pcs *pcs,=
 phy_interface_t interface)
>  		return;
>  	}
> =20
> +	if (compat->an_mode =3D=3D DW_AN_C37_USXGMII) {
> +		ret =3D xpcs_modify(xpcs, MDIO_MMD_PCS, MDIO_CTRL2,
> +				  DW_PCS_TYPE_SEL, MDIO_PCS_CTRL2_10GBR);
> +		if (ret < 0) {
> +			dev_err(&xpcs->mdiodev->dev, "PCS mode selection failed: %pe\n",
> +				ERR_PTR(ret));
> +			return;
> +		}
> +	}
> +
>  	ret =3D xpcs_soft_reset(xpcs, compat);
>  	if (ret)
>  		dev_err(&xpcs->mdiodev->dev, "soft reset failed: %pe\n",
> @@ -976,6 +1036,11 @@ static int xpcs_do_config(struct dw_xpcs *xpcs, phy=
_interface_t interface,
>  		if (ret)
>  			return ret;
>  		break;
> +	case DW_AN_C37_USXGMII:
> +		ret =3D xpcs_config_aneg_c37_usxgmii(xpcs);
> +		if (ret)
> +			return ret;
> +		break;
>  	case DW_2500BASEX:
>  		ret =3D xpcs_config_2500basex(xpcs);
>  		if (ret)
> @@ -1193,6 +1258,57 @@ static int xpcs_get_state_2500basex(struct dw_xpcs=
 *xpcs,
>  	return 0;
>  }
> =20
> +static int xpcs_get_state_c37_usxgmii(struct dw_xpcs *xpcs,
> +				      struct phylink_link_state *state)
> +{
> +	u16 speed;
> +	int ret;
> +
> +	state->link =3D false;
> +	state->an_complete =3D false;
> +	state->speed =3D SPEED_UNKNOWN;
> +	state->duplex =3D DUPLEX_UNKNOWN;
> +	state->pause =3D 0;
> +
> +	ret =3D xpcs_read(xpcs, MDIO_MMD_VEND2, DW_VR_MII_AN_INTR_STS);
> +	if (ret < 0)
> +		return ret;
> +
> +	state->an_complete =3D !!(ret & DW_VR_MII_AN_STS_C37_ANCMPLT_INTR);
> +	state->link =3D !!(ret & DW_VR_MII_USXG_LINK);
> +	if (!state->link)
> +		return 0;
> +
> +	speed =3D FIELD_GET(DW_VR_MII_USXG_SPEED, ret);
> +	switch (speed) {
> +	case DW_VR_MII_USXG_SPEED_10:
> +		state->speed =3D SPEED_10;
> +		break;
> +	case DW_VR_MII_USXG_SPEED_100:
> +		state->speed =3D SPEED_100;
> +		break;
> +	case DW_VR_MII_USXG_SPEED_1000:
> +		state->speed =3D SPEED_1000;
> +		break;
> +	case DW_VR_MII_USXG_SPEED_10000:
> +		state->speed =3D SPEED_10000;
> +		break;
> +	case DW_VR_MII_USXG_SPEED_2500:
> +		state->speed =3D SPEED_2500;
> +		break;
> +	case DW_VR_MII_USXG_SPEED_5000:
> +		state->speed =3D SPEED_5000;
> +		break;
> +	default:
> +		state->link =3D false;
> +		return 0;
> +	}
> +
> +	state->duplex =3D DUPLEX_FULL;
> +
> +	return 0;
> +}
> +
>  static void xpcs_get_state(struct phylink_pcs *pcs, unsigned int neg_mod=
e,
>  			   struct phylink_link_state *state)
>  {
> @@ -1226,6 +1342,12 @@ static void xpcs_get_state(struct phylink_pcs *pcs=
, unsigned int neg_mode,
>  			dev_err(&xpcs->mdiodev->dev, "%s returned %pe\n",
>  				"xpcs_get_state_c37_1000basex", ERR_PTR(ret));
>  		break;
> +	case DW_AN_C37_USXGMII:
> +		ret =3D xpcs_get_state_c37_usxgmii(xpcs, state);
> +		if (ret)
> +			dev_err(&xpcs->mdiodev->dev, "%s returned %pe\n",
> +				"xpcs_get_state_c37_usxgmii", ERR_PTR(ret));
> +		break;
>  	case DW_2500BASEX:
>  		ret =3D xpcs_get_state_2500basex(xpcs, state);
>  		if (ret)
> @@ -1493,6 +1615,20 @@ static const struct dw_xpcs_compat nxp_sja1110_xpc=
s_compat[] =3D {
>  	}
>  };
> =20
> +static const struct dw_xpcs_compat synopsys_xpcs_c37_usxgmii_compat[] =
=3D {
> +	{
> +		.interface =3D PHY_INTERFACE_MODE_USXGMII,
> +		.an_mode =3D DW_AN_C37_USXGMII,
> +	}, {
> +	}
> +};
> +
> +static const struct dw_xpcs_desc xpcs_c37_usxgmii_desc =3D {
> +	.id =3D DW_XPCS_ID,
> +	.mask =3D DW_XPCS_ID_MASK,
> +	.compat =3D synopsys_xpcs_c37_usxgmii_compat,
> +};
> +
>  static const struct dw_xpcs_desc xpcs_desc_list[] =3D {
>  	{
>  		.id =3D DW_XPCS_ID,
> @@ -1529,6 +1665,11 @@ static int xpcs_identify(struct dw_xpcs *xpcs)
>  	if (ret < 0)
>  		return ret;
> =20
> +	if (xpcs->flags & DW_XPCS_USXGMII_C37_AN) {
> +		xpcs->desc =3D &xpcs_c37_usxgmii_desc;
> +		return 0;
> +	}

nit: do you think we could have a better integration with the current lookup
codebase? (e.g. checking the flag parameter in the for loop below).

Regards,
Lorenzo

> +
>  	for (i =3D 0; i < ARRAY_SIZE(xpcs_desc_list); i++) {
>  		const struct dw_xpcs_desc *entry =3D &xpcs_desc_list[i];
> =20
> diff --git a/drivers/net/pcs/pcs-xpcs.h b/drivers/net/pcs/pcs-xpcs.h
> index bd99de569833..dd39774639d1 100644
> --- a/drivers/net/pcs/pcs-xpcs.h
> +++ b/drivers/net/pcs/pcs-xpcs.h
> @@ -12,6 +12,9 @@
>  /* Vendor regs access */
>  #define DW_VENDOR			BIT(15)
> =20
> +/* SR_XS_PCS_CTRL2 */
> +#define DW_PCS_TYPE_SEL			GENMASK(3, 0)
> +
>  /* VR_XS_PCS */
>  #define DW_USXGMII_RST			BIT(10)
>  #define DW_USXGMII_EN			BIT(9)
> @@ -23,6 +26,9 @@
>  #define DW_RXFIFO_ERR			GENMASK(6, 5)
>  #define DW_PSEQ_ST			GENMASK(4, 2)
>  #define DW_PSEQ_ST_GOOD			FIELD_PREP(GENMASK(4, 2), 0x4)
> +#define DW_VR_XS_PCS_KR_CTRL		0x0007
> +#define DW_USXG_MODE_SEL		GENMASK(12, 10)
> +#define DW_USXG_MODE_10G_SXGMII		0
> =20
>  /* SR_MII */
>  #define DW_USXGMII_FULL			BIT(8)
> @@ -61,6 +67,7 @@
> =20
>  #define DW_VR_MII_AN_CTRL		0x8001
>  #define DW_VR_MII_AN_CTRL_8BIT			BIT(8)
> +#define DW_VR_MII_SGMII_LINK_STS		BIT(4)
>  #define DW_VR_MII_TX_CONFIG_MASK		BIT(3)
>  #define DW_VR_MII_TX_CONFIG_PHY_SIDE_SGMII	0x1
>  #define DW_VR_MII_TX_CONFIG_MAC_SIDE_SGMII	0x0
> @@ -77,6 +84,14 @@
>  #define DW_VR_MII_C37_ANSGM_SP_100		0x1
>  #define DW_VR_MII_C37_ANSGM_SP_1000		0x2
>  #define DW_VR_MII_C37_ANSGM_SP_LNKSTS		BIT(4)
> +#define DW_VR_MII_USXG_SPEED			GENMASK(12, 10)
> +#define DW_VR_MII_USXG_SPEED_10			0
> +#define DW_VR_MII_USXG_SPEED_100		1
> +#define DW_VR_MII_USXG_SPEED_1000		2
> +#define DW_VR_MII_USXG_SPEED_10000		3
> +#define DW_VR_MII_USXG_SPEED_2500		4
> +#define DW_VR_MII_USXG_SPEED_5000		5
> +#define DW_VR_MII_USXG_LINK			BIT(14)
> =20
>  #define DW_VR_MII_EEE_MCTRL0		0x8006
>  #define DW_VR_MII_EEE_LTX_EN			BIT(0)  /* LPI Tx Enable */
> @@ -94,6 +109,9 @@
>  #define DW_VR_MII_DIG_CTRL2_TX_POL_INV		BIT(4)
>  #define DW_VR_MII_DIG_CTRL2_RX_POL_INV		BIT(0)
> =20
> +/* Platform flags */
> +#define DW_XPCS_USXGMII_C37_AN		BIT(0)
> +
>  struct dw_xpcs_platform_data {
>  	struct dw_xpcs_info info;
>  	unsigned long flags;
> diff --git a/include/linux/pcs/pcs-xpcs.h b/include/linux/pcs/pcs-xpcs.h
> index 36073f7b6bb4..4ea995b70150 100644
> --- a/include/linux/pcs/pcs-xpcs.h
> +++ b/include/linux/pcs/pcs-xpcs.h
> @@ -20,6 +20,7 @@
>  #define DW_2500BASEX			3
>  #define DW_AN_C37_1000BASEX		4
>  #define DW_10GBASER			5
> +#define DW_AN_C37_USXGMII		6
> =20
>  enum dw_xpcs_pcs_id {
>  	DW_XPCS_ID_NATIVE =3D 0,
>=20
> --=20
> 2.34.1
>=20

--0HBhAv0KCbIEbDXg
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayv4MwAKCRA6cBh0uS2t
rNT2AQDR52YxvkAkjxlv1MKJLnXsQlxNolG9DB8SobnTtOwXmgD/X8khlKez1+T/
1dj+qg6JKm5dcae8SXPujr3nHG+MXAU=
=ejSh
-----END PGP SIGNATURE-----

--0HBhAv0KCbIEbDXg--

