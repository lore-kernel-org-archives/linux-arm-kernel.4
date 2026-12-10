Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 029DF606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 03:38:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e5lDlpgT;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YPn7z2Qa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wSHnZcJrmetrQiXn6FMaQG5cNOTwfnSd1oKpdLyOVgk=; b=e5lDlpgT+tqMhghYnUNIyB6LeP
	fi+Ti/SbvkJ7ADc/6ClzFt6Nje96XwESqGvkb7rBYRWE/d37Pyw8JbK7vPoEaMWa4VwoiIc2vmejK
	zQDmoMuPaEPlC94cRRO8bjNzujE8CQBCg3sx7dsSCWPmw2SM0ygGU3f+yrTtdm5s3gWVvezVNvigd
	w85fYRkmNZVu5nvwLJVvlQk3jWsmi8d2YSgNz9fVBB6ton9gWjXoF05G76pinrxeIctG1SrIjXlrI
	PU7ckFlyplmZhYbiM93/1cMoShPD0QYuqKBrLr+rmK50ZN+5siaAO3LvT7zV9k5cOxvuZdadUHPlc
	gmbQBgKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbUyx-0000000DoX6-1QGs;
	Thu, 10 Dec 2026 03:38:11 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbUyv-0000000DoWg-3pja
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 03:38:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 48AA441177;
	Thu, 10 Dec 2026 03:38:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FC101F0092B;
	Thu, 10 Dec 2026 03:38:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796873889;
	bh=wSHnZcJrmetrQiXn6FMaQG5cNOTwfnSd1oKpdLyOVgk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=YPn7z2QaJJ+IQg9hLYpke1Zx18cda+nLQ5QQU7INNvf6v8uCQxx8PeAZr+hqHwzIP
	 7/6fkI327t6TOwpXSs/zH/bFaK6HU6AJXW25SIbaohwfhTqO5nIkdT8KpPp8G8yO4/
	 Ol1srVTlKZ8lzYI3m5Nioa3iEOC2ifJfeB2wUc1q0a2dVms0e+aVpPdp+Qyb6G0jwv
	 x3sPcOHLso+xDZRIWPHMjiv+5S/I7NgND46QIqAwX96C4TrJVRnpFJNqWpkCVsk5YI
	 kYh+tZgqEeZqwl/hXypza4U5zJn4+Sbdr24N/ihinLSMdJcgP+32qFuLapJRMNcFYL
	 2bfzUKdrQcUiw==
Subject: Re: [PATCH net-next 1/3] net: stmmac: xgmac: read the timestamp
 status register at the XGMAC address
From: netdev-bot+sashiko@kernel.org
To: jjc@jclark.com
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 richardcochran@gmail.com, zxyan0222@gmail.com,
 muhammad.nazim.amirul.nazle.asmade@altera.com, rohan.g.thomas@altera.com,
 netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org
Date: Thu, 10 Dec 2026 03:38:07 +0000
Message-ID: <179687388781.3148.3101980543966460487@kernel.org>
In-Reply-To: <344e52398945182d0c75c2a34859e51fdbb2e9df.1796744156.git.jjc@jclark.com>
References: <344e52398945182d0c75c2a34859e51fdbb2e9df.1796744156.git.jjc@jclark.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new XGMAC timestamp ISR helper dwxgmac2_timestamp_status()
  (drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c, lines 1162-1202)…
- [Low] The commit message describes a user-visible bug: 'On an XGMAC
  core, external timestamp events can never be reported... XGMAC uses…

--

net: stmmac: xgmac: read the timestamp status register at the XGMAC address

This commit gives XGMAC its own stmmac_hwtimestamp ops, dwxgmac2_ptp. Its
timestamp_interrupt callback reads the timestamp status register at the
XGMAC offset (0xd20) instead of the GMAC4 offset (0xb20). The new handler
reads the status only when TSIS is set and TSIE is enabled, and reports
PTP_CLOCK_EXTTS events from the auxiliary snapshot FIFO.

> On an XGMAC core, external timestamp events can never be reported, even
> when the timestamp interrupt is enabled.
>
> XGMAC uses the GMAC4 timestamp interrupt handler, which reads the
> timestamp status register at the GMAC4 address, 0xb20. On XGMAC that
> register is at 0xd20.

[Severity: Low]
This describes a user-visible bug, but there is no Fixes: tag here or in
the other two patches of the series.

XGMAC reaches the GMAC4-address read through the stmmac_ptp table. That
read is in timestamp_interrupt() in stmmac_hwtstamp.c:

	ts_status = readl(priv->ioaddr + GMAC_TIMESTAMP_STATUS);

It was added by commit f4da56529da6 ("net: stmmac: Add support for
external trigger timestamping").

Should this patch carry a Fixes: tag for f4da56529da6? If it is instead
preparatory work for the later patch that enables XGMAC_TSIE ("net: stmmac:
xgmac: enable the timestamp interrupt for external timestamps"), could the
message avoid presenting it as a standalone fix?

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> index d5bcbd6dfadf0..08aead9989414 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c

[ ... ]

> @@ -1158,6 +1159,63 @@ static int dwxgmac3_rxp_config(void __iomem *ioaddr,
>  	return ret;
>  }
>  
> +static void dwxgmac2_timestamp_status(struct stmmac_priv *priv)
> +{
> +	struct mac_device_info *hw = priv->hw;
> +	void __iomem *ioaddr = hw->pcsr;
> +	u32 status, num_snapshot, acr, i;
> +	struct ptp_clock_event event;
> +	unsigned long flags;
> +	u64 ts;
> +
> +	status = readl(ioaddr + XGMAC_TIMESTAMP_STATUS);
> +
> +	/* Without an external timestamp channel, the snapshots in the FIFO
> +	 * belong to a cross-timestamp.
> +	 */
> +	if (!(priv->plat->flags & STMMAC_FLAG_EXT_SNAPSHOT_EN) ||
> +	    !priv->ptp_clock)
> +		return;
> +
> +	num_snapshot = FIELD_GET(XGMAC_TIMESTAMP_ATSNS_MASK, status);
> +	if (!num_snapshot)
> +		return;
> +
> +	acr = readl(priv->ptpaddr + PTP_ACR);
> +	/* stmmac_enable() sets the flag before it writes the channel to
> +	 * PTP_ACR, so it is possible that no channel is selected.
> +	 */
> +	if (!FIELD_GET(PTP_ACR_MASK, acr))
> +		return;
> +
> +	event.type = PTP_CLOCK_EXTTS;
> +	event.index = ilog2(FIELD_GET(PTP_ACR_MASK, acr));
> +
> +	for (i = 0; i < num_snapshot; i++) {
> +		read_lock_irqsave(&priv->ptp_lock, flags);
> +		stmmac_get_ptptime(priv, priv->ptpaddr, &ts);
> +		read_unlock_irqrestore(&priv->ptp_lock, flags);
> +
> +		event.timestamp = ts;
> +		ptp_clock_event(priv->ptp_clock, &event);
> +	}
> +}

[Severity: Medium]
Can dwxgmac2_timestamp_status() race with the other users of the auxiliary
snapshot FIFO?

In hardirq context it reads the flag, ATSNS and PTP_ACR, then drains the
FIFO, all without priv->aux_ts_lock. stmmac.h documents that lock as
protecting the auxiliary snapshot registers. ptp_lock is taken only as a
reader, so it does not keep other readers away from the FIFO.

stmmac_enable() for PTP_CLK_REQ_EXTTS changes the flag and flushes the
FIFO while holding only aux_ts_lock:

drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c:stmmac_enable() {
    ...
			priv->plat->flags |= STMMAC_FLAG_EXT_SNAPSHOT_EN;

			/* Enable External snapshot trigger */
			acr_value |= PTP_ACR_ATSEN(rq->extts.index);
			acr_value |= PTP_ACR_ATSFC;
    ...
		writel(acr_value, ptpaddr + PTP_ACR);
    ...
}

Suppose this handler has already read num_snapshot = N when that writel()
lands. It would then take event.index from the new ACR value and pop N
entries from a FIFO that was just cleared. Would that report bogus or
misattributed PTP_CLOCK_EXTTS events through ptp_clock_event()?

The "already enabled" check in stmmac_enable() doesn't seem to stop a
second enable. It tests acr_value after the mask has been cleared:

		acr_value &= ~PTP_ACR_MASK;

		if (on) {
			if (FIELD_GET(PTP_ACR_MASK, acr_value)) {

Because of that, re-enabling a channel or enabling a second one always
reaches the ATSFC flush.

There is a similar window with smtg_crosststamp() in dwmac-socfpga.c. It
checks the flag before it takes the mutex:

	if (priv->plat->flags & STMMAC_FLAG_EXT_SNAPSHOT_EN)
		return -EBUSY;

	mutex_lock(&priv->aux_ts_lock);

It then reprograms PTP_ACR for int_snapshot_num, polls XGMAC_INT_TSIS, and
pops the same FIFO under read_lock_irqsave(&priv->ptp_lock, ...).

An EXTTS enable could land between that flag check and mutex_lock() while
TSIE is on. If so, could this handler read XGMAC_TIMESTAMP_STATUS (which,
per the comment in dwxgmac2_timestamp_interrupt(), clears the TSIS that
smtg_crosststamp() polls), report the internal snapshot as an EXTTS event
with index int_snapshot_num, and consume it? Could the cross-timestamp then
time out, or could both sides pop the FIFO at the same time?

The comment above the PTP_ACR read only covers one ordering: the flag is
set before the channel is written to PTP_ACR. The rest of the series
doesn't seem to close these windows:

- "net: stmmac: xgmac: collect TX timestamps in the timestamp interrupt
  handler" adds hw->ts_status_lock. Only the ISR and the TX path take it,
  not stmmac_enable() or smtg_crosststamp().
- "net: stmmac: xgmac: enable the timestamp interrupt for external
  timestamps" enables XGMAC_TSIE while EXTTS is on, which makes these
  windows reachable.
- After the series, a comment says "smtg_crosststamp() reads it only while
  the interrupt is disabled". That depends on the lockless
  STMMAC_FLAG_EXT_SNAPSHOT_EN check described above.

The GMAC4 timestamp_interrupt() already uses the same lockless pattern.
On XGMAC, though, this handler now also drains the FIFO, so it competes
with the socfpga cross-timestamp.

> +
> +void dwxgmac2_timestamp_interrupt(struct stmmac_priv *priv)
> +{

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796744156.git.jjc%40jclark.com

