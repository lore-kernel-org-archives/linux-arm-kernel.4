Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C075606A329
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 12:07:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nNNa5813;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cj6z/ssx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jsC86EtSCzGVJjOd2TLDvlSx5wbbasWXWXA+9JQVzyo=; b=nNNa5813WNL8dsU9LyLol5W+/V
	n3Fr3ebYyEZYOA6URzOKJcZjB/au0/Ybx+vN/7/opSfeKIa0E0fVvVaXV1Dwm2x+XbSl7GQe2nJOi
	eU/d/1pR4d2qs9itOrhWuFKNpe6KHHxwWDWk58Na1f3vk8Ze9VrbCv0+VPjhFcszzTOyJ7MgOS9jP
	GBSNlYBymDb2lOdsY5ksiEcLT4hIpnfNjQqiJkojinstdr81umiZBScfAjHvpf7BEOXq4t8RmCmCR
	YVpLrrk2WAy/Ph3ffRu51A0i+WVqIglJb0xSdHwuQrSJDH/2YebtWrPjS0iSNT6xrZt87KyG80NOv
	8y3USLHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnnN-0000000Df25-2flC;
	Wed, 16 Dec 2026 12:07:45 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnnM-0000000Df1w-1cLV;
	Wed, 16 Dec 2026 12:07:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E235542B8F;
	Wed, 16 Dec 2026 12:07:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 560F11F00936;
	Wed, 16 Dec 2026 12:07:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797422863;
	bh=jsC86EtSCzGVJjOd2TLDvlSx5wbbasWXWXA+9JQVzyo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=cj6z/ssxrQAdwGabMwLneo2Iq3zNGUtHa87S664uW0zknHbpZPZ1Wc//NhHORCB/Y
	 cXL3LhVswObN38wDst+kuKRhohfsMo6iotjLkNXOEVVI1aEscUEz3hNspI+WvheJ2k
	 NPBk2jM7FjWFomT69/We4EjwSb+tL1BNJr/06f1C8pN2u+5OndH9gbgz7q++T8LoBd
	 S5ye4j2GCPPAvY3Na2+yW75VKvTEr6J4EZEZAiC849K/MihKxmommS42jbKKQ+NZF6
	 tBo3nnr6BAf4wY2KsZ+PTWhm8ViblgP9BB9LZt6JqCx6sKEv9twinkmLryVUkofhUo
	 6ZIceyPOt5P6w==
Subject: Re: [PATCH net-next v12 2/5] net: phy: fix three paths that unbalance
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
Date: Wed, 16 Dec 2026 12:07:41 +0000
Message-ID: <179742286187.3136.7583929638086666568@kernel.org>
In-Reply-To: <20261214-b4-phylib-mac-pm-irq-v3-v12-2-8fef3c4163a2@iav.lv>
References: <20261214-b4-phylib-mac-pm-irq-v3-v12-2-8fef3c4163a2@iav.lv>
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new once-only guard in phy_interrupt()
  (drivers/net/phy/phy.c), `if (!phydev->irq_rerun) { ...…
- [Medium] The patch tracks a shared IRQ line's disable depth with per-
  phydev state: phydev->irq_rerun, guarded by the per-phydev…

--

net: phy: fix three paths that unbalance a postponed PHY interrupt line

With this patch, only the first postponed phy_interrupt() run disables the
IRQ line, and the line it disabled is recorded. irq_rerun is cleared in
phy_request_interrupt() and phy_free_interrupt() when the line has no
users. Otherwise the recorded line is enabled in a new
mdio_bus_phy_resume_irq() helper, which also covers PHYs that fell back to
polling, and a new irq_pm_lock serializes these updates.

> diff --git a/drivers/net/phy/phy.c b/drivers/net/phy/phy.c
> index 4c415766f7ba7..85d1b7e10d512 100644
> --- a/drivers/net/phy/phy.c
> +++ b/drivers/net/phy/phy.c

[ ... ]

> @@ -1437,8 +1437,12 @@ static irqreturn_t phy_interrupt(int irq, void *phy_dat)
>  				pm_wakeup_dev_event(parent, 0, true);
>  		}
>  
> -		phydev->irq_rerun = true;
> -		disable_irq_nosync(irq);
> +		/* Disable the line only once: an edge can rerun the thread. */
> +		if (!phydev->irq_rerun) {
> +			phydev->irq_rerun_line = irq;
> +			phydev->irq_rerun = true;
> +			disable_irq_nosync(irq);
> +		}
>  		return IRQ_HANDLED;
>  	}

[Severity: Medium]
Can this guard leave a level-triggered shared line unmasked while the PHY
is still postponing?

The guard assumes that irq_rerun == true always means this phydev's
disable still holds the line masked. On an IRQF_SHARED line that may not
be true. phy_free_interrupt() and phy_request_interrupt() clear irq_rerun
only when the line has no action at that moment:

    if (phydev->irq_rerun && !irq_has_action(phydev->irq_rerun_line))
        phydev->irq_rerun = false;

Suppose another user still holds the line when this PHY frees it, and
that user then frees and requests the line again. The !shared branch of
__setup_irq() calls irq_startup(), which restarts the line at depth 0.
When this PHY requests the line again it sees the other action, so
irq_rerun stays true while the line is enabled.

A stale enable_irq() from another phydev in mdio_bus_phy_resume_irq() can
also undo this phydev's disable (see the comment further down).

>From then on, while irq_suspended is set, every run of phy_interrupt()
skips disable_irq_nosync(). It returns IRQ_HANDLED without reading or
acking the PHY status. PHY INT pins are normally level-triggered and stay
latched until the status is read. The IRQF_ONESHOT unmask in
irq_finalize_oneshot() would then fire the line again immediately.

Because the action returns IRQ_HANDLED, note_interrupt() would not flag
the line as spurious. The irq thread would loop until
mdio_bus_phy_resume_irq() runs, and that call then hits the "Unbalanced
enable" WARN.

The later patch in this series postpones from prepare to complete for
MAC-managed PM. After it, two MACs whose PHYs share a line could reach
this through phy_disconnect() and phy_connect() in their suspend and
resume callbacks. Examples are cpsw, and ravb with Wake-on-LAN off. A
simpler trigger is a co-user that does not postpone and frees and
requests its IRQ across suspend/resume.

Before this patch, every postponed run disabled the line again. The
commit message mentions enables that can still be unbalanced, but not a
handler that stops masking the line. Could the guard recheck the line
state, or could every postponed run keep disabling the line while the
number of disables is tracked?

[ ... ]

> diff --git a/drivers/net/phy/phy_device.c b/drivers/net/phy/phy_device.c
> index df9ec9a2dc31e..c95de8053409e 100644
> --- a/drivers/net/phy/phy_device.c
> +++ b/drivers/net/phy/phy_device.c

[ ... ]

> +/* Rerun interrupts which were postponed by phy_interrupt()
> + * because they occurred during the system sleep transition.
> + */
> +static void mdio_bus_phy_resume_irq(struct phy_device *phydev)
> +{
> +	WRITE_ONCE(phydev->irq_suspended, false);
> +
> +	mutex_lock(&phydev->irq_pm_lock);
> +	if (phy_interrupt_is_valid(phydev))
> +		synchronize_irq(phydev->irq);
> +	/* The PHY may have fallen back to polling since it disabled the line */
> +	if (phydev->irq_rerun) {
> +		phydev->irq_rerun = false;
> +		enable_irq(phydev->irq_rerun_line);

[Severity: Medium]
Can this enable_irq() run on a stale irq_rerun?

irq_rerun is per-phydev state, protected by the per-phydev irq_pm_lock.
Other users of the same IRQF_SHARED line request and free it without
taking that lock, and that includes other PHYs with their own
irq_pm_lock. So the irq_has_action() snapshot taken in
phy_free_interrupt() and phy_request_interrupt() can go stale.

Take two PHYs, A and B, on one shared line. They are attached to two MACs
with mac_managed_pm that close the netdev in suspend:

  1. A postponed interrupt arrives after prepare. Both PHYs disable the
     line and set irq_rerun.

  2. Suspend runs in reverse dpm order. phy_free_interrupt(A) sees B's
     action, so A's irq_rerun stays true. phy_free_interrupt(B) clears
     B's irq_rerun, and the line is shut down.

  3. Resume runs in forward order. phy_request_interrupt(B) restarts the
     line at depth 0. phy_request_interrupt(A) then sees B's action and
     keeps A's irq_rerun.

  4. mdio_bus_phy_resume_irq(A) calls enable_irq() at depth 0.

That reaches this in __enable_irq():

	case 0:
 err_out:
		WARN(1, KERN_WARNING "Unbalanced enable for IRQ %d\n",
		     irq_desc_get_irq(desc));

B may have disabled the line again for its own postponed interrupt in
the meantime. In that case A's enable undoes B's disable while B is still
postponing, which leads to the storm described above for phy_interrupt().

The commit message says:

    Races with another user requesting or freeing a shared line can still
    leave the enable unbalanced.

The sequence above does not need a tight race. The normal PM core
ordering produces it, and it is the phy_free_interrupt()-before-resume
imbalance that the commit says it fixes.

Could the commit message describe this case? Alternatively, could the
enable depend on the current state of the line rather than on the
per-phydev flag?

> +		if (phydev->irq == phydev->irq_rerun_line)
> +			irq_wake_thread(phydev->irq, phydev);
> +	}
> +	mutex_unlock(&phydev->irq_pm_lock);
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214-b4-phylib-mac-pm-irq-v3-v12-0-8fef3c4163a2%40iav.lv

