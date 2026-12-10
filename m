Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B115606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 03:38:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=02r9y4dK;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eh4fULMv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rj9NYojnJhD0PxTSuAOT3yfUy5Uqblmsdrh5Y037APg=; b=02r9y4dKPhw4fgK+PPp8Ly09aW
	UxfNo0gq36SYCCMllcH8PBsWaJnjwi0oGHR9Kmzsf8s2cez4MBUBTjn9YNHuk8343ysxuUpTu1XiO
	0DpPEmT1Nq+069GP9XK2IO3k4OmG1xkxXXsfCYDsge5UHpxWZtm4j2odpphdNDxnBtJxTBYrydWAl
	PjnKzEz/HEpEqEh7ioRVEp4nCB4rJ31XfT3Zf6hWfmi+z96u9cg/EdM1H9jyFRB2O+h9yiNZynnPg
	qKuG3Z4M/BY/7naKWtIgq+99QGD270xw9xwWcSoco9hk7OlrGmrnx4KCh8q5Q6fsKhBcifwRObg3W
	wkCCoDiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbUz2-0000000DoYq-2BnV;
	Thu, 10 Dec 2026 03:38:16 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbUyx-0000000DoX1-0OaG
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 03:38:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D50BF453C3;
	Thu, 10 Dec 2026 03:38:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBA301F00936;
	Thu, 10 Dec 2026 03:38:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796873890;
	bh=rj9NYojnJhD0PxTSuAOT3yfUy5Uqblmsdrh5Y037APg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Eh4fULMvQlI7z79xGMSQR0xjpVVaCGed4eOfRcVUAWJ7dd0KvfVVt/jnzCtBa6H9x
	 n8XNRJbvUbujrgslF9JIiIYDKgPvap9RTGKV/FbRnajT972NlEpEc8Mik8ggCJ45uj
	 uV2/csiSRWSs9OERtZ6FAFVcS8UTdhMTNIt3/mn2jcuX8Z2mMjbOig4T8lmodqBcYj
	 vcld4iWVnhOD9ig5tPAAfWugYc12AU+sjtlSsgoFmmtpH2J0HP0JEg4tUxeL0h0Lq3
	 Pl2mN3TdQnzn4X0baQb79+VajhoSUrpuOnFsIJD6KaaKRqrWIL9Tri03K4NxC9aKgX
	 UmEDeVOGqc2DQ==
Subject: Re: [PATCH net-next 2/3] net: stmmac: xgmac: collect TX timestamps in
 the timestamp interrupt handler
From: netdev-bot+sashiko@kernel.org
To: jjc@jclark.com
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 richardcochran@gmail.com, zxyan0222@gmail.com,
 muhammad.nazim.amirul.nazle.asmade@altera.com, rohan.g.thomas@altera.com,
 netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org
Date: Thu, 10 Dec 2026 03:38:09 +0000
Message-ID: <179687388934.3148.6963013045124008222@kernel.org>
In-Reply-To: <be42fb213842b0e3dab92cfefb8a3a238c559ead.1796744156.git.jjc@jclark.com>
References: <be42fb213842b0e3dab92cfefb8a3a238c559ead.1796744156.git.jjc@jclark.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 3 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In dwxgmac2_timestamp_status()
  (drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c), when the…
- [Medium] This patch adds a second caller of
  dwxgmac2_timestamp_status(): dwxgmac2_take_tx_timestamp(), on TX…
- [Medium] net: stmmac: stale TX timestamps remain in hw->tx_ts across
  teardown paths
- [Low] Two new comments overstate what ts_status_lock covers.

--

net: stmmac: xgmac: collect TX timestamps in the timestamp interrupt handler

With this patch, the XGMAC timestamp interrupt handler reads a waiting TX
timestamp from the MAC and puts it in a 16-entry kfifo, so the interrupt no
longer stays asserted. On TX completion, the TX path takes the held
timestamps in capture order and reads the MAC itself only when none is held.
A new ts_status_lock serialises the status register reads and protects the
queue.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> index 08aead9989414..d5bdc66376568 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c

[ ... ]

> @@ -1159,6 +1165,11 @@ static int dwxgmac3_rxp_config(void __iomem *ioaddr,
>  	return ret;
>  }
>  
> +/* A read of the timestamp status register clears the timestamp interrupt
> + * status, so the interrupt handler and the TX path both read it here, with
> + * ts_status_lock held. smtg_crosststamp() reads it only while the interrupt is
> + * disabled.
> + */

[Severity: Low]

Are these comments accurate? In common.h, the comment on ts_status_lock says
it "serialises the reads of the timestamp status register". This comment
says smtg_crosststamp() "reads it only while the interrupt is disabled".

smtg_crosststamp() in dwmac-socfpga.c reads XGMAC_TIMESTAMP_STATUS without
taking ts_status_lock:

	ret = readl_poll_timeout(priv->ioaddr + XGMAC_INT_STATUS, v,
				 (v & XGMAC_INT_TSIS), 100, 10000);
    ...
	num_snapshot = FIELD_GET(XGMAC_TIMESTAMP_ATSNS_MASK,
				 readl(ioaddr + XGMAC_TIMESTAMP_STATUS));

A disabled interrupt only keeps the IRQ reader out. The TX path reader,
dwxgmac2_take_tx_timestamp()->dwxgmac2_timestamp_status(), reads this
clear-on-read register whether or not TSIE is set. A TX completion during
PTP_SYS_OFFSET_PRECISE can therefore clear TSIS before smtg_crosststamp()
sees it, and smtg_crosststamp() then fails with -ETIMEDOUT.

That race already existed, because the old dwxgmac2_get_mac_tx_timestamp()
polled XGMAC_TIMESTAMP_STATUS in the same way. The new comments, however,
describe a locking guarantee that the code does not provide.

Could the two comments be reworded to match what ts_status_lock actually
covers?

>  static void dwxgmac2_timestamp_status(struct stmmac_priv *priv)
>  {
>  	struct mac_device_info *hw = priv->hw;
> @@ -1170,6 +1181,18 @@ static void dwxgmac2_timestamp_status(struct stmmac_priv *priv)
>  
>  	status = readl(ioaddr + XGMAC_TIMESTAMP_STATUS);
>  
> +	/* A waiting TX timestamp holds the interrupt asserted until it is read:
> +	 * read it and keep it for the TX path.
> +	 */
> +	if (status & XGMAC_TXTSC) {
> +		ts = readl(ioaddr + XGMAC_TXTIMESTAMP_NSEC) & XGMAC_TXTSSTSLO;
> +		ts += readl(ioaddr + XGMAC_TXTIMESTAMP_SEC) * 1000000000ULL;
> +
> +		if (kfifo_is_full(&hw->tx_ts))
> +			kfifo_skip(&hw->tx_ts);
> +		kfifo_put(&hw->tx_ts, ts);

[Severity: Medium]
The only place hw->tx_ts is emptied is dwxgmac2_core_init(), which runs
from stmmac_hw_setup() on open and resume. The queue carries no packet
identity, so the TX path depends on each held entry being taken by
exactly one completing timestamped packet. Can entries be orphaned by
paths that drop in-flight packets, or stop taking timestamps, without
going through stmmac_hw_setup()?

A few candidates:

- stmmac_xdp_set_prog() calls stmmac_xdp_release(), which frees the
  pending TX buffers with free_dma_desc_resources(), and then
  stmmac_xdp_open(), which restarts the DMA without calling
  stmmac_core_init().

- stmmac_xdp_enable_pool() and stmmac_xdp_disable_pool() call
  stmmac_disable_tx_queue(), which frees the queue's pending
  descriptors with __free_dma_tx_desc_resources().

- stmmac_tx_err() stops the TX DMA and frees the pending skbs with
  dma_free_tx_skbufs().

- stmmac_hwtstamp_set() with HWTSTAMP_TX_OFF clears priv->hwts_tx_en
  while timestamped frames can still be in flight. Their captures are
  still moved into hw->tx_ts by dwxgmac2_timestamp_status(), but
  stmmac_get_tx_hwtstamp() and stmmac_xsk_fill_timestamp() return early
  when priv->hwts_tx_en is clear and never take them.

- stmmac_xsk_request_timestamp() sets TTSE without checking
  priv->hwts_tx_en, so with AF_XDP TX metadata and hardware TX
  timestamping off, every requested frame leaves an entry behind.

In each case the leftover entries sit at the head of hw->tx_ts, and
dwxgmac2_take_tx_timestamp() hands them to the next timestamped
packets. From then on every TX timestamp is attached to the wrong
packet, with no error reported, until the interface is closed and
reopened. ptp4l and SO_TIMESTAMPING users would see consistently
shifted timestamps rather than missing ones.

Should hw->tx_ts also be reset on these paths, for example wherever the
TX descriptors are freed and when priv->hwts_tx_en changes? And should
the XSK request path check priv->hwts_tx_en before setting TTSE?

[Severity: Medium]

When hw->tx_ts is full, this drops the oldest held timestamp. Can that
attach timestamps to the wrong packets?

For each timestamped packet that completes, the consumer takes the entry at
the head of the queue, so it depends on a strict in-order 1:1 pairing:

stmmac_get_tx_hwtstamp()
  stmmac_get_mac_tx_timestamp()
    dwxgmac2_get_mac_tx_timestamp()
      dwxgmac2_take_tx_timestamp()
        kfifo_get(&hw->tx_ts, ts)

The later patch in the series sets XGMAC_TSIE in stmmac_enable() while an
EXTTS channel is on. After that, the interrupt handler moves every capture
into the 16-entry queue straight away.

Suppose 20 timestamped frames P1..P20 are sent before stmmac_tx_clean()
runs. Captures T1..T4 are discarded and P1..P16 get T5..T20. P17..P20 find
the queue empty, busy-poll for 10ms each in softirq, and return -EBUSY.

The wrong values reach SO_TIMESTAMPING users, ptp4l and XSK tx metadata
with no error reported.

Before this patch, the MAC's own TX timestamp FIFO kept the oldest entries
and dropped new captures, since TXTSSTSM is never set. Overflow then gave
either correct timestamps or missing ones.

Would it be better to drop the new capture when the queue is full, as the
hardware does?

> +	}
> +

[ ... ]

> @@ -1212,21 +1236,38 @@ void dwxgmac2_timestamp_interrupt(struct stmmac_priv *priv)

[ ... ]

> -static int dwxgmac2_get_mac_tx_timestamp(struct mac_device_info *hw, u64 *ts)
> +/* Take the oldest TX timestamp. Read the MAC only when none is held, to keep
> + * them in the order they were captured.
> + */
> +static bool dwxgmac2_take_tx_timestamp(struct stmmac_priv *priv, u64 *ts)
>  {
> -	void __iomem *ioaddr = hw->pcsr;
> -	u32 value;
> +	struct mac_device_info *hw = priv->hw;
> +	unsigned long flags;
> +	bool found;
> +
> +	spin_lock_irqsave(&hw->ts_status_lock, flags);
> +	if (kfifo_is_empty(&hw->tx_ts))
> +		dwxgmac2_timestamp_status(priv);

[Severity: Medium]

This adds a caller of dwxgmac2_timestamp_status() on TX completion, and the
call is not gated on XGMAC_TSIE. When STMMAC_FLAG_EXT_SNAPSHOT_EN is set,
the helper also drains the auxiliary snapshot FIFO:

dwxgmac2_timestamp_status() {
    ...
	if (!(priv->plat->flags & STMMAC_FLAG_EXT_SNAPSHOT_EN) ||
	    !priv->ptp_clock)
		return;
    ...
	acr = readl(priv->ptpaddr + PTP_ACR);
    ...
		stmmac_get_ptptime(priv, priv->ptpaddr, &ts);
    ...
}

Two paths write that state: stmmac_enable() for PTP_CLK_REQ_EXTTS, and
smtg_crosststamp() in dwmac-socfpga.c. Both serialise on priv->aux_ts_lock.
This path holds only ts_status_lock, and it can't take the mutex from
softirq.

Can it race with a cross-timestamp like this?

CPU0 (TX completion)
dwxgmac2_take_tx_timestamp()
  dwxgmac2_timestamp_status()
    status = readl(ioaddr + XGMAC_TIMESTAMP_STATUS);  /* ATSNS > 0 */
    STMMAC_FLAG_EXT_SNAPSHOT_EN check passes

CPU1
stmmac_enable(EXTTS off)
  clears STMMAC_FLAG_EXT_SNAPSHOT_EN and PTP_ACR
smtg_crosststamp()
  sees the flag clear, sets ATSEN0, clears the FIFO, toggles GPO0

CPU0
    acr = readl(priv->ptpaddr + PTP_ACR);  /* sees ATSEN0 */
    stmmac_get_ptptime()   /* pops the cross-timestamp's snapshot */
    ptp_clock_event()      /* spurious EXTTS event for channel 0 */

smtg_crosststamp() then reads ATSNS as 0, never updates *device, and still
returns success.

Also, the flag is changed with non-atomic |= and &= under aux_ts_lock, but
read here without READ_ONCE().

The same lockless pattern is in the series' IRQ path and in the GMAC4
timestamp_interrupt(). This patch adds another context that follows it.

> +	found = kfifo_get(&hw->tx_ts, ts);
> +	spin_unlock_irqrestore(&hw->ts_status_lock, flags);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796744156.git.jjc%40jclark.com

