Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10D15606A333
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 17:22:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iWvPhil+;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TOcVUKkz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ULYZAP/m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lJ9/+hlAN3Le6oMPCPOhMhYHZ7Fj2+WM3ZWBavVnAIA=; b=iWvPhil+DYoXSyMboriWdRraYn
	PhkNMXUjjYgPgifa8VrhPuyzAy6paGbBCSTMjKPW4UBzOE0X0dpWb8ihJOPqV9ORNhpblc7AlX4fs
	NEIrHs5Gn3jdXhn68zPXihBLAel/p1oXZzYMfe6MXA7YIJKWoj8Z263G2bJGv+0iNOB63fnr+81po
	pgmlR1xpNLDiA2cRJqaAp7x3N2SWiDV2PaVeO3RwKd6PCvm+dgZyC6Xt3NROsQG9z9DpbuailGsQZ
	ENJXlDTvIr0gkDvIO85V88niW4B5L+oW1uMDnS2akgOU4BpJJqRuPXZ1Rrfhi3nin1LIIMVhGKg8w
	zr4lfkLQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgQ2o-0000000DtoU-29dg;
	Wed, 23 Dec 2026 17:22:30 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgQ2l-0000000Dtn6-39p0
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 17:22:28 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNFpm7N1951006
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 17:22:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=lJ9/+hlAN3Le6oMPCPOhMhYH
	Z7Fj2+WM3ZWBavVnAIA=; b=TOcVUKkzZw9/nrDj1Wq6BpNQ0IA4CDMVwDgGY8bt
	xxe+Jja3q8xT8VHwWzLfErXPEqSxk6GV+GEhR1ckgPNKG1YpyPWQ9TJOxbYxiCfU
	YQt1976DXBQ34s5oDbm6+RBJ7BWtk3aoiKZ1av+StPYhGA8EpeJTiHUYikOCKbD2
	kzdhhyB7zG8KvHlqmZoIsUR3pBzsJkr/d6KTLuGOYL88Hj3DaVuJrl1qWBZ14VBq
	nVTyDDS6h/YQTKNd6BkU9QayTiingnXK5xB0MRfhbKHV2/UsDrl8Os+Y+zK4YXRO
	i2xE8sHHum01X0UZwAT3oScJ7g3EB01GH6Rk3vlvhwTaLw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfbcrqjm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 17:22:26 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94e82c0d587so303041885a.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 09:22:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798046546; x=1798651346; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lJ9/+hlAN3Le6oMPCPOhMhYHZ7Fj2+WM3ZWBavVnAIA=;
        b=ULYZAP/m6PHnPybfJFhwGtDRUBcDrF7HChfXrBHxqj6CoraYvAGt+/39Dw4vsNk1fy
         G7HzjyoxKVos96GPMuVxDTuBqNzJh4adr3LBg6SM22OjRSwNIuPEmFz4NCq1uaqBkSQ0
         I2mE6DFc3L6wyzuLvuKmzv4dTeZiLT05USlhQR8gvKs0R24cRJbeLxQ7HZN7lqY66FkD
         JoBN7aHf9qhOaiyDWjerZpUJQxmjPt1CUwP5OzWR7eXLCMZ8vmdxEu9SDV+XInTSpM41
         A388x1fzGomjpLBiJpDvPS5ZDcptugIdlMjQDBkLH7u2UvLLOh6pZM7TnycGTCQOqQIM
         wLaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798046546; x=1798651346;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lJ9/+hlAN3Le6oMPCPOhMhYHZ7Fj2+WM3ZWBavVnAIA=;
        b=1jokQ8yXHPDpzbfDC/4i6AymTCVIomJHi/e+E/BMOZf5gozfwcLjhBz7e7rzX3d6eg
         7/A9o4p9eMwP1zcrKkEHhK+dB1vL0KUgV3bxfwNilUbkSrryvH8kbniSqM00BCw7RBFv
         68yptvF9Dn+kfz3/4Xku6ANUZyjSxm658/ciuIWpFjwLK2/jtseXGbDI8njH2hr7LpgR
         snoJS0bgAa16RqQAZC6Bu+o6cPpY8/Tl1og+ozFsdW/tr6vts4p9ThfXgxrixzzAmQIu
         6f61wh3D3RJJoHMKFf/wmy/ZxFqxVTH9kvpjHo1ooNi+n3LQgKsvHt0keOBDw1ZjvA69
         S40g==
X-Forwarded-Encrypted: i=1; AL+hErGaAfW5v2DpxNnRygQqjtBS75JGbB8riLSNzEkbTBBrHyEdYAvkO0jVfboo9LGkq6N2YJaL2nppVAsVFKxBILUN@lists.infradead.org
X-Gm-Message-State: AB4q+uGET7wWPfImeg0GlOTubmxkBmyH4A/T6mWDauhXU2vItgOiwlFG
	bLLblw/5sczA8YJ5Cfb9k2418L4wTaHYZ5dnTiuvvPz34NJiW3CCOYBnBqikO5UbCwfNBVHH3hx
	e4KgUDR/cIz6t67sGC6aALaW6kKsdQIynCcsCLser81fD48qX3YyWufyG/432QC4AOmrJTU7LK9
	PcRQ==
X-Gm-Gg: AZFdTZetAYY5Wj7U7zGsyv0RSwBYwlxdsv3/quq1EGBbv8oSUDVB4Re0BSw/TgHXbcn
	O0lZfj9JgEisk+OigMk4JvKd71aGtKUGHN7bkEXGxrMwzFIcmA0TOi1OjXyjdkXvF61L9bcKnW5
	nbw170unBFeL1sVv17qB9ZFGbvPO6lXrbrZfCpOmayVG3yWekWv9V/6BVh1sUXYdhPFAKEpXOXU
	qkXXTCTEeENT0lK7yyJYMwDjCemwZzQ4SJvxcbqRi97gia3ALMgBI3/lrCXtON/6b7HKS+VtBx8
	2GUWmOV9aP/u/m0Rp7B3ANzC2wwSniKaaSvT76+sdVjnjsqzAjGoY8Zo2Xql2em1gD3kOwx7Rmp
	ye8gXEVxJJfZjJZP85uGQTseuWLF3XGc8RNVJPDnmT9jc7KmQWzcg8av7ParFSYcLyiVyn1uN++
	s=
X-Received: by 2002:a05:620a:2848:b0:94e:5f64:c994 with SMTP id af79cd13be357-9562c9bb853mr1077004385a.47.1798046545913;
        Wed, 23 Dec 2026 09:22:25 -0800 (PST)
X-Received: by 2002:a05:620a:2848:b0:94e:5f64:c994 with SMTP id af79cd13be357-9562c9bb853mr1076995285a.47.1798046545287;
        Wed, 23 Dec 2026 09:22:25 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13c5eb94asm7271440f8f.43.2026.12.23.09.22.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:22:24 -0800 (PST)
Date: Wed, 23 Dec 2026 18:22:23 +0100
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
Subject: Re: [PATCH RFC net-next v2 09/11] net: stmmac: qcom-ethqos: Support
 external XPCS
Message-ID: <aywDTwRkzwSJcCsS@lore-desk>
References: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
 <20261222-qcom_xpcs_nord_emac-v2-9-8c0578d96f8a@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="NieVKY1vO2kAtWpx"
Content-Disposition: inline
In-Reply-To: <20261222-qcom_xpcs_nord_emac-v2-9-8c0578d96f8a@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA2NyBTYWx0ZWRfXwgBW2WvlC7uN
 L1Hb6Nu8rPrx58FNanEw3aFW+x3BxUE9HfA2BPBSmFoP89VPAtRfp2HxoMjWot4aKBtNGYv6I1N
 UanGn+wdQ+FeDAfDXY6+xEvEvNUEr+c=
X-Proofpoint-ORIG-GUID: PkzB2CgVGyGpTxcHyMVp2z0Fp9mtxcSO
X-Proofpoint-GUID: PkzB2CgVGyGpTxcHyMVp2z0Fp9mtxcSO
X-Authority-Analysis: v=2.4 cv=fp9J914f c=1 sm=1 tr=0 ts=6b2c0352 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=jV6hWrzWnG3n0aLDe54A:9 a=CjuIK1q_8ugA:10 a=w9IuGzZL_JzChWB9GSEA:9
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA2NyBTYWx0ZWRfXwBxqJfiCZt5H
 W8XaBnKypyio+CzloSMUk5v7Bko/8yskju7tZ1oqkzgUfBcCy+qWEoY/wA8hrOo2aSMc1EOL3J2
 EgRHxlhLMhim0/OLtsrbDpn25MhlwV1BWIWE3b+qiFj+jzEKV44vR7qZ4o0jQYE5udzMAX3itPe
 OI7f1iKXgmxmZjkdsqkiM8exIJN4H0DbcVc5EeqaUF0KAiUgo3EfM0OFKdOp7EM2PFu6GbgRld3
 h/gB4RahzAR5EL9i+HLQDyYHKePCZOKYZ26lSNuZOlc5QsmNfdRKJscaAB+n8QbCBQs6IGdKKrA
 oi1erj09XNHVB4k0w1UpsK37GugAILTgnwbNeK06gz5an1NYnUttxfRRppeZxgRqIQMM7Dzo+ZX
 fkWIsIR0I1u9wZRBaARFfYuNUIhEjJXh/wrVi3mT0T7/HVSDYWxFmniYpdwFKmN88SPDkXT7mXX
 mgwCOMrtTiXZFDEUb2Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230067
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_092227_908070_550A6B74 
X-CRM114-Status: GOOD (  25.68  )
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

--NieVKY1vO2kAtWpx
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Add support for an external XPCS, following the Intel stmmac glue
> driver.
>=20
> Resolve pcs-handle in the PCS initialization callback and create the
> XPCS with xpcs_create_fwnode(). Destroy it through the matching exit
> callback and return the phylink PCS from select_pcs().
>=20
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

just a nit inline, fixing it

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

Regards,
Lorenzo

> ---
>  .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 45 ++++++++++++++++=
++++++
>  1 file changed, 45 insertions(+)
>=20
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/dr=
ivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> index d24509a4b4d7..a5f0be3dbfd1 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> @@ -5,9 +5,11 @@
>  #include <linux/of.h>
>  #include <linux/of_net.h>
>  #include <linux/platform_device.h>
> +#include <linux/pcs/pcs-xpcs.h>
>  #include <linux/pm_domain.h>
>  #include <linux/phy.h>
>  #include <linux/phy/phy.h>
> +#include <linux/property.h>
> =20
>  #include "stmmac.h"
>  #include "stmmac_platform.h"
> @@ -869,6 +871,43 @@ static int ethqos_scmi_setup(struct qcom_ethqos *eth=
qos,
>  	return 0;
>  }
> =20
> +static int qcom_ethqos_pcs_init(struct stmmac_priv *priv)
> +{
> +	struct fwnode_handle *pcsnode;
> +	struct dw_xpcs *xpcs;
> +
> +	pcsnode =3D fwnode_find_reference(dev_fwnode(priv->device),
> +					"pcs-handle", 0);
> +	if (IS_ERR(pcsnode))
> +		return PTR_ERR(pcsnode);

I do not think we need the check above, right?

> +
> +	xpcs =3D xpcs_create_fwnode(pcsnode);
> +	fwnode_handle_put(pcsnode);
> +	if (IS_ERR(xpcs))
> +		return PTR_ERR(xpcs);
> +
> +	priv->hw->xpcs =3D xpcs;
> +	return 0;
> +}
> +
> +static void qcom_ethqos_pcs_exit(struct stmmac_priv *priv)
> +{
> +	if (!priv->hw->xpcs)
> +		return;
> +
> +	xpcs_destroy(priv->hw->xpcs);
> +	priv->hw->xpcs =3D NULL;
> +}
> +
> +static struct phylink_pcs *
> +qcom_ethqos_select_pcs(struct stmmac_priv *priv, phy_interface_t interfa=
ce)
> +{
> +	if (!priv->hw->xpcs)
> +		return NULL;
> +
> +	return xpcs_to_phylink_pcs(priv->hw->xpcs);
> +}
> +
>  static int qcom_ethqos_probe(struct platform_device *pdev)
>  {
>  	struct device_node *np =3D pdev->dev.of_node;
> @@ -956,6 +995,12 @@ static int qcom_ethqos_probe(struct platform_device =
*pdev)
>  	for (i =3D 1; i < plat_dat->tx_queues_to_use; i++)
>  		plat_dat->tx_queues_cfg[i].tbs_en =3D 1;
> =20
> +	if (fwnode_property_present(dev_fwnode(dev), "pcs-handle")) {
> +		plat_dat->pcs_init =3D qcom_ethqos_pcs_init;
> +		plat_dat->pcs_exit =3D qcom_ethqos_pcs_exit;
> +		plat_dat->select_pcs =3D qcom_ethqos_select_pcs;
> +	}
> +
>  	return devm_stmmac_pltfr_probe(pdev, plat_dat, &stmmac_res);
>  }
> =20
>=20
> --=20
> 2.34.1
>=20

--NieVKY1vO2kAtWpx
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaywDTwAKCRA6cBh0uS2t
rP77AP9m5gjsd9Z1z2W0WfmUDhPqXCq5+fuH+YoIHOhS91U0VgEA5wukiZzSiYxP
9icBzmIAGwFz6ZVjD0oHhwL8bGcDuw4=
=3//p
-----END PGP SIGNATURE-----

--NieVKY1vO2kAtWpx--

