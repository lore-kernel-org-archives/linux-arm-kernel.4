Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74A28606A329
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 02:54:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cxZ9N2zB;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kQMo/5s5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:
	In-Reply-To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=B1dNwUvfYcqOJVvN3ZkEqU7YQcOnpW5DVldU2pQIN50=; b=cxZ9N2zBkYP2GptlO97BtIGg0C
	OyodGfLKRJ08j+kNk7aFVP1WKi2W9hbIjuWht0ZzwrroiwyC9DAi7up2sbP/h7bpPCT1cVEBHyEhl
	kAbAkk2XWsFB9uk2+f5H3egTHMqv6+jZiaF3Fpb4AltdqUhLJQhWnZzd8al8vYLlecrnUKKkZc1I5
	rblSbWO1chCZ1zAlhcAGbHqNHEbK4Td0oqJda4QXmi9OqYp8bMSvjupdHDb5fQw0TyCWnuVtHe1+R
	S6DPsp7ttnFFFu4mdGTjmxgpj+Afj7xIt7Tehemipcvl49jPQUFE01LMQcbnTxlptDiPpjjZW/kEI
	xG2CvTcA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbqmK-0000000H8Kx-1BtH;
	Fri, 11 Dec 2026 02:54:36 +0000
Received: from mail-qk1-x748.google.com ([2607:f8b0:4864:20::748])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbqmH-0000000H8KU-0Gbt
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 02:54:34 +0000
Received: by mail-qk1-x748.google.com with SMTP id af79cd13be357-93f33438950so88959985a.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 18:54:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796957671; x=1797562471; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=B1dNwUvfYcqOJVvN3ZkEqU7YQcOnpW5DVldU2pQIN50=;
        b=kQMo/5s5nc01o2EzNeDTEtzf8cf+tYCdhe+dstQMusOgn7EAMnjvpOi7zLC0SqtLww
         boZIqmBNyKf76XotDWIUwy6V6MekDYVySs83/HY1DFvbNuxw5fC/SpPTokIldcxNa9LR
         L+059wpPmlrrKgp0il0IbqR9YB5v4xbqZvUjM8rY/CAjfXhdGy6GMNV9eehyN8Y1/Ugi
         9XFwvKjeh/A5Mo5guZoZvNnsizzSXl6mxNim/0uTZCvNuEhp+quPOYjevRYzb3SBShLl
         ESIPJNGDMIfXHpc/IJ5fFA7pRATivf8n8/BER5jMu7q0mX1yyQI0Z1ESt8Xou2a737TE
         VdRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957671; x=1797562471;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B1dNwUvfYcqOJVvN3ZkEqU7YQcOnpW5DVldU2pQIN50=;
        b=GFz58o0ih+1zTp2BgK3bCrpgEhSxv0VSWKMM9rFW7XaH/X5hI1yXR6mvt2+ktdc1ak
         f+9ZmQSTUccUUxGFpsHMiSajJJHNvabp8HiBRuMXZkWH4LbQvFZt8O4UUXnMQvsMc7qX
         8ihHb7cBDZbzeWKiLmbw9LTc7qw2FsklSXKYgqWkY4iV5SllTAktAYMA8hvX4ALA7TLA
         v9y9LmJeUVBwgf5wgze63IbWH1WIJTQ69xnlB+zhh8Ks87ZDUeZlUfeV7asgNDRC+KDu
         Wy4C7JiibwkTUtgCU2xUAPgqF82wuv9n07GarEOaCTkz/tsnJxIS8IwaXOZbcKJyks8e
         UNtw==
X-Forwarded-Encrypted: i=1; AL+hErF+Foq8F2HWB4WL+jDJK//Zo0O/1HTsD4QnaD9CcX98aKlGIHzFPXMf1LbV3sL7L/o7kMDAnkt4CxWDb0hPqM7B@lists.infradead.org
X-Gm-Message-State: APuU4Z84LH1jA0Vz3BkqGsgL47lP4MsiSO00t2hxVc1hTTunBFLb+B9x
	vlCMvAD7dlB73wz+xa68Lta0iW/2Ks4nfn0Mk1ayQA0I2HJ/qZ8Jje0YFjwdasax8NDOgIePwle
	za+yE9bw+8A==
X-Received: from qvwl2.prod.google.com ([2002:ad4:4bc2:0:b0:923:b353:e8f5])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:2987:b0:949:75f1:e5fe
 with SMTP id af79cd13be357-94ae6f0c192mr168198785a.73.1796957670547; Thu, 10
 Dec 2026 18:54:30 -0800 (PST)
Date: Thu, 10 Dec 2026 21:54:29 -0500
In-Reply-To: <axRasA7KMW4sZXZ2@lore-desk>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261204-stmmac-rx-mb-v14-5-5506796fd39e@oss.qualcomm.com>
 <179646788378.3146.10539328034123068463@kernel.org> <axRasA7KMW4sZXZ2@lore-desk>
Message-ID: <willemb.2f46da59961e7@google.com>
Subject: Re: [PATCH net-next v14 5/5] net: stmmac: rework stmmac_rx to support
 XDP rx multi-buff
From: Willem de Bruijn <willemb@google.com>
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>, netdev-bot+sashiko@kernel.org
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, ast@kernel.org, 
	daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com, 
	sdf@fomichev.me, Jose.Abreu@synopsys.com, boon.leong.ong@intel.com, 
	horms@kernel.org, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, 
	martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev, 
	jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev, 
	matthew.gerlach@altera.com, boon.khai.ng@altera.com, linux@armlinux.org.uk, 
	willemb@google.com, netdev@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, bpf@vger.kernel.org, nb@tipi-net.de
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_185433_119571_D48810D0 
X-CRM114-Status: GOOD (  32.62  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-19.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Lorenzo Bianconi wrote:
> > Thank you for your contribution! Sashiko AI review found 2 potential
> > issue(s) to consider.
> >=20
> > Critical: 0 =C2=B7 High: 0 (1) =C2=B7 Medium: 1 =C2=B7 Low: 1
> >=20
> > If you believe none of the issues are legitimate, please reply to each
> > issue of Medium severity or higher and explain why the AI is wrong.
> > If any of them are legitimate and you plan to respin, please let patchw=
ork
> > know by including "pw-bot: cr" as a separate line at the end of your re=
ply
> > (one such reply per series is enough).
> >=20
> > - [Medium] TX descriptor buffer-length field overflow on XDP_TX of a
> >   tail-grown fragment.
> > - [Low] net: stmmac: stale xdp_frags_truesize after
> >   xdp_buff_shrink_tail()
> >=20
> > Pre-existing issues:
> > - [High] Concurrent lockless page_pool direct recycling from a differen=
t
> >   NAPI context.
> >=20
> > --
> >=20
> > net: stmmac: rework stmmac_rx to support XDP rx multi-buff
> >=20
> > This commit reworks stmmac_rx() to collect every descriptor of a frame
> > in an xdp_buff kept in rx_q->state, so the XDP program sees the whole
> > frame, including any fragments. Fragmented frames only go to programs
> > loaded with BPF_F_XDP_HAS_FRAGS, and the skb is built with
> > xdp_build_skb_from_buff(). The xdp_rxq is now registered with the
> > page_pool page size as frag_size, so bpf_xdp_adjust_tail() can grow
> > fragments.
> >=20
> > > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driv=
ers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > > index c429cb9e1ccbe..0edc92d5fb306 100644
> > > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> >=20
> > [ ... ]
> >=20
> > > @@ -2351,6 +2349,10 @@ static int __alloc_dma_rx_desc_resources(struc=
t stmmac_priv *priv,
> > >  		goto err_free_buf_pool;
> > >  	}
> > > =20
> > > +	rx_q->queue_index =3D queue;
> > > +	rx_q->priv_data =3D priv;
> > > +	rx_q->napi_skb_frag_size =3D PAGE_SIZE << pp_params.order;
> > > +
> > >  	if (priv->extend_desc)
> > >  		rx_q->dma_erx =3D addr;
> > >  	else
> > > @@ -2362,7 +2364,8 @@ static int __alloc_dma_rx_desc_resources(struct=
 stmmac_priv *priv,
> > >  	else
> > >  		napi_id =3D ch->rx_napi.napi_id;
> > > =20
> > > -	ret =3D xdp_rxq_info_reg(&rx_q->xdp_rxq, priv->dev, queue, napi_id)=
;
> > > +	ret =3D __xdp_rxq_info_reg(&rx_q->xdp_rxq, priv->dev, queue, napi_i=
d,
> > > +				 rx_q->napi_skb_frag_size);
> >=20
> > [Severity: Medium]
> > Registering a frag_size here turns on bpf_xdp_frags_increase_tail() for
> > this rxq. Can a frags-capable program now grow a fragment beyond what a
> > single TX descriptor can describe?
> >=20
> > stmmac_rx() attaches the buf2 payload as a fragment at offset 0:
> >=20
> >     if (!stmmac_build_xdp_frags(priv, rx_q, buf2_len,
> >                                 buf->sec_page, 0,
> >                                 dma_dir, &ctx.xdp)) {
> >=20
> > This happens on any core with buf2 capability (GMAC4/XGMAC), not only
> > with SPH. GMAC4 also sets GMAC_CONFIG_JE, so frames longer than
> > dma_buf_sz can use buf2 or several descriptors even at MTU 1500.
> >=20
> > With frag_size equal to PAGE_SIZE << order, bpf_xdp_adjust_tail() can
> > grow the last fragment to the full page_pool page. That is 16384 bytes
> > on 16K-page kernels and up to about 64K on 64K-page kernels.
> >=20
> > If the program then returns XDP_TX, stmmac_xdp_xmit_xdpf() puts each
> > fragment into one descriptor and never checks the length:
> >=20
> >     int len =3D frag ? skb_frag_size(frag) : xdpf->len;
> >     ...
> >     stmmac_prepare_tx_desc(priv, desc, !i, len, false, ...
> >=20
> > The descriptor helpers then mask the length to 14 bits:
> >=20
> > dwmac4_rd_prepare_tx_desc():
> >     p->des2 |=3D cpu_to_le32(len & TDES2_BUFFER1_SIZE_MASK);
> >=20
> > dwxgmac2_prepare_tx_desc():
> >     p->des2 |=3D cpu_to_le32(len & XGMAC_TDES2_B1L);
> >=20
> > Wouldn't a 16384-byte fragment be programmed as a 0-byte buffer, and
> > larger ones wrap modulo 16K? The descriptor would then disagree with th=
e
> > mapped length and with the total frame length in TDES3. That could put
> > truncated or malformed frames on the wire, or cause TX DMA errors.
> >=20
> > On 64K-page kernels the linear head could already hit this before this
> > patch. The fragment case is new.
> >=20
> > Should frag_size be capped, or should stmmac_xdp_xmit_xdpf() reject
> > buffers over the hardware per-buffer limit?
>=20
> This issue is real, but it has not been introduced by this patch since we=
 can
> have the same issue even on the head of the xdp_buff, not just on the fra=
gment.
> I think we should fix it with a dedicated patch.

This appears to not hold with 16K pages, running GMAC4 or XGMAC (14-bit
TDES2_BUFFER1_SIZE_MASK / XGMAC_TDES2_B1L, max 16383 bytes)

(Not sure how likely such a config is with this device.)

