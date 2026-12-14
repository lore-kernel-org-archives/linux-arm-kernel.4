Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B904606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 12:37:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xY/3kPq5;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aSQmYmlq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cT1iDvMMD1/EJKGUl+kkkMPZhsFWvxvPyiAGlLWLNlg=; b=xY/3kPq5OPWaDZ24BMSMcDSekS
	/yLhRx/wGyoJoxIfE2d8fOoISbpytLv8cu/Z0/7yIbAfzHwmFqckD89KDcO+trqGMUYnntS5J3pFR
	mgkxEZzQUhA6YlM3mCWkgnoEdPM5uePLpNZrH3+AfgqpM6UQbKLpNwbgYOcyB9jXW9W0o8x/QZPBj
	7IZGlyPVMrE3/h8Khxp2I2XTKBu5n/o35lO1j9de70LzJk7qzAP6NYlwxOpm2Sd/nqwwHM7y4fCec
	B68icJznKdFiDxyv9A/hCZDoch8y1A/i6coiHU0pbpZqfEyyI9TMoP9LwzV2sfoF3CG9Xg963AVF6
	Z84EQB1Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5Iq-00000007VI0-1pyA;
	Mon, 14 Dec 2026 12:37:16 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5Io-00000007VHj-3tew
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 12:37:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1272F605ED;
	Mon, 14 Dec 2026 12:37:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C0E31F00936;
	Mon, 14 Dec 2026 12:37:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797251833;
	bh=cT1iDvMMD1/EJKGUl+kkkMPZhsFWvxvPyiAGlLWLNlg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=aSQmYmlqCHIOTtAvDJEGkTXEYJhRAvi2j8I16LuFcy+JTNUNbalKw0lMG4DpUGt5w
	 9O7EuCLhvcKnLIjsCZ/Rkq6k/RwE+/V1a8f3es+R2Wlhk09L2eF8QzbihZF1AxC6bp
	 eTT3PqlZEF7scZeMwCiZjPrz6nfiKrP8h5rFcBxBFhsPjuTG+jbolv639FJT+1Fz6A
	 lQliFyT7Pq1Yv9sSG3fOvKEn810zq06o9wpxWFzeb+ra0oTE+pXNK22I3wQu9KtdbY
	 71YDL+xTmrC/x8Ruqc0MhMKmUnO/TyU+uxA+WSlSusSuQK+nquOqx1cAmuB4yIkdX3
	 1WyTuAULpAZxQ==
Subject: Re: [PATCH net-next v2] net: stmmac: dwmac-socfpga: complete
 cross-timestamp on ATSNS
From: netdev-bot+sashiko@kernel.org
To: jjc@jclark.com
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, zxyan0222@gmail.com,
 rohan.g.thomas@altera.com, muhammad.nazim.amirul.nazle.asmade@altera.com,
 netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org
Date: Mon, 14 Dec 2026 12:37:12 +0000
Message-ID: <179725183259.3136.10270169650369868891@kernel.org>
In-Reply-To: <20261211123621.939253-1-jjc@jclark.com>
References: <20261211123621.939253-1-jjc@jclark.com>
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

- [Medium] smtg_crosststamp() (drivers/net/ethernet/stmicro/stmmac/dwmac-
  socfpga.c) now holds priv->aux_ts_lock from the EXT_SNAPSHOT_EN check…

--

net: stmmac: dwmac-socfpga: complete cross-timestamp on ATSNS

On Agilex 5, this patch changes smtg_crosststamp() to poll the ATSNS FIFO
level in XGMAC_TIMESTAMP_STATUS instead of the transient TSIS bit. The poll
now starts only after the PTP_ACR_ATSFC FIFO clear has completed. The patch
also holds aux_ts_lock across the whole sequence, including the
EXT_SNAPSHOT_EN check and the SMTG reads, and disarms the internal snapshot
trigger on every exit path.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
> index 76922cbc45269..0380981e9e4d2 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c

[ ... ]

> @@ -349,13 +360,16 @@ static int smtg_crosststamp(ktime_t *device, struct system_counterval_t *system,
>  	gpio_value |= XGMAC_GPIO_GPO0;
>  	writel(gpio_value, ioaddr + XGMAC_GPIO_STATUS);
>  
> -	/* Poll for time sync operation done */
> -	ret = readl_poll_timeout(priv->ioaddr + XGMAC_INT_STATUS, v,
> -				 (v & XGMAC_INT_TSIS), 100, 10000);
> +	/* Poll ATSNS instead of the transient TSIS: the ATSNS count is
> +	 * the FIFO level and is not cleared by reading the register.
> +	 */
> +	ret = readl_poll_timeout(ioaddr + XGMAC_TIMESTAMP_STATUS, v,
> +				 FIELD_GET(XGMAC_TIMESTAMP_ATSNS_MASK, v),
> +				 100, 10000);
>  	if (ret) {
>  		netdev_err(priv->dev, "%s: Wait for time sync operation timeout\n",
>  			   __func__);
> -		return ret;
> +		goto disarm;
>  	}

[ ... ]

> @@ -364,8 +378,7 @@ static int smtg_crosststamp(ktime_t *device, struct system_counterval_t *system,
>  		.use_nsecs = false,
>  	};
>  
> -	num_snapshot = FIELD_GET(XGMAC_TIMESTAMP_ATSNS_MASK,
> -				 readl(ioaddr + XGMAC_TIMESTAMP_STATUS));
> +	num_snapshot = FIELD_GET(XGMAC_TIMESTAMP_ATSNS_MASK, v);
>  
>  	/* Repeat until the timestamps are from the FIFO last segment */
>  	for (i = 0; i < num_snapshot; i++) {

[Severity: Medium]
Does aux_ts_lock keep out every other reader of the auxiliary snapshot FIFO
here?

The ATSNS poll and the drain loop in smtg_crosststamp() assume that only
this function pops FIFO entries while the mutex is held. There is a second
consumer, timestamp_interrupt() in stmmac_hwtstamp.c, reached via
stmmac_common_interrupt()->stmmac_timestamp_interrupt(), and it never
takes aux_ts_lock.

It checks the flag without a lock. It then pops entries holding only a
read-side ptp_lock, and smtg_crosststamp() also takes ptp_lock as a reader,
so neither excludes the other:

drivers/net/ethernet/stmicro/stmmac/stmmac_hwtstamp.c:timestamp_interrupt() {
    ...
	ts_status = readl(priv->ioaddr + GMAC_TIMESTAMP_STATUS);

	if (!(priv->plat->flags & STMMAC_FLAG_EXT_SNAPSHOT_EN))
		return;

	num_snapshot = (ts_status & GMAC_TIMESTAMP_ATSNS_MASK) >>
		       GMAC_TIMESTAMP_ATSNS_SHIFT;
    ...
	for (i = 0; i < num_snapshot; i++) {
		read_lock_irqsave(&priv->ptp_lock, flags);
		get_ptptime(priv->ptpaddr, &ptp_time);
		read_unlock_irqrestore(&priv->ptp_lock, flags);
    ...
}

The EXTTS disable path in stmmac_enable() clears the flag and the ACR mask
under the mutex only. Nothing there, such as synchronize_irq() or an
irq-safe lock, waits for a handler that has already seen the flag set:

drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c:stmmac_enable() {
    ...
		} else {
			priv->plat->flags &= ~STMMAC_FLAG_EXT_SNAPSHOT_EN;
		}
    ...
		writel(acr_value, ptpaddr + PTP_ACR);
		mutex_unlock(&priv->aux_ts_lock);
    ...
}

Could this interleaving happen?

CPU0 (irq)                 CPU1                  CPU2
timestamp_interrupt()
  reads ATSNS=1
  sees flag set
                           stmmac_enable(off)
                             clears flag
                             mutex_unlock()
                                                 smtg_crosststamp()
                                                   sees flag clear
                                                   arms, clears FIFO
                                                   toggles GPO0
                                                   poll sees ATSNS=1
  get_ptptime() pops the
  internal snapshot and
  reports PTP_CLOCK_EXTTS
                                                   drains 1 entry from
                                                   the empty FIFO
                                                   returns 0

In that case smtg_crosststamp() returns success, but *device does not come
from its own snapshot. If the handler pops the entry before CPU2 polls, the
ATSNS poll times out instead.

These are the two failures that the commit message says this patch fixes:

  "It can also report success with a device time that is not from its own
  snapshot, if a channel is enabled or disabled while it runs."

On PREEMPT_RT the handler is threaded and preemptible, so the window is
wider.

At this revision, timestamp_interrupt() reads priv->ioaddr +
GMAC_TIMESTAMP_STATUS (0xb20). On XGMAC that address is in the MMC block,
the high word of the rx_udp_err_octets counter. So today the handler
effectively never drains the aux FIFO on XGMAC.

The race seems to become reachable once "net: stmmac: xgmac: deliver
external timestamp events" makes the handler read XGMAC_TIMESTAMP_STATUS.
The cover letter gives that series as the reason this patch targets
net-next.

The cover letter also mentions a separate fix to the generic aux snapshot
handler, to be sent by Zxyan Zhu. Will that fix close this window, or does
the handler also need to be serialized against smtg_crosststamp()?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211123621.939253-1-jjc%40jclark.com

