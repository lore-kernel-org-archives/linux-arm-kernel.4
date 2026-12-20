Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B844606A6BF
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 00:56:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KBOtO7Gv;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MGFY+uam
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7dzgfbtXwyiQAmvq3xH9lG0y0hJMVwSlE8/qEmDt+r8=; b=KBOtO7Gvk9el6RpuCC0vM0OcpG
	relXsX7EpdxMW/HWo3H8epC/Dlqj5uFqvKaJjPn/Lk9uCmAxDd1JjDsHiYm3kl+BbzJguRu7Pf1i/
	bOoJaDih7jOOY05NdSkCBTuA71RvfjvZrkNp5hOt4uwrFVipsdTGVkdbITPHCJo7ALUy5wN2M7Rfm
	X1nxdLlsaDDjRhKAeBM7jH6MOjhdtQLfn56kCiEl0ufDt3vlD1WXSUuiP9it2te1qHOG90gZ8blBf
	0557KNJwXsY4xEHkAhYsBe3NDwhlPOJGKncmEbio1kHQZ5ItLnciM9MltQoSDFGapPw5eE5j4fJwf
	djddk3rA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5Dj-00000005W16-1z66;
	Sun, 20 Dec 2026 00:56:15 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5DC-00000005Vl5-3Mae
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 00:55:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 89C1242E6B;
	Sun, 20 Dec 2026 00:55:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A2391F000DA;
	Sun, 20 Dec 2026 00:55:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728142;
	bh=7dzgfbtXwyiQAmvq3xH9lG0y0hJMVwSlE8/qEmDt+r8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=MGFY+uamPKZy9HlU3PDj9bLB8MFgbTorTRIP/JdAyc+LSxPsPurEKV6UPafBPDI7M
	 7w4TKkSCHI44WYsB9uVPztr3Zoy6Qi6lbuYSx864Ck/LykkeAV+YQixIV/GICXV70s
	 2Ov7OMppiZKQgcs+Uaw69Ky0MB6xPK11UqofW/4YoeB2oZsctEmKptCpgcWB5pDje+
	 tMIUIyN7uQf9eiZAanW/VLnigo2c+PYfY2ksT0I6F2X7Kozkutw5nXs3h+dsMdTWmG
	 ztQBajyplKmuYpKpRcBrTCne5txTZ1rLvw+kba3UM5t8nWW+4jYzHXacUDWuVzZnh5
	 /gsyqMaTpFkFA==
Subject: Re: [PATCH net-next v16 2/5] net: stmmac: remove software VLAN tag stripping
From: netdev-bot+sashiko@kernel.org
To: lorenzo.bianconi@oss.qualcomm.com
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me, Jose.Abreu@synopsys.com, boon.leong.ong@intel.com,
 horms@kernel.org, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com,
 martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev,
 jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 matthew.gerlach@altera.com, boon.khai.ng@altera.com, linux@armlinux.org.uk,
 willemb@google.com, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, bpf@vger.kernel.org, nb@tipi-net.de
Date: Sun, 20 Dec 2026 00:55:40 +0000
Message-ID: <179772814015.3147.13873630655765076704@kernel.org>
In-Reply-To: <20261218-stmmac-rx-mb-v16-2-7b4c8bcc18c3@oss.qualcomm.com>
References: <20261218-stmmac-rx-mb-v16-2-7b4c8bcc18c3@oss.qualcomm.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] On DWXLGMAC, the RX checksum is now trusted for frames that
  still carry a VLAN C-tag in the payload, and nothing in the hardware…
- [Low] The patch carries 'Fixes: 534df0c1724b', but most of the diff is
  unrelated cleanup with behaviour changes.
- [Low] The comment this patch adds in stmmac_phylink_setup() gives a
  reason that does not depend on VLAN, yet the condition only depends on…

--

net: stmmac: remove software VLAN tag stripping

This commit removes the stmmac_rx_vlan() software VLAN stripping fallback.
It reworks stmmac_has_ip_ethertype() so that RX checksum trust depends on
whether the core provides RX VLAN offload ops. It also changes which VLAN
RX features are advertised on dwmac100/dwmac1000/DWXLGMAC, and makes the
EEE RX clock-stop policy depend on CONFIG_VLAN_8021Q.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac.h b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
> index db5d144adbc94..34add81e8b5aa 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
> @@ -477,4 +477,16 @@ static inline int stmmac_selftest_get_count(struct stmmac_priv *priv)
>  }
>  #endif /* CONFIG_STMMAC_SELFTESTS */
>  
> +static inline bool stmmac_rx_8021q_offload(struct stmmac_priv *priv)
> +{
> +	return priv->hw->vlan && priv->hw->vlan->set_hw_vlan_mode &&
> +	       priv->hw->vlan->rx_hw_vlan;
> +}

[ ... ]

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> index 889e3975fe1c9..602fbc6e3e578 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> @@ -1418,10 +1418,12 @@ static int stmmac_phylink_setup(struct stmmac_priv *priv)
>  	config->mac_requires_rxc = true;
>  
>  	/* Disable EEE RX clock stop to ensure VLAN register access works
> -	 * correctly.
> +	 * correctly. Some register accesses, e.g. from ndo_set_rx_mode(),
> +	 * need RXC and cannot block clock stop, so keep the RX clock running
> +	 * whenever VLAN support is enabled.
>  	 */
>  	if (!(priv->plat->flags & STMMAC_FLAG_RX_CLK_RUNS_IN_LPI) &&
> -	    !(priv->dev->features & NETIF_F_VLAN_FEATURES))
> +	    !IS_ENABLED(CONFIG_VLAN_8021Q))
>  		config->eee_rx_clk_stop_enable = true;

[Severity: Low]
This isn't a bug, but does the new comment in stmmac_phylink_setup() match
the condition below it?

The comment says ndo_set_rx_mode() needs RXC and cannot block clock stop.
That is true whether or not VLAN is configured. The FIXME above
stmmac_set_rx_mode() says the same thing:

 *  FIXME: This may need RXC to be running, but it may be called with BH
 *  disabled, which means we can't call phylink_rx_clk_stop*().

The condition, however, only keeps RXC running when CONFIG_VLAN_8021Q is
enabled. On CONFIG_VLAN_8021Q=n kernels eee_rx_clk_stop_enable is still
set. The PHY can then stop RXC in LPI while
stmmac_set_rx_mode()->stmmac_set_filter() runs.

Runtime behaviour matches the old NETIF_F_VLAN_FEATURES test, so this
only concerns the wording. Could the comment say that the
ndo_set_rx_mode() case is only avoided on VLAN-enabled kernels? The other
option is to keep the original VLAN-specific reason.

[ ... ]

> @@ -4895,16 +4899,26 @@ static netdev_tx_t stmmac_tso_xmit(struct sk_buff *skb, struct net_device *dev)
>   * Return: true if the ethertype can trigger the checksum engine, false
>   * otherwise
>   */
> -static bool stmmac_has_ip_ethertype(struct sk_buff *skb)
> +static bool stmmac_has_ip_ethertype(struct stmmac_priv *priv,
> +				    struct sk_buff *skb, bool xmit)
>  {
> -	int depth = 0;
> -	__be16 proto;
> +	__be16 proto, h_proto = eth_header_parse_protocol(skb);
> +	int max_l2_hlen, depth = 0;
> +
> +	/* An S-tag still in the payload may not have been parsed by the
> +	 * checksum engine; only trust it when the hardware stripped it, in
> +	 * which case h_proto is no longer ETH_P_8021AD.
> +	 */
> +	if (h_proto == htons(ETH_P_8021AD))
> +		return false;
>  
> -	proto = __vlan_get_protocol(skb, eth_header_parse_protocol(skb),
> -				    &depth);
> +	proto = vlan_get_protocol_offset_inline(skb, h_proto,
> +						skb_mac_offset(skb), &depth);
>  
> -	return (depth <= ETH_HLEN) &&
> -		(proto == htons(ETH_P_IP) || proto == htons(ETH_P_IPV6));
> +	max_l2_hlen = xmit || stmmac_rx_8021q_offload(priv) ? ETH_HLEN
> +							    : VLAN_ETH_HLEN;

[Severity: Medium]
With this change, is the RX checksum now trusted on DWXLGMAC for frames
that still carry a C-tag in the payload?

DWXLGMAC uses dwxgmac210_desc_ops together with dwxlgmac2_vlan_ops. Those
VLAN ops have no .rx_hw_vlan:

const struct stmmac_vlan_ops dwxlgmac2_vlan_ops = {
	.update_vlan_hash = dwxgmac2_update_vlan_hash,
	.enable_vlan = vlan_enable,
	.set_hw_vlan_mode = dwxlgmac2_set_hw_vlan_mode,
};

So stmmac_rx_8021q_offload() is false and max_l2_hlen becomes
VLAN_ETH_HLEN. An IPv4/IPv6 frame with a single 802.1Q tag then passes
with depth 18. stmmac_rx() and stmmac_dispatch_skb_zc() set
CHECKSUM_UNNECESSARY for it.

Before this patch, probe set hw_vlan_en = true on every xmac core, so
stmmac_rx_vlan() never ran on DWXLGMAC. The tag stayed in the payload,
depth was above ETH_HLEN, and these frames always got a software checksum.

The status check also can't catch a frame that the checksum engine
skipped. dwxgmac2_get_rx_status() never returns csum_none and doesn't
look at the L34T field:

	if (unlikely((rdes3 & XGMAC_RDES3_ES) && (rdes3 & XGMAC_RDES3_LD)))
		return discard_frame;
	...
	return good_frame;

DWXGMAC uses the same descriptor ops. With rx-vlan-offload off it keeps
the ETH_HLEN limit and rejects in-payload tags. The two cores share an RX
status format but now get opposite trust policies. The choice depends on
whether the driver implements .rx_hw_vlan, not on what the checksum
engine does.

The commit message puts DWXLGMAC among "cores that cannot strip VLAN tags
in hardware". However, dwxlgmac2_set_hw_vlan_mode() already writes
VLAN_EDVLP into the VLAN_TAG register. What the driver lacks for this core
is .rx_hw_vlan.

Is it known that the XLGMAC checksum engine verifies L4 checksums on
frames with a single C-tag? If it doesn't, a corrupted TCP/UDP payload
from a peer would be passed up as CHECKSUM_UNNECESSARY. The patch also
carries a Fixes: tag, so this change would be backported to stable.

> +	return depth <= max_l2_hlen &&
> +	       (proto == htons(ETH_P_IP) || proto == htons(ETH_P_IPV6));
>  }

[ ... ]

> @@ -8269,15 +8245,15 @@ static int __stmmac_dvr_probe(struct device *device,
>  	ndev->features |= ndev->hw_features | NETIF_F_HIGHDMA;
>  	ndev->watchdog_timeo = msecs_to_jiffies(watchdog);
>  #ifdef STMMAC_VLAN_TAG_USED
> -	/* Both mac100 and gmac support receive VLAN tag detection */
> -	ndev->features |= NETIF_F_HW_VLAN_CTAG_RX;
> -	if (priv->plat->core_type == DWMAC_CORE_XGMAC)
> -		ndev->features |= NETIF_F_HW_VLAN_STAG_RX;
> -
> -	if (dwmac_is_xmac(priv->plat->core_type)) {
> +	if (stmmac_rx_8021q_offload(priv)) {
> +		ndev->features |= NETIF_F_HW_VLAN_CTAG_RX;
>  		ndev->hw_features |= NETIF_F_HW_VLAN_CTAG_RX;
>  		priv->hw->hw_vlan_en = true;
>  	}
> +
> +	if (stmmac_rx_8021ad_offload(priv))
> +		ndev->features |= NETIF_F_HW_VLAN_STAG_RX;
> +

[Severity: Low]
The Fixes: tag points at 534df0c1724b. That commit only widened this probe
gate from GMAC4 to all xmac cores. Gating CTAG_RX, hw_vlan_en and STAG_RX
on .rx_hw_vlan here looks like the part that actually fixes it.

The rest of the patch does other things:

  - removes stmmac_rx_vlan() on all cores
  - drops NETIF_F_HW_VLAN_CTAG_RX from dwmac100/dwmac1000
  - reworks the checksum trust logic in stmmac_has_ip_ethertype()
  - rewrites the EEE RX clock-stop condition

stmmac_has_ip_ethertype() now calls vlan_get_protocol_offset_inline().
That relies on the struct vlan_type_depth implementation from
7a4cd71fa4514c (February 2026). Stable trees that contain 534df0c1724b
(6.16 and later) don't have it. A backport will either fail to apply or
need manual edits to the checksum code. If it does get backported, it
also brings the dwmac100/dwmac1000 feature change and the DWXLGMAC
checksum change to stable.

The patch is also part of a net-next series (XDP RX multi-buff), not a
standalone net submission.

Would it make sense to send the probe gating fix to net on its own with
the Fixes: tag? The software stripping removal and the checksum rework
could then go to net-next without it.

>  	if (priv->dma_cap.vlhash) {
>  		ndev->features |= NETIF_F_HW_VLAN_CTAG_FILTER;
>  		if (priv->plat->core_type == DWMAC_CORE_XGMAC)

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218-stmmac-rx-mb-v16-0-7b4c8bcc18c3%40oss.qualcomm.com

