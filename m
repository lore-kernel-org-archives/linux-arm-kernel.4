Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD880606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 03:39:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ksQNcSNn;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=H4zgo8Xr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:
	In-Reply-To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ePk6FqlLpsjiQRhkxoYAAUZd+AJz4DPg/iSEkvM3Hnw=; b=ksQNcSNnGK6Rfsc80560LhDsLw
	UBvYCPE74DrJ2Zg9uy0W9uoc4FaokHOA1VRf0xcaLB4mt/qKGt6OhNi+l5AwzGU7aitUfroA5c8SU
	fgpIBZFpowCV1tr7OMeDQPKZ+Gd8M3UmUdhl/sr8uG4mbxJWkn9L1S32lO1Vx2RLSUk206KShOMa5
	rGy0O7c0KXX2Fgwe7X6rrUa9QgOXBFhdtly1fYVNwjrpJl0g905LX8RGPzcbXKaoOEPohR6ZyrTHF
	1CxhBCgf8uCY33gMoju30m4tjZxhIWIJgJ0rv7eaPGWl1yCHopL0ViHnFS7v/I4h5l3fAELu8Rc0t
	X6o1K58w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdJNs-00000009Y3S-2erL;
	Tue, 15 Dec 2026 03:39:24 +0000
Received: from mail-qk1-x747.google.com ([2607:f8b0:4864:20::747])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdJNo-00000009Y21-3BBl
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 03:39:22 +0000
Received: by mail-qk1-x747.google.com with SMTP id af79cd13be357-94c92342b0dso54708985a.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 19:39:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797305959; x=1797910759; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ePk6FqlLpsjiQRhkxoYAAUZd+AJz4DPg/iSEkvM3Hnw=;
        b=H4zgo8Xrj+CjKT79oPtU0Ibvz2yfP4tlUQcBZynrn9eov8nmRlrOYDgGJ0Uv0/llVZ
         HYlQdIadRqTeeM0FwNvec+cOkRR/3tg9aOXQh9w3pasaql8PsVO6eWAMYVvyqaUztfuV
         hRojGIq+MMPVVsDnmPXOULqIJoWaQavOozp5vy7lhPLB9xBAaXYG/FHG1lehs2wBRVA5
         n04J96KIPNdJmS6WddxGoUJrOY/tXrh4BYSJ8EZC+NNYQkPN/sKkpaKPp/2T0XhSbMFj
         /YQLsmuk8CMbsAFIVderr/MAHbxuOQ0HL9U6K1SgQSrkl5NOrvcAd4y90Ion59rodqUY
         8PeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797305959; x=1797910759;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ePk6FqlLpsjiQRhkxoYAAUZd+AJz4DPg/iSEkvM3Hnw=;
        b=1BWLFvTU6rGxQSZnwXMprBMt0POjdahyZAApU0XsV9ESp7hz2Loaru6G+t/goqdTtP
         5p5FVoT6a1RnqxaXNoK7jiSxx+T7PEb51LoKjSEN4YL1Qhh3SJYuphv3mkUodpxs+aQh
         IEMSFTbULg/D+UGoEgH03pBTnij6a+wBDMi8qq8bGwy3dV1/SwDPiYJT5ya1NMV4Vefu
         AoWm+PiYynhNS90JrotEV181c4omtDyRFn8BZfPznZoJ1DQALUVrJV7JsvX86Yfjc8Lc
         sw6F3PlBUAQFnYffzEKu0ztD1bVThmgBZFgqgPZzae0B6FY41SA//xpS++pKUj7WPmcX
         7PzA==
X-Forwarded-Encrypted: i=1; AL+hErH016u1KmlWE3qCONKngMFS+oyUkpeZfcNnQGWJG7A0BguZX6dVo1cwR/GVsJUzA7iASLd1PZtYXOul9r9s3ULJ@lists.infradead.org
X-Gm-Message-State: APuU4Z9P+ZMiZVysMwTIlyo0XbgR5NwbaxIqgUyo10l7utMbj1tgGvRc
	g+0dH+G4mS0agztPgk+xIZsd/48Fx1+MYdY8xuPlewqR2kqlPX515Sra4kyck3AbJ0q+8qZpTq4
	9ohTwuASg4A==
X-Received: from qkpa26.prod.google.com ([2002:a05:620a:439a:b0:947:ae26:eb63])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:40c6:b0:94c:96be:5ae7
 with SMTP id af79cd13be357-94c96be5b5emr883335185a.15.1797305958674; Mon, 14
 Dec 2026 19:39:18 -0800 (PST)
Date: Mon, 14 Dec 2026 22:39:18 -0500
In-Reply-To: <179694478159.3148.15097576649671764579@kernel.org>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <MA0PR01MB9217C91E66D2496FAF4A922BFD572@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
 <179694478159.3148.15097576649671764579@kernel.org>
Message-ID: <willemb.150920da0d3@google.com>
Subject: Re: [PATCH net v3 2/2] net: stmmac: retry a failed RX refill from a timer
From: Willem de Bruijn <willemb@google.com>
To: netdev-bot+sashiko@kernel.org, Anandu.Padinhare@electrifex.com
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	netdev@vger.kernel.org, mcoquelin.stm32@gmail.com, 
	alexandre.torgue@foss.st.com, ast@kernel.org, daniel@iogearbox.net, 
	hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me, 
	linux-stm32@st-md-mailman.stormreply.com, 
	linux-arm-kernel@lists.infradead.org, bpf@vger.kernel.org, 
	rmk+kernel@armlinux.org.uk, cfsworks@gmail.com, nb@tipi-net.de, 
	david.wu@rock-chips.com, lorenzo@kernel.org, contact@c127.dev, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_193920_839744_4C09455D 
X-CRM114-Status: GOOD (  43.64  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

netdev-bot+sashiko@ wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>=20
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 1
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>=20
> - [Medium] net: stmmac: stmmac_rx_refill_timer() leaves RX DMA IRQ
>   unmasked
> - [Low] Stable backport dependency not recorded.
>=20
> --
>=20
> net: stmmac: retry a failed RX refill from a timer
>=20
> When a poll leaves at most STMMAC_RX_REFILL_THRESH slots with the DMA,
> this patch arms a per-channel timer that schedules RX NAPI about 10 ms
> later, so a page_pool refill that failed gets retried without an RX
> interrupt. It also moves the dirty_rx check in stmmac_rx() so it runs
> before the descriptor status is read. When the refill then succeeds,
> stmmac_rx() returns the full budget so NAPI polls again.
>=20
> Link: https://lore.kernel.org/netdev/20260331195927.3353cc6d@kernel.org/
> Link: https://lore.kernel.org/netdev/20260402174049.0ac088cc@kernel.org/
>=20
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index 15c6fb5319650..b9fa2d65dc062 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
>=20
> [ ... ]
>=20
> > @@ -284,6 +315,10 @@ static void __stmmac_disable_all_queues(struct stm=
mac_priv *priv)
> >  		if (queue < tx_queues_cnt)
> >  			napi_disable(&ch->tx_napi);
> >  	}
> > +
> > +	/* With NAPI disabled no poll can re-arm the refill timers */
> > +	for (queue =3D 0; queue < rx_queues_cnt; queue++)
> > +		timer_delete_sync(&priv->channel[queue].rx_refill_timer);
> >  }
>=20
> [Severity: Low]
> Should the applied commit message record the stable dependency on the
> previous patch in the series?
>=20
> stmmac_setup_tc_block_cb() calls __stmmac_disable_all_queues(), so a
> cls_u32 or flower offload change now cancels a pending refill timer. Afte=
r
> that, only the poll loop added by "net: stmmac: poll RX after the tc bloc=
k
> callback re-enables NAPI" can re-arm it:
>=20
> stmmac_setup_tc_block_cb() {
>     __stmmac_disable_all_queues(priv);
>     ...
>     stmmac_enable_all_queues(priv);
>     ...
>     local_bh_disable();
>     for (queue =3D 0; queue < priv->plat->rx_queues_to_use; queue++) {
>         ...
>             napi_schedule(&ch->rx_napi);
>     }
>     local_bh_enable();
> }
>=20
> Suppose a stable tree takes this patch without that one. A tc change
> during memory pressure would then cancel the retry with nothing to re-arm
> it. RX could stay stalled, which is the failure the commit message says
> this patch fixes.
>=20
> The applied message has a bare Cc: stable and a Fixes: tag for the initia=
l
> driver commit. The only mention of the other patch is this sentence:
>=20
>     With this patch and the previous one, receive came back by
>     itself in every run
>=20
> The explicit dependency is only in the v3 changelog below the --- line,
> and that changelog is dropped when the patch is applied. Could a
> prerequisite note be added to the Cc: stable line, as described in
> Documentation/process/stable-kernel-rules.rst?
>=20
> There is a similar question for stmmac_rx(). The at_dirty change reworks
> the dirty_rx check added by 0bb05e6adfa9 ("net: stmmac: Prevent NULL dere=
f
> when RX memory exhausted"). It also fixes the missed-frame behaviour that
> commit introduced. Should 0bb05e6adfa9 also be named, either in a Fixes:
> tag or as a stable prerequisite?
>=20
> [ ... ]
>=20
> > @@ -263,6 +265,35 @@ static void stmmac_verify_args(void)
> >  		pr_warn("stmmac: module parameter 'flow_ctrl' is obsolete - please r=
emove from your module configuration\n");
> >  }
> > =20
> > +/* The RX DMA suspends once it has used all its buffers, and not every=
 core
> > + * raises an interrupt that schedules RX NAPI when that happens, so a =
refill
> > + * that failed for lack of memory might never be retried. Retry it fro=
m a
> > + * timer when few slots are left with the DMA.
> > + */
> > +static bool stmmac_rx_refill_needed(struct stmmac_priv *priv, u32 queu=
e)
> > +{
> > +	struct stmmac_rx_queue *rx_q =3D &priv->dma_conf.rx_queue[queue];
> > +
> > +	return CIRC_SPACE(rx_q->cur_rx, rx_q->dirty_rx,
> > +			  priv->dma_conf.dma_rx_size) < STMMAC_RX_REFILL_THRESH;
> > +}
> > +
> > +static void stmmac_rx_refill_timer_arm(struct stmmac_channel *ch)
> > +{
> > +	unsigned long expires =3D jiffies +
> > +				msecs_to_jiffies(STMMAC_RX_REFILL_RETRY_MS);
> > +
> > +	if (!timer_pending(&ch->rx_refill_timer))
> > +		mod_timer(&ch->rx_refill_timer, expires);
> > +}
> > +
> > +static void stmmac_rx_refill_timer(struct timer_list *t)
> > +{
> > +	struct stmmac_channel *ch =3D timer_container_of(ch, t, rx_refill_tim=
er);
> > +
> > +	napi_schedule(&ch->rx_napi);
> > +}
> > +
> >  static void __stmmac_disable_all_queues(struct stmmac_priv *priv)
> >  {
> >  	u8 rx_queues_cnt =3D priv->plat->rx_queues_to_use;
>=20
> [Severity: Medium]
> Does stmmac_rx_refill_timer() need to mask the RX DMA interrupt before
> it schedules NAPI?
>=20
> stmmac_napi_poll_rx() arms rx_refill_timer, then usually completes NAPI
> and calls stmmac_enable_dma_irq() for the channel, so the RX interrupt
> is unmasked by the time the timer fires. The callback then calls
> napi_schedule() directly and leaves it unmasked. The two existing
> places that schedule NAPI for a channel, stmmac_napi_check() and the
> sibling stmmac_tx_timer(), mask the channel interrupt first:
>=20
>     if (likely(napi_schedule_prep(napi))) {
>         unsigned long flags;
>=20
>         spin_lock_irqsave(&ch->lock, flags);
>         stmmac_disable_dma_irq(priv, priv->ioaddr, ch->index, 0, 1);
>         spin_unlock_irqrestore(&ch->lock, flags);
>         __napi_schedule(napi);
>     }
>=20
> With the interrupt left unmasked, the poll started by the timer runs
> with RX interrupts live. If the refill now succeeds, stmmac_rx_refill()
> restarts the RX DMA, and if the poll stopped at dirty_rx, stmmac_rx()
> returns limit so NAPI stays scheduled. Each RX interrupt that arrives
> meanwhile goes through stmmac_napi_check(), where napi_schedule_prep()
> fails because NAPIF_STATE_SCHED is already set. That sets
> NAPIF_STATE_MISSED and skips stmmac_disable_dma_irq(), so the mask is
> never applied. When a poll finally completes under budget,
> napi_complete_done() sees MISSED and reschedules, so the interrupt
> stays unmasked across polls for as long as frames keep arriving.
>=20
> On cores without RIWT (use_riwt =3D=3D 0), stmmac_rx_need_ic() sets IC on
> every descriptor, so this is one hard interrupt per frame while NAPI
> is already polling, which is the load NAPI masking exists to avoid.
> It is not a stall, and it clears once traffic pauses long enough for a
> poll to finish with no interrupt in between. But it lands in exactly
> the recovery path this patch adds, under memory pressure with a burst
> of traffic waiting.
>=20
> Could the callback follow stmmac_tx_timer() instead, using
> napi_schedule_prep(), then stmmac_disable_dma_irq(priv, priv->ioaddr,
> ch->index, 1, 0) under ch->lock, then __napi_schedule()? That looks
> safe against teardown too. napi_disable() leaves NAPIF_STATE_SCHED set
> before timer_delete_sync() runs, so napi_schedule_prep() would fail
> without touching the DMA registers.
>=20
> --=20
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/MA0PR01MB9217FBE758C5792E5F413750FD572%40MA0PR01MB9217.INDPRD01.PROD.OU=
TLOOK.COM

Please address the Sashiko findings in v4: in patch 1/2, extend the
catch-up loop to cover non-ZC tx_napi queues up to max(rx, tx) queues
(and consider guarding the NAPI disable/enable/schedule sequence on
netif_running()), and in both patch 1/2 and patch 2/2's
stmmac_rx_refill_timer(), mask the channel DMA IRQ under ch->lock after
napi_schedule_prep() before __napi_schedule() (matching
stmmac_tx_timer()). Since we are at v7.4-rc6 and these are long-standing
issues, please also target net-next for v4.


