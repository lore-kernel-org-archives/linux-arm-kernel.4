Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB310606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 09:46:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EnoSfTZu;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X79wESDW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2g1zq2pj/4D4nzouBhwIMU/qQIvpxzjGx5KfTtjCAtA=; b=EnoSfTZuM0+tOl
	Dk4XIsXmbg73k/Ems729gE5lkhsE9kIEAUy2mpystjwmlL2+Y0GlUdTDYA16yAnUFF6xRUaffiaDd
	aCKI5aRKqNSTnDtYHZnsAWm5rDkSSmudKcMwDAf2pTksxUuj3nGUQ2aWLPXbvXoqqrdD0VgTp6KMS
	XHoQ0NEtyh39YV3pcBz17bks9jlLasWISyp5htx5shrDFgkLsqpWbspF2AQvYETE4jOeFpf7G3RaJ
	dIwnfFwzEobOytHCyXIkQ8kJNl8e3W9jeJEznSQqTTvICN4oxf+AZRJ8vFvs/1yVhCrHWcrjwBc4r
	mqtK3AhqzhY0U1jKdpzg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ3O6-0000000E2Py-3tTQ;
	Thu, 03 Dec 2026 09:46:02 +0000
Received: from mail-qt1-x831.google.com ([2607:f8b0:4864:20::831])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ3Ny-0000000E2OV-0pqi
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 09:45:58 +0000
Received: by mail-qt1-x831.google.com with SMTP id d75a77b69052e-55c48582654so153605871cf.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 01:45:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796291153; cv=none;
        d=google.com; s=arc-20260327;
        b=BZc/aFYkgPeZb4yfqpwoTp1HO93r6S0xs2EEqtbZNf6xgtckN2jPNmwH63a3HnNL4H
         /pkyukO7scx9zO2wtXvUfKYvFNAJhp/tm9DR1xcIaH72jXQnxCAJWU5NT85SRJcna5c7
         yKw4q3F5PTq9pLpW8DkYotsB+3Gl3ZRcTf0cSsvQBZOdVV2zvfzlcvewSDzwoelaQYX1
         7iKNtD3FYn0cpSdAu9BPr/5IsESrtvHUoKT4xmLz4o32fy8USYYhV4zI2E5VMKwMerBn
         t1wuJvY0yWNwNdYhDaNQ4o8q3adr56b77dCRvG8l+WZHT3qZkTmQszzDONt18ypx1E0A
         I70w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2g1zq2pj/4D4nzouBhwIMU/qQIvpxzjGx5KfTtjCAtA=;
        fh=6GEtLStt9uJ2LzU/Typ2YaXhLuspjvd3WTefGITTJMU=;
        b=iBkXazY8ebi+ZYn+FN88oT3zCvjCLYHJc9tP814hDLi60Y0epuLuaIhrfYkPgTBr1d
         eSTjuX8klMyzhDfE+H1wugri0/PUNbu0g9XZITgGZoAXlraRysUk0X34PtBHhOlRWWt1
         Z+Ki6DJV3PHPYo4n2ynzltFNnZH2w6Mxdu7GAe/rtiOcLQFKzr4/9Xfe8m0O705qFUf5
         Monlvya5jX0ZUfIxmR++QxPXEhfkQlrLeVhgLVTYaDANrSxSHbran1pnEx8dZmQUav5M
         DSpDR1RNCnZ1HxZ+9+4aFNvjH2VbQFg0D+9s8giTYSF3Rrn5ly5+KeWtcZuOZvvIr8cq
         PLEw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796291153; x=1796895953; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2g1zq2pj/4D4nzouBhwIMU/qQIvpxzjGx5KfTtjCAtA=;
        b=X79wESDW5VFhmLVOmbl6AjVRyt0ZJEgCnxMlep1QqFqykrR5cHw4M1a2QzEKnXdLMb
         1iB8SbM+zvPFC6qYh+ab6wAJ3KUSBzzP6/JCgwgT1yQUYoah8XF/A4LWOFb7NuMJz0U2
         xK9riOpnI2psIxkkHgkvqJEi4VYA1oKS+ISJeshN2EZD1vAngSxF+nGNXkWX2zi3+8cT
         mmSw4C7UHK7tosC/KRdr8XADrFgc++9xyRSChdzE1rIC1n5koH+lTS1XHDGV6qwxu/ef
         v13px48lpYogGIAUeV/7GqwZfuIkMuLJkxqLK+LPYpWKy6EEHuZowMj6W7tgBjvwF42K
         VJPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796291153; x=1796895953;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2g1zq2pj/4D4nzouBhwIMU/qQIvpxzjGx5KfTtjCAtA=;
        b=hIa04X/VQaNKJ3IopJnSzzoEgvhZmW9oN1zWha6eV422dR8sREjprdGcjJnLoaGhVi
         uTJFZm8YrpRB6tuZACm2t5IHA/watKywJ8vhYPXJfFhbMMMVlUIxyqsQjqktSikCbXYA
         R5yaEnbjU/yaDfT+ex3ebvkGJ7CiVJ/rrReDwSdSglluDHFJf8ME7PPleBFaDSwMT7fx
         hb/0H9CK0ukIN7vjGfBKbf2+5DN4bls6BUcL07wAKqRvmO8KKSDlIiBSIalCn7VhQdn7
         1v8x2kLogSo16xL9Mc1mnr0vXqGbfdmkBMii+rW4oT65NMYgisbOTSaxv58OUEerEchH
         BSAw==
X-Forwarded-Encrypted: i=1; AL+hErGzqjZZ26Rkxn6IK6A5hx6cWQWXCoNvPDccbX1mo4OipDkZRIqOyaVK4OXynFR+iIQbbDU8GfB+vkzJTAo4H1wK@lists.infradead.org
X-Gm-Message-State: APuU4Z/9S5LFxicIcMdEUhrWiJGivSEDokqKUOBcbifhDzx0mR1rtgv3
	O9V39Pe96I/DY+pYbHZezcdFHR0udtYxM660XDZEGQgH42T4qrPGwgEiXRUwD2bZs8bGx0dga/5
	BkvCl3j4Iq3PqZMAtzWO0BLlxRS9W0io=
X-Gm-Gg: AZFdTZdedmzGUq3mlFEtiVispg/dPwbh5T++dm71U7MrhfAzRl0SfvnIGFsM66uBTvO
	O8AfQrH5D9J4vMz8SNIF3jUU7RUA1dXFne5sIo5PRgjGt4alVXJtTXgCcQ0SQiZIFGJKgPbpPJx
	RS50IVx8GJ3nf1Lm3PyEQKzu0KmlHn4bmpFY4FFNS37WVd6DF9J6vw/3n3lb4+6KYdsJAOX5qTP
	qV9/+JIGiFRwnDZbFEZp0cOKx/9A7HBGZ1cAf6p+MTSPD6EieEmAHNtVngS+Kv1Bs5ggj9PHxgH
	kWRuWCnk2tEcXXJcweFSey+rcoEYF2j5RrgFV54nyoWsgLWfXiWh8Xq8qwz8tUgSjOK0Nv1iuC6
	vr2Rg8zDPRRe4W3ETEWcrgGeRKO7Bs7R9e26MsnpUe1yufF0RFl/cLTtRDQ==
X-Received: by 2002:a05:622a:410b:b0:535:157b:ea22 with SMTP id
 d75a77b69052e-55d76ac5e33mr745111681cf.40.1796291152805; Thu, 03 Dec 2026
 01:45:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201091256.3000677-1-zxyan0222@gmail.com> <179628935561.3146.10251855086500360375@kernel.org>
In-Reply-To: <179628935561.3146.10251855086500360375@kernel.org>
From: zhu xin <zxyan0222@gmail.com>
Date: Thu, 3 Dec 2026 17:45:41 +0800
X-Gm-Features: Aa3M54r8u6G-kQmkJtVfDzoOQpZ9jA1LCTsE387cNtID0tL8LCiHG8UbWAWeN5A
Message-ID: <CAP7veT+axfduatj=4VHHNeeGbB=iJ+CL1i4fnJ0UTpkgWPt4KA@mail.gmail.com>
Subject: Re: [PATCH net] net: stmmac: remove STMMAC_DOWN
To: netdev-bot+sashiko@kernel.org
Cc: maxime.chevallier@bootlin.com, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org, 
	andrew+netdev@lunn.ch, Jose.Abreu@synopsys.com, mcoquelin.stm32@gmail.com, 
	alexandre.torgue@foss.st.com, bigeasy@linutronix.de, clrkwllms@kernel.org, 
	rostedt@goodmis.org, ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org, 
	john.fastabend@gmail.com, sdf@fomichev.me, 
	linux-stm32@st-md-mailman.stormreply.com, 
	linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev, 
	bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_014556_536294_CD097D58 
X-CRM114-Status: GOOD (  38.45  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Thu, Dec 3, 2026 at 5:15=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wrot=
e:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 (1) =C2=B7 Medium: 1 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] A fatal error raised during the reset window can now be
>   consumed and its reset request silently dropped.

This is a known trade-off of removing STMMAC_DOWN.  For a persistent
fault, the next error re-asserts the status and re-queues the service
task, so the device recovers; only a single fault landing exactly in the
narrow request_irq()..clear_bit(STMMAC_SERVICE_SCHED) window would strand
the request, leaving the device down (not a panic) until a link event or
an down/up.

The alternative fixes make it worse: re-checking STMMAC_RESET_REQUESTED
and re-queuing the work (or clearing STMMAC_SERVICE_SCHED before the
reset) turns a persistent fault into back-to-back dev_close()/dev_open()
cycles that hold rtnl_lock across synchronize_net() almost continuously.
The dropped-request window above is a much smaller cost than that.

>
> Pre-existing issues:
> - [High] This problem wasn't introduced by this patch, but it can cause a
>   hang or use-after-free on driver removal.

Since it's orthogonal to the interrupt-storm fix here, I'd rather address
it in a separate patch than fold it into this one.

Thanks,
Zxyan

>
> --
>
> net: stmmac: remove STMMAC_DOWN
>
> This patch removes the STMMAC_DOWN state bit. That bit was only ever set
> inside stmmac_reset_subtask(), around dev_close()/dev_open(). The interru=
pt
> handlers no longer return early during the reset window, and
> stmmac_xdp_xmit() and stmmac_xsk_wakeup() test STMMAC_RESETING instead.
>
> Link: https://lore.kernel.org/netdev/20240327110142.159851-1-cathy.cai@un=
isoc.com/
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index a685ce4638f61..7f7be965604e0 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > @@ -337,8 +337,7 @@ static void stmmac_enable_all_queues(struct stmmac_=
priv *priv)
> >
> >  static void stmmac_service_event_schedule(struct stmmac_priv *priv)
> >  {
> > -     if (!test_bit(STMMAC_DOWN, &priv->state) &&
> > -         !test_and_set_bit(STMMAC_SERVICE_SCHED, &priv->state))
> > +     if (!test_and_set_bit(STMMAC_SERVICE_SCHED, &priv->state))
> >               queue_work(priv->wq, &priv->service_task);
> >  }
>
> [Severity: Medium]
> Can a reset request raised during the reset window get lost here?
>
> The commit message says stmmac_service_event_schedule() is "already
> guarded by STMMAC_SERVICE_SCHED". However, that bit stays set for the who=
le
> reset, because stmmac_service_task() clears it only after
> stmmac_reset_subtask() returns:
>
> stmmac_service_task() {
>         stmmac_reset_subtask(priv);
>         clear_bit(STMMAC_SERVICE_SCHED, &priv->state);
> }
>
> With the STMMAC_DOWN early returns gone, stmmac_interrupt(),
> stmmac_safety_interrupt() and (on GMAC4) stmmac_mac_interrupt() ->
> stmmac_dma_err_interrupt() now run normally during that window.
>
> In the dev_open() half, __stmmac_open() re-arms the safety features in
> stmmac_hw_setup(). It then calls phylink_start() and stmmac_request_irq()
> before dev_open() returns.
>
> If an uncorrectable safety error or fatal DMA error fires after the IRQs
> are requested, the handler consumes it. On XGMAC, dwxgmac3_handle_mac_err=
()
> writes the status back to clear it, and then:
>
> stmmac_safety_feat_interrupt()
>   stmmac_global_err()
>     netif_carrier_off(priv->dev);
>     set_bit(STMMAC_RESET_REQUESTED, &priv->state);
>     stmmac_service_event_schedule()
>       test_and_set_bit(STMMAC_SERVICE_SCHED) returns 1, no queue_work()
>
> stmmac_reset_subtask() already consumed STMMAC_RESET_REQUESTED with
> test_and_clear_bit() before dev_close(), and nothing checks it again
> afterwards. The hardware status has been cleared, so the IRQ doesn't fire
> again.
>
> Wouldn't this leave the MAC running after an uncorrectable fault with no
> reset pending? If phylink had already resolved link-up, carrier also stay=
s
> off. dev_watchdog() doesn't call ndo_tx_timeout while carrier is off.
> That means nothing seems to re-queue the service task until a link event
> or an admin down/up.
>
> A narrower form of this race existed before, between
> clear_bit(STMMAC_DOWN) and clear_bit(STMMAC_SERVICE_SCHED). Before this
> patch, though, the handlers did not touch latched errors during the rest
> of the reset window.
>
> Would it help to clear STMMAC_SERVICE_SCHED before calling
> stmmac_reset_subtask()? Alternatively, the service task could check
> STMMAC_RESET_REQUESTED again after clearing STMMAC_SERVICE_SCHED, and
> requeue the work if it is set.
>
> [ ... ]
>
> > @@ -7527,9 +7506,6 @@ static void stmmac_reset_subtask(struct stmmac_pr=
iv *priv)
> >  {
> >       if (!test_and_clear_bit(STMMAC_RESET_REQUESTED, &priv->state))
> >               return;
> > -     if (test_bit(STMMAC_DOWN, &priv->state))
> > -             return;
> > -
> >       netdev_err(priv->dev, "Reset adapter.\n");
> >
> >       rtnl_lock();
> > @@ -7537,10 +7513,8 @@ static void stmmac_reset_subtask(struct stmmac_p=
riv *priv)
> >       while (test_and_set_bit(STMMAC_RESETING, &priv->state))
> >               usleep_range(1000, 2000);
> >
> > -     set_bit(STMMAC_DOWN, &priv->state);
> >       dev_close(priv->dev);
> >       dev_open(priv->dev, NULL);
> > -     clear_bit(STMMAC_DOWN, &priv->state);
> >       clear_bit(STMMAC_RESETING, &priv->state);
> >       rtnl_unlock();
> >  }
>
> [Severity: High]
> This isn't a bug introduced by this patch, but can this dev_open() run
> on a netdev that is being unregistered?
>
> stmmac_dvr_remove() doesn't cancel priv->service_task before teardown:
>
> stmmac_dvr_remove() {
>         ...
>         unregister_netdev(ndev);
>         ...
>         phylink_destroy(priv->phylink);
>         ...
>         stmmac_mdio_unregister(ndev);
>
>         destroy_workqueue(priv->wq);
>         ...
> }
>
> stmmac_global_err() can queue the work in two ways:
>
>   - from an IRQ handler, before free_irq() runs in the unregister close
>     path
>   - from ndo_tx_timeout, just before unregister_netdev()
>
> The worker then blocks in rtnl_lock() here.
>
> Once unregister_netdev() drops RTNL in netdev_run_todo(), the worker
> continues. Its dev_close() does nothing because IFF_UP is clear, and
> dev_open() reaches __dev_open().
>
> __dev_open() only checks netif_device_present(), and unregister doesn't
> clear __LINK_STATE_PRESENT. So stmmac_open() runs: it connects the PHY,
> requests IRQs and allocates DMA rings, and dev_activate() attaches qdiscs
> that hold netdev references.
>
> Depending on timing, couldn't this make netdev_wait_allrefs_any() wait
> forever? Or could stmmac_dvr_remove() go on to phylink_destroy() and
> stmmac_mdio_unregister() while the worker is still using priv->phylink?
> destroy_workqueue() only drains the work after those calls.
>
> The STMMAC_DOWN check removed above never covered this, since the bit was
> only set inside this same function. Is a cancel_work_sync() on
> priv->service_task needed before unregister_netdev()? Some other check
> that stops the reset once the device is going away would also work.
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261201091256.3000677-1-zxyan0222%40gmail.com

