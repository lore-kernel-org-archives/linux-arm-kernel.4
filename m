Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFEAF606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 21:27:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PY09lSCW;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fezcwQ0m;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ikDbNQyY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=szcUx3lQABKCGRnaORYqWhd0krJDLRVfYhRx+As3wjw=; b=PY09lSCWNzIe7m0/DK0iifYSV/
	2KqPaKGFJMnhgL/B7rStdV+OBrELis1eL/1A7KPEm+JGlsV7ybp8wpM7NAQkdSwflvMcJd3AmainP
	PoIiFj6J+gMe3eHcZENhCzYShpwOTdVe/Tzmnhcr0Yqy0kesSWPlfbluFFmJJ8Dmi5Wv/fZRcZFhw
	rrS0EuuqIxUgwbemoY1UHn6WQ11euQuGE5tbYBAjw1plwCu5m5rX9f2rzArhOlDm3ILH7KKMXXQgE
	Xdh8JXhxlj153zPp2oEvkD6UmZJ9eNU8xNWB6RYAsfbaS4oPyqXjDUXtfYtJwPSMtEiyPllyyNQtE
	76KsqnPQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYrqu-0000000CpKW-03F8;
	Wed, 02 Dec 2026 21:27:00 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYrqr-0000000CpK0-0z4H
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 21:26:58 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2LGbVb1424957
	for <linux-arm-kernel@lists.infradead.org>; Wed, 2 Dec 2026 21:26:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=szcUx3lQABKCGRnaORYqWhd0
	krJDLRVfYhRx+As3wjw=; b=fezcwQ0mqnZgWvaco5DoEM0itxkEqsD8SeiaqGfd
	vqsuyXxxF9jYM+uHCJ47H9a6uvE8rZ/BLHpTEU/vQ8lIcMlQ+6OVRaNISZfdFG5G
	V+bUUAGgC2/ydfplFY3T8vH32P9RMx5eycCjxKUuntFv/yTeEi5gBekb+XkIcc6i
	KyxT8qFitolvI4z66Qrm+HhovbmKkWVcp/URLIRgTEeeNd9j6peNroeJ4SWmy1nj
	DjbIrmIS8YlSINo3hM5HhV7IPvKALGYTUQ0cKj4tef7AXgodJStiYnl9ehj+PEWv
	Ti6d0zx948t+nHUNZLHTlAGGlGSyMWfgwxrK/ovc4NDGag==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamyp9qb6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 21:26:55 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f3969a2a7so1884552185a.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 13:26:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796246815; x=1796851615; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=szcUx3lQABKCGRnaORYqWhd0krJDLRVfYhRx+As3wjw=;
        b=ikDbNQyYz8dgK4sqe/GCNzMHmDL5khzcyyfIxpAGSKgHA1nJSoMM8jhw5DzM2M0yPL
         SsrwGqYZhezzx4BXtdydBwHKiE+m6wGkbkAjvWV90sGniC71VVtBwYylTOqAYj6W2hM9
         vyo+UoJDhnbPO0+xEh8RAHOYug65W/giB+EUjJkTk7KbMRG50JXtSJOo+25Oc1OWto4b
         DGWfNZ5DJoi1VQb9WMJZGeUavJQW/romN/TbbAKYKPKVAo1ARxK6KqDvNtrD7ATJZ7u4
         ak3b6+hg9pKMfc9DYHQtpXttjLBrJ+ozGCGlIcq5kTehiY7xrKPgh52ZC2SRRWZ6yJHn
         cz+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796246815; x=1796851615;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=szcUx3lQABKCGRnaORYqWhd0krJDLRVfYhRx+As3wjw=;
        b=2s7GYtTM41p56y/UneS1TFIpFXZ93hqlBI4SmREPyx47KpBE+vWrY78S6vZ0Es66xf
         hIJswiK1nTmx/LkPQFJsN+lV9nYeQS8D6yh3G53X45tPsWjCiIZTtJlsJwts/VPyh4SK
         V0rXpDpXtSufjo51CszmE2WKqRocuukK1BrBwlURaZ/dn+Og+xtIq5hatKBO94j/KFzf
         Ee+fiicPwlkcKiiT0WSE9e6RdpecQ1S/dI3FCPJAlsLEVKFEKaocbxjEWE43I+1AKpPB
         zLsEvM3/271/d6tayNRI7BC9JokpibM8C/GKYFTR+nIIA9jegNn0hEja7tQHNTm9001J
         4DGg==
X-Forwarded-Encrypted: i=1; AL+hErF9VJPzBIg2/fM2Qmj0UDdocVb0LnLabbZ29xfOd8daf7ygtmJJgdFS9Eh0Dv5n7EzJmGwIpkDbVeBTFAwZfFe6@lists.infradead.org
X-Gm-Message-State: APuU4Z+qPWLtpixOwExqDfE8YlnvJfkbacJ6V2mM2ajD0gx+GrzuSRoW
	O+OSi0z75PTdkJnMvW+PzdgVGP9ntBUpKLhgX+WtToGVh3EOzJkkvHt3KrTCWIXkOKQojFkkZj/
	mN2+yyw8i3r2m2RfQ1cbalyasXx0t3JNQJqiFxjUAAH+sPtxQCGDPQUnibN6dw/HVHbKuSP5NSQ
	e8Kg==
X-Gm-Gg: AZFdTZd3vEmtn1duEhXbUgT8DDrQDot3ecDpzaFG9eK9+K0ROzUN8A9QzpGlq8Ekvwr
	Ozptr4dydS2cQ5CR0r+idfb0sUuOKZEtEr3WdDfswpSN7nrv9Pj/Sjoh7YEk8RVdeMHjOgIasfE
	GX3t/BfBY98UDr8nNeCq5q0Q4A70NXw4T1oxcOcJ19Jfzkb5wCUl37dbxE+QCYzF8ZkUbp3QKt3
	93osiawGtAt0MVtStu6Z0z7fnLpH7Fk5hx22Owosqs+t5SGTqINLNcucSuTBnQ28d+X7cCdNSXi
	+Qd5IEUFsFL1RSgswsHJERfimTf5AUl6Wk7mGK+mgPKoCDCr4/6YpSXan4YjUrGCx5H+R8PN3yR
	zAyn+h0VKV8q7bPx178qGLJAidSaegqIvUjoY1iLQw+s9jeqHleGeEX/J6hNI1g==
X-Received: by 2002:a05:620a:454c:b0:940:7e5c:7424 with SMTP id af79cd13be357-949bab6789dmr7194993685a.66.1796246814847;
        Wed, 02 Dec 2026 13:26:54 -0800 (PST)
X-Received: by 2002:a05:620a:454c:b0:940:7e5c:7424 with SMTP id af79cd13be357-949bab6789dmr7194988485a.66.1796246814207;
        Wed, 02 Dec 2026 13:26:54 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe005543esm19083485e9.5.2026.12.02.13.26.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:26:53 -0800 (PST)
Date: Wed, 2 Dec 2026 22:26:52 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Sagar Cheluvegowda <sagar.cheluvegowda@oss.qualcomm.com>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
        edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
        mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
        Jose.Abreu@synopsys.com, netdev@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, hongmei.xu@oss.qualcomm.com,
        abhishek.chauhan@oss.qualcomm.com, sarosh.hasan@oss.qualcomm.com
Subject: Re: [PATCH net] net: stmmac: xgmac: fix RX split header length on
 multi-descriptor frames
Message-ID: <axCNHKJBVnaQM8kI@lore-desk>
References: <20261125192531.1940982-1-sagar.cheluvegowda@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="Aw8fNkRhfVtD3w9r"
Content-Disposition: inline
In-Reply-To: <20261125192531.1940982-1-sagar.cheluvegowda@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA4NSBTYWx0ZWRfX2C0IXOpf0+x0
 HKee9mRU3TvvP1720PPqy63NrKBxBs3PfTXK6WAGYKJ9l3giC7HXfTTAkKtxkzzGe8lvAK0Mrlx
 AQPk85TFjddB4CHhunViQQzjoOETMIU=
X-Proofpoint-GUID: 61htq_71kOP2Q4MJTpav__L2tsrcB2Ak
X-Authority-Analysis: v=2.4 cv=U/8Hnuru c=1 sm=1 tr=0 ts=6b108d1f cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=P9ILob_IFU2RldAgOg4A:9 a=CjuIK1q_8ugA:10
 a=BIDXvaA6S5sl_s4Yt7kA:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: 61htq_71kOP2Q4MJTpav__L2tsrcB2Ak
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA4NSBTYWx0ZWRfX4kaixrECDN2j
 heCXY0IqtzFmc1/ycOk+Ca6q13K6s/DikA9ncRm7dHhwy0OFzmOQDVC4hke1zwlthEf7PMTHeHz
 SP5A/CGJJobzjkF+Emh2ke/3F4NWa9knwWT0KGo3n0TQyfYURiZxtM0bdss9F5YwMCj0tV8uBkU
 22xQgrQPZUvTJs8BHPytnvV0ism1PnysXqa814YTDyXpParhosaCaybknhmp1krvcqT1BUTFflw
 FRQdSab5tz+SjGMmqqKuopGhh3FqLUiA0iNkr7OHlpPHnPr7NXZB/zhzT4ABVSHrIpPeSs7mLmt
 fhAnjOpT1/MBDZ75Sc4WGocRQn2lm8fWOCn3Xl6tK3wb16OcqcG4Vc54c2cE4nSB652a95UIJxu
 7fT9R/6eqJVeZQsXzjOWSwzTKz6xPDrB320XoxjMehp8CVdYFUoEs9a2J5R9f/kSjTJYe13FcWr
 y5cPPKwyjgfAN6cCFaQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_06,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020085
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_132657_396122_38A748F6 
X-CRM114-Status: GOOD (  33.79  )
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--Aw8fNkRhfVtD3w9r
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Nov 25, Sagar Cheluvegowda wrote:
> dwxgmac2_get_rx_header_len() only reads the split header length (HL)
> from RDES2 when RDES3.L34T is non-zero. L34T, like all RDES3 status
> fields other than bits [31:28], is only valid on the last descriptor
> (LD set). HL, on the other hand, is only valid on the first descriptor
> (FD set), and the databook's "Header Length Availability in RDES2"
> table states that HL is available in RDES2[9:0] when FD=3D1 and LD=3D0,
> without any dependency on L34T.
>=20
> A frame spans multiple descriptors when it is larger than the RX buffer
> size. This can happen at any MTU, as XGMAC_CORE_INIT_RX sets GPSLCE and
> WD with GPSL =3D XGMAC_JUMBO_LEN (16368), so the MAC accepts frames up to
> 16368 bytes while dma_buf_sz is only 1536 at an MTU of 1500.
>=20
> For such a frame, the first descriptor has FD set and LD clear, and
> L34T is not valid there. When it reads as zero, hlen stays 0 and
> stmmac_rx_buf1_len() falls through to the rx_not_ls path, which counts
> buffer 1 as a full dma_buf_sz although it only holds the split header.
> The frame length accounting is then wrong and the skb is built with
> the wrong data.
>=20
> Read HL whenever the first descriptor is not also the last one, and
> keep the L34T check for single-descriptor frames. Also return early
> when FD is not set, as HL is not defined there. The caller already
> ignores the header length for non-first descriptors, so this part
> does not change the current behaviour.
>=20
> Fixes: 96147375d49f ("net: stmmac: xgmac: Only get SPH header len if avai=
lable")
> Co-developed-by: Abhishek Chauhan <abhishek.chauhan@oss.qualcomm.com>
> Signed-off-by: Abhishek Chauhan <abhishek.chauhan@oss.qualcomm.com>
> Co-developed-by: Sarosh Hasan <sarosh.hasan@oss.qualcomm.com>
> Signed-off-by: Sarosh Hasan <sarosh.hasan@oss.qualcomm.com>
> Signed-off-by: Sagar Cheluvegowda <sagar.cheluvegowda@oss.qualcomm.com>

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>=20

> ---
> This fix was split out of the net-next L2 split header series after
> review of v5, where the multi-descriptor case was pointed out to be
> reachable with the current GPSL setting and to need a separate fix.
> The net-next patch will be reposted on top of this once it is in
> net-next.
>=20
> v5 of the net-next patch:
> https://lore.kernel.org/netdev/20261120005243.3724402-1-sagar.cheluvegowd=
a@oss.qualcomm.com/
> Review comment:
> https://lore.kernel.org/netdev/179548403438.3135.1804854034587814346@kern=
el.org/
>=20
>  drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h       | 1 +
>  drivers/net/ethernet/stmicro/stmmac/dwxgmac2_descs.c | 9 ++++++++-
>  2 files changed, 9 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h b/drivers/net=
/ethernet/stmicro/stmmac/dwxgmac2.h
> index f8ab347f7b5b..0cdc0bc695c2 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> @@ -437,6 +437,7 @@
>  #define XGMAC_RDES3_OWN			BIT(31)
>  #define XGMAC_RDES3_CTXT		BIT(30)
>  #define XGMAC_RDES3_IOC			BIT(30)
> +#define XGMAC_RDES3_FD			BIT(29)
>  #define XGMAC_RDES3_LD			BIT(28)
>  #define XGMAC_RDES3_CDA			BIT(27)
>  #define XGMAC_RDES3_RSV			BIT(26)
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_descs.c b/drive=
rs/net/ethernet/stmicro/stmmac/dwxgmac2_descs.c
> index 6719ac6e395b..ed38aa358642 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_descs.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_descs.c
> @@ -292,7 +292,14 @@ static int dwxgmac2_get_rx_hash(struct dma_desc *p, =
u32 *hash,
> =20
>  static void dwxgmac2_get_rx_header_len(struct dma_desc *p, unsigned int =
*len)
>  {
> -	if (le32_to_cpu(p->des3) & XGMAC_RDES3_L34T)
> +	u32 rdes3 =3D le32_to_cpu(p->des3);
> +
> +	/* HL is only defined on the first descriptor */
> +	if (!(rdes3 & XGMAC_RDES3_FD))
> +		return;
> +
> +	/* L34T is only valid on the last descriptor */
> +	if (!(rdes3 & XGMAC_RDES3_LD) || (rdes3 & XGMAC_RDES3_L34T))
>  		*len =3D le32_to_cpu(p->des2) & XGMAC_RDES2_HL;
>  }
> =20
> --=20
> 2.34.1
>=20

--Aw8fNkRhfVtD3w9r
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxCNHAAKCRA6cBh0uS2t
rOoEAQCY2hxV2rXhBWRa92H8T8Mh49oI9ZBfBCZlYK1chk4X8QD+NxB31Q7Z3JF3
5UbNn4VG7VB12I8VO02reP0QKL2WYws=
=QkPF
-----END PGP SIGNATURE-----

--Aw8fNkRhfVtD3w9r--

