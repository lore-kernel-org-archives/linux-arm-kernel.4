Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2D10606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 16:49:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ro/ySrV4;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Phs0OBl0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AriinLvc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rL3jMPJjmP8tNPVcg6AXD81D4nAD2fih/IhxaeYmxEE=; b=Ro/ySrV4xyr8qyfjPbsCuwY8iH
	qFfqvIubd6+Xg6s45oPEmWOdbtKaIMQrOsiInk5z20aRoqUSd/NtAAgnqxjR6Rgo6hLUyfo8xPaYl
	Eg+rpDjPRFd0lRN1KStZarn3dgXX2xfLlfD5sqrg+gEDgUNGeohH8D8p7wivgDrQ2SE1t+LzfiV0C
	qQcj1tTcZd3M8xhkAkHIkiSCyLj2HRGfMQByG3Ddc9qkXS5LTeA7CPMsI8h6WCXBW8QBX4eyJrEV/
	HZUWfLLdMT7Id2WY96IJpVZeVaWtIZjNUlpn55dOufDP1mw/qZSCyZ3Jsglx/2kvxzJI1kTG3ZnfV
	L8hQXarQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhK6-0000000G2QS-3K18;
	Thu, 10 Dec 2026 16:48:50 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhK3-0000000G2PV-0B8T
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 16:48:48 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAGLmUp2397350
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 16:48:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=rL3jMPJjmP8tNPVcg6AXD81D
	4nAD2fih/IhxaeYmxEE=; b=Phs0OBl0sT/yYNBa8vuPZ7pzma0iOOMOmL0a0LIB
	CKH+HN3hZzluuHGVzn7pyfJMLVS3G9wXunaZgFQz4jKfWyskQvo3G0rM+S+prBUq
	Yi7uehuSfAA0nBKdMcvXQsOPKcKgMWhHYz9WRmHOA1mTOxxmBVcLDU/4SLiuoFv3
	n+fjz0XjTyVa2rCZXlUe1UvT/bn9h1TMkO42Bq5vbGru0wooG++kTJvAU5f9pgEt
	Gam/qwr3uxgTd5Q7JgttwVW8VPBSE0IFLGNl5O5glSZctP71Vkj1RnQYYYaPDm6L
	DXLp44yKqHTMOivZ7UnEQzGY3dM8kzkcNmXH7t4v4Hq/Rg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfn2naweb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 16:48:46 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55e521df962so10869251cf.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 08:48:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796921325; x=1797526125; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rL3jMPJjmP8tNPVcg6AXD81D4nAD2fih/IhxaeYmxEE=;
        b=AriinLvclCuGBgHhSedj0U/KunErvIL7c2277+IPD8oIFfiV4bVHEhswvmLr5KIDeD
         tq/5wmUtOIheHOj2SBBFUsAYQiU1upcgMtOHFxdb55bw3LCGgBMELotFpNAN/xfRPyaz
         6Ewgv/g8GSQKa22Oi/waqA9bT97mRY+vKs49AL86grDPp+7EVGnbet0hs4Fm2OcclGG4
         RZr1nNk33V1o1QwpznHvXlgzdN9daVjTmfSJneiHZpU1xx7wQBT+LnZVHML6IiMumQtU
         Qhhc/THNVde/JRHictunglE5F6QJAx4NYHZ0nQNVe/3j1kS5+Uk2bev0s5BD1jAKOQC8
         9rOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921325; x=1797526125;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rL3jMPJjmP8tNPVcg6AXD81D4nAD2fih/IhxaeYmxEE=;
        b=L+lESdZWBHG7lB6fZ87pzxQSdxXurBbUYW6LcPg3senqb0wUlIhoVQfdWxupp0dC/f
         zQa5SL6Sp+g8UShxWyUiYPS88OCZj6Nh+DZFnIpTv33JVupJEdhQg3KuEJuccB99lo9g
         FydJqjOXRidtO2K1frig7OrQN6iuBX+05OTTRvtZhw19cA3b2CS9MUZqaX6u4naxr3xa
         XlqLzc/O4zTdippBqH1dGVb1Zk3Isq3AgOOgbqv4sMtTP5M8gd7lBVAbUKi+mJ4fPTfL
         4t/kVVsjqGBvit8/q/ZukwkQvg57hCtyD/+hXvmbob34pp8tgsUpUWRH0aIQU4a4xMsl
         +p1g==
X-Forwarded-Encrypted: i=1; AL+hErHP7wI1Kmcs0VeID5iY90m+EqoTsQVvwcBtyH71DYr1JSXNqcue3gN0hOHYOZBA6XjSObK+UjhdOZ/LZAgB4ZC9@lists.infradead.org
X-Gm-Message-State: APuU4Z/3fOJ1tWmC5rSD3hpan/zVq/91ug1daijBymU1GQm1ERYde+jX
	wswaQQCg+wLjwX/uD5xCGeVkR+RfjozLi+hnSahxRIT2J6Mvu/qA+UdVMWIjriW0YZo3PXuz9hU
	kDfrC2RsStIUMoIABU9DF0EWpvOP1a2UScA5lUqt/GmkGZWC9bLDXAPVpEwSDyiAGLONoJvBBbu
	xpVg==
X-Gm-Gg: AZFdTZdIpS90U9hy9GhdVdRGUSIoX2qTB4zd1UaglegMXdlQgnpvnr3kVNnqQSdbOR+
	qwFBIOudnGMLo7zAPjc4Ykwk5JHM/7xnhKjSNSQAie2XEOUCRY441S2cAvNmHR/rcsdaU37Csil
	1XYWLqFRVQ4PDmxVTBnoyx/Ek5ZuxMzsEobpbCm290ZbB3tB3cHTLfjp2YV40mfk2hLQ2zI5Qsx
	a1ibcFo6BC5OfRJSDnukc1uWxTO8coGYRCm1tgH9T+5oyTLBkWhPrjYlncmQMPPaJ9mLLps7hJK
	yrJuVXPVXQrqxaDEaPDTyjyGKkOEj7/1E1sAcR1xx7ObSPkoOo9XiJfYloC2RgGXlxT+C2222uH
	XQxtOVlrDZK6Yh6q3vRKTz7UP1WxHX+CbA7+2WMLc7K+EcF4jdm4PwWu+B+pLbEQ=
X-Received: by 2002:a05:622a:511:b0:536:7085:1a7d with SMTP id d75a77b69052e-55e990fe6f0mr3742841cf.46.1796921324840;
        Thu, 10 Dec 2026 08:48:44 -0800 (PST)
X-Received: by 2002:a05:622a:511:b0:536:7085:1a7d with SMTP id d75a77b69052e-55e990fe6f0mr3742171cf.46.1796921324058;
        Thu, 10 Dec 2026 08:48:44 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2706be58sm1717385e9.8.2026.12.10.08.48.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:48:43 -0800 (PST)
Date: Thu, 10 Dec 2026 17:48:42 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: netdev-bot+sashiko@kernel.org
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
        edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
        mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
        ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
        john.fastabend@gmail.com, sdf@fomichev.me, boon.leong.ong@intel.com,
        netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        bpf@vger.kernel.org
Subject: Re: [PATCH net] net: stmmac: reject XDP TX frames exceeding
 descriptor limits
Message-ID: <axrX6qQ3597kJ2fx@lore-desk>
References: <20261207-stmmac_xdp_tx_unmap_fix-v1-1-061724dd4624@oss.qualcomm.com>
 <179691515908.3148.17619541300451427670@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="xUl39xo3FUXBchab"
Content-Disposition: inline
In-Reply-To: <179691515908.3148.17619541300451427670@kernel.org>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NiBTYWx0ZWRfX0nvQ//jshYJb
 ojrWfebKI47WOKSTKGy/nZlA371d0VGMTxatcuGQwyRV3+ETGmbTqqwCMYAB6kqerMH3mYL+edQ
 fEYha30Z6304sT0iPlNEZDFyUBngjJTfxJaBS5HJ9bA+9tRsOo7Lh7hif3M/WRkm65NgbvrPCZu
 UhJGgoWVY+67+CHwq4ue+8Apz534Llk/rIru9fAIbpk3EeNfszOz/5lSI/250bdEgmXLF+LtXv1
 XNXbSDB1p+A6Wr15otm8VH95wOvOsKcUw3V7fz+BcVfMNrHfkw9tVDN8EmneZXBCdFb+Y3cmt4A
 0v9KZS1I8UJ9bzxry4A4/GPalaaX38vypZS8t1+a3tUlXsKkVi9t51EQ8/Omjy+XVCBSTTpUt9N
 f5IgWW21/M2h4vk33aLRX8k5NTc2epvbcF/9yLbPLegWK4kr0uCU4ECnhSL8qlrEtp2QiuRyKn4
 qLOYG9GRZPA2l55E5jw==
X-Proofpoint-ORIG-GUID: 9dCe9JAhu9DYjZNbp4wS84YJIfEg4a_z
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NiBTYWx0ZWRfX1BUDualGpJGB
 +1IM81t+6oO94NLdQTAYor7wSSnr0k4CrxRuH3Es5I1DKQHKI99wn6wrcGsbu7uEk4M2s98bi4L
 IVL8U8Ve2pPkq7kJ9F34A5f3jka9LM4=
X-Authority-Analysis: v=2.4 cv=dd4VTnXe c=1 sm=1 tr=0 ts=6b1ad7ee cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=9R54UkLUAAAA:8
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=PJ5TU_-BjCZ0myKeJwgA:9 a=QEXdDO2ut3YA:10
 a=AmTsJE-GJByBFe-M-dQA:9 a=dawVfQjAaf238kedN5IG:22 a=YTcpBFlVQWkNscrzJ_Dz:22
X-Proofpoint-GUID: 9dCe9JAhu9DYjZNbp4wS84YJIfEg4a_z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100066
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_084847_111099_3095A57F 
X-CRM114-Status: GOOD (  39.45  )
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

--xUl39xo3FUXBchab
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Dec 10, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>=20
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 1
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
>=20
> - [High] The patch fixes descriptor-length overflow in only one of
>   stmmac's two XDP transmit paths.
> - [Low] The new GMAC4/XGMAC check in stmmac_xdp_xmit_xdpf(),
>   xdp_get_frame_len(xdpf) > STMMAC_TX_MAX_FRAME_LEN (32767), can never=E2=
=80=A6

ack, I will fix the above issues in v2.

Regards,
Lorenzo

>=20
> --
>=20
> net: stmmac: reject XDP TX frames exceeding descriptor limits
>=20
> This patch adds stmmac_xdp_max_buf_len(), which returns the largest buffer
> length the current descriptor type and DMA mode allow. stmmac_xdp_xmit_xd=
pf()
> now drops any frame whose head or fragment exceeds that length, and rolls
> back the descriptors it has already programmed. On GMAC4/XGMAC it also
> rejects frames whose total length does not fit in the 15-bit TDES3
> packet-size field.
>=20
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index 39a65e9753ab9..7b30914702b68 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > @@ -5294,19 +5294,31 @@ static unsigned int stmmac_rx_buf2_len(struct s=
tmmac_priv *priv,
> >  	return plen > len ? plen - len : 0;
> >  }
> > =20
> > +static int stmmac_xdp_max_buf_len(struct stmmac_priv *priv)
> > +{
> > +	if (dwmac_is_xmac(priv->plat->core_type))
> > +		return BUF_SIZE_16KiB;
> > +
> > +	if (!priv->plat->enh_desc)
> > +		return BUF_SIZE_2KiB - 1;
> > +
> > +	return priv->descriptor_mode =3D=3D STMMAC_RING_MODE ? BUF_SIZE_4KiB
> > +							 : BUF_SIZE_8KiB;
> > +}
>=20
> [Severity: High]
> Should this limit also apply to the AF_XDP zero-copy TX path?
>=20
> stmmac_xdp_xmit_zc() takes the length from the userspace descriptor. It
> passes that length straight through as both the buffer1 length and the
> total frame length:
>=20
> stmmac_xdp_xmit_zc() {
>     ...
> 		if (!xsk_tx_peek_desc(pool, &xdp_desc))
> 			break;
>     ...
> 		stmmac_prepare_tx_desc(priv, tx_desc, 1, xdp_desc.len,
> 				       false, priv->descriptor_mode, true, true,
> 				       xdp_desc.len);
>     ...
> }
>=20
> Before that, the only length checks are the EST max_sdu check and the XSK
> core's chunk_size validation. xdp_umem_reg() allows a chunk_size up to
> PAGE_SIZE. stmmac_xdp_enable_pool() only enforces a minimum frame size.
>=20
> On normal descriptors in ring mode, a process with CAP_NET_RAW can bind a
> zero-copy socket and post a TX descriptor with len between 2048 and 4096.
> That length goes through:
>=20
> stmmac_xdp_xmit_zc()
>   stmmac_prepare_tx_desc()
>     ndesc_prepare_tx_desc()
>       norm_set_tx_desc_len_on_ring()
>=20
> norm_set_tx_desc_len_on_ring() moves the excess into the buffer2 size.
> However, this path never programs des3. ndesc_set_addr() only writes des2,
> and ndesc_release_tx_desc() and enh_desc_release_tx_desc() only clear
> des0/des1.
>=20
> Wouldn't the MAC then fetch buffer2 from address 0 or a stale address?
> That is the same ring-mode problem the commit message describes for
> redirected frames.
>=20
> In chain mode the length is masked instead. On normal descriptors, a
> 2048-byte frame would become a zero-length buffer.
>=20
> Enhanced descriptors in ring mode and GMAC4/XGMAC also look affected when
> PAGE_SIZE is larger than 4096 or 16368, for example on 64K-page kernels.
>=20
> The subject is "reject XDP TX frames exceeding descriptor limits". Is it
> intended that the two XDP TX paths apply different limits to the same
> descriptor fields?
>=20
> [ ... ]
>=20
> > @@ -5321,6 +5333,16 @@ static int stmmac_xdp_xmit_xdpf(struct stmmac_pr=
iv *priv, int queue,
> >  		return STMMAC_XDP_CONSUMED;
> >  	}
> > =20
> > +	/* On GMAC4/XGMAC the total frame length is stored in the 15-bit
> > +	 * TDES3 packet-size field (TDES3_PACKET_SIZE_MASK/XGMAC_TDES3_FL).
> > +	 * Checking each buffer individually is not enough because their sum
> > +	 * can still overflow this field, for example for a multi-buffer frame
> > +	 * received via XDP redirect.
> > +	 */
> > +	if (dwmac_is_xmac(priv->plat->core_type) &&
> > +	    xdp_get_frame_len(xdpf) > STMMAC_TX_MAX_FRAME_LEN)
> > +		return STMMAC_XDP_CONSUMED;
>=20
> [Severity: Low]
> Can this check ever be the one that rejects a frame?
>=20
> The comment cites "a multi-buffer frame received via XDP redirect". For
> redirected frames, __xdp_enqueue() in kernel/bpf/devmap.c already does:
>=20
> 	err =3D xdp_ok_fwd_dev(dev, xdp_get_frame_len(xdpf));
>=20
> That limits the total length to the stmmac MTU plus 18 bytes. While XDP is
> attached, the MTU is capped at ETH_DATA_LEN.
>=20
> A devmap egress program that runs later from bq_xmit_all() cannot grow the
> frags either. bpf_xdp_frags_increase_tail() returns -EOPNOTSUPP because t=
he
> devmap rxq has frag_size =3D=3D 0.
>=20
> XDP_TX frames are always linear, because stmmac_rx() drops rx_not_ls fram=
es
> in XDP mode. The new len > max_buf_len check already limits the head to
> BUF_SIZE_16KiB.
>=20
> Together these keep the total well below 32767. If the check is only
> defensive, could the comment and the commit message say so? Both currently
> describe it as closing an overflow that can happen today:
>=20
>   On GMAC4/XGMAC the total frame length is additionally encoded in the
>   15-bit TDES3 packet-size field, which the per-buffer checks cannot boun=
d.
>=20
> [ ... ]
>=20
> --=20
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261207-stmmac_xdp_tx_unmap_fix-v1-1-061724dd4624%40oss.qualcomm.com

--xUl39xo3FUXBchab
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxrX6gAKCRA6cBh0uS2t
rFXCAP4p4vZOueFmxv349g+G5qKhb1RpiOEQISzMwlQCs9sWhgEAqbvSm9rhRA0X
V8+5ZgAPbHsrQhiIQ08aJUj3WMTNnQc=
=wu89
-----END PGP SIGNATURE-----

--xUl39xo3FUXBchab--

