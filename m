Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91E97606A334
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 19:24:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=At0zAufm;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MHbpUYky
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NYEfXfUWaeOLboRJMR2sJuhIGc6KWKjEckoSpcKyAYs=; b=At0zAufm/xpnHNCSo+qB272sen
	FlFQKDL8P173FjyaQrKaLrOO5YS+9R/hUmFriwQ6FltBlVlzd7aWYH+p6wGOzY7HnMSvMjrXNQKmm
	J5aCrxEG7LGzAiyaKu4zsGdwFqOdYlmvsrVyTqLmpElXEtN839AjGz33ATXiOTJl/e4tN3FKU+3er
	MUJOlMjMN1OrceD3v0eRmUmDYyoDZsibqdxrUdxZLj1huzOFTz3BPXZC8VDbQslilVpXSoDzk/VcY
	ON01stYZkQMzpFBAM/rgW569as9bhr6yeyssppOtJbtVHAqN6SgbZ9Jvs46f9dCu981EBEjRshgPm
	Xei2RAoQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfMVs-00000006hsC-2prh;
	Sun, 20 Dec 2026 19:24:08 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfMVi-00000006hp6-05Xy
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 19:23:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 526EF61438;
	Sun, 20 Dec 2026 19:23:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D52FF1F000D9;
	Sun, 20 Dec 2026 19:23:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797794637;
	bh=NYEfXfUWaeOLboRJMR2sJuhIGc6KWKjEckoSpcKyAYs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=MHbpUYkyo5p6FQtMt4Gomiswbkph9ClOwgtoWAb56NoYpTkFXjWYwzaVE4IoUP/ZR
	 lSk0f4fyykI+nktCo5OH5LXC8kSHLW0PRAY3eX8sXW4Agj2s/pqYpWv68xOnkbCbYE
	 ZUPQhpDqpTCj8n40HJTxdYzpjstepoHeJ5qp6O9N4y4vUM2b+9taO1QC/bRpm2MXxf
	 LDoVGsIWq5+lRuvnqS0YkPiGnjPZwwSP7OabSHES1/XL5fkwVUn320yy4o8evBRV2S
	 975HILJHYXTyGTeLsoUm79auUUTfrOZvkfp8jpJhpHfg7mhmWim1sn8KGlkpplkr1v
	 hiGONx0qnXlIQ==
Subject: Re: [PATCH net-next v5 4/8] net: xilinx: tsn: parse endpoint DMA
 channel configuration
From: netdev-bot+sashiko@kernel.org
To: srinivas.neeli@amd.com
Cc: nagadheeraj.rottela@amd.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, richardcochran@gmail.com, michal.simek@amd.com,
 bigeasy@linutronix.de, clrkwllms@kernel.org, rostedt@goodmis.org,
 edumazet@kernel.org, netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rt-devel@lists.linux.dev, git@amd.com, neelisrinivas18@gmail.com
Date: Sun, 20 Dec 2026 19:23:55 +0000
Message-ID: <179779463542.3147.2104711432604387927@kernel.org>
In-Reply-To: <20261216-patches_v2_external-v5-4-94be9c41fec7@amd.com>
References: <20261216-patches_v2_external-v5-4-94be9c41fec7@amd.com>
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

- [Medium] The driver and the DT binding disagree about which device
  trees are valid.

--

net: xilinx: tsn: parse endpoint DMA channel configuration

This commit counts the tx_chanN and rx_chanN entries in "dma-names" and
allocates the conduit netdev with that many TX and RX queues. It parses
the "tx-queues-config" child to map each logical TX queue to a tx_chanN
channel. Probe fails unless the TX channel count equals
"xlnx,num-priorities".

> diff --git a/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c b/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c
> index b6458bb0ba0fd..9458db38255d4 100644
> --- a/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c
> +++ b/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c

[ ... ]

> +	ret = of_property_read_u32(ip_np, "xlnx,num-priorities", &num_prio);
> +	of_node_put(ip_np);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "missing xlnx,num-priorities\n");
> +
> +	if (num_prio < TSN_MIN_PRIORITIES || num_prio > TSN_MAX_TX_QUEUE)
> +		return dev_err_probe(dev, -EINVAL,
> +				     "invalid xlnx,num-priorities %u\n",
> +				     num_prio);
>  
> -	ndev = alloc_etherdev(sizeof(*ep));
> +	if (num_tx_dma_channels != num_prio)
> +		return dev_err_probe(dev, -EINVAL,
> +				     "TX channel count %u must equal num-priorities %u\n",
> +				     num_tx_dma_channels, num_prio);

[Severity: Medium]

Does this check in xlnx_tsn_ep_probe() match what the binding accepts?

The xlnx,tsn-endpoint-ethernet-mac.yaml binding limits dma-names only by
pattern and item count. It also requires at least one tx_chan and one
rx_chan entry:

      dma-names:
        minItems: 2
        maxItems: 16
        items:
          pattern: "^(tx|rx)_chan[0-7]$"

The tx-queues-config description says each priority queue must be
described exactly once and map to a distinct TX channel listed in
dma-names. It does not say that every listed TX channel must be used. The
allOf/if blocks tie the queueN children to xlnx,num-priorities, but not
the tx_chanN entries.

ep_parse_tx_queue_config() then adds a second rule, because
ep->num_tx_queues is the dma-names TX count:

	if (count != ep->num_tx_queues)
		return dev_err_probe(ep->dev, -EINVAL,
				     "tx-config: described %u queues but expected %u\n",
				     count, ep->num_tx_queues);

Here is an example. Set xlnx,num-priorities = <2>, list tx_chan0 through
tx_chan7 plus rx_chan0 in dma-names, and map queue0 to 5 and queue1 to 3.
That passes the schema, but probe always fails with "TX channel count 8
must equal num-priorities 2".

If the hardware always has exactly num-priorities TX channels, should the
binding say so? One option is to limit the tx_chan entries in the existing
per-num-priorities allOf/if blocks. If not, should the driver allow unused
TX channels?

The kernel-doc for tx_dma_chan_map also says "or TSN_DMA_CH_INVALID when
the queue has no channel". That suggests queues and channels need not
match one-to-one, but the probe checks rule this out.

The binding comes from the earlier patch "dt-bindings: net: add Xilinx TSN
Endpoint Ethernet MAC". It is unchanged at the end of the series, and these
driver checks are still there, so the mismatch is never resolved.

> +
> +	ndev = alloc_etherdev_mqs(sizeof(*ep), num_tx_dma_channels,
> +				  num_rx_dma_channels);
>  	if (!ndev)
>  		return -ENOMEM;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216-patches_v2_external-v5-0-94be9c41fec7%40amd.com

