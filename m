Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21A20606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 14:03:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WyZu1/N2;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NttTHDU6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jl16e6s3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=g4yWaryid5MU96LYq8tGmge3KRqffXr6Ay1u1uXCDGQ=; b=WyZu1/N2aqMiaY2Y1dDfGLfbMr
	c/VgVFmOthdEPJVhShto8Bt15s60SpaNb/ScY6ZGyp7hqWldOrEeSEkLGSTNMnCpPIKDf6wRe7fjY
	UvwsNqjfK94YDj6/Mg8xA2rHRPdjSHfOF4g4H7sxyQ8jsVhGKEADhZ7AnIF+EDM1ylvSt3fm814cf
	6KIBLSvPbXTZnHf4bTvLlh8tZCDTrH+Jl8b9IdJLQ9HDkaLC4Fix0BMjYHmxEae4muumki4srPLAb
	PC0RjuOie99+DxHZXLouRFMNTMPy9JYiYuy17NiG/rUKaJxx4WG/L2aPESkd7naAgQsB/xx9FxMIC
	P0CEOO5w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZJj-00000005tep-2yjp;
	Mon, 07 Dec 2026 14:03:47 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZJh-00000005te6-38iW
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 14:03:46 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7Ari9l3839691
	for <linux-arm-kernel@lists.infradead.org>; Mon, 7 Dec 2026 14:03:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=g4yWaryid5MU96LYq8tGmge3
	KRqffXr6Ay1u1uXCDGQ=; b=NttTHDU6xN+vaMHbgu1jrn6zg2uK+H+Q5QFSK1Eb
	wla81sFOYahTWnB3tRYBiGUC62eWuCg6rLKigs4veMDSRhThLoUrn0WJ/r/ClmkL
	4TdYA2qmPMKgLBuxOMT6CR+XrqNrHYkwRaYI77rgTR9+7iZBWQHxPO7jwH253gxZ
	JHJBpMJnqb2De5DFkrAUwbx0Is/8VYWsH4sNDMJ/G6rgGG7tXfJck5D6Fel8TliM
	EuwTmY9LdoqEMfGZS/uLoA4kBdvL06aRNtQEJ3ch/3EDwbT75TksV86wkQ5LtFpa
	j/on19doY/+ckYrDM0pIxjsax5doJg/CjNHL2eDXIlhyMg==
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com [74.125.224.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduew8nbd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 14:03:45 +0000 (GMT)
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-67be4f2f42eso5289723d50.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 06:03:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796652224; x=1797257024; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g4yWaryid5MU96LYq8tGmge3KRqffXr6Ay1u1uXCDGQ=;
        b=jl16e6s3P5XPf6zwSbaD8okTAT8h/DkwHT8kVm8KUhgBIYLqrDkUE1e+nsE4pl7nG3
         0T94LXbMhiLF0aHR1hUOlZloJWDGHtkhJxxLEyphY3nRb4hnZqVsi3hIoej1OobcXC3E
         cVxYIlZUtKxbw7mHDJF88uaFLaN7W4pCIp1BjU6p6xEw2FO9kVnaLu6eEDDzMoWvLuET
         PSgbMtlpeAGWVSb4J2S01R5N1xTtWeu4cxxDc1VO5vl1+dlRnVrROVkwsVp4a4+A/WiU
         Eb0m9OgWeyV3xWsIiiRwUNMih4rLloKb9j74PkubX7ON3CNKN0vdqTIlidk1POdC1niR
         IOsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652224; x=1797257024;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g4yWaryid5MU96LYq8tGmge3KRqffXr6Ay1u1uXCDGQ=;
        b=i9JLWMZWPERAUn1q23pR/lOh2WzFrtx7sc5iuD8V/NcfodMQlduUENhV1xFpQY8ovp
         yyxCZQapsseQ51vYlqYCPYdHdbX3IGACICFWN5Mewe/9Vpc/ZKF5Uq2Yyqj2f6mZrtZD
         5hv9Jr5k5rbhHUnc20QBvB73kxJoSl3UBG2wnTAzpk+RpO2tiCua/H2EFv/BEJMrytFH
         mSxCvDOevodTAwyRpXLJLWHNRjUhckME6FhwmyUChNALMpOclxvl+1m1XARmC5RTVHrB
         78/hTdRbAui04OC7gz5F2ZGStXbsWfLDu1qRC0BjKq3AqXGFnahxuSbePTJlWzrSUblU
         gGtg==
X-Forwarded-Encrypted: i=1; AL+hErEC33j7nkTIQtmlnGltxalJrJy82d9ftVxCJ+CLh4E+hDWu+3y17wXnLzCwDQ5HvZpPBDEjE9BWEfMs3t22jph8@lists.infradead.org
X-Gm-Message-State: AB4q+uEo+X1oa2iZMp9vvoCqyIaIO+SNdv8uBjfmyiqeIfXugiGC/nqx
	hPunbPpvwtcYMlPW7nLV1xXU6GOh7tHx3dyaMumHueUrEqxx0Pm4GXqxuG+F7SGy/vdmK03JUK6
	aoncHiruoAVBkINGY3oCCrHZQkzdXHRQfwNBxvOc4JQnFMxd6YzZxNa0alTLlLR7MimQA7f7G4A
	U2/Q==
X-Gm-Gg: AZFdTZdr655mSIWIKSdjD7FEB3e52f9Cmxi0MaeuHl7WF0M1g6++flVfgv6IGpaI8t2
	DgVmeUi2tcj8FFaOjhssVSHKpIqzxQDODqBiI0kW5LUHFYmrUlpqmqDfI/xEiP1Wvo/Y/zSeRdZ
	LLGWUpwzoUzbJbScDcmO9JIpFOr9FyENVflBgE9mhTS87ugI65Nd8zBEMAEwSdjWREdS3JQxUNz
	vY9NKCbEQqv07sKvIMoZWK/YfGLhANzpVdERwzItBmjH1/rp7PwQZz09BzY+d64sGhp4sF/K5P4
	k2Bo+dOiMFzxMJjBxmE5I3Rm+A41ceov5rPYIu+NB3nBaPKO0tsI0h8kPoPNnjdwJlJuWmeeVSR
	bVljGrbweDrVDZXPVdXRb3BIMaDI1EBao5pDV7ZmVVx+ll3mbRDGweyLRJJWZow==
X-Received: by 2002:a05:690e:4001:b0:67e:5eb:5ce1 with SMTP id 956f58d0204a3-67f72ca462bmr3456450d50.145.1796652223876;
        Mon, 07 Dec 2026 06:03:43 -0800 (PST)
X-Received: by 2002:a05:690e:4001:b0:67e:5eb:5ce1 with SMTP id 956f58d0204a3-67f72ca462bmr3456421d50.145.1796652223199;
        Mon, 07 Dec 2026 06:03:43 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a2f98sm416747595e9.9.2026.12.07.06.03.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:03:42 -0800 (PST)
Date: Mon, 7 Dec 2026 15:03:40 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Cc: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Suraj Jaiswal <quic_jsuraj@quicinc.com>,
        Serge Semin <fancer.lancer@gmail.com>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Subject: Re: [PATCH net 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
Message-ID: <axa8vGuT8jK6PY9o@lore-desk>
References: <20261207-safety_fix-v1-0-ff8edc23f44c@oss.qualcomm.com>
 <20261207-safety_fix-v1-1-ff8edc23f44c@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="65Vi43IGEoZUOZ/x"
Content-Disposition: inline
In-Reply-To: <20261207-safety_fix-v1-1-ff8edc23f44c@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0NSBTYWx0ZWRfX0QgU1z2OFcXt
 SzBA2L/Okvg1Cmd0kb/3f8nJWEohGlhQDJ3YKbWVlrABNzlQZBUJH27xm9adEu1wtwiWMi8dbQM
 p+qXj46cI9y1Ci4sZGlZkp0IlJlwHrMArMvyEa9IahRLneK8jxws/YdHwEVPYk1no+gTVHw2H0V
 5bYdifUvFLcpBdxTrYeeKS/NVsydD1fxMXUyWU+f/yg3MwNAd2Eoayn/TW1QM3VesTKB+FLSN6b
 aUVEAGao/ymlSZc2nBD7xoj6mnFFoKkxJDDeYNClhdJydjALlYoVRmXY7RYxBRLpEZB0IKrfCzK
 jr4JsMIxCx/EFgM9i+nlkEnsM339BrkW1sxy2DStEaeVn04XUak1rWhZTt3Nndt5AWTOgfAqLX6
 0b1/1JTct3kZVOKbTwnZ4qz3OHMJOykIaXitIPRIz59rIFUUtgY+3FbExozAmKXyM71I0T651hJ
 VDqWR+pz9h7x9zRbv0A==
X-Proofpoint-ORIG-GUID: qYfBXSmA1a3BTDv9Dl2sx2mbbDFMEGRJ
X-Proofpoint-GUID: qYfBXSmA1a3BTDv9Dl2sx2mbbDFMEGRJ
X-Authority-Analysis: v=2.4 cv=EYhd0/mC c=1 sm=1 tr=0 ts=6b16bcc1 cx=c_pps
 a=VEzVgl358Dq0xwHDEbsOzA==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=NBAs2Bx4kJm7rhc7XBAA:9 a=CjuIK1q_8ugA:10 a=X3RxwKm03zLQAAoOXFkA:9
 a=uujmmnXaIg8lM0-o0HFK:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0NSBTYWx0ZWRfX61mQIavFvY3L
 VdAABT8+IWzj75oSBIZP0vugMcI0jlbsbU3RxZVPX3lTh9tAUmD5/zfRf3px1gj3pk2WaZ7v1So
 rjN1WfAsr1Gw5uVTRc/C8P0+8uI7nbw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 priorityscore=1501 adultscore=0 impostorscore=0
 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070045
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_060345_811977_EE58D8F7 
X-CRM114-Status: GOOD (  28.87  )
X-Spam-Score: -1.5 (-)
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

--65Vi43IGEoZUOZ/x
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> After a functional safety error (TXUES), stmmac_reset_subtask() performs
> dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts down
> the SerDes. When dev_open() calls stmmac_reset() shortly after
> serdes_powerup(), the external PHY has not yet recovered its CDR lock,
> so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.
>=20
> Register a fix_soc_reset hook that enables SGMII TX-to-RX loopback
> before each DMA reset, providing an internal clock reference independent
> of the external PHY. The loopback is cleared by ethqos_fix_mac_speed()
> on subsequent link-up.
>=20
> Fixes: 5c2215167d12 ("net: stmmac: Add driver support for common safety I=
RQ")
> Co-developed-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
> Signed-off-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
> Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
> ---
>  .../net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c | 21 +++++++++++++++=
++++++
>  1 file changed, 21 insertions(+)
>=20
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/dr=
ivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> index d24509a4b4d7..e1c8451d5371 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> @@ -632,6 +632,25 @@ static void ethqos_fix_mac_speed_sgmii(void *bsp_pri=
v,
>  	ethqos_pcs_set_inband(ethqos, interface =3D=3D PHY_INTERFACE_MODE_SGMII=
);
>  }
> =20
> +/* QCOM GMAC4 DMA soft reset requires an internal clock reference (SGMII
> + * TX-to-RX loopback) when the external PHY clock is unavailable (e.g. a=
fter
> + * a safety error brings the link down). Without this loopback, the DMA
> + * reset bit never auto-clears and the reset times out.
> + */
> +static int qcom_ethqos_dma_reset(struct stmmac_priv *priv)
> +{
> +	struct plat_stmmacenet_data *plat =3D priv->plat;
> +	struct qcom_ethqos *ethqos =3D plat->bsp_priv;
> +
> +	qcom_ethqos_set_sgmii_loopback(ethqos, true);

should we disable sgmii_loopback at the end of this routine?
qcom_ethqos_set_sgmii_loopback() is disabled just in ethqos_mac_finish_serd=
es()
but any failure between fix_soc_reset() and mac_finish() leaves it enabled.

> +	ethqos_set_func_clk_en(ethqos);
> +
> +	if (priv->hw->dma->reset)
> +		return priv->hw->dma->reset(priv->ioaddr);
> +
> +	return -EINVAL;
> +}
> +
>  static int qcom_ethqos_serdes_powerup(struct net_device *ndev, void *pri=
v)
>  {
>  	struct qcom_ethqos *ethqos =3D priv;
> @@ -951,6 +970,8 @@ static int qcom_ethqos_probe(struct platform_device *=
pdev)
>  		plat_dat->serdes_powerup =3D qcom_ethqos_serdes_powerup;
>  		plat_dat->serdes_powerdown  =3D qcom_ethqos_serdes_powerdown;
>  	}
> +	if (plat_dat->core_type =3D=3D DWMAC_CORE_GMAC4)

I think it is always true, core_type is set to DWMAC_CORE_GMAC4 few lines
above, right?

Regards,
Lorenzo

> +		plat_dat->fix_soc_reset =3D qcom_ethqos_dma_reset;
> =20
>  	/* Enable TSO on queue0 and enable TBS on rest of the queues */
>  	for (i =3D 1; i < plat_dat->tx_queues_to_use; i++)
>=20
> --=20
> 2.34.1
>=20
>=20

--65Vi43IGEoZUOZ/x
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxa8vAAKCRA6cBh0uS2t
rJ1PAP48m4524TqK+yYsBmoO9u/GH99IfVfrt+0UmxmJgGj3jwEAjOoSDN0qwvhJ
JWlRuBmOzmH6u+j4Su0GzM42xI3oNgY=
=t/Nv
-----END PGP SIGNATURE-----

--65Vi43IGEoZUOZ/x--

