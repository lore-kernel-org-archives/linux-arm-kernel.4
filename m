Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38F34606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 18:17:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=blUtgUv1;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TvZ6MWfi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6izu3vDtvqc6rsqXcuse4MJ7rAqTEWh1EbIIyEvdoXc=; b=blUtgUv1s/4/+mjYvA5TW6uR6I
	8doYLf36n4VLheV0CSON6se3+hg7DyCp75guo13ZeaOp7boAJXtScCBy3BXOKDGMnzTDQj4fE4jEs
	3j6lOezISRj9QZnNnhibVPJMHBn8B0MRavaN6f2izFoMdaMIrs4lP6wcsYFrtl9Nf1U8sLIuc4T48
	RIxwcITh2AAyHzV7lC9ey+yaaZBYJOJ9SknlM1EUWlNmw8b9l0DeXpbE9r5PCSWYf0R7jPliVKHzK
	1nXIabdcnHyliPUFkN3eoJLh6yvwn3sFmorWwXgLb5zQMz9ra7m01mQjiHKJxD873y19JuxbjCajx
	wuJ/ddOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeG2B-000000003Z1-24pH;
	Thu, 17 Dec 2026 18:16:55 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeG29-000000003Y6-3wFF;
	Thu, 17 Dec 2026 18:16:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id ACD4A4408F;
	Thu, 17 Dec 2026 18:16:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 983EB1F000DB;
	Thu, 17 Dec 2026 18:16:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531413;
	bh=6izu3vDtvqc6rsqXcuse4MJ7rAqTEWh1EbIIyEvdoXc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=TvZ6MWfiQqTiGPG7r8F+gzrc+9OwI2tgR488p9kkW6b/a3RGg4oM77KEgNsqG/p/I
	 W3TS67f7bvHz62Ylb0pL9uU3QG9eJM2EhJ4KmFn8HfybvxSwCAo9n5kAht5eGboxvR
	 cZ7YOPrDfCg1StgfRDwbxLbPDAqc1xAMiqQyHQ0qvLAH4Qyyr66zyRPBcLTlDssiJa
	 rytbZ4JCasNxXWYPlhlLUNq4MaRO34Qh+FIZSfl1ee9D7v1V3A7PBgLTYBxS5C/waH
	 DclVwgULr+AuYrnA2178sJFZgPgC45jrvPvNAefRd80olaothq1GRT4fnVLit0oVeB
	 GgCQfDXnQTx6Q==
Subject: Re: [PATCH RESEND net v10 08/10] can: rockchip_canfd: retry the
 outstanding TX buffer
From: netdev-bot+sashiko@kernel.org
To: 1579567540@qq.com
Cc: mkl@pengutronix.de, kernel@pengutronix.de, mailhol@kernel.org,
 heiko@sntech.de, socketcan@hartkopp.net, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
 wg@grandegger.com, linux-can@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org
Date: Thu, 17 Dec 2026 18:16:52 +0000
Message-ID: <179753141219.3144.5327008314506793874@kernel.org>
In-Reply-To: <20261216-rockchip-canfd-restart-close-v10-8-5343c16241a2@qq.com>
References: <20261216-rockchip-canfd-restart-close-v10-8-5343c16241a2@qq.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The retry guard does not cover the retried frame's own self-
  received copy (RXSTX).
- [Low] In rkcanfd_get_effective_tx_free()
  (drivers/net/can/rockchip/rockchip_canfd-tx.c), the new comment "The…

--

can: rockchip_canfd: retry the outstanding TX buffer

This changes rkcanfd_xmit_retry() so the erratum 6 retransmission uses
the tx_tail slot instead of tx_head. While a retry is pending, a new
guard stops the queue and makes new submissions return NETDEV_TX_BUSY.
A delayed worker polls the TX request bits and releases the guard once
they clear. Retries are disabled on bus-off, restart and close.

> diff --git a/drivers/net/can/rockchip/rockchip_canfd-tx.c b/drivers/net/can/rockchip/rockchip_canfd-tx.c
> index 7e3f478422e0e..745029c23645e 100644
> --- a/drivers/net/can/rockchip/rockchip_canfd-tx.c
> +++ b/drivers/net/can/rockchip/rockchip_canfd-tx.c
> @@ -39,6 +39,10 @@ unsigned int rkcanfd_get_effective_tx_free(const struct rkcanfd_priv *priv)
>  {
>  	lockdep_assert_held(&priv->tx_lock);
>
> +	/* The original echo can precede completion of a retry. */
> +	if (!priv->tx_retry_enabled || priv->tx_retry_pending)
> +		return 0;
> +

[Severity: Low]

This isn't a bug, but the comment only explains the tx_retry_pending half
of this condition.

The !tx_retry_enabled half makes tx_retry_enabled a second TX gate next to
tx_enabled. Whenever retries are disabled, it blocks every submission and
every queue wake from rkcanfd_start_xmit(), rkcanfd_rxstx_filter() and
rkcanfd_tx_retry_work().

That covers two cases. One is the rkcanfd_stop() window before
rkcanfd_tx_disable(). The other is a restart racing close. There,
rkcanfd_tx_retry_start() sets tx_retry_enabled from netif_running(),
which is false, while rkcanfd_chip_start_finish() sets tx_enabled to
true.

Could the comment say this?

The new tx_retry_enabled and tx_retry_pending fields in struct
rkcanfd_priv also have no comment. The tx_lock comment ("Serialize TX
submission/completion with bus-off and restart.") was not updated to say
that tx_lock now protects them.

>  	if (priv->devtype_data.quirks & RKCANFD_QUIRK_RK3568_ERRATUM_6 &&
>  	    rkcanfd_tx_tail_is_eff(priv))
>  		return 0;
> @@ -46,6 +50,68 @@ unsigned int rkcanfd_get_effective_tx_free(const struct rkcanfd_priv *priv)
>  	return rkcanfd_get_tx_free(priv);
>  }
>
> +static void rkcanfd_tx_retry_work(struct work_struct *work)
> +{
> +	struct rkcanfd_priv *priv = container_of(to_delayed_work(work),
> +						 struct rkcanfd_priv, tx_retry_work);
> +	const u32 tx_req = RKCANFD_REG_CMD_TX0_REQ | RKCANFD_REG_CMD_TX1_REQ;
> +	unsigned long flags;
> +	u32 reg_cmd;
> +
> +	spin_lock_irqsave(&priv->tx_lock, flags);
> +	if (!priv->tx_retry_enabled || !priv->tx_retry_pending)
> +		goto out_unlock;
> +
> +	reg_cmd = rkcanfd_read(priv, RKCANFD_REG_CMD);
> +
> +	if (reg_cmd & tx_req) {
> +		schedule_delayed_work(&priv->tx_retry_work, 1);
> +		goto out_unlock;
> +	}
> +
> +	priv->tx_retry_pending = false;
> +
> +	if (rkcanfd_get_effective_tx_free(priv) >= RKCANFD_TX_START_THRESHOLD)
> +		netif_wake_queue(priv->ndev);

[Severity: Medium]

Is it enough to release the guard based only on the TX request bits? The
retried frame's own self-received copy may not be covered.

With RKCANFD_REG_MODE_RXSTX_MODE set, the retry issued by
rkcanfd_xmit_retry() puts its own self-received copy into the RX FIFO.
Clear TX0_REQ and TX1_REQ bits only mean the retry has gone out on the
bus. They do not mean that copy has been drained.

Take the PREEMPT_RT delay case from the commit message:

1. Extended frame E has already been sent. Its self-received copy E' is
   still in the RX FIFO, behind a matching standard frame from another
   node.

2. rkcanfd_rxstx_filter() treats the standard frame as erratum 6, and
   rkcanfd_xmit_retry() writes TX_REQ(tx_tail). E is sent a second time
   (E2).

3. E' then matches echo_skb[tx_tail], so E is completed and tx_tail
   advances. The driver no longer holds an echo slot for E2.

4. E2's self-received copy E2' lands in the RX FIFO.

5. rkcanfd_tx_retry_work() sees both TX request bits clear, clears
   tx_retry_pending and wakes the queue.

If nothing is pending when E2' is processed, rkcanfd_handle_rx_int_one()
skips the filter:

drivers/net/can/rockchip/rockchip_canfd-rx.c:rkcanfd_handle_rx_int_one() {
    ...
	err = 0;
	if (rkcanfd_get_tx_pending(priv))
		err = rkcanfd_rxstx_filter(priv, cfd, header->ts, &tx_done);
    ...
}

E2' is then delivered to local sockets as ordinary RX.

If a different successor is at tx_tail, E2' fails the header/data
compare. It then returns early from the erratum 6 path because it is an
extended frame:

drivers/net/can/rockchip/rockchip_canfd-rx.c:rkcanfd_rxstx_filter() {
    ...
	if (!(cfd_nominal->can_id & CAN_EFF_FLAG) ||
	    (cfd_rx->can_id & CAN_EFF_FLAG))
		return 0;
    ...
}

so it is again delivered as RX.

The commit message says:

    In RK3588 tests, the peer
    received the current extended frame twice and local sockets received the
    extra copy as ordinary RX.

The limitations paragraph at the end only mentions the duplicate seen by
the peer. Is the local RX duplicate still expected in this case?

Now suppose the guard has already been released and an identical
successor S was queued, as with constant periodic traffic. Wouldn't E2'
match echo_skb[tx_tail] == S? That would complete S's echo, BQL and stats
while S is still pending in hardware:

drivers/net/can/rockchip/rockchip_canfd-rx.c:rkcanfd_rxstx_filter() {
    ...
	if (rkcanfd_can_frame_header_equal(cfd_rx, cfd_nominal,
					   cfd_rx->flags & CANFD_FDF) &&
	    rkcanfd_can_frame_data_equal(cfd_rx, cfd_nominal,
					 cfd_rx->flags & CANFD_FDF)) {
		unsigned int frame_len;

		rkcanfd_handle_tx_done_one(priv, ts, &frame_len);

		WRITE_ONCE(priv->tx_tail, priv->tx_tail + 1);
    ...
}

After that, the erratum 6 check in rkcanfd_get_effective_tx_free() (tail
is EFF) no longer blocks TX. Another frame could then be written to the
shared TX registers while S's TX_REQ is still set.

Erratum 6 mangling of S could also no longer be detected or retried.
S's real self-received copy would later be delivered as RX.

The later patches in the series, which stop the timestamp work from
rearming after bus-off and serialize timecounter timestamp conversion,
do not appear to change the retry, echo or guard logic.

> +
> +out_unlock:
> +	spin_unlock_irqrestore(&priv->tx_lock, flags);
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216-rockchip-canfd-restart-close-v10-0-5343c16241a2%40qq.com

