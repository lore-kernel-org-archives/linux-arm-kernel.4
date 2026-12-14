Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03B8D606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 17:06:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bBgGIBkB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NHrxSPbm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xpG/m+M5+ot3TAybiXcL5adCBKJXcK9NNTv3Lo3zgnk=; b=bBgGIBkBA/nhcDbCU0hiyq+DCT
	Z42J5d3PQzTI1rZsRr0hw4Hh2Pvh2FZ3Ney3q91dKtp/Qbq9YPC30I+bo3nhNq45fma2icYfBXTbO
	oH5gYlnPhCsGQ9x6EPWJAuWkKc0OUdhGKFMlDMIDZD6Qw2k7XPSmnrnEL4wiNv351nTqjlgLPIz24
	MdwvjXajPeXckdX59mUo0w6AMT6oCppI7n+WJN1MmtpckwRfcYN2ggaHUywIhKLKxvib4tPN4+eZY
	fXyzOsv73rdk+QpvQfCh5y5CplDaotVFS8KDv07g4GqHK9Mc6Z9JvO+asd25cIFcGyrP71toa/MNB
	wNE0vm7g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9Uu-00000008KwP-3OBs;
	Mon, 14 Dec 2026 17:06:00 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9Uf-00000008KsQ-48YS
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 17:05:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 29C4562309;
	Mon, 14 Dec 2026 17:05:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA69B1F01564;
	Mon, 14 Dec 2026 17:05:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797267944;
	bh=xpG/m+M5+ot3TAybiXcL5adCBKJXcK9NNTv3Lo3zgnk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=NHrxSPbmNNB7CzbyF2r1Q9JvFg7aZySQlSqui+CAtJGA7rTLPnY7E1Ne4Opsvid3q
	 OSOJeBO6FBQq1rfAWEwU6ZXl62NpJlxUD8gko/Z5MykDYClffVyYXOTz+s+fHQ9wPM
	 3nfH9gp+GnBXzaDVmLijaTX+6gpQFVJkwPIbyZ2cdJLSYcLx6c92S9Z4UvdVRXJDD2
	 n0EatrsZjBdKIGvPt2WzfyLbizX8DZvU5i1ASNn0n9zuXulspt8ERJTroEr5JTc1a/
	 LAqLcdD7I8fGYe4vdIyZiMvrxAm3l2rN1cbVg0lZF+5rHiTQhIGzbnS+x4JAhLEqcU
	 4S90V9RdJZEWw==
Subject: Re: [PATCH net v2] net: stmmac: bound XDP and XSK TX buffers to the
 descriptor length limits
From: netdev-bot+sashiko@kernel.org
To: lorenzo.bianconi@oss.qualcomm.com
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me, boon.leong.ong@intel.com, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, bpf@vger.kernel.org
Date: Mon, 14 Dec 2026 17:05:43 +0000
Message-ID: <179726794350.3136.10813479456347839069@kernel.org>
In-Reply-To: <20261210-stmmac_xdp_tx_unmap_fix-v2-1-d0f3cd5d5ebe@oss.qualcomm.com>
References: <20261210-stmmac_xdp_tx_unmap_fix-v2-1-d0f3cd5d5ebe@oss.qualcomm.com>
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

- [Medium] The new chunk-size check in stmmac_xdp_enable_pool()
  (drivers/net/ethernet/stmicro/stmmac/stmmac_xdp.c) rejects every…

--

net: stmmac: bound XDP and XSK TX buffers to the descriptor length limits

This patch adds stmmac_xdp_max_buf_len(), which returns the largest buffer
a single TX descriptor can carry. stmmac_xdp_xmit_xdpf() now drops XDP
frames whose head or any fragment is larger than that limit.
stmmac_xdp_enable_pool() now rejects XSK pools whose chunk size is larger
than that limit.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> index 39a65e9753ab9..e446a289480cc 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> @@ -5294,19 +5294,31 @@ static unsigned int stmmac_rx_buf2_len(struct stmmac_priv *priv,
>  	return plen > len ? plen - len : 0;
>  }
>  
> +int stmmac_xdp_max_buf_len(struct stmmac_priv *priv)
> +{
> +	if (dwmac_is_xmac(priv->plat->core_type))
> +		return BUF_SIZE_16KiB;
> +
> +	if (!priv->plat->enh_desc)
> +		return BUF_SIZE_2KiB - 1;
> +
> +	return priv->descriptor_mode == STMMAC_RING_MODE ? BUF_SIZE_4KiB
> +							 : BUF_SIZE_8KiB;
> +}

[ ... ]

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_xdp.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_xdp.c
> index 9af9e0cb366c3..eef424b3fdf66 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_xdp.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_xdp.c
> @@ -25,6 +25,16 @@ static int stmmac_xdp_enable_pool(struct stmmac_priv *priv,
>  	if (frame_size < ETH_FRAME_LEN + VLAN_HLEN * 2)
>  		return -EOPNOTSUPP;
>  
> +	/* stmmac_xdp_xmit_zc() programs each XSK TX descriptor into a single
> +	 * DMA buffer, and the XSK core only bounds the descriptor length by
> +	 * the chunk size. Make sure a full chunk fits in the descriptor
> +	 * buffer1 length field, otherwise the length would be truncated
> +	 * (chain mode, GMAC4/XGMAC) or spill into an unprogrammed buffer2
> +	 * (ring mode).
> +	 */
> +	if (xsk_pool_get_chunk_size(pool) > stmmac_xdp_max_buf_len(priv))
> +		return -EOPNOTSUPP;

[Severity: Medium]
Does this check reject every AF_XDP zero-copy pool on hardware with normal
(non-enhanced) descriptors?

When dwmac_is_xmac() is false and priv->plat->enh_desc is 0,
stmmac_xdp_max_buf_len() returns BUF_SIZE_2KiB - 1, which is 2047. The XSK
core does not allow a chunk smaller than XDP_UMEM_MIN_CHUNK_SIZE, which is
2048:

net/xdp/xdp_umem.c:xdp_umem_reg() {
    ...
	if (chunk_size < XDP_UMEM_MIN_CHUNK_SIZE || chunk_size > PAGE_SIZE) {
    ...
}

That makes the comparison above always true. Every bind on MAC100 or on
dwmac1000-class cores without enhanced descriptors then fails with
-EOPNOTSUPP:

XDP_SETUP_XSK_POOL
  stmmac_xdp_setup_pool()
    stmmac_xdp_enable_pool()
      2048 > 2047 -> -EOPNOTSUPP

Before this patch, 2K-chunk pools passed the frame_size check and worked
for every TX length up to 2047. XDP limits the MTU to ETH_DATA_LEN, so that
covered all MTU-sized traffic. The only broken case was a TX descriptor of
exactly 2048 bytes:

- norm_set_tx_desc_len_on_ring() splits it into 2047 + 1 and leaves des3
  unprogrammed.
- norm_set_tx_desc_len_on_chain() masks the length to 0.

stmmac_dvr_probe() still sets NETDEV_XDP_ACT_XSK_ZEROCOPY in
ndev->xdp_features for all descriptor types. Userspace is therefore told
that zero-copy is available on this hardware, but a bind can never succeed.
Applications that force XDP_ZEROCOPY get an error, and the others fall back
to copy mode.

Because of the Fixes: tags, this change may also go to stable and remove
the feature there.

The commit message says:

    Binding then fails with -EOPNOTSUPP, for example
    with 4K chunks on normal descriptors.

The new comment also says "Make sure a full chunk fits". Both suggest that
2K chunks still work on normal descriptors. Is that the intended behavior?

Would one of these be a better fit?

- Clear NETDEV_XDP_ACT_XSK_ZEROCOPY when !enh_desc, and say so in the
  commit message.
- In ring mode, program des3 as buffer2 (des2 + 2047) in
  stmmac_xdp_xmit_zc(), so that a full 2048-byte chunk is sent correctly.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210-stmmac_xdp_tx_unmap_fix-v2-1-d0f3cd5d5ebe%40oss.qualcomm.com

