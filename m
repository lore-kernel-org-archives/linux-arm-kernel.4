Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C385606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 02:08:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vT86NwxX;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=vcgnbuYn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GxYSzyK48towOqtE14son+mPP9NRkBuoxItQongaU5c=; b=vT86NwxXS5zk3Lxg9L719VMYhR
	QYH0JIsRa4IqdvuuCLQT14TxOqg7QdYkuP+sTq2HwgVgVg7TxHgvZ+/M/HPMVbfH2RyBqvJUnKQ85
	B6LX2Tn38JKchbLjO7fIF4KpAiuk8r42EWYsfI/Kf8QeV5cCIoew0u9VY1NKVhYOogMkVKN8wfgB7
	d4X5ZMVCxgAZPQAHMKmjA7yQbvU2c/iBpeSPqmqHOpEdsc8fpes1JuSuMgeZHnZ9DPz0dDH/ji5GB
	DeUQBnseSOn8zDGS58EF92GEqCvu3Ds7iDtDI6uwtbcLerjgCrB2ElR+aMgBs5Jd+SN+fkm1XRpgE
	hvwNAueQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYZlb-00000009vmj-1liJ;
	Wed, 02 Dec 2026 02:08:19 +0000
Received: from vps0.lunn.ch ([156.67.10.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYZlY-00000009vlx-0LZq
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 02:08:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=GxYSzyK48towOqtE14son+mPP9NRkBuoxItQongaU5c=; b=vcgnbuYnwhKG/PJOhhYOgYS5b0
	zRlotGIlt4LfklgljJpzjcIMTSvnEU9JHj3+9nMGYkpRZNNWUI88hDRp5o7ggBhJpC+nnVS3YPtWU
	uGTUno9pJrRpKlMH0bw0CyVXJ45yOZ9Wl7iThZu9J+yeS0lUaSryVYf1840XTdQSUrxc=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xYZlK-002jCE-I8; Wed, 02 Dec 2026 03:08:02 +0100
Date: Wed, 2 Dec 2026 03:08:02 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: filipp.dunsky@gmail.com
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Hans Ulli Kroll <ulli.kroll@googlemail.com>,
	Russell King <linux@armlinux.org.uk>, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v6 2/3] net: cortina: Add CS7542 CPU network
 datapath
Message-ID: <8fc46e0b-0b85-4bad-9c78-58cb5f2dd2d3@lunn.ch>
References: <20261202-b4-cs7542-ethernet-v6-0-a8c1905efa9f@gmail.com>
 <20261202-b4-cs7542-ethernet-v6-2-a8c1905efa9f@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202-b4-cs7542-ethernet-v6-2-a8c1905efa9f@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_180816_126602_16D8680B 
X-CRM114-Status: GOOD (  17.45  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> +	ret = read_poll_timeout(readl, val,
> +				!(val & FE_HASH_STATUS_INIT_IN_PROGRESS),
> +				FE_HASH_INIT_POLL_US, FE_HASH_INIT_TIMEOUT_US,
> +				true, fe + FETOP_HASH_STATUS);
> +	if (ret) {
> +		dev_err(dev, "FE hash init timeout: 0x%08x\n", val);
> +		return ret;
> +	}
> +
> +	return 0;

This can be simplified to:

> +	if (ret)
> +		dev_err(dev, "FE hash init timeout: 0x%08x\n", val);
> +
> + 	return ret;
> +	}

> +static int fe_class_write(struct device *dev, void __iomem *fe,
> +			  unsigned int idx, unsigned int sdb_idx,
> +			  unsigned int lspid, unsigned int lspid_mask,
> +			  unsigned int rule_priority)
> +{
> +	u32 data[20];
> +	unsigned int i;

Reverse Christmas tree.

> +static int cs_ne_ni_init(struct cs_ne *ne)
> +{
> +	u32 val;
> +	int ret, i;

Ditto

> +/* Probe errors run before any RX address is published to hardware. */
> +static void cs_ne_rx_cleanup(void *data)
> +{
> +	struct cs_ne *ne = data;
> +	struct cs_ne_rx_buf *buf;
> +	unsigned long index;



> +static void cs_ne_tx_reap(struct cs_ne *ne);

No forward declarations. Put the functions in the correct order.

> +
> +static int cs_ne_rx_poll(struct napi_struct *napi, int budget)
> +{
> +	struct cs_ne_port *port = container_of(napi, struct cs_ne_port, napi);
> +	struct cs_ne *ne = port->ne;
> +	struct net_device *ndev = port->ndev;
> +	struct cs_ne_rx_buf *bufs[CS_NE_RX_MAX_BUFS];
> +	dma_addr_t dma[CS_NE_RX_MAX_BUFS];
> +	void __iomem *desc;
> +	struct sk_buff *skb;
> +	void *data;
> +	u32 wr, rd, next, w1, hdre_hi, hdre_lo, pkt_size;
> +	u32 off, total, dma_bytes, seg, nbufs, remaining;
> +	unsigned int i;
> +	int done = 0;
> +	bool valid, retry = false, defer = false;
> +	unsigned long flags;

More Reverse Christmas.

Also, given the number of local variables here, maybe this function
needs breaking up into helpers.

https://www.kernel.org/doc/html/latest/process/coding-style.html#functions

> +static netdev_tx_t cs_ne_xmit_sg(struct sk_buff *skb, struct net_device *ndev)
> +{
> +	struct cs_ne_port *port = netdev_priv(ndev);
> +	struct cs_ne *ne = port->ne;
> +	struct cs_ne_txq *txq = &ne->txq;
> +	int nfrags = skb_shinfo(skb)->nr_frags;
> +	u16 first = txq->head;
> +	struct cs_ne_tx_buf *buf;
> +	dma_addr_t dma;
> +	u32 free, len;
> +	int i;

> +static int cs_ne_stop(struct net_device *ndev)

Probably should be a void function. If anything goes wrong, there is
not much you can do about it.

> +static int cs_ne_set_mac_address(struct net_device *ndev, void *addr)
> +{
> +	struct cs_ne_port *port = netdev_priv(ndev);
> +	struct cs_ne *ne = port->ne;
> +	struct sockaddr *sa = addr;
> +	int ret, i;
> +
> +	ret = eth_prepare_mac_addr_change(ndev, addr);
> +	if (ret)
> +		return ret;
> +	/* NI_MAC_ADDR0/1 are shared; only the last byte is per-port. */

Can you explain that a bit more.

"ip link set address" lets you set the address on an interface, and
each interface should be independent of other interfaces.

> +		if (!ret) {
> +			if (fixed && memcmp(base, ne->addresses[id], ETH_ALEN - 1)) {
> +				of_node_put(np);
> +				return dev_err_probe(ne->dev, -EINVAL,
> +						     "MACs must share their first five bytes\n");

Why? Is the hardware broken?

> +static int cs_ne_probe(struct platform_device *pdev)
> +{
> +	struct device *dev = &pdev->dev;
> +	struct device_node *np;
> +	struct cs_ne *ne;
> +	int ret, i, nports = 0;

	Andrew

