Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 177AF606A339
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 08:33:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qovljOn1;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f9kN82DP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3v381EnAsFLzdmk5uXc2DjZ+cOz+UqoV79xzHAFuyDY=; b=qovljOn1Tm0WpX8j4kP1wzMNwj
	PdI7DZcsltkKS4QGPbzh/l1G1wM4B+1olHtiSL81BSaGsqg00xzz7n9lT0ForwlBexKk1hID79AWE
	hxKTnexcme0UIsVkMWg84dNr6OwLK4ELXq+VbrO0G4pVZD1YqjmwPvv6wM6t4Hbrmi1R7FVXz+tv1
	hLqFPfdQFVfJ0JifBL59MQX+RPU1UL82a88SpE38rlgG8FCOe51DY1z0Abdu04qjC3HmgFpk/GRiT
	xxouEaK5R03WmKxGg0ujYHdWwlT2GWEop93r/y+YpJVMWqLmrlLzzWGdFQr5C7/A1MKJi7P6cd2jq
	Famdc4hQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf0s-0000000496w-01lT;
	Sun, 13 Dec 2026 08:32:58 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf0o-0000000495B-2nsd
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 08:32:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E8CB160F15
	for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 08:32:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1A721F01571
	for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 08:32:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150773;
	bh=3v381EnAsFLzdmk5uXc2DjZ+cOz+UqoV79xzHAFuyDY=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=f9kN82DPknqQBcS0FBgvzT7d6AfUy3CMoP/ZQ0Jx2S5nO87wDt5+UwJ3+jaCB9GRn
	 ezM96ep9wW0kELvIkCWDOFu2P4cjbgAR0PskiFrHoPJiWMwsuanPTCPePK73SOsGnR
	 XHoUEK/gik6aML9QtsHr2SzznqTe1XlbWyGL4O8FkOsBxHEbdezkrIsQNIyK/o5A6K
	 QXdOlrtxjI/qmizEmogB0tNtrG2C47zAD+PtSwRs/cSMnMGKvELu/tq8EWYJ5KPdYM
	 rqTXRYdy/hQLOk0o7sAth3zIFEN3MY99QM6DYoGu5KF9f/jMiK9GGp/QlpHlGJN8dD
	 Rldafjl8w9u6g==
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3ae7d1ce1bfso24423301fa.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 00:32:53 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFZ3H90wtDehmGhXTriJf3Co057z5R38R5aT0zZMCIV6tRqQnk5JhRciidmUoLC5KhrmTBannaxhRwjhStdJ6S2@lists.infradead.org
X-Gm-Message-State: AB4q+uHQPiTTwR/66VQgOh9vs4cS18DWMo7+Pw5rspjSN3c0tbX5HcwD
	p3uGcRyS4Jv6Ms6gINhJUw5g3rRXcY3kgZIHaITuO+7clhiw1GHEVe4lNO8VpCxej/nt7QGIxZM
	oSTT7Nu4iPpNQpOdzACTT1zl1Koq+Kt0=
X-Received: by 2002:a05:651c:1a0b:b0:3b0:2733:a9c4 with SMTP id
 38308e7fff4ca-3b4c2f1f522mr8081721fa.27.1797150772129; Sun, 13 Dec 2026
 00:32:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208145335.2357050-3-wens@kernel.org> <179695259757.3148.4726490611016151098@kernel.org>
In-Reply-To: <179695259757.3148.4726490611016151098@kernel.org>
From: Chen-Yu Tsai <wens@kernel.org>
Date: Sun, 13 Dec 2026 16:32:38 +0800
X-Gmail-Original-Message-ID: <CAGb2v66nExkSCeT1z6iY+NcW9bBiKR3xq==Puhwwne89=F87Dw@mail.gmail.com>
X-Gm-Features: Aa3M54ppU3-d1U_PrWts-PaTUhpvoqSllnp6iuQtKdsdPEeGuki26FIi9UdfC7g
Message-ID: <CAGb2v66nExkSCeT1z6iY+NcW9bBiKR3xq==Puhwwne89=F87Dw@mail.gmail.com>
Subject: Re: [PATCH net 2/2] net: stmmac: align BUF_SIZE_8KiB to 16 bytes
 within 13-bit descriptor field
To: netdev-bot+sashiko@kernel.org
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, 
	netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	aiyengar1990@gmail.com, james.hilliard1@gmail.com, 
	lorenzo.bianconi@oss.qualcomm.com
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 9:29=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wro=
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
> - [High] Chain mode with enhanced descriptors: for MTU 8151..8162 this
>   patch now gives a 16KiB RX buffer size that the descriptors cannot=E2=
=80=A6
>
> --
>
> net: stmmac: align BUF_SIZE_8KiB to 16 bytes within 13-bit descriptor fie=
ld
>
> This commit changes BUF_SIZE_8KiB from 8188 to 8176. The goal is an RX
> buffer size that is a multiple of 16 bytes, as 64-bit and 128-bit
> DesignWare MAC DMA buses require, while still fitting in the 13-bit
> enhanced descriptor RBS1/RBS2 field.
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net=
/ethernet/stmicro/stmmac/common.h
> > index aa0f6c1f4bfb8..b534a7da9e02c 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/common.h
> > +++ b/drivers/net/ethernet/stmicro/stmmac/common.h
> > @@ -521,7 +521,7 @@ struct dma_features {
> >
> >  /* RX Buffer size must be multiple of 4/8/16 bytes */
> >  #define BUF_SIZE_16KiB 16368
> > -#define BUF_SIZE_8KiB 8188
> > +#define BUF_SIZE_8KiB 8176
>
> [Severity: High]
> BUF_SIZE_8KiB is also the 8KiB/16KiB cut-off in stmmac_set_bfsize().
> Does lowering it give a 16KiB dma_buf_sz in chain mode with enhanced
> descriptors, which the descriptors cannot hold?
>
> stmmac_setup_dma_desc() uses len =3D mtu + 26. chain_mode_ops has no
> set_16kib_bfsize callback, so stmmac_set_16kib_bfsize() returns -EINVAL
> and the size comes from stmmac_set_bfsize():
>
> stmmac_set_bfsize() {
>         if (len > BUF_SIZE_8KiB)
>                 ret =3D BUF_SIZE_16KiB;
>         ...
> }
>
> With this change, MTUs 8151..8162 (len 8177..8188) now get
> dma_buf_sz =3D 16368. Before the patch they got 8188.
>
> enh_desc_init_rx_desc() still caps the hardware buffer at 8176. In chain
> mode it only sets the chained bit, because des3 holds the next-descriptor
> pointer and there is no buffer 2:
>
>         bfsize1 =3D min(bfsize, BUF_SIZE_8KiB);
>         p->des1 |=3D cpu_to_le32(bfsize1 & ERDES1_BUFFER1_SIZE_MASK);
>
>         if (descriptor_mode =3D=3D STMMAC_CHAIN_MODE)
>                 ehn_desc_rx_set_on_chain(p);
>
> A received frame longer than 8176 bytes then spans two descriptors.
> stmmac_rx_buf1_len() reports dma_buf_sz on the first one:
>
>         if (status & rx_not_ls)
>                 return priv->dma_conf.dma_buf_sz;
>
> So stmmac_rx() calls skb_put(skb, 16368), but the hardware only wrote
> 8176 bytes.
>
> On the last descriptor, len (16368) is greater than plen. The
> subtraction in stmmac_rx_buf1_len() wraps, and it returns 16368 again:
>
>         return min_t(unsigned int, priv->dma_conf.dma_buf_sz, plen - len)=
;
>
> stmmac_rx_buf2_len() has a plen > len guard, but this path does not.
> skb_add_rx_frag() then attaches another 16368 bytes.
>
> The skb ends up about 32KiB long. Roughly 8KiB of never-written
> page_pool memory sits between the two real halves of the frame.

Multi-descriptor RX is broken anyway. If a frame is split over two descript=
ors
it currently gets dropped by the driver. I plan to send patches to support
multi-descriptor RX.

> With RX checksum offload, stmmac_rx() still sets CHECKSUM_UNNECESSARY
> from the hardware status. Could this deliver corrupted payload and stale
> page_pool or kernel memory to sockets and AF_PACKET, or forward it out
> of the host, without detection?
>
> Chain mode with enhanced descriptors and MTU > 8162 (for example 9000)
> already appears to be broken the same way. This patch adds the
> 8151..8162 window, where dma_buf_sz and RBS1 used to match at 8188.
>
> The commit message only discusses the buffer size value. It does not
> mention that the 8KiB/16KiB cut-off moves.
>
> Would it make sense to cap bfsize at BUF_SIZE_8KiB in
> stmmac_setup_dma_desc() for chain mode with enhanced descriptors? Another

Yes. Will do so in v2.

pw-bot: cr

> option is for stmmac_rx_buf1_len() to use the per-descriptor hardware
> buffer size and to guard plen - len the way stmmac_rx_buf2_len() does.
> >  #define BUF_SIZE_4KiB 4096
> >  #define BUF_SIZE_2KiB 2032
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261208145335.2357050-1-wens%40kernel.org

