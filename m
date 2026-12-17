Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 910F9606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 17:06:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y9tvarh9;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bsD+Zilb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ub3N+8cf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wMWZUwN5KSabE2Wj2TtbWtaq4xNHuu2XdCFOSu0j9TA=; b=y9tvarh9+gWfS4f1LuzltljWnv
	OR62O+eZsMK+GUk02l+TOrBRg8xouYsk4lYgZOTd24v4/eCBw0eJ7cgZABoXR8iXQdGeqTNEEiheD
	NiVdX3RdeLvkV1CBk7bPMl8JTAG76xtzoJ2PMCMqjwIW9C4TwEhbak5wJ5HuONls/BEbKTqSjbX0y
	ziPPgK12cZ4AMhmt9KRkFXmitrSdrA4D81rhICDjNfDa4Nw16WzgSNwIooD4q3W1IGABerJT+vw63
	1FrAiIdyP3DHjQUfEbq+yWpHkS4se51B7f+PV/ucex77hEcRvtoMrdzqUVtGpI6RuxP9tAy9G4HqQ
	emN74vjg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEw0-0000000HUqE-22Gs;
	Thu, 17 Dec 2026 17:06:28 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEvt-0000000HUp2-3zre
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 17:06:23 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFcc77960029
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 17:06:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=wMWZUwN5KSabE2Wj2TtbWtaq
	4xNHuu2XdCFOSu0j9TA=; b=bsD+ZilbNoGInsd4spTXGh1dgovK2Y+vzMmyt1j8
	xudy7iA/G4IFddqJPkXPOKYLA1oxVsqOZ3xQ35+7qOsEH93Ed5ZEEbuUSEelmbWN
	TKmFdDCuQ4wkG52RdwYESBroBSzGioDTS3FyawCGt+aJc/M2nqpzxC5qJ1S2R0Rq
	T8IdHse12x0wR+UyjjpWyn8Ev+K0NTOzexNODnK+XK7kyEafE+ZlvPFvwzWuWp1a
	H1h8yXqngbYP35YMSEJsDrkm+8aAw2NVVVmW1UUUX39/YlklBIrXS8kB6fm5z28b
	OkUpCVK58tv9K4Sce61k84QPdu6osOFN2MLVIwnWVEnuCg==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdunsjq5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 17:06:21 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9a137c61bccso144783241.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 09:06:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797527180; x=1798131980; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wMWZUwN5KSabE2Wj2TtbWtaq4xNHuu2XdCFOSu0j9TA=;
        b=Ub3N+8cfFLGORgKj1Lbn6hU+KYSgHcgba9CG2UCc+Z9qIhJKYEF1iuLS6KHUuUGBsy
         E4U8LdWq8j6xQCX3IuFkn+TkJlusX/JV8PFBpYLfT55QImP4FVvBhTYDeWE7q+/2tK+j
         vl72MUeE+3GaJVOlZjkV8wdFsf9nYTD0d4LUrG34rqgykZPJ4el7gyCpZxhL28F/Nj4y
         dNBA8WVieM8+e3VLQIdAU34hg1TJOnLhuWHUOfTclySvt0zs5iSa/3Il1oH1BKywTMlT
         3JTdNp5ytcUBFkHdJKAHENqMcwWmt1v5wPxYktgWTX+fi2EPx1yC3OhGlZ+cV5LTJ8HM
         hiXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527180; x=1798131980;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wMWZUwN5KSabE2Wj2TtbWtaq4xNHuu2XdCFOSu0j9TA=;
        b=nThedqFwarlB4ZP+mBfRD80UyxjIOVN29Xv1bU93zvDQ5WMuhP+ctmZrJohm7VjAjW
         1vmFai4mXyJiGIU7hkeYQX9956J99YwNTuR0fj9eoxKQQbA9SVhTCbI1ebiMQSA9zWuN
         NjB44vEjckIjbNDfy6zD8/P6N33G6toVXb94rGp1tMm1f3KG3kuMT4VpFjLRCUMaHRDD
         2Y0gp87bPvSIopTO/OysHfuh8r/ugVQoQ94KlG409PZhtPecrgcxkZTy1DonXbqtJhGi
         ZCIiLl+q6z/Vrd61wKZ6BbGv1iVMfbECc9ewro5ctZY3BDZINbqZEafzymk0OE3l3FUl
         oknQ==
X-Forwarded-Encrypted: i=1; AL+hErHGhT4BmMy2CTjQpdFu01rv04ffpz2P6+Kvz24I4dm4cjUPIia+L5dVizPs6kJDsvIMHMSyXY67EV69uIcL7Fps@lists.infradead.org
X-Gm-Message-State: AB4q+uHZJiJMzCDdZa3U0sZ/AVy84dTYNODKCgQYdavXMS3+4UiWPxz6
	1y3+lFahPkLdHD3fn6+MvChHTQELqe1Z+jzLLlY5IPFmMnsMJDXtIK4q60q2kG7fs4SiUAdcaGT
	BMusizgLj9FHD/ig4Dz5cTtcIlu6/iphr6hF9SW52vuke0YmZglbx90rWYBAdkz1+DrT8RsifeL
	AC7Q==
X-Gm-Gg: AZFdTZeZy0sIIV+s7fK72PI7Kgt7/CpKeKxGSM5K2PMo4J5lEM2tYFd0QT81LBiWa2G
	jIkRFJV1EDdBzI5P3mppfIR4ZOZnrsAAJJ7lg4Su56G2Hb5Fr1LsdLb35c4yNtRmqdtHwU3teEW
	TNjzM6YzXxakrgTeTIp1oUcEOLLzFng+D0w9uai4xJEG0VwPcR5GW9uCCPd+Dn8/BjF94fWBRRa
	WscmauyUmXQJghjmnv/jZUwi5eITVgFRgMWLItonaSZdCOSsJHl0mGq6WfrzmgXK3ehCJzGRmg3
	2MzH1iW9clgnIlsmBVxQegkYLJYTNU7stXa3JKvEDP/UGgnu7UQyNVBKykObU8D3/3NpH0OC3Ug
	4/e04s1nzu3xOFgiBgUhG76GMiHfATHqrpyQ+EOxei5TllntUxiaR14LQAP0Av+5AIPHqb4B4pv
	s=
X-Received: by 2002:a05:6122:1c84:b0:5f0:3c86:b786 with SMTP id 71dfb90a1353d-5f1bfbad099mr1312523e0c.20.1797527179940;
        Thu, 17 Dec 2026 09:06:19 -0800 (PST)
X-Received: by 2002:a05:6122:1c84:b0:5f0:3c86:b786 with SMTP id 71dfb90a1353d-5f1bfbad099mr1312432e0c.20.1797527179226;
        Thu, 17 Dec 2026 09:06:19 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7fdsm13952914f8f.30.2026.12.17.09.06.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:06:18 -0800 (PST)
Date: Thu, 17 Dec 2026 18:06:17 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: James Clark <jjc@jclark.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Furong Xu <0x1207@gmail.com>, Serge Semin <fancer.lancer@gmail.com>,
        Jacob Keller <jacob.e.keller@intel.com>,
        Jose Abreu <Jose.Abreu@synopsys.com>, netdev@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net v2 2/2] net: stmmac: xgmac: fix disabling flexible
 PPS outputs 1-3 before core 3.20
Message-ID: <ayQWiUW7je1ig_j6@lore-qca>
References: <20261217120421.1533890-1-jjc@jclark.com>
 <20261217120421.1533890-3-jjc@jclark.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="LgUXQ6kSrin/sNC6"
Content-Disposition: inline
In-Reply-To: <20261217120421.1533890-3-jjc@jclark.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2OCBTYWx0ZWRfX9YjWWpWiH3xd
 xs6vjFwFtD7NOiAP5TDR7ILgVR8PrgDGid5mTInWmBixaBcdlLuzpbgwVCKYpU3PRLUsl+x02O+
 IIfPYLyIp9tMFBrjecTEAITtmYk4P/A=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2OCBTYWx0ZWRfXzhOcHsndphyB
 avTZaXJdBFt4d1i+hr4a9boJ8Xaww7x4YzNJMo/5r/Tl1P4nzJUSfgBXmMoDP6unExAMQiTVVye
 NS5Ya+7+yBIJqu2yVG22VPsHzD9J14qF/eJCk3B1ealyigjLKQuJgHCX2B5+as1TXJEKQEzycyp
 YKQcGCOTnzoCvT2TMppLS2KVYCqzpiNr8l6JIyr0ULU+EG4OEQs0EIk6Ofj3XlEBysA49jmMmn4
 4yBa2LvC5v1ZGmy0ja6oUqA2B8dzB+0hJpPRSYw5qq9GmY+myqFE6GH/dXg/H+mwT+GeXKcZ5s+
 UP10WUQ6wY3LM5K6yce9SoQlHMEQFKPJFjjppzOPqcmtKzVIXOyi9EehKfUl5iELN2/7+v7ntZs
 YnKL+V55x/LHZqkTdVIIcDCyVziX5FFEpfbgPDFxjNaSN6RMJIgUSC8dZil38ja67WCQBvLL3xF
 wcvJx0cELKvae9zXNLw==
X-Proofpoint-GUID: GbMxwF9LWRTVgm_EmXnx2-jT_Qt1uZMz
X-Proofpoint-ORIG-GUID: GbMxwF9LWRTVgm_EmXnx2-jT_Qt1uZMz
X-Authority-Analysis: v=2.4 cv=Aq97T+9P c=1 sm=1 tr=0 ts=6b24168d cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=idZxcIp9AAAA:8
 a=EUspDBNiAAAA:8 a=G9iHWPJaKgzlnZ1UemQA:9 a=CjuIK1q_8ugA:10
 a=XV03nZDeEsHoC14SaxwA:9 a=TD8TdBvy0hsOASGTdmB-:22 a=NzLqzEvlDKEySyxblcRP:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170068
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_090622_018818_EE25A5B6 
X-CRM114-Status: GOOD (  29.99  )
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

--LgUXQ6kSrin/sNC6
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> On XGMAC cores before 3.20, disabling PPS outputs 1-3 with
> PTP_PEROUT_REQUEST after a MAC reset returns success, but the output
> keeps generating 1 PPS. This was found in the netdev Sashiko review of
> the enable-path fix and reproduced on a Terasic DE25-Nano (Agilex 5,
> XGMAC core 3.10), where PPS output 1 is the periodic output on JP1
> pin 6.
>=20
> In MAC_PPS_CONTROL on XGMAC cores before 3.20, PPSEN0 switches all PPS
> outputs between fixed and flexible mode, and PPSEN1-3 are read-only 0.
> While PPSEN0 is clear, every output carries the fixed mode signal set
> by PPSCTRL0 (1 PPS after reset). PPSEN0 remains clear after a MAC reset
> until an output is started. Since commit 95eaf3cd0a90 ("net: stmmac:
> dwxgmac: Add Flexible PPS support"), the disable path has written the
> stop command without setting PPSEN0 for outputs 1-3, so those outputs
> stay in fixed mode.
>=20
> Run the PPSEN0 check before the disable branch. On XGMAC cores before
> 3.20, disabling outputs 1-3 while PPSEN0 is clear then clears output
> 0's field and sets PPSEN0, stopping the fixed 1 PPS on all outputs.
>=20
> Tested on the DE25-Nano: disabling output 1 after a MAC reset now stops
> the 1 PPS instead of leaving it running.
>=20
> Fixes: 95eaf3cd0a90 ("net: stmmac: dwxgmac: Add Flexible PPS support")
> Signed-off-by: James Clark <jjc@jclark.com>

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

> ---
> Changes in v2:
> - New patch, fixing the disable path for outputs 1-3 (Sashiko)
>=20
>  .../ethernet/stmicro/stmmac/dwxgmac2_core.c   | 21 +++++++++----------
>  1 file changed, 10 insertions(+), 11 deletions(-)
>=20
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/driver=
s/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> index 49c9cd44aaab..828abe001680 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> @@ -1170,16 +1170,6 @@ static int __dwxgmac2_flex_pps_config(void __iomem=
 *ioaddr, int index,
> =20
>  	val &=3D ~XGMAC_PPSx_MASK(index);
> =20
> -	if (!enable) {
> -		val |=3D XGMAC_PPSCMDx(index, XGMAC_PPSCMD_STOP);
> -		val |=3D XGMAC_PPSENx(index);
> -		writel(val, ioaddr + XGMAC_PPS_CONTROL);
> -		return 0;
> -	}
> -
> -	val |=3D XGMAC_PPSCMDx(index, XGMAC_PPSCMD_START);
> -	val |=3D XGMAC_TRGTMODSELx(index, XGMAC_PPSCMD_START);
> -
>  	/* XGMAC Core has 4 PPS outputs at most.
>  	 *
>  	 * Prior XGMAC Core 3.20, only PPSEN0 is writable: PPSEN{1,2,3} are
> @@ -1199,6 +1189,15 @@ static int __dwxgmac2_flex_pps_config(void __iomem=
 *ioaddr, int index,
>  		val |=3D XGMAC_PPSENx(0);
>  	}
> =20
> +	if (!enable) {
> +		val |=3D XGMAC_PPSCMDx(index, XGMAC_PPSCMD_STOP);
> +		writel(val, ioaddr + XGMAC_PPS_CONTROL);
> +		return 0;
> +	}
> +
> +	val |=3D XGMAC_PPSCMDx(index, XGMAC_PPSCMD_START);
> +	val |=3D XGMAC_TRGTMODSELx(index, XGMAC_PPSCMD_START);
> +
>  	writel(cfg->start.tv_sec, ioaddr + XGMAC_PPSx_TARGET_TIME_SEC(index));
> =20
>  	if (!(systime_flags & PTP_TCR_TSCTRLSSR))
> @@ -1237,7 +1236,7 @@ static int dwxgmac2_flex_pps_config(struct stmmac_p=
riv *priv,
>  }
> =20
>  /* Whether PPSEN0 switches every PPS output on XLGMAC is not known, so l=
eave
> - * it unchanged when starting outputs 1-3.
> + * it unchanged when starting or stopping outputs 1-3.
>   */
>  static int dwxlgmac2_flex_pps_config(struct stmmac_priv *priv,
>  				     void __iomem *ioaddr, int index,
> --=20
> 2.56.1
>=20

--LgUXQ6kSrin/sNC6
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayQWiQAKCRA6cBh0uS2t
rAtMAQCv8lXA8211//I4H87QCuz8XZ3Do6fMHvpvmYGhy1RATQD/UxEPnAfzqaHt
8EQzFFc+a7DLJgdkadtnqRoiuFQ3Zw0=
=odmG
-----END PGP SIGNATURE-----

--LgUXQ6kSrin/sNC6--

