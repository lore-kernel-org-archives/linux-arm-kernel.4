Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13556606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 15:51:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X0OX48Fh;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hkSXJiIv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4Jcg/+mkaMkzC0ULkel+FCuq1cvSfNgnWKJ81JFIOSs=; b=X0OX48FhbWMl7DDUmM+k0FoHCx
	G8F+RMxb/LQs1yIBi5pH/EXbl7imus/jcTBgA+st/R1X5T1Oq+9OCN7S3lGV61boEBl6dUwXiLj6a
	BaLvCc4mH3IB+JDVpvb5nDz7/3W4Qhn9Jg8uPup1/y3A9Ebicd3o6MjRKRgqGbGJwumOTTTB230qu
	9VloF4NVZ3StPrmMbbM6jFwxYAalCX8ieNpoG4mvMfnWNaIjH2UN7O/cNRe3ABcQmo6gXQTioIzcZ
	ncaUonMFKLqiRJ1275PlXpQYqppTTJCzFDbJ7b+PCwCRme3BZbr6vHHOSgABB6qpjkZxybV5ejP+e
	4ukBh21g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVZ2-00000000prg-3DoC;
	Fri, 04 Dec 2026 15:51:12 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVYs-00000000ppe-3Usl
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 15:51:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 964DF46238
	for <linux-arm-kernel@lists.infradead.org>; Fri,  4 Dec 2026 15:51:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B7CE1F00937
	for <linux-arm-kernel@lists.infradead.org>; Fri,  4 Dec 2026 15:51:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796399462;
	bh=4Jcg/+mkaMkzC0ULkel+FCuq1cvSfNgnWKJ81JFIOSs=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=hkSXJiIv1/4xJCuRnE3GodMztNLQMHk4DCiigersU4uNNbVph7MBaVJL6IRMtXUTU
	 neAoBA2kykH7WoRXokJxxbnnNQHT4McQs7x32YwFDpzS0YWtxTepaZ8GJWu6yhtjZ5
	 YpMrDDmG+sNOA6oakjDmI+gFjkIzm37rva1MnTHU00Cd04Gs/TqT/z1PKyxzz7euPT
	 5eP8b0iecX/9d6RPk7bBDZyqSM16GcqHYKexNGIVv9BG8rQB2bP2LqkOo7Vl0qg17M
	 MgRSbcNcCrZ5U7VrknWtccuB1uM8Sr1qZFrY25BZZ7CQeG7cLP8unMJS7A0oxOweBr
	 aMcQW/q5jIWcg==
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5be3ed646a5so1293831e87.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 07:51:02 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEaJuOzvcwmGAvbJ2Ty7rTNFvkNeLm8a0FZh0fBJQkkmrMxgi7X4S/j7jnz75z7KvZCcTGS3tpuOGkoMk+uOkaq@lists.infradead.org
X-Gm-Message-State: APuU4Z81pOLddyPEZ6tzGYvjLpJS73QtE/WWD3BcAdAa+SJcrcTUkal9
	iWddUpAwew6Had7PHDZg/Gy6Z/njjFebXnx3IgfnVsvZf7CqopskQ8AjJDg49chFdGEkpr/Pxv4
	8jTXeMOF193aKBGzuSWBDvprV49s0XYo=
X-Received: by 2002:a05:6512:31d5:b0:5c1:4f88:9af6 with SMTP id
 2adb3069b0e04-5c38619ca28mr578203e87.54.1796399460874; Fri, 04 Dec 2026
 07:51:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261128-stmmac-ndesc-tx-len-v1-1-69f737224dc0@gmail.com> <f12f2638-df9a-403e-a5e5-481d0badf1a8@bootlin.com>
In-Reply-To: <f12f2638-df9a-403e-a5e5-481d0badf1a8@bootlin.com>
From: Chen-Yu Tsai <wens@kernel.org>
Date: Sat, 5 Dec 2026 00:50:47 +0900
X-Gmail-Original-Message-ID: <CAGb2v65je-3YxZbxvW4c3s8WtOKLNzSZWY5+6cuQE=9C5fj-Eg@mail.gmail.com>
X-Gm-Features: Aa3M54pDTNu2JmUq0RDQRECzSNHX5aj5qrwCRfNxv_pv5j0gQ1t2QTmGexiBz0Q
Message-ID: <CAGb2v65je-3YxZbxvW4c3s8WtOKLNzSZWY5+6cuQE=9C5fj-Eg@mail.gmail.com>
Subject: Re: [PATCH net] net: stmmac: Drop TX buffers too long for normal descriptors
To: Maxime Chevallier <maxime.chevallier@bootlin.com>, aiyengar1990@gmail.com
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
	linux-arm-kernel@lists.infradead.org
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Fri, Dec 4, 2026 at 9:28=E2=80=AFPM Maxime Chevallier
<maxime.chevallier@bootlin.com> wrote:
>
> Hi,
>
> On 11/28/26 20:00, Arun Iyengar via B4 Relay wrote:
> > From: Arun Iyengar <aiyengar1990@gmail.com>
> >
> > Sashiko found in [1] that stmmac_xmit() does not check buffer sizes for
> > normal descriptors, whose size field has 11 bits. As Chen-Yu Tsai noted
> > in [2], only enhanced descriptors take the jumbo path that splits
> > buffers, since commit 29896a674c8e ("stmmac: fix chained mode"). A
> > longer buffer gets its size cut in chain mode, and in ring mode its
> > rest goes to buffer 2 at DES3, which is 0.
> >
> > Such skbs come from MTUs above one buffer, and from act_mirred and BPF
> > redirect, which do not check the MTU. Drop them and count them in
> > tx_dropped.
> >
> > Link: https://lore.kernel.org/r/179542841718.3135.3290374626862889297@k=
ernel.org [1]
> > Link: https://lore.kernel.org/r/CAGb2v66oxp7G92psuF-pQsha5doh47j2gSMiTY=
7PAB2dYfozUw@mail.gmail.com [2]
> > Fixes: 48febf7e6476 ("stmmac: allow mtu bigger than 1500 in case of nor=
mal desc (V4)")
> > Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
> > ---
>
> Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
>
> Maxime
>
> > Tested on an H616 (chain mode) with skbs of 1600 to 9000 bytes from
> > tc mirred at MTU 1500. Without this patch, TX stops at a 2048-byte
> > linear skb until the TX watchdog resets it. With it, every skb with a
> > buffer of 2048 bytes or more is dropped and counted, and TX stays up.
> > Ring mode is untested. AF_XDP zero-copy TX has the same gap and is not
> > covered.
> >
> > Developed with Claude (Anthropic), which wrote the code and the commit
> > message. I reviewed every change.
> > ---
> >  drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 25 +++++++++++++++=
++++++++
> >  1 file changed, 25 insertions(+)
> >
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index a685ce4638f6..f21f7fc1beb7 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > @@ -2033,6 +2033,25 @@ static void stmmac_set_tx_dma_last_segment(struc=
t stmmac_tx_queue *tx_q,
> >       tx_q->tx_skbuff_dma[entry].last_segment =3D true;
> >  }
> >
> > +/* Normal descriptors have an 11-bit buffer size */
> > +static bool stmmac_ndesc_tx_too_long(struct stmmac_priv *priv,
> > +                                  struct sk_buff *skb)
> > +{
> > +     unsigned int i;
> > +
> > +     if (priv->hw->desc !=3D &ndesc_ops)
> > +             return false;
> > +
> > +     if (skb_headlen(skb) >=3D BUF_SIZE_2KiB)

I plan on sending a patch to drop BUF_SIZE_2KiB down to 2044 to fix the
RX path, and align it with BUF_SIZE_8KiB and BUF_SIZE_16KiB size reductions=
.

It will still work here, just be constrained a bit more. Or you could use
FIELD_MAX(TDES1_BUFFER1_SIZE_MASK) here instead?


ChenYu

> > +             return true;
> > +
> > +     for (i =3D 0; i < skb_shinfo(skb)->nr_frags; i++)
> > +             if (skb_frag_size(&skb_shinfo(skb)->frags[i]) >=3D BUF_SI=
ZE_2KiB)
> > +                     return true;
> > +
> > +     return false;
> > +}
> > +
> >  /**
> >   * __init_dma_tx_desc_rings - init the TX descriptor ring (per queue)
> >   * @priv: driver private structure
> > @@ -4889,6 +4908,12 @@ static netdev_tx_t stmmac_xmit(struct sk_buff *s=
kb, struct net_device *dev)
> >               }
> >       }
> >
> > +     if (unlikely(stmmac_ndesc_tx_too_long(priv, skb))) {
> > +             dev_kfree_skb(skb);
> > +             priv->xstats.tx_dropped++;
> > +             return NETDEV_TX_OK;
> > +     }
> > +
> >       if (unlikely(stmmac_tx_avail(priv, queue) < nfrags + 1)) {
> >               if (!netif_tx_queue_stopped(netdev_get_tx_queue(dev, queu=
e))) {
> >                       netif_tx_stop_queue(netdev_get_tx_queue(priv->dev=
,
> >
> > ---
> > base-commit: 28a371228d4eb4857cc31eeb1a0d7d01e9c3ea2f
> > change-id: 20261127-stmmac-ndesc-tx-len-ef99cde11a8b
> >
> > Best regards,
> > --
> > Arun Iyengar <aiyengar1990@gmail.com>
>

