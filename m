Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B3FE606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 08:57:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K4G20Gbk;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i9cuPoR+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fms+sxyQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Gtr6ReDYjUhwZmoLQcp2aUEOPRrNOHmW2KzyfQlXiEg=; b=K4G20GbkTL6/TTrZWxYzTDYj8g
	IQeD6KSJ0AakIAWPx1TfWR0hop95++sRyCylPlYWqnKD+IwB0IRouPX3VupfuxHkBNnezAoZ95KlN
	sd7GZzDF4Boltw51Pfl+L+JdAqp4l9C8uTAcCfUugiqPHWgO7N9QS8cuMgEpJDm/oGI9ZfWi+Ahbt
	RnWzeofR//053ygBmdQno8YltP02NsfkTzHZHthsRWejrnZ0joAutari5YersaFGu1jadkgE0JTP4
	kOqZl8LCDt5XaakkQwBUTuTjPdPWQYCUSM6oeflfXKIIIcUtnplmqtrnvnY9LkxYQ5qoSrQFeUxn3
	R6B/+5yQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTmR-00000001i0h-12Dj;
	Fri, 18 Dec 2026 08:57:35 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTkI-00000001hYE-0vF3
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 08:57:25 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QCOu480264
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 08:55:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Gtr6ReDYjUhwZmoLQcp2aUEO
	PRrNOHmW2KzyfQlXiEg=; b=i9cuPoR+nDCYeghWWWcf79gXloO4Uj/cn08YOL+M
	gBL1Dw/unuAWJw3sQ0riGCetEyEVgORANoBY9IMTDUO/sfMRTmYFjiUBm7IwzTtk
	BeHNqw394iqC9A8RbA0oN1AQ9PWqkNAoiK3sSHLO+aFvGID3jt/L0+6DN4MY3XeH
	+0wE6tL+EdZMZcqRiFJkE4rAvIMrLPFabR4ioZN3oxn9HkrZp/jArcaN9/Vu9Jp+
	agfwf/gUOpgIfELANQDllpJPABlVlBcP2rysu35XUSb5+v/3O/Yh7asFVfcr63T4
	6xgDIG5iGtkH3oOU20QnqbfYkOUt6jtlIWUHv97GDPqybw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hau3w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 08:55:21 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94c92342b0dso250995085a.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 00:55:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797584120; x=1798188920; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Gtr6ReDYjUhwZmoLQcp2aUEOPRrNOHmW2KzyfQlXiEg=;
        b=fms+sxyQH+vd59Dmia8cYpJZm+JMWY3OGTZoj53MbKzO8AMGaUnnqBYMNyFmCQ2iIh
         XhknBucdPWtyiiKKnXVjBXRvNza4xocPMty7hXXEQv/buO44nLiqYvlNORDW2PuNILCW
         /Admt5Vr+2yNTkN/m/7nSe/TiE1aKS5zHzTo9BxevgCXvLEzjexkDdPGzxgHWv3VuOEM
         20PQogwYUpM8su7Vp8Wo9q63HvVIbaZKjpwqeijsz2B5+9VvQH0wvWk81IihZHEj51Nc
         6DgOQ4FO4SS4mHAkaNNeskzyaHp+OgpK2sy3nnbmTuZtWwOhwW04efP0LLHp4vs7iLrB
         maGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584120; x=1798188920;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gtr6ReDYjUhwZmoLQcp2aUEOPRrNOHmW2KzyfQlXiEg=;
        b=sfdbctL5OnzeXKmF5tFWW+SSVKW/3As7lYpBuzpUggasRvFQS5WVmtUGVocaiGxn2s
         4so2+5MSWdI929m1pz2J41XQGJGktw2TvXQSrrfXPtUY6BDtd5wmYGTRsWSK1dBVy88y
         gO+3Ecm2jNAc7R9/ydqigEIGhtHvsfsVYUrKr7Ziid+pbzvlL1uX299TVb8WaY7aFskr
         /H7OizT/SmZJb5/IGBpfHCoj7MUfgm4tVNkENIhH1LhFpWWaLfInZTwgrn/9Tx5ZmOc/
         jVjMIlIX5Sk5nGZ6TIcpR7briIrfM2enaeyz4Y0EwBR1WZuoZTRq+7pco+J6vKxxZaqY
         b5WA==
X-Forwarded-Encrypted: i=1; AL+hErHuaJu+uFwxA3iTlMvvaJt2g9S6wT0qcqpHUpfIeqfwS4eqoCu4PeMFtreqKStrc+31jGgm2NdAF39TlxhpuZB3@lists.infradead.org
X-Gm-Message-State: AB4q+uFjzvJOOjsR0s30HaUwTnjxUDu9klbgXHD7IhTZMJ76uKhVgtgW
	wVNVw81Rg28zLS2Y+rJ2W9n+oYFo06nEr+zDPkUaehdoTlyBcFUYPUKM/BLJLlrfWkJJkxbNEE2
	G2CtF/CmFSRM1M329QN+htmdQqM7PaJr5D9NyuP3RqAEcSVvrfhzX/XD97mk0hYRiAddNu0+4db
	vgng==
X-Gm-Gg: AZFdTZccahyzvqBfGKIanf0jBzQ9FFSexX56HBv74cjaroUjd5V96PCG5CltWT8Y5Sb
	uGwzKfQS1OWhadIaurdeVyrb9m5DdCAinhm1HjFHQRW7q6Np1BRdyGXA+dXPUoIBYhmBKTJSFMW
	ZB89wCw1jyeojR6qBz248vQyKi5XpY71kOvafUOToCW/bTftVAmTGpuJqYxvwbLuCSSfpkh3B6n
	WLZtijIODmvNN6tMzXPdxhbdgB42PCS2dLAmTRaNwXF2qBCNGsSWlvrUcsdOuNWyTanSliZ5irF
	Mr8bg3BE6sZHQHodxVbkNkNsdKChRLrk9HECdZsR+ZG88CEYaoEAwws/zzGGJq3aJ/HsTBOJ7lH
	3bH72UHLRveSUieEx7tPbJkVrf9seJD7bCxKcgwm9c0gpdKckqVtIkQINwVJgFCWc/S41NQlstl
	U=
X-Received: by 2002:a05:620a:a194:20b0:94a:b3de:28b7 with SMTP id af79cd13be357-94f120f334emr677013085a.53.1797584119939;
        Fri, 18 Dec 2026 00:55:19 -0800 (PST)
X-Received: by 2002:a05:620a:a194:20b0:94a:b3de:28b7 with SMTP id af79cd13be357-94f120f334emr677005985a.53.1797584119191;
        Fri, 18 Dec 2026 00:55:19 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5d4cdsm17600049f8f.31.2026.12.18.00.55.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:55:18 -0800 (PST)
Date: Fri, 18 Dec 2026 09:55:17 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Willem de Bruijn <willemb@google.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Alexei Starovoitov <ast@kernel.org>,
        Daniel Borkmann <daniel@iogearbox.net>,
        Jesper Dangaard Brouer <hawk@kernel.org>,
        John Fastabend <john.fastabend@gmail.com>,
        Stanislav Fomichev <sdf@fomichev.me>,
        Jose Abreu <Jose.Abreu@synopsys.com>,
        Ong Boon Leong <boon.leong.ong@intel.com>,
        Simon Horman <horms@kernel.org>, Andrii Nakryiko <andrii@kernel.org>,
        Eduard Zingerman <eddyz87@gmail.com>,
        Kumar Kartikeya Dwivedi <memxor@gmail.com>,
        Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
        Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
        Emil Tsalapatis <emil@etsalapatis.com>,
        Ihor Solodrai <ihor.solodrai@linux.dev>,
        Matthew Gerlach <matthew.gerlach@altera.com>,
        Boon Khai Ng <boon.khai.ng@altera.com>,
        Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, bpf@vger.kernel.org
Subject: Re: [PATCH net-next v15 3/5] net: xdp: add xdp_buff_shrink_tail()
 helper
Message-ID: <ayT09eeqY7lUhn_T@lore-desk>
References: <20261211-stmmac-rx-mb-v15-0-ab1c157583c7@oss.qualcomm.com>
 <20261211-stmmac-rx-mb-v15-3-ab1c157583c7@oss.qualcomm.com>
 <willemb.b2881ccb1f6b@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="KlukiavoPhCRgcai"
Content-Disposition: inline
In-Reply-To: <willemb.b2881ccb1f6b@google.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNSBTYWx0ZWRfX+K4tcz0AJV/N
 eTPO9fz9jyhekol2hu5QtAXMnRI9Ezg4KYq4/Bx1UQp3st1/RZumt1JqSYoS0YEmWazifQXtu/t
 lhtUu77QYkJW1exrMbGZSpARYE2kT1oiIiwS/NJQsLUgWDsJShuMJvsJBGBxOj0w2yhG6DmrIiv
 b2q6LdgdbPDO++stOlawzh4A/8QMo/RwdJaLAsI5hbui2c3pux6BZdjA6iriWXXFe11NSulNLlr
 U3vhFYPAtkJquiqW1v8cTm6HpKz2ztNx2qhrEIvu4l11dxRANI7RA5LZVw2ER652JfMZzWw5L5F
 oG33g/ue/v97Jrr36naiyi8aLMNj4esq2sw6KmGm1L/Lh9g2XGFMSwzfatOSTQE2SIaVGFjHboB
 d52B6n3+JrCVLnjC0dLlkoTZO9VhADef9mgg/SnxOWoVZOEJ7QTE6LFYR5lHIhQDwXQlAlD6rfr
 QPIkJeyngWZzPmInEiA==
X-Proofpoint-ORIG-GUID: vj8X_wJ0j3CLBtoAL_6qCozGk2LE1sIE
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b24f4f9 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=LsfdZeQdBi4U8vd30_oA:9 a=CjuIK1q_8ugA:10 a=mvJ97faX8MCUJcS62NwA:9
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNSBTYWx0ZWRfX0EF4cxNcvKDw
 SQd5qq9EsS/T2yevTLAp4qiM+5mfKmFm2ZgxPX5bp6o2A569kab9OxgKYrlKEOI6znV6sypJ/Xm
 QNggK4PgbstSXEMot0w4xOuvhva85Jk=
X-Proofpoint-GUID: vj8X_wJ0j3CLBtoAL_6qCozGk2LE1sIE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180035
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_005526_918894_12C5E9F7 
X-CRM114-Status: GOOD (  41.01  )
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--KlukiavoPhCRgcai
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Dec 17, Willem de Bruijn wrote:
> Lorenzo Bianconi wrote:
> > Move the XDP tail-shrink logic out of bpf_xdp_adjust_tail() into
> > net/core/xdp.c so it can be shared with drivers. The frag helpers
> > (bpf_xdp_shrink_data_zc(), bpf_xdp_shrink_data() and
> > bpf_xdp_frags_shrink_tail()) move along with it and are renamed to
> > xdp_buff_shrink_data_zc(), xdp_buff_shrink_data() and
> > xdp_frags_shrink_tail().
> >=20
> > Add xdp_buff_shrink_tail(), which handles the linear case too and is
> > exported with EXPORT_SYMBOL_GPL() for driver use. Unlike
> > bpf_xdp_adjust_tail(), it takes the number of bytes to remove as a
> > positive value; bpf_xdp_adjust_tail() keeps its signed offset ABI and
> > passes -offset for the shrink case. Negative offsets are rejected.
> >=20
> > bpf_xdp_pull_data() keeps using the frag helper under its new name.
> > Behavior for valid offsets is unchanged.
> >=20
> > This lets stmmac use the common helper to strip the Ethernet FCS from
> > the xdp_buff it accumulates for a multi-descriptor frame.
> >=20
> > Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> > ---
> >  include/net/xdp.h |  3 ++
> >  net/core/filter.c | 80 +++--------------------------------------------=
--
> >  net/core/xdp.c    | 89 +++++++++++++++++++++++++++++++++++++++++++++++=
++++++++
> >  3 files changed, 96 insertions(+), 76 deletions(-)
> >=20
> > diff --git a/include/net/xdp.h b/include/net/xdp.h
> > index 07231adfb5f8..02289028044c 100644
> > --- a/include/net/xdp.h
> > +++ b/include/net/xdp.h
> > @@ -388,6 +388,9 @@ struct sk_buff *__xdp_build_skb_from_frame(struct x=
dp_frame *xdpf,
> >  struct sk_buff *xdp_build_skb_from_frame(struct xdp_frame *xdpf,
> >  					 struct net_device *dev);
> >  struct xdp_frame *xdpf_clone(struct xdp_frame *xdpf);
> > +int xdp_buff_shrink_tail(struct xdp_buff *xdp, int offset);
> > +bool xdp_buff_shrink_data(struct xdp_buff *xdp, skb_frag_t *frag,
> > +			  int shrink, bool tail);
> > =20
> >  static inline
> >  void xdp_convert_frame_to_buff(const struct xdp_frame *frame,
> > diff --git a/net/core/filter.c b/net/core/filter.c
> > index 88b8604133da..979a6b452fd2 100644
> > --- a/net/core/filter.c
> > +++ b/net/core/filter.c
> > @@ -4439,88 +4439,16 @@ static int bpf_xdp_frags_increase_tail(struct x=
dp_buff *xdp, int offset)
> >  	return 0;
> >  }
> > =20
> > -static struct xdp_buff *bpf_xdp_shrink_data_zc(struct xdp_buff *xdp, i=
nt shrink,
> > -					       bool tail, bool release)
> > -{
> > -	struct xdp_buff *zc_frag =3D tail ? xsk_buff_get_tail(xdp) :
> > -					  xsk_buff_get_head(xdp);
> > -
> > -	if (release) {
> > -		xsk_buff_del_frag(zc_frag);
> > -	} else {
> > -		if (tail)
> > -			zc_frag->data_end -=3D shrink;
> > -		else
> > -			zc_frag->data +=3D shrink;
> > -	}
> > -
> > -	return zc_frag;
> > -}
> > -
> > -static bool bpf_xdp_shrink_data(struct xdp_buff *xdp, skb_frag_t *frag,
> > -				int shrink, bool tail)
> > -{
> > -	enum xdp_mem_type mem_type =3D xdp->rxq->mem.type;
> > -	bool release =3D skb_frag_size(frag) =3D=3D shrink;
> > -	netmem_ref netmem =3D skb_frag_netmem(frag);
> > -	struct xdp_buff *zc_frag =3D NULL;
> > -
> > -	if (mem_type =3D=3D MEM_TYPE_XSK_BUFF_POOL) {
> > -		netmem =3D 0;
> > -		zc_frag =3D bpf_xdp_shrink_data_zc(xdp, shrink, tail, release);
> > -	}
> > -
> > -	if (release) {
> > -		__xdp_return(netmem, mem_type, false, zc_frag);
> > -	} else {
> > -		if (!tail)
> > -			skb_frag_off_add(frag, shrink);
> > -		skb_frag_size_sub(frag, shrink);
> > -	}
> > -
> > -	return release;
> > -}
> > -
> > -static int bpf_xdp_frags_shrink_tail(struct xdp_buff *xdp, int offset)
> > -{
> > -	struct skb_shared_info *sinfo =3D xdp_get_shared_info_from_buff(xdp);
> > -	int i, n_frags_free =3D 0, len_free =3D 0;
> > -
> > -	if (unlikely(offset > (int)xdp_get_buff_len(xdp) - ETH_HLEN))
> > -		return -EINVAL;
> > -
> > -	for (i =3D sinfo->nr_frags - 1; i >=3D 0 && offset > 0; i--) {
> > -		skb_frag_t *frag =3D &sinfo->frags[i];
> > -		int shrink =3D min_t(int, offset, skb_frag_size(frag));
> > -
> > -		len_free +=3D shrink;
> > -		offset -=3D shrink;
> > -		if (bpf_xdp_shrink_data(xdp, frag, shrink, true))
> > -			n_frags_free++;
> > -	}
> > -	sinfo->nr_frags -=3D n_frags_free;
> > -	sinfo->xdp_frags_size -=3D len_free;
> > -
> > -	if (unlikely(!sinfo->nr_frags)) {
> > -		xdp_buff_clear_frags_flag(xdp);
> > -		xdp_buff_clear_frag_pfmemalloc(xdp);
> > -		xdp->data_end -=3D offset;
> > -	}
>=20
> Can you take a look at this LLM observation?
>=20
> [severity: medium, confidence: high]
> When n_frags_free > 0 and sinfo->nr_frags remains non-zero,
> sinfo->xdp_frags_truesize is left stale (still including the truesize of
> the freed tail fragment(s)).

I agree this is a theoretical problem but it was already present in
bpf_xdp_frags_shrink_tail(). This patch wants just to expose this helper to
drivers defining/exporting xdp_frags_shrink_tail(). Moreover, I think the v=
alue
was not updated in bpf_xdp_frags_shrink_tail() because skb_frag_t does not
provide the fragment truesize, just the offset and size. What we could get =
here
for truesize would be just an estimation (so still affected by an error).

Regards,
Lorenzo

>=20
> In xdp_build_skb_from_buff() (net/core/xdp.c:666), tsize is computed as
> `sinfo->xdp_frags_truesize ? : nr_frags * xdp->frame_sz`. Any driver
> that attaches fragments via xdp_buff_add_frag(..., truesize > 0) -- now
> including stmmac on every normal RX packet in Patch 5/5 -- will
> overcharge skb->truesize by the freed page(s) whenever a multi-frag
> frame ends with 1..4 FCS bytes in its last fragment (or when BPF shrinks
> past a fragment boundary).
>=20
> Because skb_frag_t does not store per-fragment truesize and drivers like
> fbnic/libeth pass variable per-frag truesize (not always equal to
> rxq->frag_size), blindly subtracting n_frags_free * rxq->frag_size here
> could underflow. Either document the contract clearly (and have
> uniform-page drivers like stmmac pass truesize =3D 0 to
> xdp_buff_add_frag() so xdp_build_skb_from_buff() derives the exact
> post-shrink `nr_frags * xdp->frame_sz`), or handle xdp_frags_truesize
> adjustment explicitly.
>=20
> > -
> > -	return 0;
> > -}
> > -
> >  BPF_CALL_2(bpf_xdp_adjust_tail, struct xdp_buff *, xdp, int, offset)
> >  {
> >  	void *data_hard_end =3D xdp_data_hard_end(xdp); /* use xdp->frame_sz =
*/
> >  	void *data_end =3D xdp->data_end + offset;
> > =20
> > -	if (unlikely(xdp_buff_has_frags(xdp))) { /* non-linear xdp buff */
> > -		if (offset < 0)
> > -			return bpf_xdp_frags_shrink_tail(xdp, -offset);
> > +	if (offset < 0)
> > +		return xdp_buff_shrink_tail(xdp, -offset);
> > =20
> > +	if (unlikely(xdp_buff_has_frags(xdp))) /* non-linear xdp buff */
> >  		return bpf_xdp_frags_increase_tail(xdp, offset);
> > -	}
> > =20
> >  	/* Notice that xdp_data_hard_end have reserved some tailroom */
> >  	if (unlikely(data_end > data_hard_end))
> > @@ -12851,7 +12779,7 @@ __bpf_kfunc int bpf_xdp_pull_data(struct xdp_md=
 *x, u32 len)
> >  		xdp->data_end +=3D shrink;
> >  		sinfo->xdp_frags_size -=3D shrink;
> >  		delta -=3D shrink;
> > -		if (bpf_xdp_shrink_data(xdp, frag, shrink, false))
> > +		if (xdp_buff_shrink_data(xdp, frag, shrink, false))
> >  			n_frags_free++;
> >  	}
> > =20
> > diff --git a/net/core/xdp.c b/net/core/xdp.c
> > index 1d679e8fd649..055931263413 100644
> > --- a/net/core/xdp.c
> > +++ b/net/core/xdp.c
> > @@ -673,6 +673,95 @@ struct sk_buff *xdp_build_skb_from_buff(const stru=
ct xdp_buff *xdp)
> >  }
> >  EXPORT_SYMBOL_GPL(xdp_build_skb_from_buff);
> > =20
> > +static struct xdp_buff *xdp_buff_shrink_data_zc(struct xdp_buff *xdp,
> > +						int shrink, bool tail,
> > +						bool release)
> > +{
> > +	struct xdp_buff *zc_frag =3D tail ? xsk_buff_get_tail(xdp) :
> > +					  xsk_buff_get_head(xdp);
> > +
> > +	if (release) {
> > +		xsk_buff_del_frag(zc_frag);
> > +	} else {
> > +		if (tail)
> > +			zc_frag->data_end -=3D shrink;
> > +		else
> > +			zc_frag->data +=3D shrink;
> > +	}
> > +
> > +	return zc_frag;
> > +}
> > +
> > +bool xdp_buff_shrink_data(struct xdp_buff *xdp, skb_frag_t *frag,
> > +			  int shrink, bool tail)
> > +{
> > +	enum xdp_mem_type mem_type =3D xdp->rxq->mem.type;
> > +	bool release =3D skb_frag_size(frag) =3D=3D shrink;
> > +	netmem_ref netmem =3D skb_frag_netmem(frag);
> > +	struct xdp_buff *zc_frag =3D NULL;
> > +
> > +	if (mem_type =3D=3D MEM_TYPE_XSK_BUFF_POOL) {
> > +		netmem =3D 0;
> > +		zc_frag =3D xdp_buff_shrink_data_zc(xdp, shrink, tail, release);
> > +	}
> > +
> > +	if (release) {
> > +		__xdp_return(netmem, mem_type, false, zc_frag);
> > +	} else {
> > +		if (!tail)
> > +			skb_frag_off_add(frag, shrink);
> > +		skb_frag_size_sub(frag, shrink);
> > +	}
> > +
> > +	return release;
> > +}
> > +
> > +static int xdp_frags_shrink_tail(struct xdp_buff *xdp, int offset)
> > +{
> > +	struct skb_shared_info *sinfo =3D xdp_get_shared_info_from_buff(xdp);
> > +	int i, n_frags_free =3D 0, len_free =3D 0;
> > +
> > +	if (unlikely(offset > (int)xdp_get_buff_len(xdp) - ETH_HLEN))
> > +		return -EINVAL;
> > +
> > +	for (i =3D sinfo->nr_frags - 1; i >=3D 0 && offset > 0; i--) {
> > +		skb_frag_t *frag =3D &sinfo->frags[i];
> > +		int shrink =3D min_t(int, offset, skb_frag_size(frag));
> > +
> > +		len_free +=3D shrink;
> > +		offset -=3D shrink;
> > +		if (xdp_buff_shrink_data(xdp, frag, shrink, true))
> > +			n_frags_free++;
> > +	}
> > +	sinfo->nr_frags -=3D n_frags_free;
> > +	sinfo->xdp_frags_size -=3D len_free;
> > +
> > +	if (unlikely(!sinfo->nr_frags)) {
> > +		xdp_buff_clear_frags_flag(xdp);
> > +		xdp_buff_clear_frag_pfmemalloc(xdp);
> > +		xdp->data_end -=3D offset;
> > +	}
> > +
> > +	return 0;
> > +}
> > +
> > +int xdp_buff_shrink_tail(struct xdp_buff *xdp, int offset)
> > +{
> > +	if (unlikely(offset < 0))
> > +		return -EINVAL;
> > +
> > +	if (unlikely(xdp_buff_has_frags(xdp))) /* non-linear xdp buff */
> > +		return xdp_frags_shrink_tail(xdp, offset);
> > +
> > +	if (unlikely(offset > xdp->data_end - xdp->data - ETH_HLEN))
> > +		return -EINVAL;
> > +
> > +	xdp->data_end =3D xdp->data_end - offset;
> > +
> > +	return 0;
> > +}
> > +EXPORT_SYMBOL_GPL(xdp_buff_shrink_tail);
> > +
> >  /**
> >   * xdp_copy_frags_from_zc - copy frags from XSk buff to skb
> >   * @skb: skb to copy frags to
> >=20
> > --=20
> > 2.56.1
> >=20
>=20
>=20

--KlukiavoPhCRgcai
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayT09QAKCRA6cBh0uS2t
rG8PAQD1nOFna4FRClXh9B2TfaVPuga9b9EtsEebmBfKX19zFQEAgTwyr7m81QPb
iCx0i0dGi4p7rfGXmxE4dHSfdhV7+Qc=
=d5rv
-----END PGP SIGNATURE-----

--KlukiavoPhCRgcai--

