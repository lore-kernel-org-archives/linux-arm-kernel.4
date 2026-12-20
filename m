Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14AE1606A336
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 19:24:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=drPc1g6h;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SRCeQj8k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Yeh0oAcxY3o+Hd+Jo/qKGhhDUZsHEJ9UbtJTZvm2u2A=; b=drPc1g6h5snVCxFHwvurVslkE7
	p3NbH/qgDaM5OLoULpX8fGaP4V18YuwRCLLSSJ5+te07R4GXfdEXF5q6T3y57MI0kobTvt0KVuDOy
	di9wYWVeUFv8zzeNoqh+riaiqdNaASVO/53PusaQR+G1RuHuA3YStJ8kMAifpyk71jZiH/9KEGEmv
	jzU7u8UiSWQMZ7KBlAyFZVbtgTEymjVazfJzY+wHTersmnzRL0u8FrOidCCn6sbVuZ3k04SnHsis5
	6A7YlGbhoxQU4DmSeiGD1QzrcDLcZrmOyDXcMd3R1CPyVgJjOd/qrea4YAFYfu9cpozSOgPnDzT3M
	F5FinXOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfMVt-00000006hsi-01Cm;
	Sun, 20 Dec 2026 19:24:09 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfMVl-00000006hpx-2ACl
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 19:24:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EEA9C6189C;
	Sun, 20 Dec 2026 19:24:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F8491F000E4;
	Sun, 20 Dec 2026 19:23:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797794640;
	bh=Yeh0oAcxY3o+Hd+Jo/qKGhhDUZsHEJ9UbtJTZvm2u2A=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=SRCeQj8kVb6NFJOT6H3ozrkgShA0rbhT2AIws6qB1xkGBFKJNycHL8WyyqQtNifyQ
	 xoRSHFYC8wsmyVHziquiMou83URzfrsAOqwB9lEPeEw62m53Zvo03GuCTGIxtjKtTJ
	 yxGR8vwyeMGTChNOhRaFzIyMvJcToMXsjtQzYSVyv4UvBqeRelYMh+jDuW2GEt1OM+
	 uRDRkjkk47xkTlKUy+WXALDgUz19KKZIJMv1QSjy9g2PTnVcmaTpuX7TY9eKpAAXzb
	 oBurm4x9JHuSsxBj9Fiz2f2OS4/DSWz2PqQaQz7DSJ+B2YHoGMcZhE7Wk5VdJ3JM7T
	 cdGV7Wn+PHY/Q==
Subject: Re: [PATCH net-next v5 6/8] net: xilinx: tsn: add the endpoint RX data path
From: netdev-bot+sashiko@kernel.org
To: srinivas.neeli@amd.com
Cc: nagadheeraj.rottela@amd.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, richardcochran@gmail.com, michal.simek@amd.com,
 bigeasy@linutronix.de, clrkwllms@kernel.org, rostedt@goodmis.org,
 edumazet@kernel.org, netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rt-devel@lists.linux.dev, git@amd.com, neelisrinivas18@gmail.com
Date: Sun, 20 Dec 2026 19:23:58 +0000
Message-ID: <179779463898.3147.14051693599897956371@kernel.org>
In-Reply-To: <20261216-patches_v2_external-v5-6-94be9c41fec7@amd.com>
References: <20261216-patches_v2_external-v5-6-94be9c41fec7@amd.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The RX completion path in ep_dma_rx_cb()
  (drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c) assumes each…
- [Medium] The new RX path has no recovery after an MCDMA S2MM channel
  error.
- [Low] ep_dma_rx_cb() needs dmaengine_desc_get_metadata_ptr() to
  succeed, because the port_id that gates delivery comes from…
- [Low] The commit message for "net: xilinx: tsn: add the endpoint RX
  data path" says refilling from the completion callback "keeps the ring…

--

net: xilinx: tsn: add the endpoint RX data path

This patch adds the RX data path for the Xilinx TSN endpoint. On open it
posts RX buffers to each MCDMA RX channel. Completed descriptors are
reaped in the dmaengine completion callback, frames are accepted or
dropped based on the TUSER port_id, and the ring is refilled. A closing
flag and the per-channel rx_lock serialise the refill against teardown.

> Refill each slot from the completion callback unless the interface is
> closing, which keeps the ring full without a separate refill worker.

[Severity: Low]
Is this description accurate? The patch also adds a per-channel
rx_refill_timer, handled by ep_rx_refill_timer(). When a refill leaves the
ring empty, ep_rx_refill() arms it with mod_timer() for
EP_RX_REFILL_RETRY (10ms). The timer then retries the refill from timer
softirq context. It is the only way RX recovers after skb allocation or
DMA mapping failures drain the ring.

The body only mentions it in passing ("no later one submits or arms the
timer").

The message also doesn't mention that ep_init_dmaengine() now makes
ndo_open() fail with -ENOMEM ("RX channel %d: no descriptors armed") when
an RX channel cannot arm any descriptor. Both behaviours are described
only in the changelog below the --- line, which is dropped when the patch
is applied.

Could the commit message describe the timer-based retry and the new open
failure?

> diff --git a/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c b/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c
> index 52d2da04a5d88..7993bd597b91b 100644
> --- a/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c
> +++ b/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c

[ ... ]

> @@ -113,6 +136,181 @@ ep_get_desc(struct xlnx_tsn_ep_dma_chan *xchan, int idx)

[ ... ]

> +static bool ep_rx_refill(struct xlnx_tsn_ep_dma_chan *xchan, bool arm_timer)
> +{
> +	int avail, i;
> +
> +	scoped_guard(spinlock_bh, &xchan->rx_lock) {
> +		if (READ_ONCE(xchan->ep->closing))
> +			return false;
> +
> +		avail = CIRC_SPACE(xchan->ring_head, READ_ONCE(xchan->ring_tail),
> +				   xchan->ring_size);
> +		for (i = 0; i < avail; i++) {
> +			if (ep_rx_submit_desc(xchan))
> +				break;
> +			dma_async_issue_pending(xchan->chan);
> +		}
> +
> +		if (i > 0 || xchan->ring_head != READ_ONCE(xchan->ring_tail))
> +			return true;

[Severity: Medium]
What happens to RX after an MCDMA S2MM channel error? On
XILINX_MCDMA_IRQ_ERR_MASK, xilinx_mcdma_irq_handler() sets
chan->err = true. After that, xilinx_mcdma_start_transfer() ignores every
issue_pending:

drivers/dma/xilinx/xilinx_dma.c:xilinx_mcdma_start_transfer() {
    ...
	if (chan->err)
		return;
    ...
}

If the error leaves no completion to report, ep_dma_rx_cb() never runs
again. Even if ep_rx_refill() were called, the ring_head != ring_tail
test above would return true, so rx_refill_timer is never armed.

Does that leave RX stopped until ndo_stop()/ndo_open(), while the netdev
still looks up?

If an IOC is reported together with the error, ep_dma_rx_cb() counts an
rx_error for DMA_TRANS_READ_FAILED and refills. The refill's
dmaengine_submit() reaches xilinx_dma_tx_submit(), which resets the
channel because chan->err is set:

drivers/dma/xilinx/xilinx_dma.c:xilinx_dma_tx_submit() {
    ...
	if (chan->err) {
		...
		err = xilinx_dma_chan_reset(chan);
    ...
}

That clears chan->err. But the descriptors that never completed stay on
the provider's active_list, and xilinx_mcdma_start_transfer() only
reprograms CDESC when list_empty(&chan->active_list). Would those ep ring
slots ever complete?

Should the driver terminate and re-arm the channel on
DMA_TRANS_READ_FAILED, or add some other stall detection? No later patch
in the series adds error recovery.

> +
> +		if (arm_timer)
> +			mod_timer(&xchan->rx_refill_timer,
> +				  jiffies + EP_RX_REFILL_RETRY);
> +	}

[ ... ]

> +static void ep_dma_rx_cb(void *data, const struct dmaengine_result *result)
> +{

[ ... ]

> +	if (result->result != DMA_TRANS_NOERROR) {
> +		if (net_ratelimit())
> +			dev_warn(ep->dev, "RX DMA transfer error %d\n",
> +				 result->result);
> +
> +		dev_kfree_skb_any(skb);
> +		DEV_STATS_INC(ndev, rx_dropped);
> +		DEV_STATS_INC(ndev, rx_errors);
> +		goto submit_new;
> +	}
> +
> +	metadata = dmaengine_desc_get_metadata_ptr(skbuf_dma->desc,
> +						   &meta_len,
> +						   &meta_max_len);
> +	if (IS_ERR_OR_NULL(metadata)) {
> +		if (net_ratelimit())
> +			dev_warn(ep->dev, "Failed to get RX metadata pointer\n");

[Severity: Low]
Can this drop every received frame on some device trees? The Xilinx DMA
provider only exposes engine metadata when the MCDMA node has the
optional xlnx,axistream-connected property:

drivers/dma/xilinx/xilinx_dma.c:xilinx_dma_probe() {
    ...
	if (xdev->has_axistream_connected)
		xdev->common.desc_metadata_modes = DESC_METADATA_ENGINE;
    ...
}

drivers/dma/xilinx/xilinx_dma.c:xilinx_mcdma_prep_slave_sg() {
    ...
	if (chan->xdev->has_axistream_connected)
		desc->async_tx.metadata_ops = &xilinx_dma_metadata_ops;
    ...
}

Without that property, dmaengine_desc_get_metadata_ptr() returns
ERR_PTR(-ENOTSUPP). ep_open() still succeeds and the ring keeps
refilling. Every frame is then freed and counted in rx_dropped and
rx_errors, and the only sign is this rate-limited warning.

The TSN endpoint binding neither requires nor mentions the property.
Would it make sense to check dmaengine_is_metadata_mode_supported(chan,
DESC_METADATA_ENGINE) at probe or open time, or to document the
requirement in the binding? No later patch in the series adds this check.

[ ... ]

> +	/* MCDMA metadata: [0] = status, [1] = sideband (TID/TDEST/TUSER), [2..] = app */
> +	tuser = metadata[1] & TSN_TUSER_MASK;
> +	rx_len = ep->max_frm_size - result->residue;
> +
> +	if (rx_len > ep->max_frm_size || rx_len < ETH_HLEN) {

[Severity: Medium]
Only metadata[1] is used here. Should metadata[0], the S2MM BD status
word, also be checked? For MCDMA RX, xilinx_dma_get_metadata_ptr()
returns &seg->hw.s2mm_status. That word carries the RXSOF/RXEOF
frame-boundary flags and the BD error bits.

ep_rx_submit_desc() makes each RX descriptor a single BD of exactly
ep->max_frm_size (TSN_MAX_VLAN_FRAME_SIZE, 1522) bytes:

	sg_dma_len(skbuf_dma->sgl) = ep->max_frm_size;

What happens if a stream packet longer than 1522 bytes reaches the S2MM
channel and continues into the next BD?

The first BD completes with residue 0. rx_len == 1522 passes this length
check, so the truncated frame goes to __netif_rx() and is counted in
rx_packets.

The rest of the frame completes in the next descriptor. If it is at least
ETH_HLEN bytes, it is handled as a new frame. eth_type_trans() would then
read payload bytes from the tail of the oversize frame as the dst, src
and ethertype of a separate frame.

Could a remote sender use this to inject frames that skip the switch's
port and VLAN classification? I could not confirm from the tree whether
the switch forwards frames over 1522 bytes to the endpoint port. QinQ
with FCS, an 802.1CB R-TAG plus VLAN, or jumbo-enabled MACs could produce
them.

The commit message says frames with "bad descriptor status" are dropped,
but the only status check is result->result. That value reflects the
provider's channel-wide error state rather than this BD's status word:

drivers/dma/xilinx/xilinx_dma.c:xilinx_dma_complete_descriptor() {
    ...
		desc->err = chan->err;
    ...
}

No later patch in the series checks metadata[0].

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216-patches_v2_external-v5-0-94be9c41fec7%40amd.com

