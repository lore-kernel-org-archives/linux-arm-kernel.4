Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D28A606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 00:44:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A7Kbswiv;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MNRnbPpp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bTsOIr+umAPd4yOSJTOIiNA33S5AnOKsJ+k50BZrqYY=; b=A7KbswivLDU/SoXZMW4eRNAZMv
	Bf2MY0OtQ4Oly9Iul19IdV/vrF+FDCWb+7Tqrg7A/LsX45sMKtQw+uLSHOTqucbZ4TlHi5MHTnvJv
	n/IqsAgHw6SJBxZlPHgOZfrxT944rkA17wGZNS/ExRca1j/0yEQbhGMgWKwClHdRYgjeujLbU/bPJ
	TFafU+eA7PeaUGXtplP7qJEfyVc9YainZxnapwUbXmafbJV6govQQ77kkr9IWd9JrYL/phVkzQTnT
	5yiTxcDeMKL1civISYCxX/djTP1V2kjdKb/OHfIgSKTGilpQzKOfwVXAfQFfuQ9sTcBPpo0dHT648
	XYXnPPuA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf520-00000005Tyr-1xeD;
	Sun, 20 Dec 2026 00:44:08 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf51z-00000005Tyd-0QgO
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 00:44:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 74EF04301A;
	Sun, 20 Dec 2026 00:44:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E2831F000D9;
	Sun, 20 Dec 2026 00:44:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727446;
	bh=bTsOIr+umAPd4yOSJTOIiNA33S5AnOKsJ+k50BZrqYY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=MNRnbPppyT/lOaHXai0M13p67NM34Uje1sdxXgnEHMLUeEGDat/A0DypJXmc0eOyF
	 x07ddUC95q7qdZH0MSlklukeOpME7Y4xGHaMIN4s9kkadntNwvZ+ZWK7rUMYXW09sd
	 qVjVY29Y9dt6MDVtPhWQMWpy8lI4cbwEapTx+bIpD7mSWzgEmpwXMVeer51W/nxhLQ
	 XIueFtuuUQ9DEvXVnS8kjXI1DYiZ8LRxAtRUHiK3uweiutNyLbMYzYzaG2alf/TG2j
	 GHnDAmNNonEBZAUgZp5e5YzI09gTUfyI07el3aBAB03iVBOe+QRSL/83ABzLyl3GoB
	 Yz73Akr6titqw==
Subject: Re: [PATCH net-next v2 2/3] net: stmmac: xgmac: collect TX timestamps
 in the timestamp interrupt handler
From: netdev-bot+sashiko@kernel.org
To: jjc@jclark.com
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 richardcochran@gmail.com, zxyan0222@gmail.com,
 muhammad.nazim.amirul.nazle.asmade@altera.com, rohan.g.thomas@altera.com,
 netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org
Date: Sun, 20 Dec 2026 00:44:05 +0000
Message-ID: <179772744516.3147.10897384623152776659@kernel.org>
In-Reply-To: <895f5d21fd82e348787a37c901bf5d3cd098f873.1797505982.git.jjc@jclark.com>
References: <895f5d21fd82e348787a37c901bf5d3cd098f873.1797505982.git.jjc@jclark.com>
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

- [Medium] The patch adds a TX-completion caller of
  dwxgmac2_timestamp_status() and documents an exclusion with…

--

net: stmmac: xgmac: collect TX timestamps in the timestamp interrupt handler

This commit makes the XGMAC timestamp interrupt handler read a waiting TX
timestamp and keep it in a kfifo protected by a new ts_status_lock. The TX
path takes held timestamps from the kfifo. When the kfifo is empty, the TX
path calls dwxgmac2_timestamp_status() itself, which also reports pending
auxiliary snapshots.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> index d24878edb3c35..e34be83f68abc 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c

[ ... ]

> @@ -1164,6 +1170,11 @@ static int dwxgmac3_rxp_config(void __iomem *ioaddr,
>  	return ret;
>  }
>  
> +/* The interrupt handler and the TX path read the timestamp status register
> + * here, with ts_status_lock held. smtg_crosststamp() polls the register
> + * without the lock, but only while no external timestamp channel is on, when
> + * this function does not read the snapshots.
> + */
>  static void dwxgmac2_timestamp_status(struct stmmac_priv *priv)

[Severity: Medium]
Does the locking actually enforce the exclusion this comment describes?

dwxgmac2_timestamp_status() holds only hw->ts_status_lock. Two paths change
STMMAC_FLAG_EXT_SNAPSHOT_EN and PTP_ACR: stmmac_enable(PTP_CLK_REQ_EXTTS)
in stmmac_ptp.c and smtg_crosststamp() in dwmac-socfpga.c. Both hold only
priv->aux_ts_lock, and neither takes ts_status_lock.

This patch adds a TX completion caller that is not gated on TSIE. It runs
whenever hw->tx_ts is empty:

stmmac_get_tx_hwtstamp() / stmmac_xsk_fill_timestamp()
  stmmac_get_mac_tx_timestamp()
    dwxgmac2_get_mac_tx_timestamp()
      dwxgmac2_take_tx_timestamp()
        dwxgmac2_timestamp_status()

Inside dwxgmac2_timestamp_status(), the flag is tested once, after
num_snapshot has already been taken from the status read:

	if (!(priv->plat->flags & STMMAC_FLAG_EXT_SNAPSHOT_EN) ||
	    !priv->ptp_clock)
		return;
	...
	acr = readl(priv->ptpaddr + PTP_ACR);
	...
	for (i = 0; i < num_snapshot; i++) {
		...
		stmmac_get_ptptime(priv, priv->ptpaddr, &ts);
		...
		ptp_clock_event(priv->ptp_clock, &event);
	}

Can the following interleaving happen while an EXTTS channel is on and
ptp4l is sending timestamped packets?

CPU0 (TX NAPI, ts_status_lock held)
dwxgmac2_timestamp_status()
  reads XGMAC_TIMESTAMP_STATUS, ATSNS > 0
  sees STMMAC_FLAG_EXT_SNAPSHOT_EN set

CPU1
stmmac_enable(EXTTS, off)
  clears STMMAC_FLAG_EXT_SNAPSHOT_EN and the PTP_ACR mask
smtg_crosststamp()
  sees the flag clear, arms the internal channel in PTP_ACR
  sets ATSFC, toggles GPO0, polls ATSNS

CPU0
  reads PTP_ACR, which now selects the internal channel
  pops the cross-timestamp snapshot in the loop
  reports it as PTP_CLOCK_EXTTS

If so, userspace would get a bogus EXTTS event, possibly carrying the
internal channel's index. smtg_crosststamp() would then either time out
waiting on ATSNS or read the wrong FIFO entry.

The window is narrow without PREEMPT_RT. With PREEMPT_RT, ts_status_lock
is a sleeping lock, so the TX NAPI thread can be preempted inside the
window.

The follow-up commit "net: stmmac: xgmac: enable the timestamp interrupt
for external timestamps" sets TSIE. After that, the interrupt-side caller
seems to have the same window, and the final state of the series does not
appear to close it.

Is something else expected to keep STMMAC_FLAG_EXT_SNAPSHOT_EN and PTP_ACR
stable while dwxgmac2_timestamp_status() drains the snapshot FIFO?

>  {
>  	struct mac_device_info *hw = priv->hw;

[ ... ]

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
> +	found = kfifo_get(&hw->tx_ts, ts);
> +	spin_unlock_irqrestore(&hw->ts_status_lock, flags);
> +
> +	return found;
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797505982.git.jjc%40jclark.com

