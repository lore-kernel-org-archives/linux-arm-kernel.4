Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 401EB606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 13:26:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sBx6Chrb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CeknByzt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EI3fNzAd61GD4endkXs3rxsPyrKWoWDUotWaxKCM1/U=; b=sBx6Chrbn5PHRmR7RyUvr64K/4
	qfrvovcU15FP4BtqjK1Mg023CUTH7XSx0STxUcCUqMhiybPLmDUp6xyfad9dBPaBRi4NbMs9FAaa8
	3hzIvTNZiqIbAzBwXCh9ZntcfMps2HBupVj0fvKiDDSp5PEL5ApR4hlitKwDtwAPIR1Uo0MxTm7Ni
	8yd0TJrajTPg4eQ7ACseqoSq+mRK9nUDUxhfI91Pci+1Bzz6wjEtoKqlx2TC1+qrS0vlyOWeqcNs5
	b2AWABYwm4CWFdZRde2+VAEueg9K0p6yaH0Rw2gytWCoQdLzWTqxwQv5SdoJjyv8H4pQu+9jTB1RW
	gYFz2VHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdp18-0000000Drng-0qcg;
	Wed, 16 Dec 2026 13:26:02 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdp16-0000000DrnU-3tLK;
	Wed, 16 Dec 2026 13:26:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9179543303;
	Wed, 16 Dec 2026 13:26:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A66D51F00936;
	Wed, 16 Dec 2026 13:25:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797427560;
	bh=EI3fNzAd61GD4endkXs3rxsPyrKWoWDUotWaxKCM1/U=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=CeknByztv8vLjzodxVxGiJVRvnPODBn4xu9U9djQg83KEfI4aUBtFFboHgwTbuqDT
	 LNFnMTiNGFIR51jIhHM1+jJwq73rgx1jiGoLKmuSBbotz3exXIvp3o5mIPIv24UK1U
	 V/P4Dn5UXPLXkp/2vXhmXMtZrJdfZfLZqhqVOXQWJjnEOp88amRe6oVzwb1HCsFvzf
	 1kuXb3M6cB655u5dKDdXtVVHgPppewjpFfyq07T7/+DsVAeyHEUO/1IUaO62qXtr+Z
	 zgmrtVZR0nx+byw0FySRShDO0of7tS8O++SD0KiO4Y38hEUZHFzcqwyxAd8UDk78lv
	 dwZIczy4gXqQQ==
Subject: Re: [PATCH net v4] net: stmmac: dwmac-rk: Stop the DMA on shutdown
From: netdev-bot+sashiko@kernel.org
To: alchark@flipper.net
Cc: heiko@sntech.de, maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 roger.chen@rock-chips.com, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, netdev@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com, stable@vger.kernel.org
Date: Wed, 16 Dec 2026 13:25:59 +0000
Message-ID: <179742755922.3136.10251935146545310343@kernel.org>
In-Reply-To: <20261215-rk-dwmac-shutdown-v4-1-4e05195c1c07@flipper.net>
References: <20261215-rk-dwmac-shutdown-v4-1-4e05195c1c07@flipper.net>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 3 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] A pending or late adapter reset hangs reboot/kexec.
- [Medium] A close of the interface after stmmac_shutdown() hangs forever
  while holding RTNL.
- [Medium] stmmac_shutdown() stops the DMA without quiescing the IRQ
  handlers, so an ISR can restart the TX DMA after shutdown.
- [Medium] net: stmmac: stmmac_shutdown() returns without waiting for DMA
  to stop
- [Low] stmmac_shutdown() leaves phylink and several async contexts
  running, so its MAC stop can be undone.

--

net: stmmac: dwmac-rk: Stop the DMA on shutdown

This patch adds stmmac_shutdown() to the stmmac core and a
stmmac_pltfr_shutdown() wrapper, then sets the wrapper as the .shutdown
callback of the Rockchip glue driver. On shutdown it detaches the netdev.
If the interface is running, it also disables the queues, stops the DMA
and disables the MAC, and leaves the PHY alone for Wake-on-LAN.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> index 033e1a1bd3b69..f02f1c400306c 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> @@ -8533,6 +8533,32 @@ int stmmac_suspend(struct device *dev)

[ ... ]

> +void stmmac_shutdown(struct device *dev)
> +{
> +	struct net_device *ndev = dev_get_drvdata(dev);
> +	struct stmmac_priv *priv = netdev_priv(ndev);
> +
> +	rtnl_lock();
> +	netif_device_detach(ndev);
> +
> +	if (netif_running(ndev)) {
> +		mutex_lock(&priv->lock);
> +		stmmac_disable_all_queues(priv);

[Severity: High]
Can a pending adapter reset hang the reboot here?

After this, the interface is still running but every NAPI instance is
disabled. Nothing cancels priv->service_task, clears
STMMAC_RESET_REQUESTED or sets a state that the reset path checks.

stmmac_global_err() can still request a reset. It is called from
stmmac_tx_timeout(), stmmac_safety_feat_interrupt() and
stmmac_dma_err_interrupt(), and the IRQ handlers stay registered after
shutdown:

stmmac_global_err() {
	netif_carrier_off(priv->dev);
	set_bit(STMMAC_RESET_REQUESTED, &priv->state);
	stmmac_service_event_schedule(priv);
}

Suppose the work is queued just before shutdown. It waits on rtnl_lock()
while stmmac_shutdown() holds it, and runs once RTNL is released:

stmmac_reset_subtask() {
	if (!test_and_clear_bit(STMMAC_RESET_REQUESTED, &priv->state))
		return;
	...
	rtnl_lock();
	...
	dev_close(priv->dev);
	...
}

__dev_close() doesn't check netif_device_present(), so the
netif_device_detach() above doesn't stop it. The close path then disables
NAPI a second time:

dev_close()
  stmmac_release()
    __stmmac_release()
      stmmac_disable_all_queues()
        napi_disable()
          napi_disable_locked()

The first disable left NAPIF_STATE_SCHED and NAPIF_STATE_NPSVC set, so
napi_disable_locked() would spin forever here:

	while (val & (NAPIF_STATE_SCHED | NAPIF_STATE_NPSVC)) {
		usleep_range(20, 200);

The worker would then hold RTNL forever. Any later .shutdown callback that
takes RTNL would block, so the reboot or kexec would never finish. One
example is the second rk_gmac-dwmac instance on dual-GMAC RK3588 and
RK3576 boards.

v3 dropped a pending adapter reset on shutdown, but v4 removes that
handling and nothing replaces it. Should stmmac_shutdown() cancel
service_task and clear STMMAC_RESET_REQUESTED, or set a down state that
stmmac_global_err() and stmmac_reset_subtask() check?

[Severity: Medium]
What happens if userspace closes the interface after stmmac_shutdown()
returns?

The netdev stays IFF_UP with NAPI disabled. netif_device_detach() blocks
__dev_open(), but not __dev_close().

Userspace can still be running during device_shutdown(), because
kernel_kexec() doesn't freeze processes unless preserve_context is set.
motorcomm_shutdown() in dwmac-motorcomm.c expects this case:

	/* Userspace is still running and may close the interface */

With "reboot -f" or "kexec -e --no-ifdown", a privileged "ip link set
<dev> down" in that window would hang in napi_disable() with RTNL held:

stmmac_release()->__stmmac_release()->stmmac_disable_all_queues()

Changing the XDP program hangs the same way:

stmmac_xdp_set_prog()->stmmac_xdp_release()->stmmac_disable_all_queues()

The notes below the commit message say a dev_close() after shutdown would
never return. Is it safe to rely on nothing closing the interface at that
point? A later .shutdown callback that needs RTNL would then deadlock.

> +		stmmac_stop_all_dma(priv);

[Severity: Medium]
Is the DMA actually stopped by the time this function returns?

On dwmac4 parts, stmmac_stop_all_dma() ends up in dwmac4_dma_stop_rx()
and dwmac4_dma_stop_tx(). On dwmac1000 parts it ends up in
dwmac_dma_stop_rx() and dwmac_dma_stop_tx(). Each of these only clears
DMA_CONTROL_SR or DMA_CONTROL_ST with a writel() and returns.

None of them polls for the stopped state. That would be
DMA_STATUS_RS_MASK and DMA_STATUS_TS_MASK on dwmac1000, or the
per-channel RX/TX process state on dwmac4. Nothing reads a register
back to flush the posted write either.

As I read the databook, clearing SR or ST does not stop the engine
immediately. The DMA first finishes the frame or burst in progress and
writes back the closing descriptor, and only then enters the stopped
state.

The MAC is also still receiving at this point. stmmac_mac_set(...,
false) only runs afterwards, and it ends with a posted writel() too.

So a frame in flight when shutdown runs can still land in an RX buffer
the old kernel posted, and its descriptor can still be written back,
after this function returns. The rest of device_shutdown(),
syscore_shutdown() and machine_kexec() usually covers that window.
Some cases could stretch it, though:

- a long frame at 10/100
- a jumbo frame
- AXI backpressure
- the GMAC being one of the last devices shut down

In those cases this is the same memory corruption the patch is meant to
fix, just with a smaller window.

Would it make sense to disable MAC RX first and then stop the DMA? The
channels could then be polled for the stopped state with a bounded
timeout before returning. Or is there a reason the posted stop is
enough on these parts?

[Severity: Medium]
Can an interrupt restart the TX DMA after this point?

__stmmac_release() calls netif_tx_disable() and stmmac_free_irq() before
stmmac_stop_all_dma(). This function stops the DMA while the IRQ handlers
are still installed, and it doesn't synchronize with them.

The hard IRQ paths stmmac_interrupt()->stmmac_dma_interrupt() and
stmmac_msi_intr_tx()->stmmac_napi_check() reach stmmac_tx_err() without
checking whether the device is down. stmmac_tx_err() then does:

	stmmac_init_tx_chan(priv, priv->ioaddr, priv->plat->dma_cfg,
			    tx_q->dma_tx_phy, chan);
	stmmac_start_tx_dma(priv, chan);

	priv->xstats.tx_errors++;
	netif_tx_wake_queue(netdev_get_tx_queue(priv->dev, chan));

That restarts the TX channel this function just stopped, and wakes the TX
queue that netif_device_detach() stopped. The xmit path doesn't check
netif_device_present(), so new packets can then be posted.

There are two ways to get here:

- An ISR on another CPU reads a tx_hard_error status before
  stmmac_stop_all_dma() and handles it afterwards.
- On dwmac1000 based parts (RK3288, RK3328, RK3399, PX30), the
  per-channel DMA interrupts are never masked. Only dwmac4 and dwmac410
  implement .deinit_chan (dwmac4_dma_deinit_channel()).

Could the TX DMA then fetch or write back descriptors in memory that kexec
hands to the next kernel?

> +		stmmac_mac_set(priv, priv->ioaddr, false);

[Severity: Low]
Can phylink undo this stmmac_mac_set(..., false)?

The commit message says:

    Stop only the queues, the DMA and the MAC, as suspend does, and leave
    the PHY alone

stmmac_suspend() also cancels the txtimer hrtimers and eee_ctrl_timer,
and calls phylink_suspend() and ethtool_mmsv_stop(). This function does
none of these.

phylink keeps running, so a link-up after shutdown reaches
stmmac_mac_link_up(). That function runs without priv->lock, rewrites
MAC_CTRL_REG and turns the MAC back on:

	stmmac_mac_set(priv, priv->ioaddr, true);
	...
	if (stmmac_fpe_supported(priv))
		ethtool_mmsv_link_state_handle(&priv->fpe_cfg.mmsv, true);

This also races with the MAC control read-modify-write done here. With
the MAC on and the RX DMA stopped, the RX FIFO could fill up. If hardware
flow control is enabled, the MAC might then keep sending PAUSE frames.

The EEE software timer can also keep re-arming. NAPI is disabled, so
uncleaned TX descriptors keep stmmac_eee_tx_busy() true:

stmmac_try_to_start_sw_lpi() {
	if (stmmac_eee_tx_busy(priv)) {
		stmmac_restart_sw_lpi_timer(priv);
		return;
	}
	...
}

Should shutdown stop phylink, the timers and FPE as suspend does? If not,
could the commit message drop the comparison to suspend?

> +		mutex_unlock(&priv->lock);
> +	}
> +
> +	rtnl_unlock();
> +}
> +EXPORT_SYMBOL_GPL(stmmac_shutdown);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215-rk-dwmac-shutdown-v4-1-4e05195c1c07%40flipper.net

