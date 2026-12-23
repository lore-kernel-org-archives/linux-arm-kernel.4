Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F494606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 17:26:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Fv1ZhQWn;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i1TQj8jD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YLwJ+PCD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oDeibHHXV/taU+36E3mDOduZANHvmozwCJx5RdhyWbc=; b=Fv1ZhQWnhGID3szkookxY08QLw
	TRiDV1u0mZTAGStmLoR7ojr9/yz+d92lN+JX45ed8EcUfPIyfreMCL+ZM7UtElfIOsmL+rxtDUBx9
	LX07kxW9BgvCV+/FeGOnpyxORK4J5jDHosQzW3PvT3kGVOB3Cssev4+7ShQFOprzKrvx2HJj46a3e
	BHzpSyHlmGIkfwoWztTQJucDmTm1kVVI2iErTXnO9seIn06ljm5k/nXTWPG9eiq8z9tDiYsY+GfGb
	npyREHDfubZI1e00CsO1PLpXcsH6YeJUGFuln33CLxSjYCFMoGLWuwHq/iyh8uVJr96iyQvNEb97z
	Hult7WnA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgQ6d-0000000DuMe-10t5;
	Wed, 23 Dec 2026 17:26:27 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgQ6S-0000000DuKj-05gr
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 17:26:17 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNFpPZS511919
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 17:26:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=oDeibHHXV/taU+36E3mDOduZ
	ANHvmozwCJx5RdhyWbc=; b=i1TQj8jDH2omGTZm+z0iK+zykImZtCfNdjKvdlHW
	MESDfZpeDfFde1PACwLY99v0/Yr1/dqZmKTES1Up+ccexIa1d9P7dCpJyPxIbsEj
	vORDmmYNvi5bXSq82eJWkJi1VyAXxQewy/ob7nXfHrHXixjuAvpVLxBe8uLIXe8F
	rhxT+p3oPzmXNEClXLGmILjI3KFcfmwpJ5ut2gqimlgb71694qMFGKceuTsgCyNw
	Yc7sLa5WsATbfbOP2jldkkwT8l7XBt5QMjkQz7q8m4j/ZGZQzcKOdXnRBftUqbsl
	WZ2XHVhf6055zQTt8HTLPB1XchQYxotVxVE19fWeqhWz5Q==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr3jp387v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 17:26:14 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94e09c4d687so306621885a.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 09:26:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798046774; x=1798651574; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oDeibHHXV/taU+36E3mDOduZANHvmozwCJx5RdhyWbc=;
        b=YLwJ+PCD/Gg240QYreHjwADgLp7Yy5L36e0+s75q2w210TlK2917SWb9PKVTm/Afua
         eC/kYBU9Vxbuy3cfCuiTBl9NfeCgBm8Oko1pxC8ynr4KiE+0saamfwXXjK1n6Ca227z/
         xTh3pIwLWJC6lvhp+piRKm3MB7tLZynZvlYgZYW2S+SsSwX5a764CDuMn8VJC3FTs7Xy
         3iRHghq9bxShFyUnIMr845A2N9WkYXZdWjkqBD+1gciCCw62b+f13CsT+HUaaD4xsrcA
         ABJ6qfw6x8UCTBsu1DJdTqe5Np0SwaUx5MqO7RYTVl6VSw5oRhy1aStUojoAlb65WwpV
         Xs6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798046774; x=1798651574;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oDeibHHXV/taU+36E3mDOduZANHvmozwCJx5RdhyWbc=;
        b=tp2PY2Ys6ErXFD516nBC9ftE+8dBToG83+1d1vVr7Sx1dRXI32386ypLR0Q2sjuFPG
         kBtwbxNvEimJIhIcs+YqNHDQBIvNu5EgJWIxgHC09hDJFm3z+yPWJwnpevzhYSxm/4O7
         6+HBV6Etjzfnkf4x9pX/Z5xFIBcgA0E5f3lxZcvfihEfHtuT2ta7857uZ8GDSeeY0zTt
         4aBAdXv7/DeyzDohaXBJp3f0O8Gy5KhFO5ySJUGgfGA1Y7DqRnaJxR5P+U6BBpZniu6p
         G9AY4WfPcdVEiWEhuw3aSuXBB3s1+o0ZnSYRkoMBJ99kOcHWJL+PWcGig4X+bksiSk+z
         UuvA==
X-Forwarded-Encrypted: i=1; AL+hErHZ77xHJ7X+JDjZOfzfNsBoieTes6mb8CCn5gb5ndfcloa9VpvDpHFC1GNxgp+Ckxa6Zi4zeBkOHK/yyNr6DvJ5@lists.infradead.org
X-Gm-Message-State: AB4q+uE/Kk70o+3jYfzuGBdheCEZOOIK10IPuepcbfsWBVqXb30oCbpF
	FWJtugXXZVEhgwkGwvSWyuH0tH2gcuEQrPPum2pCbiuUhI4SeIeLAEzTiiapAHckS74WGtlZr14
	vw0VKq6TwhemWzyjjuR7j5sy9NADdrWeW2YsZ72Uusb2F2bQZWXyKGn4ACtjUMaM2VLnneFsZGQ
	VmjQ==
X-Gm-Gg: AZFdTZflWkD5t9rJHWENZHeRxb+p5b6uVjvvsHsptEbjmgfBTuK3BtkvxBmJh9Sh5aJ
	eeVNh4uKfzQy1b6a2hJ2Tg6sxYmoNSqdtA4XjkmiN3nC2+IIx+KI0vboGVBtC8TVhlT3KxK9iBz
	9tDIeKDsPR1PlVTLelWpZlTPV4no9QYjnsQgyA4rlRZqQ5p+bwYDLCh1F8VhDRbLwD5FRQLb89Y
	um3/+2Rl2uiL3POjuDn5vYFRtGl1JAdHX6aCEiMLl6BXV2Fk1uKiQZrjHIJFQwov5i/nqfuIisI
	sHbdKzm/+PnO2xf48MYxSNqhOPIfBEm6o5iHWWlRdqB+rTReaX/kDJ1wNnO7UPoYaGGux9OcCID
	FSNhlVoKc1V5coaAx2lo9HoAAww9Ia4AD5yEar7nTjplvKfG49QCF7T/LEdkY0Fpd++bntF3c5x
	M=
X-Received: by 2002:a05:620a:3f97:b0:94b:4841:66c4 with SMTP id af79cd13be357-95629a30f06mr1128063085a.11.1798046774116;
        Wed, 23 Dec 2026 09:26:14 -0800 (PST)
X-Received: by 2002:a05:620a:3f97:b0:94b:4841:66c4 with SMTP id af79cd13be357-95629a30f06mr1128056685a.11.1798046773545;
        Wed, 23 Dec 2026 09:26:13 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a5c3sm422246f8f.3.2026.12.23.09.26.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:26:12 -0800 (PST)
Date: Wed, 23 Dec 2026 18:26:12 +0100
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
Subject: Re: [PATCH RFC net-next v2 10/11] net: stmmac: qcom-ethqos: Select
 SGMII loopback through match data
Message-ID: <aywENLUN3RHplx-V@lore-desk>
References: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
 <20261222-qcom_xpcs_nord_emac-v2-10-8c0578d96f8a@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="AnQsy1u6z7XE8Yzm"
Content-Disposition: inline
In-Reply-To: <20261222-qcom_xpcs_nord_emac-v2-10-8c0578d96f8a@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=X5bHu2Te c=1 sm=1 tr=0 ts=6b2c0436 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=TdbIROT6VkbxzaNTYCEA:9 a=CjuIK1q_8ugA:10 a=u95c8BTIuMmpn3_AzfIA:9
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: 3Of8s-widZLWw1ksDkXXDM45dNuJJ-fb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA2NyBTYWx0ZWRfX7xT4nOPOfrVY
 Ze1XtSoFpChpDrFOea33XmLMZCltKbeGTu+ErtqjYv/BSKmHBOjtflyIYBrxHUfKHPCLTKNWKWb
 h5NmSd2mUWt6Hs0mOeubX9esNnGV1Z0=
X-Proofpoint-ORIG-GUID: 3Of8s-widZLWw1ksDkXXDM45dNuJJ-fb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA2NyBTYWx0ZWRfX0AWSLDiqcl7a
 nPj7rj0BzJEG0HTXAbgqglCdvEA8SaewXoRixTHWwDEo5bFobh0VChAaYXKUyOV7pLqboqGe2Zr
 L05WgE4xXkaJY+bVkpdC1PDP2M1q9qqla2Y7r3h4LoxtOIOTca1QWBsweuMJ3nxLj4nRVtQy1TB
 FRVZG+wNV9aTFq2NJt7HX15QY11MXTl5ZQA1vZ0wR8PlqvKnIpk3eqMFxYyH7QMTEoerHO/ftmW
 UR0bYZ1SkxlunJ8hXq4oQ2dES+j4OnyEolK5crZIjM3b59dOXwlUVo4rvvaRmFfDP/LaBHoXRON
 BJu5sBoodCTiUlhH0xCUcu+rXG+VU5mya4O599DHd0dGwYQiwyXhIGPD/Xm+DSKwmWJmMdup8Fi
 szg17wBxBhdZQVfWEb6X5PD+6iCRMJxpbTf/Uojr2InZb9uoLcgxD4BVA5HzZ0LW+kx3VLboffw
 BUHii2wYnRzZIKqxGnw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 lowpriorityscore=0 impostorscore=0 malwarescore=0 bulkscore=0 spamscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230067
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_092616_201499_601C8E46 
X-CRM114-Status: GOOD (  28.95  )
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

--AnQsy1u6z7XE8Yzm
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Replace needs_sgmii_loopback with a match-data callback. Point the two
> existing v4 users at the current SGMII implementation, preserving the
> same SGMII and 2500BASE-X filtering and call order.
>=20
> This lets integrations select a different wrapper register while keeping
> the clock and reset paths free of compatible checks.
>=20
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

> ---
>  .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 22 ++++++++++++----=
------
>  1 file changed, 12 insertions(+), 10 deletions(-)
>=20
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/dr=
ivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> index a5f0be3dbfd1..8ae1fe3beffd 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> @@ -99,7 +99,7 @@ struct ethqos_emac_driver_data {
>  	u8 dma_addr_width;
>  	const char *link_clk_name;
>  	struct dwmac4_addrs dwmac4_addrs;
> -	bool needs_sgmii_loopback;
> +	void (*set_sgmii_loopback)(struct qcom_ethqos *ethqos, bool enable);
>  	/* Fixed PTP reference clock rate, used on SCMI platforms where
>  	 * firmware does not implement the clock protocol allowing linux to
>  	 * query it.
> @@ -197,9 +197,8 @@ static int ethqos_set_clk_tx_rate(void *bsp_priv, str=
uct clk *clk_tx_i,
>  static void
>  qcom_ethqos_set_sgmii_loopback(struct qcom_ethqos *ethqos, bool enable)
>  {
> -	if (!ethqos->data->needs_sgmii_loopback ||
> -	    (ethqos->phy_mode !=3D PHY_INTERFACE_MODE_2500BASEX &&
> -	     ethqos->phy_mode !=3D PHY_INTERFACE_MODE_SGMII))
> +	if (ethqos->phy_mode !=3D PHY_INTERFACE_MODE_2500BASEX &&
> +	    ethqos->phy_mode !=3D PHY_INTERFACE_MODE_SGMII)
>  		return;
> =20
>  	rgmii_updatel(ethqos,
> @@ -300,7 +299,7 @@ static const struct ethqos_emac_driver_data emac_v4_0=
_0_data =3D {
>  	.rgmii_config_loopback_en =3D false,
>  	.has_emac_ge_3 =3D true,
>  	.link_clk_name =3D "phyaux",
> -	.needs_sgmii_loopback =3D true,
> +	.set_sgmii_loopback =3D qcom_ethqos_set_sgmii_loopback,
>  	.dma_addr_width =3D 36,
>  	.dwmac4_addrs =3D {
>  		.dma_chan =3D 0x00008100,
> @@ -323,9 +322,9 @@ static const struct ethqos_emac_driver_data emac_v4_0=
_0_data =3D {
> =20
>  static const struct ethqos_emac_driver_data emac_v4_0_0_scmi_data =3D {
>  	.has_emac_ge_3 =3D true,
> -	.needs_sgmii_loopback =3D true,
>  	.dma_addr_width =3D 36,
>  	.ptp_clk_rate =3D 230400000,
> +	.set_sgmii_loopback =3D qcom_ethqos_set_sgmii_loopback,
>  	.dwmac4_addrs =3D {
>  		.dma_chan =3D 0x00008100,
>  		.dma_chan_offset =3D 0x1000,
> @@ -677,11 +676,12 @@ static int ethqos_mac_finish_serdes(struct net_devi=
ce *ndev, void *priv,
>  	struct qcom_ethqos *ethqos =3D priv;
>  	int ret =3D 0;
> =20
> -	qcom_ethqos_set_sgmii_loopback(ethqos, false);
> +	if (ethqos->data->set_sgmii_loopback)
> +		ethqos->data->set_sgmii_loopback(ethqos, false);
> =20
>  	/* The interface mode is only known once phylink has resolved it and
>  	 * may change at runtime, so keep it in sync for later
> -	 * serdes_powerup() and qcom_ethqos_set_sgmii_loopback() calls.
> +	 * serdes_powerup() and set_sgmii_loopback() calls.
>  	 */
>  	ethqos->phy_mode =3D interface;
> =20
> @@ -710,7 +710,8 @@ static int ethqos_clks_config(void *priv, bool enable=
d)
>  		 * cycled. The actual configuration will be adjusted once
>  		 * ethqos' fix_mac_speed() method is invoked.
>  		 */
> -		qcom_ethqos_set_sgmii_loopback(ethqos, true);
> +		if (ethqos->data->set_sgmii_loopback)
> +			ethqos->data->set_sgmii_loopback(ethqos, true);
>  		ethqos_set_func_clk_en(ethqos);
>  	} else {
>  		clk_disable_unprepare(ethqos->link_clk);
> @@ -769,7 +770,8 @@ static int ethqos_hlos_setup(struct qcom_ethqos *ethq=
os,
>  		return ret;
> =20
>  	ethqos_set_clk_tx_rate(ethqos, NULL, plat_dat->phy_interface, SPEED_100=
0);
> -	qcom_ethqos_set_sgmii_loopback(ethqos, true);
> +	if (ethqos->data->set_sgmii_loopback)
> +		ethqos->data->set_sgmii_loopback(ethqos, true);
>  	ethqos_set_func_clk_en(ethqos);
> =20
>  	switch (ethqos->phy_mode) {
>=20
> --=20
> 2.34.1
>=20

--AnQsy1u6z7XE8Yzm
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaywENAAKCRA6cBh0uS2t
rM6sAP4uL2G09vHSS5tZXsDcNqgld4ITvZRAPT7ddbDUJ6WlhQD7BAN6tdz7Y6lG
k4fzXXqqX+YICFcozikbPL0egtcIlAM=
=NV2M
-----END PGP SIGNATURE-----

--AnQsy1u6z7XE8Yzm--

