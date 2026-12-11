Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 703ED606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 10:08:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZvogoE4Q;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JxhYeuxd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hkqOwizi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aQrYFoHKf4hx9RVgogeWIxgWATSpbQqaJHo5QiyyO+E=; b=ZvogoE4Q8tSs6RjZlst54cYb+1
	UFXeiQ65F4rwkZ+Me6VFO0PhKWA9yXAhVUHfQmWYi9mg5JxW/xhDP0pq6jVnBCAiZbRFWGeby/Wj1
	yN+MIYRJ6ME7mO+IZSF0E5I0IofUDVkfwnijyK8iZivu9/t77ac/WPvBOLAtUY3OxjNytQXz95nme
	O40r5WKNa43DDsMjt59tQGju1IbWX7x5VzU4aal1HRjAxcx5NgeRCrzW09zJE/ZP9VCP9GSZm46j3
	JBl2Sm4OOZKoxmFg1h2/xUC2l2fjEmBK8k2bAHT8QSu2JFDdvT/WkN952lS2pNIQeTcWk4WpWw/EY
	raQbuuwg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxY2-00000000NRS-0ozc;
	Fri, 11 Dec 2026 10:08:18 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxXy-00000000NQQ-32kX
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 10:08:16 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pVuG3513050
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 10:08:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=aQrYFoHKf4hx9RVgogeWIxgW
	ATSpbQqaJHo5QiyyO+E=; b=JxhYeuxdg4+No/d6LeTf35DEDOUmy5WOB/2WLG1P
	p1WTlJWtW5PhUJ87XDMXpm+MDSH4McMT0FfVaD/FNqKDmwAVLxHlZM+8Ss7fgEeD
	nLGk94aVO3vICrnNwoZTKsOVJG14145ePz/5f5JgYDEQMhwCq9CfQGgg7iXySxYC
	L8aGlEvkWfXMkKtjcqBXyPIrgyNlYYXS/PMq4NZruyFJClrkwBHab5PHBkwfiUhU
	ieekT9Ybmo0ttJS2T4U1yIey98A9okDkfwcn8Op3kkSDN9iYqYVi/LEhr+cwSb2H
	3+zLenwcN/NWYmtOA5wThtDmDf3XOydBflrAxZIQ/yA+0Q==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdat5d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 10:08:13 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55ea074cb4fso1600461cf.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 02:08:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796983693; x=1797588493; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aQrYFoHKf4hx9RVgogeWIxgWATSpbQqaJHo5QiyyO+E=;
        b=hkqOwizixEwOltz19fRbYMXD5owsFIXs4OY5PyhtIqinPD5EBb6RhrBzrXME74ehy2
         Ju8vxdqK1gAdiOl/q9jItxlm7J+GhWHdQAXBRgXbsBVolbbMXFxunCib1YsX9LY6Ui9O
         u5aTeUMwgfNObb9WKRswhUw4ahqldhB4MzoT/tWS2c5JWOJAg99KgBBzdXWUbMHULp9U
         60wI53T+Dn0BhY70bPzmmJyEPHU/HWVvHpc6Qmi9K73TgGbBkfMR2EHLW36oH25wAfsk
         i1LiMQOTEPNIYfstO2wdwPGtnuoACji6gGc1sJdsBr9tWFjR+O7LHrgqH2uS5gCSx2we
         fcZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796983693; x=1797588493;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aQrYFoHKf4hx9RVgogeWIxgWATSpbQqaJHo5QiyyO+E=;
        b=Z6UBFR8Zlu8sZ4Rh9vkLf/Ot1H+pBd/JBde3nLyhMtPU1RUDXoJii17vikmz2maocV
         vTyfeXhEquSuyMCBOLzkPv8Ub78qUdAThFVx3uuzrm46XsDc1K+lV8JGALvst3pmetlp
         COxUHLpjkn3ew7GmUXmJh+0q0cusu9MH4NoszKFVH2rH60Z+70YFG8PR+p1hZbXednf3
         n6c6NxkKmRWZWAixmT72apW7qRsQarfA74j6Rit8l4Jv6bP0CcRQ/shf9zdRAgHxh1az
         UN5vEyvWwrtnTwyCi7+0dSXeik7uvVM8YQU1Ro6VtJPiC12gnCQUDGgjz4AwPcMgJ4cY
         cNVQ==
X-Forwarded-Encrypted: i=1; AL+hErEseTEDev2VHWDMEz90udJonyG6QfqJqbAvqXg7rtvzoNmm4ol1EaDMpDxZDe2tNsMGEkfdAnWGiNu/ayEOYfa3@lists.infradead.org
X-Gm-Message-State: APuU4Z9d5oJA1NXBu9sY61NyQZCieXc8XWDLPNN1ZRIHOM6ri/tJTeaE
	axmsdqdwk5wHYNX4/Lf6MKuMe9ABMnapuqXMED4JC38C/LK6umuk6OWAAGn4msg4MUTth+257E+
	Ex+HJXS5J1RKkBPp9kojVtfdm0YjyMdLYEyUd/DQ/i6ULJz0HJl3Ax5AFwruPYv9Hg60FmoUGpT
	LUnw==
X-Gm-Gg: AZFdTZfdamkzs0GY3sj+mqIYsok8u+J2ZBd7ESrwTlLQGutXp9ZlI8Z2rF/D1IKCPu7
	ptP01V4HID5YAcQoE3MK3iw1ouMF25Hb5gk/FrtyYrtm0UiP0ApPhmO4VP7i9Rm5F7YKByHlthN
	8EBRhU3chsMga2DrzQTtYZI7LGug/83FfWkQohCflvcp2PXFepR9hIWGvOlBXGvjY6XsO45CVZA
	Q++A5t1onweobYYK5GrZGZIsAlr/1BawBFVaKdmNWs6mLsyD9bMjbt18PpCDIyztB72MbjJoYEK
	zt2Jn40WL7sKuxcyWA0K1DCwuOe1pbuHe0/tyI5VaUKgfH8I59Oq/4lZHNVqYAQsGM/Yr1+C2mA
	wXW68R3qcnXVQZKr+bP8AVn16/eOtYyVh/BiQpugblJhnNftAg8camzk6XxC+21E=
X-Received: by 2002:a05:622a:514:b0:55c:fa5a:b232 with SMTP id d75a77b69052e-55e98f90824mr34122031cf.4.1796983692549;
        Fri, 11 Dec 2026 02:08:12 -0800 (PST)
X-Received: by 2002:a05:622a:514:b0:55c:fa5a:b232 with SMTP id d75a77b69052e-55e98f90824mr34121471cf.4.1796983691827;
        Fri, 11 Dec 2026 02:08:11 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4d7a70sm31132705e9.14.2026.12.11.02.08.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:08:10 -0800 (PST)
Date: Fri, 11 Dec 2026 11:08:10 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Willem de Bruijn <willemb@google.com>
Cc: netdev-bot+sashiko@kernel.org, maxime.chevallier@bootlin.com,
        andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
        kuba@kernel.org, pabeni@redhat.com, mcoquelin.stm32@gmail.com,
        alexandre.torgue@foss.st.com, ast@kernel.org, daniel@iogearbox.net,
        hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me,
        Jose.Abreu@synopsys.com, boon.leong.ong@intel.com, horms@kernel.org,
        andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com,
        martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev,
        jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev,
        matthew.gerlach@altera.com, boon.khai.ng@altera.com,
        linux@armlinux.org.uk, netdev@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, bpf@vger.kernel.org,
        nb@tipi-net.de
Subject: Re: [PATCH net-next v14 5/5] net: stmmac: rework stmmac_rx to
 support XDP rx multi-buff
Message-ID: <axvLiv-43_HshDfR@lore-desk>
References: <20261204-stmmac-rx-mb-v14-5-5506796fd39e@oss.qualcomm.com>
 <179646788378.3146.10539328034123068463@kernel.org>
 <axRasA7KMW4sZXZ2@lore-desk>
 <willemb.2f46da59961e7@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="iFR8AsUpzzPfx968"
Content-Disposition: inline
In-Reply-To: <willemb.2f46da59961e7@google.com>
X-Proofpoint-GUID: PpaolpFMluPo-3hvuIb4FCij2LFSpk_F
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1bcb8d cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=bSV2TVCEIAMJUSO_y3MA:9 a=wPNLvfGTeEIA:10
 a=7HlFlqkj_jDOleyuSIcA:9 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: PpaolpFMluPo-3hvuIb4FCij2LFSpk_F
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MCBTYWx0ZWRfX8cFzWqutLOja
 I/DlyPjABgLI+yIXb+FvgNKyTfe8JpsGVICMzSA1Gy+MeGiqouX530VxXOVxxzcyaVQIAzYkjjg
 j2/i1pspwOdj8T9u2bwYlJKnCTsTITvANY/prY2fZfwk2AUrF3VKmDpIe18ZAEE0l/qFr5qxbp4
 5sN4qmVSEbgDh5QimLYOcGZ3S4sRus7luUYhX3bkD5A9cd/St8vnhWUFsBb3I7aiUz5HLFRWHEu
 JoBjf0e860G8KFLAlRu9T/qcAIKCVeMgdeaFzDsLdHD05J6vl0gbCMbr6zZB4WuSk44swrzo89M
 08ijwoG5CPROc4e74A55EDbjERmyjeLh5Cx6/vkvoTPReo3oH4xgnrdlIPDHbnqA7JRmbmA3qFY
 itTSMOXpCe34iEkLmZ2ijJEm2oOPNtMbWNJ5F2yelV1gdWuvsgF5WKsLdo7zwaOWKtDa7U/DbiO
 OXEezLeKehye+9DOGVQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MCBTYWx0ZWRfXy5g7DrABBxuK
 gLW9uCPkY4niCLpMvFFOO3lUaPjX7POV7DpGbxdPKKPdm1ahpuyWFiv1YIC9CS8zD15q6mf0pva
 8+JjhO+hTK7ajRsHTUp6v2Q+fb6oY0s=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110040
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_020814_883531_ED69834C 
X-CRM114-Status: GOOD (  40.57  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--iFR8AsUpzzPfx968
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Dec 10, Willem de Bruijn wrote:
> Lorenzo Bianconi wrote:
> > > Thank you for your contribution! Sashiko AI review found 2 potential
> > > issue(s) to consider.
> > >=20
> > > Critical: 0 =B7 High: 0 (1) =B7 Medium: 1 =B7 Low: 1
> > >=20
> > > If you believe none of the issues are legitimate, please reply to each
> > > issue of Medium severity or higher and explain why the AI is wrong.
> > > If any of them are legitimate and you plan to respin, please let patc=
hwork
> > > know by including "pw-bot: cr" as a separate line at the end of your =
reply
> > > (one such reply per series is enough).
> > >=20
> > > - [Medium] TX descriptor buffer-length field overflow on XDP_TX of a
> > >   tail-grown fragment.
> > > - [Low] net: stmmac: stale xdp_frags_truesize after
> > >   xdp_buff_shrink_tail()
> > >=20
> > > Pre-existing issues:
> > > - [High] Concurrent lockless page_pool direct recycling from a differ=
ent
> > >   NAPI context.
> > >=20
> > > --
> > >=20
> > > net: stmmac: rework stmmac_rx to support XDP rx multi-buff
> > >=20
> > > This commit reworks stmmac_rx() to collect every descriptor of a frame
> > > in an xdp_buff kept in rx_q->state, so the XDP program sees the whole
> > > frame, including any fragments. Fragmented frames only go to programs
> > > loaded with BPF_F_XDP_HAS_FRAGS, and the skb is built with
> > > xdp_build_skb_from_buff(). The xdp_rxq is now registered with the
> > > page_pool page size as frag_size, so bpf_xdp_adjust_tail() can grow
> > > fragments.
> > >=20
> > > > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/dr=
ivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > > > index c429cb9e1ccbe..0edc92d5fb306 100644
> > > > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > > > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > >=20
> > > [ ... ]
> > >=20
> > > > @@ -2351,6 +2349,10 @@ static int __alloc_dma_rx_desc_resources(str=
uct stmmac_priv *priv,
> > > >  		goto err_free_buf_pool;
> > > >  	}
> > > > =20
> > > > +	rx_q->queue_index =3D queue;
> > > > +	rx_q->priv_data =3D priv;
> > > > +	rx_q->napi_skb_frag_size =3D PAGE_SIZE << pp_params.order;
> > > > +
> > > >  	if (priv->extend_desc)
> > > >  		rx_q->dma_erx =3D addr;
> > > >  	else
> > > > @@ -2362,7 +2364,8 @@ static int __alloc_dma_rx_desc_resources(stru=
ct stmmac_priv *priv,
> > > >  	else
> > > >  		napi_id =3D ch->rx_napi.napi_id;
> > > > =20
> > > > -	ret =3D xdp_rxq_info_reg(&rx_q->xdp_rxq, priv->dev, queue, napi_i=
d);
> > > > +	ret =3D __xdp_rxq_info_reg(&rx_q->xdp_rxq, priv->dev, queue, napi=
_id,
> > > > +				 rx_q->napi_skb_frag_size);
> > >=20
> > > [Severity: Medium]
> > > Registering a frag_size here turns on bpf_xdp_frags_increase_tail() f=
or
> > > this rxq. Can a frags-capable program now grow a fragment beyond what=
 a
> > > single TX descriptor can describe?
> > >=20
> > > stmmac_rx() attaches the buf2 payload as a fragment at offset 0:
> > >=20
> > >     if (!stmmac_build_xdp_frags(priv, rx_q, buf2_len,
> > >                                 buf->sec_page, 0,
> > >                                 dma_dir, &ctx.xdp)) {
> > >=20
> > > This happens on any core with buf2 capability (GMAC4/XGMAC), not only
> > > with SPH. GMAC4 also sets GMAC_CONFIG_JE, so frames longer than
> > > dma_buf_sz can use buf2 or several descriptors even at MTU 1500.
> > >=20
> > > With frag_size equal to PAGE_SIZE << order, bpf_xdp_adjust_tail() can
> > > grow the last fragment to the full page_pool page. That is 16384 bytes
> > > on 16K-page kernels and up to about 64K on 64K-page kernels.
> > >=20
> > > If the program then returns XDP_TX, stmmac_xdp_xmit_xdpf() puts each
> > > fragment into one descriptor and never checks the length:
> > >=20
> > >     int len =3D frag ? skb_frag_size(frag) : xdpf->len;
> > >     ...
> > >     stmmac_prepare_tx_desc(priv, desc, !i, len, false, ...
> > >=20
> > > The descriptor helpers then mask the length to 14 bits:
> > >=20
> > > dwmac4_rd_prepare_tx_desc():
> > >     p->des2 |=3D cpu_to_le32(len & TDES2_BUFFER1_SIZE_MASK);
> > >=20
> > > dwxgmac2_prepare_tx_desc():
> > >     p->des2 |=3D cpu_to_le32(len & XGMAC_TDES2_B1L);
> > >=20
> > > Wouldn't a 16384-byte fragment be programmed as a 0-byte buffer, and
> > > larger ones wrap modulo 16K? The descriptor would then disagree with =
the
> > > mapped length and with the total frame length in TDES3. That could put
> > > truncated or malformed frames on the wire, or cause TX DMA errors.
> > >=20
> > > On 64K-page kernels the linear head could already hit this before this
> > > patch. The fragment case is new.
> > >=20
> > > Should frag_size be capped, or should stmmac_xdp_xmit_xdpf() reject
> > > buffers over the hardware per-buffer limit?
> >=20
> > This issue is real, but it has not been introduced by this patch since =
we can
> > have the same issue even on the head of the xdp_buff, not just on the f=
ragment.
> > I think we should fix it with a dedicated patch.
>=20
> This appears to not hold with 16K pages, running GMAC4 or XGMAC (14-bit
> TDES2_BUFFER1_SIZE_MASK / XGMAC_TDES2_B1L, max 16383 bytes)
>=20
> (Not sure how likely such a config is with this device.)

I guess this issue is already fixed in the following patch:
https://lore.kernel.org/netdev/20261210-stmmac_xdp_tx_unmap_fix-v2-1-d0f3cd=
5d5ebe@oss.qualcomm.com/

Regards,
Lorenzo


--iFR8AsUpzzPfx968
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxvLigAKCRA6cBh0uS2t
rLb8AQCsHAgHRxKR4+PUcRabyp3DDWxhNOGKQ1V7y9Hq8/PLHQD/QQwta4G2IHyG
uwV/EjvzeSavk6YBAKlYvftaAd9fDgs=
=MmgW
-----END PGP SIGNATURE-----

--iFR8AsUpzzPfx968--

