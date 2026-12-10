Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58C34606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 13:07:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vSJ57Z3S;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kgZSkavB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4dPSfmeNeZ5flL1PaqK7m9mrLnxwm9AosRAwUjP5HKs=; b=vSJ57Z3SZDkc0HmO8CYFzriZSm
	cHH+t6XNLHo5nVWiNVAcXJdP7M7mtYXGL8667lX1VK7M9NvSQ3Ko87V0PraNww2TJmQw9FRL6IFw+
	fmT7/HxM0p7EeFVQZuahFD//Q9BEI7/vzj0hFhAkVJzw2YttDFlhjYnxNeHoz9ODkwwHMwK8xHSLU
	fuEp2nweHwbdFGBcDDV1ZFVIGOQEDQ8pONFWPVDEIVf7IK9s7hQwbPCmd5r7ZSgOHzgY01Kqwo4Sm
	fjRip2fir0kh6EtjIipLXHXCDBDfDsdP1y6tluTyGwIzPDw46POjAWUjAZwV6Fy8MFAHioZT943mC
	8T5lQv/g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdsE-0000000FAYd-1Mdp;
	Thu, 10 Dec 2026 13:07:50 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdsC-0000000FAXU-1seZ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 13:07:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CEB5B44D82;
	Thu, 10 Dec 2026 13:07:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E34231F00A06;
	Thu, 10 Dec 2026 13:07:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796908067;
	bh=4dPSfmeNeZ5flL1PaqK7m9mrLnxwm9AosRAwUjP5HKs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=kgZSkavBzv8DF8J3LQVunB+Xq+oCuP62gzWaee9OIcdebgwMY0gGY1896XxWY6jnQ
	 LAgO3oWsTEZgw730xpwmRHrMbhSI5h4CtJELmXlX0OKOpMXPpnhiJCgGbJoqU+u2ks
	 C2krWvMtCDlrVGEu3siQ7VhXvskT8Ek2QXBwC/420vUrkEBJBv1FUzWaOQnkIbISdS
	 /X/NMvoESfO0aTz6hIr930P/dkVykUp4PQ1kDfhHNAz9xJ87zj/Go4o5yv+H+5UOjq
	 2dpYBBifX9OeN1XClAERhAj1NBSv3NeWSJe+aO94sip+Wh+h3hMkt9G+gdX1s2q3P1
	 ULwVrpEr4JUWA==
Subject: Re: [PATCH net-next] net: stmmac: dwmac-socfpga: complete
 cross-timestamp on ATSNS
From: netdev-bot+sashiko@kernel.org
To: jjc@jclark.com
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, zxyan0222@gmail.com,
 rohan.g.thomas@altera.com, muhammad.nazim.amirul.nazle.asmade@altera.com,
 netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org
Date: Thu, 10 Dec 2026 13:07:46 +0000
Message-ID: <179690806643.3148.11454774743688410622@kernel.org>
In-Reply-To: <20261209121054.695949-1-jjc@jclark.com>
References: <20261209121054.695949-1-jjc@jclark.com>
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

Critical: 0 · High: 0 · Medium: 1 (1) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch has no Fixes: tag and is sent to net-next, although
  its commit message names the commit that introduced the bug…

Pre-existing issues:
- [Medium] intel_crosststamp() in dwmac-intel.c has the same structure
  that this patch fixes in smtg_crosststamp(), and fd8c4f645496 says the…

--

net: stmmac: dwmac-socfpga: complete cross-timestamp on ATSNS

This patch changes the Agilex5 smtg_crosststamp() handler. It now waits
for the PTP_ACR_ATSFC FIFO clear and then polls the ATSNS FIFO level in
XGMAC_TIMESTAMP_STATUS, instead of the transient TSIS bit. It also holds
aux_ts_lock for the whole sequence, including the EXT_SNAPSHOT_EN check,
and disarms the internal snapshot trigger on every exit path.

> On Agilex 5, PTP_SYS_OFFSET_PRECISE can time out if an external
> timestamp channel is enabled or disabled while it runs, or while the MAC
> is sending many packets with hardware timestamps. It can also report
> success with a device time that is not from its own snapshot, if a
> channel is enabled or disabled while it runs. This has been the case
> since commit fd8c4f645496 ("net: stmmac: socfpga: Add hardware
> supported cross-timestamp").

[Severity: Medium]
The commit message names the commit that introduced the problem, but
there is no Fixes: tag and the patch is sent to net-next. Should it
carry Fixes: fd8c4f645496 and go to net instead?

The notes below the --- line say:

> Since enabling and disabling an external timestamp channel only becomes
> a likely scenario once timestamps are delivered, this patch is also
> sent to net-next.

That reasoning doesn't cover the other trigger listed above, "while the
MAC is sending many packets with hardware timestamps". XGMAC does not
support descriptor-based TX timestamp status:

dwxgmac2_descs.c:dwxgmac2_get_tx_timestamp_status() {
	return 0; /* Not supported */
}

So stmmac_get_tx_hwtstamp() reads every hardware-timestamped TX packet
through the MAC register path. That path reads XGMAC_TIMESTAMP_STATUS,
which clears TSIS:

dwxgmac2_core.c:dwxgmac2_get_mac_tx_timestamp() {
    ...
	if (readl_poll_timeout_atomic(ioaddr + XGMAC_TIMESTAMP_STATUS,
				      value, value & XGMAC_TXTSC, 100, 10000))
		return -EBUSY;
    ...
}

A normal setup of ptp4l with hardware TX timestamping and phc2sys using
PTP_SYS_OFFSET_PRECISE can hit this. That is true of the current tree
and of released kernels that contain fd8c4f645496.

The external channel trigger also looks reachable today.
stmmac_enable(PTP_CLK_REQ_EXTTS) is generic, and n_ext_ts comes from
dma_cap.aux_snapshot_n, which dwxgmac2_get_hw_feature() fills in.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
> index 76922cbc45269..ccdaa117ff8dc 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
> @@ -304,13 +304,15 @@ static int smtg_crosststamp(ktime_t *device, struct system_counterval_t *system,
>  	int i, ret;
>  	u32 v;
>  
> +	mutex_lock(&priv->aux_ts_lock);
>  	/* Both internal crosstimestamping and external triggered event
> -	 * timestamping cannot be run concurrently.
> +	 * timestamping cannot be run concurrently: the PTP_ACR mask
> +	 * programming below would disarm an external channel.
>  	 */
> -	if (priv->plat->flags & STMMAC_FLAG_EXT_SNAPSHOT_EN)
> +	if (priv->plat->flags & STMMAC_FLAG_EXT_SNAPSHOT_EN) {
> +		mutex_unlock(&priv->aux_ts_lock);
>  		return -EBUSY;
> -
> -	mutex_lock(&priv->aux_ts_lock);
> +	}

[ ... ]

> @@ -337,8 +339,21 @@ static int smtg_crosststamp(ktime_t *device, struct system_counterval_t *system,
>  	acr_value = readl(ptpaddr + PTP_ACR);
>  	acr_value |= PTP_ACR_ATSFC;
>  	writel(acr_value, ptpaddr + PTP_ACR);
> -	/* Release the mutex */
> -	mutex_unlock(&priv->aux_ts_lock);
> +
> +	/* Wait for the FIFO clear, so the poll only sees snapshots from
> +	 * this trigger.
> +	 */
> +	ret = readl_poll_timeout(ptpaddr + PTP_ACR, acr_value,
> +				 !(acr_value & PTP_ACR_ATSFC), 10, 10000);

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch.
intel_crosststamp() in dwmac-intel.c has the same structure that is
being fixed here, and fd8c4f645496 says the socfpga handler was modelled
on it. Does it need the same fix?

In intel_crosststamp(), the EXT_SNAPSHOT_EN check runs before
aux_ts_lock is taken. The lock is then dropped right after the ATSFC
write:

dwmac-intel.c:intel_crosststamp() {
    ...
	if (priv->plat->flags & STMMAC_FLAG_EXT_SNAPSHOT_EN)
		return -EBUSY;

	priv->plat->flags |= STMMAC_FLAG_INT_SNAPSHOT_EN;

	mutex_lock(&priv->aux_ts_lock);
    ...
	/* Clear FIFO */
	acr_value = readl(ptpaddr + PTP_ACR);
	acr_value |= PTP_ACR_ATSFC;
	writel(acr_value, ptpaddr + PTP_ACR);
	/* Release the mutex */
	mutex_unlock(&priv->aux_ts_lock);
    ...
}

Nothing waits for the ATSFC clear to finish. The completion wait uses
stmmac_cross_ts_isr(), which tests the transient status bit instead of
the ATSNS FIFO level:

	return (readl(priv->ioaddr + GMAC_INT_STATUS) & GMAC_INT_TSIE);

The internal ATSEN bit also stays armed in PTP_ACR on success and on
the -ETIMEDOUT path.

Can a concurrent stmmac_enable(PTP_CLK_REQ_EXTTS, on) take aux_ts_lock
after intel_crosststamp() drops it? It could then rewrite the ATSEN mask
and set ATSFC before GPO1 is toggled or the FIFO is drained.

Its busy check clears PTP_ACR_MASK in acr_value before testing it:

stmmac_ptp.c:stmmac_enable() {
    ...
		acr_value = readl(ptpaddr + PTP_ACR);
		channel = ilog2(FIELD_GET(PTP_ACR_MASK, acr_value));
		acr_value &= ~PTP_ACR_MASK;

		if (on) {
			if (FIELD_GET(PTP_ACR_MASK, acr_value)) {
    ...
}

So the check would not catch the armed internal snapshot. The result
would be either a timeout or a *device value that is not from the
internal snapshot.

The commit message is scoped to Agilex5, so a separate patch may be the
better place for this.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209121054.695949-1-jjc%40jclark.com

