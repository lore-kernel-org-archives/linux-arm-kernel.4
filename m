Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FCD0606A688
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 20:34:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z/+p3qFb;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y4/84OoN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=u5D+AE0sKFtEAL2bCc2L+K1ALHulipvLAjFsXLROXW0=; b=Z/+p3qFb+vlD8P
	RNZeR+Zh9nMmBPnGd9b2opgS8gO7NcfJPNAHfWJdbaKKwxYRW/HkLiI2TiCVMDj5oLyhbx1PWGiiB
	6oy/MKG9fixZ0q1pg2e6XcYJtFfXRKivxRYUN89nhB4UqENP1AvY0qvSC7VB1LrTZ3uUGIvi4yi9M
	Zfl27jTiZGGXd76+cqEsLbC376xY4GHDYnyyZyPXOUW163Uwpn3dmOzrt/Sl6wC3azQCoTqmjT6zO
	rGw+CDZiIinCHe31d+ZdGUTSBkSQT/R/sg0+POdxzjfKp/BFBkv27+auiZpT+EdY9C+HDaWza60pR
	hMUrGcbJtsZWXSIXnuaA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdvhY-0000000F762-1lAo;
	Wed, 16 Dec 2026 20:34:16 +0000
Received: from mail-vk1-xa31.google.com ([2607:f8b0:4864:20::a31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdvhV-0000000F75F-1wmx
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 20:34:15 +0000
Received: by mail-vk1-xa31.google.com with SMTP id 71dfb90a1353d-5f046d57d99so892878e0c.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 12:34:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797453252; cv=none;
        d=google.com; s=arc-20260327;
        b=WBqAqC87ePqICirELxjBW8XcwNKSG0PLTT1FzkqJ4w/wRg3nw8Nes1X36RtLX1+vgl
         dN3MbU24BCsAaWAoReL6GHDyB6ciCUPh6SykqZdu2ZK3gRnUtM8E1I0klSHLnrRUyC9F
         S4+cuZZTMZnPD8dmhRYALWilhbf33VkPZ6UrB65GdacZ1VRlNIKT8HRPIvhGyRYFrfQO
         tJKgRJNWO+jfSG/Ihj3Gw3if3ooSp46rBkC4jixZlGnNKD3EiAMKt0TbVpdEyR7Xl06a
         Ru+uUpjUqmfHAakm6upKw/XPVYdDbdTWo0z8MFX600IhJqomJ7Sh4A/j6M/QFL3gH755
         iI8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=u5D+AE0sKFtEAL2bCc2L+K1ALHulipvLAjFsXLROXW0=;
        fh=9HBF/JEpHa7LjkpU5aj53BzVgHSRISPxvUqArRAWLOk=;
        b=VJBC0+gE4G1PwAoR7jI4DSeAAF9L71Rbc+Z3By3iGdzJtg/H2OfqNmfYibHWxYpT92
         btpG4s+6to+woEkBsJagCtZRF1q6ElrCRl2fQrX8MCGjcCJqpSRBZlRy4BnWLtMV8RCc
         3+71zRkCtmqvF9gnxOVAkzvrpW1Kg44IEqDos38MElm4oWXOOv6FwFbWRXHchErbyGHg
         qFrOMeLLV8oH7I6cv+g70aV1dGCZwKBk8QjXowgoMXzp8NH0NH2tfbq1tnHZDnxfef34
         /qDgQmGyoNMRq0auQ/KP0HkQPpNcuh3XdVINb1YAEQDQq6kmjCmhLxEDU9lWZfn5K7pz
         X+ow==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797453252; x=1798058052; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=u5D+AE0sKFtEAL2bCc2L+K1ALHulipvLAjFsXLROXW0=;
        b=y4/84OoNBiSGGEAzozVE9TvxWI1LmFaN5VBYFmW4jrwPzMgiU3Tb+fgVDJnQLU+04b
         rWJvA2jwCMYDSskDKhsqMcMOfbRuJ747Tg18lBUVod/EuoPShjgBTxYFTbtHU7VMM5bm
         RyiEba6kU4Cgy+yHGLd/xhCoom1/lvLc5VjoeKYLstGiU+/S9y8iNsV/Y/8x6F42rMG3
         avoF7Ec/TGV98XSwBAT2oXkcSQfRe9YgpSx94mbzgZr/IMxkOP6Mj5hL6Umv74SAeoff
         LxabfUkR5GgTMwyr6RDrJD6eN/E5ODTkIKg6JZXgO9ZZZCZ9oNR1teF01nSJFrIwZd6z
         uGog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797453252; x=1798058052;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u5D+AE0sKFtEAL2bCc2L+K1ALHulipvLAjFsXLROXW0=;
        b=Eq3I+sb7KpRMPvaTTb87L5jFddmjbGVVvtffWN6mZlMVSUpQ+HdStpghzMDkN72tla
         8zgS7Uzh26H4ZfTh1zRnECaJDdxQkdEC3TGNoOzBvbPsef57oOYoRYUij9EcFiTcd6xE
         lHfY1ajQfRBYabMGSDjbE/loYNCY5ETwaE0SV+6iymc05qMuhQuODyMJ/Ifmo7vSwJKZ
         +TsZ3vYrH9vXK357pmnXzR6rITVlRe/5tvp0acnvdrml8twLcCyUXaDdcr9MU2ippP5e
         QpGho/SW3THMYIekxLC6h2qNT2vSFOKux5LtIe1tpdGxsY74SeBxDKWPqdKVRpNapRbm
         5sHw==
X-Forwarded-Encrypted: i=1; AL+hErEFqnU57AzmX7Y7Iuy300p2dNA5059RtJQGbQn90bUKEmcLVAEhv6K2Z17wc4Gk4OaadnuOiL4CB3UCQdCu5ghd@lists.infradead.org
X-Gm-Message-State: AB4q+uEVox3FmaqTOb3mzxNedMQ7rDFLW/sRvw8XiCyEJbDWlS+NOnzW
	ANA7Rxu9Sthw4xNO542yBgyKnfGH3KflaVJu4kxvVgfeC7dHZ440JIqb9QHp7QXJGigaHNvlLP8
	07ZQfKD7T8iSY+HxKeWVwomMHd2iNupQ=
X-Gm-Gg: AZFdTZdoQPMdwicRTaTkU+HC0mlMr/vMG9ZoTe8Bi/tV7crRu0tkme7TrwzbXrz7Bp7
	JoSLRYDEZ/3qzqDDJt9+GJpssp7wTcUUMpw1938Z61ggrgR722Xydii1bdNQFg7mZAkfyR+Prxn
	aiM0w4YK84f1w2fhGP7z+0q5ehD+GkYySZSxs9s4UxEtV2mRhbQcrEapMVJIOUDK/JolEFUK+bC
	LwB2tODXUNHfGKc2/D1H67eY8HEJPWm49Igz/6SmUOf0NfW17+S0UhBwIHAPKnP1uk9VKzqUIJq
	eux8ZbgZTF9ErO//2gkKoltBX8YLKaszqvn5JqYcGsi2r011Pfzpo0eNMyZNsEv3DTPU7LlPc+K
	rrJdq/1Qut+8bFStr9TZyFefJV9b2weqzFzvCX4WR4uWOBM+OEmk0CfEKaAP0Sgrz3Mda8UZ7cx
	lOMbRNu77nB7RgsOW/vhxlpZcRqyhDRY7lFx+2Vnx6ARYZM0E7ytJH1x4/STEudpSNza9hzx5vN
	uxJC26CRrVCwjO1Fqbu6Pld8C1SWsnp8DOKnMuHa4UCOA3h3XCC1Q==
X-Received: by 2002:ac5:c859:0:b0:5f0:3bad:1a10 with SMTP id
 71dfb90a1353d-5f1ab6c5c58mr1914313e0c.18.1797453252072; Wed, 16 Dec 2026
 12:34:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215-submit-sun8i-rxall-v1-v6-5-784f50f01fcb@gmail.com> <179744872639.3136.10728633375371763433@kernel.org>
In-Reply-To: <179744872639.3136.10728633375371763433@kernel.org>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 16 Dec 2026 13:34:00 -0700
X-Gm-Features: Aa3M54qIxP8GxolXaHONhbVrBbXf9sSUR8uVI1JCBKobqinR6u_ZhpqpaG3htA0
Message-ID: <CADvTj4qYkvtrj+T7YE_hN3NqFjvtM7f7zbZ_=kpe_vdcGyNL_A@mail.gmail.com>
Subject: Re: [PATCH net-next v6 5/7] net: stmmac: dwmac-sun8i: serialize
 receive control updates
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, maxime.chevallier@bootlin.com, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	pabeni@redhat.com, mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, 
	wens@kernel.org, jernej.skrabec@gmail.com, samuel@sholland.org, 
	clabbe.montjoie@gmail.com, willemb@google.com, nbb@tipi-net.de, 
	boon.leong.ong@intel.com, kuba@kernel.org, cfsworks@gmail.com, 
	o.rempel@pengutronix.de, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_123413_522291_A4F04CAE 
X-CRM114-Status: GOOD (  33.37  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 12:18=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wr=
ote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] The patch fixes the XDP-vs-phylink read-modify-write race only
>   for sun8i's EMAC_RX_CTL0.
>
> --
>
> net: stmmac: dwmac-sun8i: serialize receive control updates
>
> This commit puts the per-MAC spinlock around the EMAC_RX_CTL0/EMAC_TX_CTL=
0
> read-modify-write sequences in sun8i_dwmac_set_mac() and
> sun8i_dwmac_flow_ctrl(). Without the lock, an XDP attach or detach during
> link-up can undo the negotiated RX pause setting. The commit also renames
> irq_ctrl_lock to reg_lock and updates all users.
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net=
/ethernet/stmicro/stmmac/common.h
> > index add63eea97fa2..3ccd84fad2f98 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/common.h
> > +++ b/drivers/net/ethernet/stmicro/stmmac/common.h
> > @@ -655,10 +655,8 @@ struct mac_device_info {
> >       bool additional_32_addr;
> >       bool additional_64_addr;
> >
> > -     /* This spinlock protects read-modify-write of the interrupt
> > -      * mask/enable registers.
> > -      */
> > -     spinlock_t irq_ctrl_lock;
> > +     /* Serializes updates to shared MAC control registers. */
> > +     spinlock_t reg_lock;
> >  };
>
> [Severity: Medium]
> The commit message blames the generic XDP path ("The XDP path stops and
> restarts the MAC without stopping phylink"). The Fixes: tag points at the
> generic XDP commit ac746c8520d9. Is the same race still open on the
> non-sun8i cores?
>
> stmmac_xdp_set_prog() calls stmmac_xdp_release() and stmmac_xdp_open()
> under RTNL. Both toggle the MAC through stmmac_mac_set() while phylink
> keeps running.
>
> The phylink resolve worker does not take RTNL, so stmmac_mac_link_up() ca=
n
> run at the same time. It does an unlocked read-modify-write of
> MAC_CTRL_REG:
>
> drivers/net/ethernet/stmicro/stmmac/stmmac_main.c:stmmac_mac_link_up() {
>     ...
>         old_ctrl =3D readl(priv->ioaddr + MAC_CTRL_REG);
>         ctrl =3D old_ctrl & ~priv->hw->link.speed_mask;
>     ...
>         if (ctrl !=3D old_ctrl)
>                 writel(ctrl, priv->ioaddr + MAC_CTRL_REG);
>     ...
> }
>
> The generic set_mac callbacks change the same register without reg_lock:
>
> drivers/net/ethernet/stmicro/stmmac/dwmac_lib.c:stmmac_set_mac() {
>     ...
>         old_val =3D readl(ioaddr + MAC_CTRL_REG);
>         value =3D old_val;
>     ...
>         if (value !=3D old_val)
>                 writel(value, ioaddr + MAC_CTRL_REG);
> }
>
> stmmac_dwmac4_set_mac() does the same on GMAC_CONFIG, and
> dwxgmac2_set_mac() does it on XGMAC_TX_CONFIG. Both registers are at
> offset 0x0, the register stmmac_mac_link_up() treats as MAC_CTRL_REG.
>
> Consider this sequence:
>
> stmmac_xdp_open()->stmmac_mac_set(true)
>     reads MAC_CTRL_REG (old speed, RE/TE clear)
>
> stmmac_mac_link_up()
>     writes the new speed/duplex to MAC_CTRL_REG
>
> stmmac_xdp_open()->stmmac_mac_set(true)
>     writes back the old speed with RE/TE set
>
> stmmac_mac_link_up()->stmmac_mac_set(true)
>     sees RE/TE already set, value =3D=3D old_val, writes nothing
>
> Couldn't this leave dwmac100, dwmac1000, dwmac4/5 or xgmac running at a
> stale speed/duplex while phylink reports the negotiated mode? That would
> last until the next link change.

Yes, this looks like a separate pre-existing race on those MACs.

On sun8i the speed and duplex settings are in EMAC_BASIC_CTL0, while
the transmitter and receiver enable bits are in EMAC_TX_CTL0 and
EMAC_RX_CTL0 respectively.

The race being fixed here is specific to the RX pause setting sharing
EMAC_RX_CTL0 with the receiver enable bit. The generic XDP commit is
referenced in the Fixes: tag because it introduced the concurrent MAC
updates without stopping phylink.

> The RX pause symptom does look sun8i-specific, because the generic
> flow_ctrl callbacks write separate flow control registers. The speed/dupl=
ex
> form of the same race still seems reachable, though.
>
> The new comment says reg_lock "Serializes updates to shared MAC control
> registers". However, MAC_CTRL_REG is still updated without it. Would it
> make sense to do one of these?
>
> - Narrow the comment and the commit message to the sun8i registers.

I think narrowing the comment makes sense. The commit message already
describes the RX_CTL0 race specifically.

> - Also serialize the generic set_mac callbacks and the MAC_CTRL_REG updat=
e
>   in stmmac_mac_link_up(). fix_mac_speed() may sleep, so this would need
>   to re-read the register under the lock right before the write.

I think the generic speed/duplex race should be addressed in a
separate fix, as it affects different MAC implementations and requires
additional changes to the generic link-up path.

>
> - Stop the XDP path from toggling the MAC behind phylink's back.
>
> [ ... ]
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261215-submit-sun8i-rxall-v1-v6-0-784f50f01fcb%40gmail.com

