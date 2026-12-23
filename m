Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67C18606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 18:57:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dztrpNKE;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QiuFXSd9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Et/8vqkWjyI9Wab9XutqHqi3daLJnSQQVpWJ6eZHbuI=; b=dztrpNKEBwsCGb8yJoar6i9Ggj
	jU2Viym916BaNAw7ozUG8yod1kJkyGiPKz8Q/IAQzqoJzrU+duNHEYoCP3INr6bNGHDItZpCpkk9d
	jjwvTwUR3/G14y0IQ2ZzZLv5VxdY/g3U2PDZT3MqHm4q2DF4/5/pcDYBPDwL4YCb9gRfMcg1SYoJ7
	vVGLNCbnhBbQzsqUIBCm0cl1kfytxaTLrSMiu34ZelUIAJb4t8o7gAkYoK9BrRmT0ckP0DaqNiDEl
	LZfjZZxYFhZFjEaSU8gnTaxo2AtZhTtEi8ijO/iODchxO57xOMajG5ioffs3ou9QOVx034F926Zmc
	j8eBDu4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgRWJ-0000000E15C-0cHI;
	Wed, 23 Dec 2026 18:57:03 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgRUi-0000000E0z5-2vjr
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 18:55:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 075C6447F7
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 18:55:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E37581F008B5
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 18:55:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798052122;
	bh=Et/8vqkWjyI9Wab9XutqHqi3daLJnSQQVpWJ6eZHbuI=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=QiuFXSd9AjObONc7KG+J8YWm6gPxVmxCeRRCIZgRPRNZXGSCoS9ItaPvhUKBT26JB
	 FAMFpE2nKA9N17s0sMcc0lzkGl9O8MDnR9PtGXPOrXArivrEhA2fymIkoOwwqFzPoJ
	 pOONMjlNB3/U2IVAyX8wrPm0TeLahe/TZ+HQDxRZZUxWsZnafO7zTkPbf12uUWkHBY
	 zThwJVbS1LMhgQwpCnEkeBdRCG+R4/x50hYwXY4ZnPRAYID8dZWXI4fzkIn5S4Vzak
	 TD9P4lzMMugKeYLmXkEets+CKEcHPCC2ZDPtpzgL+1HRdcdnEH8UPP20UzVtUiVFVE
	 we8F5efy81HpQ==
Received: by mail-vk1-f176.google.com with SMTP id 71dfb90a1353d-5f1c50656d8so711494e0c.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 10:55:22 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHoEJf1FlEfA1XL3fiSeDH0WrdjPU+ix2t5Oo4TpU/IBTGaWN1A/ZBcSc/Qop7JCrY7D733G19UwaVa7HW4GSeJ@lists.infradead.org
X-Gm-Message-State: AB4q+uHoHQ119BWU4kPilm0lwoifwFuN3pBiWEMRevpp7+bE6aCpaxYP
	+IuDeThL0XRkP+ZmsnYgfSHDJYb25aKeWMzyXTe/oAsXfy7BKBFr/GtXQEBPxykOXNYbT0/KgM3
	e72MEEmkXv3/vguYpmEJVb4zHki/OfaE=
X-Received: by 2002:a05:6122:8f89:b0:5ef:f645:f785 with SMTP id
 71dfb90a1353d-5f1f4b07805mr2033740e0c.3.1798052121865; Wed, 23 Dec 2026
 10:55:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261221184837.3003136-2-wens@kernel.org> <179805179088.179043.10855891034718382255@kernel.org>
In-Reply-To: <179805179088.179043.10855891034718382255@kernel.org>
From: Chen-Yu Tsai <wens@kernel.org>
Date: Thu, 24 Dec 2026 02:55:07 +0800
X-Gmail-Original-Message-ID: <CAGb2v64vjAPmaphc09am=37ZpMZf4pzVYTDEGU_RQZHUdSbrzg@mail.gmail.com>
X-Gm-Features: Aa3M54qit8b4jPgvw2vOL02f9O3UdInwuJ2kV8Oxr-0gHOjrQdwc7L7QVE26t4U
Message-ID: <CAGb2v64vjAPmaphc09am=37ZpMZf4pzVYTDEGU_RQZHUdSbrzg@mail.gmail.com>
Subject: Re: [PATCH net v3 1/2] net: stmmac: Explicitly limit normal
 descriptor buffer sizes
To: netdev-bot+sashiko@kernel.org
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, 
	netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	aiyengar1990@gmail.com, david.laight.linux@gmail.com, 
	james.hilliard1@gmail.com, lorenzo.bianconi@oss.qualcomm.com, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: wens@kernel.org
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 24, 2026 at 2:49=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] The patch fixes only the RX half of the normal-descriptor
>   problem.
>
> --
>
> net: stmmac: Explicitly limit normal descriptor buffer sizes
>
> The patch caps normal-descriptor RX buffers at a 16-byte-aligned 11-bit
> limit (NDESC_RX_BUF_MAX, 2032 bytes). It also removes the RBS2
> programming from ndesc_rx_set_on_ring(), since no RDES3 buffer 2
> address is ever set. On the TX side it only replaces BUF_SIZE_2KiB - 1
> with FIELD_MAX(TDES1_BUFFER1_SIZE_MASK) in
> norm_set_tx_desc_len_on_ring().
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/descs_com.h b/drivers/=
net/ethernet/stmicro/stmmac/descs_com.h
> > index 9d1a94a4fa49c..9ac37f53d556f 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/descs_com.h
> > +++ b/drivers/net/ethernet/stmicro/stmmac/descs_com.h
> > @@ -55,16 +55,8 @@ static inline void enh_set_tx_desc_len_on_ring(struc=
t dma_desc *p, int len)
> >  }
> >
> >  /* Normal descriptors */
> > -static inline void ndesc_rx_set_on_ring(struct dma_desc *p, int end, i=
nt bfsize)
> > +static inline void ndesc_rx_set_on_ring(struct dma_desc *p, int end)
> >  {
> > -     if (bfsize >=3D BUF_SIZE_2KiB) {
> > -             int bfsize2;
> > -
> > -             bfsize2 =3D min(bfsize - BUF_SIZE_2KiB + 1, BUF_SIZE_2KiB=
 - 1);
> > -             p->des1 |=3D cpu_to_le32(FIELD_PREP(RDES1_BUFFER2_SIZE_MA=
SK,
> > -                                               bfsize2));
> > -     }
> > -
> >       if (end)
> >               p->des1 |=3D cpu_to_le32(RDES1_END_RING);
> >  }
> > @@ -80,7 +72,7 @@ static inline void ndesc_end_tx_desc_on_ring(struct d=
ma_desc *p, int end)
> >  /* The maximum buffer 1 size is 2KiB - 1, limited by the mask width */
> >  static inline void norm_set_tx_desc_len_on_ring(struct dma_desc *p, in=
t len)
> >  {
> > -     unsigned int buffer1_max_length =3D BUF_SIZE_2KiB - 1;
> > +     unsigned int buffer1_max_length =3D FIELD_MAX(TDES1_BUFFER1_SIZE_=
MASK);
> >
> >       if (unlikely(len > buffer1_max_length)) {
> >               p->des1 |=3D cpu_to_le32(FIELD_PREP(TDES1_BUFFER2_SIZE_MA=
SK,
>
> [Severity: High]
>
> The RBS2 programming is removed from ndesc_rx_set_on_ring() above
> because the buffer 2 address is never programmed for normal
> descriptors. Does the same problem remain on the TX side here?

This is a pre-existing issue, unrelated to this patch.

> FIELD_MAX(TDES1_BUFFER1_SIZE_MASK) and BUF_SIZE_2KiB - 1 are both 2047,
> so this hunk doesn't change behavior. For len > 2047,

So Sashiko already says that behavior isn't changed. Great.

> norm_set_tx_desc_len_on_ring() still writes a non-zero TBS2.
>
> In stmmac_xmit(), the jumbo path is only taken for enhanced
> descriptors:
>
>         if (enh_desc)
>                 is_jumbo =3D stmmac_is_jumbo_frm(priv, skb->len, enh_desc=
);
>
> This means every normal-descriptor frame goes through
> stmmac_set_desc_addr()->ndesc_set_addr(), which only writes des2.
> stmmac_prepare_tx_desc() is then called with the full nopaged_len, or
> with frag_size for each frag.
>
> Nothing on this path writes TDES3. It is either 0 (zeroed memory, or
> reset by clean_desc3()) or a timestamp value written back by the
> hardware.
>
> In ring mode, would the DMA fetch TBS2 bytes from that TDES3 bus
> address? If so, those bytes go on the wire in place of skb bytes
> 2047..len-1. Without an IOMMU this reads memory near physical address
> 0. With an IOMMU it would fault.
>
> In chain mode, for example dwmac-sun8i, norm_set_tx_desc_len_on_chain()
> only masks the length:
>
>         p->des1 |=3D cpu_to_le32(len & TDES1_BUFFER1_SIZE_MASK);
>
> A 2048-byte buffer becomes 0 and a 3000-byte buffer becomes 952. Is
> the frame silently truncated there?
>
> This looks reachable. For normal descriptors, max_mtu is
> SKB_MAX_HEAD(NET_SKB_PAD + NET_IP_ALIGN), about 3.7KiB.
> stmmac_change_mtu() only checks the TX FIFO size, which is 2048 on
> dwmac-rk and 4096 on dwmac-sun8i.
>
> With an MTU above roughly 2033, any local UDP or ICMP sender can
> produce a linear skb with headlen > 2047. The listed tests only cover
> RX frames of 2032..2047 bytes at MTU 2022/2030 on RK3328. None of them
> put more than 2047 bytes into a single TX buffer.
>
> The mode-specific jumbo_frm() helpers in chain_mode.c and ring_mode.c
> would not help even if they were reached. They use bmax =3D
> BUF_SIZE_2KiB, which also does not fit the 11-bit TBS1 field.
>
> The commit message says the patch will:
>
>   explicitly limit normal descriptor buffer sizes from their 11-bit
>   descriptor masks
>
> It also says the TX buffer 1 limit "is likewise derived directly from
> the 11-bit mask".
>
> Could normal-descriptor TX buffers be limited to 2047 bytes and split
> across descriptors, each with its own des2? Alternatively, could
> max_mtu be capped for normal descriptors? Either way, TBS2 would no
> longer be programmed without a TDES3 address.
>
> This matters because the patch is tagged for stable, and the TX
> corruption would go there with it.

It's pre-existing. Out of scope for this patch.

> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261221184837.3003136-1-wens%40kernel.org

