Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD1BF606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 01:04:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lmmfoh6N;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SJrg5vQA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wFMTDNTos2s3/jJaiN5JIdK1kVFrwZMsyu+C9wwSfKA=; b=lmmfoh6Nk68mLEbB55MCxlTwLz
	JCVBk8jfh1jVjbhC1NmB9FBUS7FnHb9G1gETzIGDT91np4cEWd0ZAeft6ZAn3S4hhIW1Dfu7t752J
	ixCE9dbUbxCUJQXf8aeE/bthiMwHjshx5nGn7RNkh3X58G53jmyoXWfIHQh2+p2siSEzLKu5DVv5n
	t2XgpdKcFhAgjBEPZmDX5TwcyVUPZEs0P9rK9QA7S+wGUcql6faFfKp0KjDYxfibeqt18L0zEbe33
	bmXzRqWnAXqabl2poIXbcAqOyL95dM/CI0GDmwXg+/25hMMCFTXOvG/agIvzOEPsD2qVSUktLA8es
	JNBybcgw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbSaW-0000000Db6j-2F9Y;
	Thu, 10 Dec 2026 01:04:48 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbSaQ-0000000Db55-1f5w;
	Thu, 10 Dec 2026 01:04:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2392242DD9;
	Thu, 10 Dec 2026 01:04:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCE8F1F0092B;
	Thu, 10 Dec 2026 01:04:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796864682;
	bh=wFMTDNTos2s3/jJaiN5JIdK1kVFrwZMsyu+C9wwSfKA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=SJrg5vQAlzo4wXHTOzX146Qeei2yT0996CJjcIa6I0lSAndhNJjgImR3YcaP5aDnt
	 Sr+p3LHYcfWznb4N+xQrX7pFWLRDFaBy/rU99M3uFruT8XmmhwOC2lqiSoSXmQ8qUK
	 kv7CMP6Y9mf10GkH4umz1FpPWWGAnNZmmxn1gFiG/wW0QFbGC3rPuGGIpf/kFea/KK
	 6okL1BBlXNjQFIghRbGEDjNlmcezmm/dT0voi6z9SCJD33Vtod7JfVbruBEVjx8ctw
	 ISmv46fpbtOKR6k/Wdy3W+Jmtmm4kOMW45esXzCKvhufjQZqnTdIyjUm6+5vud7wqi
	 jMxKWfjMVp1dw==
Subject: Re: [PATCH net-next v11 2/5] net: phy: fix three paths that unbalance
 a postponed PHY interrupt line
From: netdev-bot+sashiko@kernel.org
To: iav@iav.lv
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 tglx@kernel.org, linux-pm@vger.kernel.org, maxime.chevallier@bootlin.com,
 lukas@wunner.de, rafael.j.wysocki@intel.com, wei.fang@nxp.com,
 niklas.soderlund@ragnatech.se, paul@pbarker.dev,
 florian.fainelli@broadcom.com, opendmb@gmail.com, Thangaraj.S@microchip.com,
 shenwei.wang@nxp.com, Haoning.CHENG@cn.bosch.com, willemb@google.com,
 netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Date: Thu, 10 Dec 2026 01:04:40 +0000
Message-ID: <179686468035.3148.16097536036334260040@kernel.org>
In-Reply-To: <20261207-b4-phylib-mac-pm-irq-v3-v11-2-599e85d37092@iav.lv>
References: <20261207-b4-phylib-mac-pm-irq-v3-v11-2-599e85d37092@iav.lv>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] On a shared interrupt line, mdio_bus_phy_resume_irq()
  (drivers/net/phy/phy_device.c) can still call an unbalanced…

--

net: phy: fix three paths that unbalance a postponed PHY interrupt line

This patch fixes three ways a postponed PHY interrupt can leave its line
unbalanced. These are a second thread run that disables the line again,
phy_free_interrupt() before resume dropping the line to depth 0, and a
polling fallback skipping enable_irq(). It records the disabled line and
adds irq_pm_lock around the request, free and resume paths. It also
clears irq_rerun when irq_has_action() shows the line has no users.

> diff --git a/drivers/net/phy/phy.c b/drivers/net/phy/phy.c
> index 4c415766f7ba7..85d1b7e10d512 100644
> --- a/drivers/net/phy/phy.c
> +++ b/drivers/net/phy/phy.c

[ ... ]

> @@ -1487,6 +1491,12 @@ void phy_request_interrupt(struct phy_device *phydev)
>  {
>  	int err;
>  
> +	/* A line without users restarts at depth 0, so our disable is gone */
> +	mutex_lock(&phydev->irq_pm_lock);
> +	if (phydev->irq_rerun && !irq_has_action(phydev->irq_rerun_line))
> +		phydev->irq_rerun = false;
> +	mutex_unlock(&phydev->irq_pm_lock);
> +
>  	err = request_threaded_irq(phydev->irq, NULL, phy_interrupt,
>  				   IRQF_ONESHOT | IRQF_SHARED,
>  				   phydev_name(phydev), phydev);
> @@ -1514,7 +1524,15 @@ EXPORT_SYMBOL(phy_request_interrupt);
>  void phy_free_interrupt(struct phy_device *phydev)
>  {
>  	phy_disable_interrupts(phydev);
> +
> +	mutex_lock(&phydev->irq_pm_lock);
>  	free_irq(phydev->irq, phydev);
> +	/* free_irq() shuts down a line left without users and the next request
> +	 * resets its depth; mdio_bus_phy_resume_irq() enables a shared line.
> +	 */
> +	if (phydev->irq_rerun && !irq_has_action(phydev->irq_rerun_line))
> +		phydev->irq_rerun = false;
> +	mutex_unlock(&phydev->irq_pm_lock);
>  }

[Severity: Medium]
On a shared line, can this irq_has_action() result be out of date by the
time mdio_bus_phy_resume_irq() runs?

The only places that decide whether this PHY's disable_irq_nosync() still
counts in the line's depth are here and phy_request_interrupt().
irq_pm_lock only serialises this phydev's own paths. Nothing updates
irq_rerun when another user of the line frees it and requests it again.

Take two users A and B of line L. They can be two PHYs, or a PHY and
another device:

1. A postponed interrupt makes A set irq_rerun and call
   disable_irq_nosync(L).

2. The MAC suspend path calls phy_disconnect()->phy_free_interrupt() for
   A. B still holds L, so irq_has_action() is true and irq_rerun stays
   set.

3. B frees L. It was the last action, so irq_shutdown() runs.

4. B requests L again in the MAC resume, which runs before the PHY
   resume, and __setup_irq()->irq_startup() sets desc->depth = 0.

5. phy_request_interrupt() for A sees irq_has_action() true and keeps
   irq_rerun.

6. mdio_bus_phy_resume_irq() for A then does this at depth 0:

	if (phydev->irq_rerun) {
		phydev->irq_rerun = false;
		enable_irq(phydev->irq_rerun_line);

Wouldn't that hit the "Unbalanced enable for IRQ" WARN in __enable_irq()?
If a third driver had called disable_irq(L) in the meantime, this enable
would cancel that driver's disable without any warning.

If nobody requests L again, irq_shutdown() increments depth, so A's enable
is harmless in that case.

This looks like the same "phy_free_interrupt() before resume" case that
the commit message describes, reached through a second user of the line.
The commit message says:

    Races with another user requesting or freeing a shared line can still
    leave the enable unbalanced.

Is that wording accurate? No timing race seems to be needed here. The
normal free and request order across one suspend/resume cycle is enough.

Later in the series, "net: phy: run a postponed PHY interrupt handler
directly on resume" holds irq_pm_lock across request_threaded_irq() and
checks irq_requested. That covers the same phydev being requested again
while it resumes.

At the end of the series, phy_request_interrupt() and phy_free_interrupt()
still use the same irq_has_action() check. So this sequence still seems
to be open.

>  EXPORT_SYMBOL(phy_free_interrupt);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207-b4-phylib-mac-pm-irq-v3-v11-0-599e85d37092%40iav.lv

