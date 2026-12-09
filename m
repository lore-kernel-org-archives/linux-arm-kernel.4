Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B779606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 18:08:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1TQ1PknC;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J2AddI8i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=n52nIqekMVQ2uYsj/pI65/6uXkpgTzuj8C8AA1zBxgI=; b=1TQ1PknCyz1FF9q2hosfiWzQUG
	ePI3z8I75mTANEd+E+wHmq4MbNUEMThwm3ZjuI2Uu2Byrqk1hIrq+4DO+RGSHlzKHj3Q6uif0o1JJ
	8y8lr8BdTsTNZabo1OHiUaVK1smpvm9Xy3suvtDVCQ4UnX+d4z4jIuQ1kRgt7F5/SZCTPwCG1zCX1
	Zy9U/YLpWey8xed5jAo3El5cSwRE76mL9MqJxyHVq4Dtydfed+aTIto7LZg//7Bc2B0ZQZ57Sxk/T
	Vd00KLdoB83lzKsktJzt8/f65l5dfkA9lu5O0aCDmG/YU6xslOzN93h24ePXkAnRQx7WALAvVqBLU
	ptJL0a+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbM5K-0000000CwON-0A2b;
	Wed, 09 Dec 2026 18:08:10 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbM5I-0000000CwOG-0h1V
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 18:08:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 979CC43C3F;
	Wed,  9 Dec 2026 18:08:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D63991F0092B;
	Wed,  9 Dec 2026 18:08:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796839687;
	bh=n52nIqekMVQ2uYsj/pI65/6uXkpgTzuj8C8AA1zBxgI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=J2AddI8iT8b9X2VN9Cg6DecPneHU4huPJDm6L0rv2Vj3HOeCRIcX2K9D44v5VI8n0
	 SjThrFm+oWnz7b3VjhHzfduNsbSrL3dqJqQliJLt/+mengOVsoqbd3rvxMuv6t9azZ
	 DsVGclYLIrra5ctsfbCt5hfcYLUT19352aYiWWjqgr8A/cAcXs+4b46xxpypBaAXl/
	 3VjtsHHMj7yJ1rv5Qyf3uS5sEiYI9Z9rdAzKTcWjvzgZmGE7+oIjyXxWEa1SXn6kM1
	 QI+zO8AqbW4SOm9S/DYnf9Ceai5rkhUlP8GNZax7lEEsc2mJcgVhEV7OJtGnMZMDra
	 y7qH+CqK73n5w==
Subject: Re: [PATCH net] net: stmmac: do not toggle RX VLAN offload while running
From: netdev-bot+sashiko@kernel.org
To: lorenzo.bianconi@oss.qualcomm.com
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 jun.ann.lai@intel.com, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
Date: Wed, 09 Dec 2026 18:08:06 +0000
Message-ID: <179683968639.3148.11552306178522582819@kernel.org>
In-Reply-To: <20261205-stmmac-do-not-flip-vlan-offload-v1-1-5b3fa52c306b@oss.qualcomm.com>
References: <20261205-stmmac-do-not-flip-vlan-offload-v1-1-5b3fa52c306b@oss.qualcomm.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 3 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message and the new code comment describe a
  running-time RX VLAN request differently, and both descriptions are…
- [Medium] The commit message says that after this patch
  "ndo_set_features() never changes the mode under a live RX path".
- [Medium] After this patch the RX VLAN offload mode can only be changed
  while the interface is down, and the commit message tells userspace to…

--

net: stmmac: do not toggle RX VLAN offload while running

This patch changes stmmac_fix_features() so that, while the interface is
running, the NETIF_F_HW_VLAN_CTAG_RX and NETIF_F_HW_VLAN_STAG_RX bits are
masked back to their current dev->features value. The goal is to keep
ndo_set_features() from changing the RX VLAN offload mode while RX NAPI
is live. Changing the mode then requires the interface to be down.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> index d32d3e7b1b8c6..b978e64399d45 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c

[ ... ]

> @@ -6393,6 +6395,15 @@ static netdev_features_t stmmac_fix_features(struct net_device *dev,
>  			features &= ~NETIF_F_HW_VLAN_STAG_RX;
>  	}
>  
> +	/* The RX VLAN mode cannot be changed while RX is running: frames
> +	 * received under the old mode might otherwise be processed with the
> +	 * new one. Keep the current mode and defer the change until the
> +	 * interface is down.
> +	 */

[Severity: Medium]
This comment says the change is deferred "until the interface is down".
The commit message says a request made while running "is ignored and is
not deferred to the next open". Does the code match either description?

Both ethtool paths store the request in dev->wanted_features before they
call __netdev_update_features(). netdev_get_wanted_features() returns:

    (dev->features & ~dev->hw_features) | dev->wanted_features

On GMAC4/XGMAC, CTAG_RX is in hw_features. So this mask hides the
request from dev->features, but the request stays latched in
wanted_features.

Nothing on close or open recomputes features, so bringing the interface
down does not apply the request. It gets applied the next time
__netdev_update_features() runs while the interface is down, and that
can be triggered by an unrelated operation. Some examples:

stmmac_change_mtu()
    netdev_update_features(dev);

dev_disable_lro()
    netdev_update_features(dev);

The second one runs during bridge or bond enslave. Toggling another
feature, such as rxcsum, works the same way.

The workflow suggested in the commit message may also do nothing over
ethtool netlink:

    ethtool -K eth0 rxvlan off      (while up, masked)
    ip link set eth0 down
    ethtool -K eth0 rxvlan off

On the second call, the request matches the latched wanted_features:

net/ethtool/features.c:ethnl_set_features() {
    ...
	if (!bitmap_equal(req_wanted, old_wanted, NETDEV_FEATURE_COUNT)) {
		dev->wanted_features &= ~dev->hw_features;
		dev->wanted_features |= ethnl_bitmap_to_features(req_wanted) & dev->hw_features;
		__netdev_update_features(dev);
	}
    ...
}

As a result, __netdev_update_features() is never called and the offload
stays on.

Should the comment and the commit message describe what the code
actually does? Alternatively, should the pending request in
wanted_features be handled explicitly?

> +	if (netif_running(dev) &&
> +	    (features & vlan_rx) != (dev->features & vlan_rx))
> +		features = (features & ~vlan_rx) | (dev->features & vlan_rx);

[Severity: Medium]
The commit message says that with this change "ndo_set_features() never
changes the mode under a live RX path". Does that hold on MAC100/GMAC
(dwmac100/dwmac1000) cores?

stmmac_dvr_probe() adds CTAG_RX to ndev->features for every core. It
only adds it to hw_features, and only sets hw_vlan_en, on xmac cores:

stmmac_dvr_probe() {
    ...
	ndev->features |= NETIF_F_HW_VLAN_CTAG_RX;
	...
	if (dwmac_is_xmac(priv->plat->core_type)) {
		ndev->hw_features |= NETIF_F_HW_VLAN_CTAG_RX;
		priv->hw->hw_vlan_en = true;
	}
    ...
}

So on these cores dev->features has CTAG_RX while hw_vlan_en is false,
and RX strips the tag in software through stmmac_rx_vlan().

Suppose another feature is changed while the interface is running, for
example with "ethtool -K eth0 rx off". The VLAN bits are unchanged, so
this check lets them through. stmmac_set_features() then sets
hw_vlan_en unconditionally:

	if (features & NETIF_F_HW_VLAN_CTAG_RX)
		priv->hw->hw_vlan_en = true;
	else
		priv->hw->hw_vlan_en = false;

That flips hw_vlan_en from false to true. Meanwhile, stmmac_rx() and
stmmac_dispatch_skb_zc() read it for every frame without
synchronization:

	if (priv->hw->hw_vlan_en) {
		/* MAC level stripping. */
		stmmac_rx_hw_vlan(priv, priv->hw, p, skb);
	} else if (stmmac_rx_vlan(priv->dev, skb)) {

These cores have no .vlan ops. After the flip, the driver stops software
stripping and leaves untagging to the core stack. The practical impact
looks limited, but the RX VLAN mode still changes under live NAPI. Also,
every set_features call rewrites hw_vlan_en with a plain store while
NAPI is reading it.

Would it make sense to base the check on hw_vlan_en? Another option is
to update hw_vlan_en in stmmac_set_features() only when the VLAN bits
actually change.

> +
>  	return features;
>  }

[Severity: Medium]
After this change, an RX VLAN mode change can only happen while the
interface is down. On that path, stmmac_set_features() accesses MAC/DMA
registers through stmmac_rx_ipc(), stmmac_enable_sph() and
stmmac_set_hw_vlan_mode(), and it holds no runtime PM reference.

Can these accesses hit a clock-gated block?

When the interface is down, stmmac_release() has already dropped its
reference. The end of stmmac_dvr_probe() does the same:

stmmac_release()
    pm_runtime_put(priv->device);

stmmac_runtime_suspend() then gates stmmac_clk and pclk:

stmmac_runtime_suspend()
    stmmac_bus_clks_config(priv, false);

Other ndo paths that can run while the interface is down call
pm_runtime_resume_and_get() first. These include
stmmac_set_mac_address(), stmmac_vlan_rx_add_vid() and
stmmac_vlan_rx_kill_vid().

Depending on the SoC, these accesses could read back garbage, drop the
write silently, or hang the bus.

Unprotected down-state MMIO in stmmac_set_features() already existed for
rxcsum toggles. This patch makes it the supported way to change the RX
VLAN mode.

On open, stmmac_hw_setup() reprograms SPH and the HW VLAN mode from
priv->hw->rx_csum and priv->hw->hw_vlan_en. Given that, would it be
enough to update only the software state when !netif_running()? Another
option is to wrap the register accesses in pm_runtime_resume_and_get()
and pm_runtime_put().

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205-stmmac-do-not-flip-vlan-offload-v1-1-5b3fa52c306b%40oss.qualcomm.com

