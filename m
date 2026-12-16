Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B3FB606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 19:18:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=inugOC3P;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oYVDLfGo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xsLAaQHquEyqtYqXKXWoSl/jQqd7PPHcjYv/VbKtDT8=; b=inugOC3P+K8j4GWjEnMpF6nQqa
	FPHatj6qo/zkbltZIFpjSTyz5nLIl7pJPBFwnxQ7LZKgZ4GFyIXePL0UGtCYEfj8H/IO/JmN5cEQ0
	2TevP8LpzVeqSZz0eRlgDGUx9n1NCKD57g+RXUkbAELxekc+lyLXEWjTVtiNlikyV98Lo8JL96eLy
	7dlU+vOUBNul8Q4u3NOfSHysGXchLr1at0Q9MQLasX3D0aeNzsH24tvbo4VoUUMFXiigSPf9XqtMZ
	CeiO3dI5b6LRVOT4FzjKGy6IGtPpi+nacGd76fwBXvClay6Xj5pdjiZ0jwO59W/AmfgtNw3AhVg9g
	ykJNQYgQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduWY-0000000Esay-1C3U;
	Wed, 16 Dec 2026 19:18:50 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduWW-0000000Esaq-2jC7
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 19:18:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 28E4A40486;
	Wed, 16 Dec 2026 19:18:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB03B1F00936;
	Wed, 16 Dec 2026 19:18:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797448728;
	bh=xsLAaQHquEyqtYqXKXWoSl/jQqd7PPHcjYv/VbKtDT8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=oYVDLfGoKv8lNmHvw1WyhaN/oj1aFVdRa4/3i6j90jEKHIDRTFoC4htp9X8gxbEyK
	 +Osygxe/hDIGTsHSKcvQOGwzsjEmBYI0AD/Eo1oLiHdO+pEz5f9PjfhPf5lQrzjml3
	 UQQTxDGhGecrfXdVf5zm6oE/ELXef33w/nZodpelG3NSn6Jrbr3m8m3n3kuKyAcFyF
	 savKompDiqDbygQtfi2c7zu8ADhM/HyTwQTP8SlOA0LnsMqxHQMqSsKBeeejkZYdWH
	 1FuNXUhtdMw4asrWxlVnzepkVJnrBNqk4ud65AC7qwMUM7i24BENupJbMMw4ENBzzH
	 SDr5pN/Wbmwyg==
Subject: Re: [PATCH net-next v6 5/7] net: stmmac: dwmac-sun8i: serialize
 receive control updates
From: netdev-bot+sashiko@kernel.org
To: james.hilliard1@gmail.com
Cc: netdev@vger.kernel.org, maxime.chevallier@bootlin.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 wens@kernel.org, jernej.skrabec@gmail.com, samuel@sholland.org,
 clabbe.montjoie@gmail.com, willemb@google.com, nbb@tipi-net.de,
 boon.leong.ong@intel.com, kuba@kernel.org, cfsworks@gmail.com,
 o.rempel@pengutronix.de, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev
Date: Wed, 16 Dec 2026 19:18:46 +0000
Message-ID: <179744872639.3136.10728633375371763433@kernel.org>
In-Reply-To: <20261215-submit-sun8i-rxall-v1-v6-5-784f50f01fcb@gmail.com>
References: <20261215-submit-sun8i-rxall-v1-v6-5-784f50f01fcb@gmail.com>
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

- [Medium] The patch fixes the XDP-vs-phylink read-modify-write race only
  for sun8i's EMAC_RX_CTL0.

--

net: stmmac: dwmac-sun8i: serialize receive control updates

This commit puts the per-MAC spinlock around the EMAC_RX_CTL0/EMAC_TX_CTL0
read-modify-write sequences in sun8i_dwmac_set_mac() and
sun8i_dwmac_flow_ctrl(). Without the lock, an XDP attach or detach during
link-up can undo the negotiated RX pause setting. The commit also renames
irq_ctrl_lock to reg_lock and updates all users.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/ethernet/stmicro/stmmac/common.h
> index add63eea97fa2..3ccd84fad2f98 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/common.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/common.h
> @@ -655,10 +655,8 @@ struct mac_device_info {
>  	bool additional_32_addr;
>  	bool additional_64_addr;
>  
> -	/* This spinlock protects read-modify-write of the interrupt
> -	 * mask/enable registers.
> -	 */
> -	spinlock_t irq_ctrl_lock;
> +	/* Serializes updates to shared MAC control registers. */
> +	spinlock_t reg_lock;
>  };

[Severity: Medium]
The commit message blames the generic XDP path ("The XDP path stops and
restarts the MAC without stopping phylink"). The Fixes: tag points at the
generic XDP commit ac746c8520d9. Is the same race still open on the
non-sun8i cores?

stmmac_xdp_set_prog() calls stmmac_xdp_release() and stmmac_xdp_open()
under RTNL. Both toggle the MAC through stmmac_mac_set() while phylink
keeps running.

The phylink resolve worker does not take RTNL, so stmmac_mac_link_up() can
run at the same time. It does an unlocked read-modify-write of
MAC_CTRL_REG:

drivers/net/ethernet/stmicro/stmmac/stmmac_main.c:stmmac_mac_link_up() {
    ...
	old_ctrl = readl(priv->ioaddr + MAC_CTRL_REG);
	ctrl = old_ctrl & ~priv->hw->link.speed_mask;
    ...
	if (ctrl != old_ctrl)
		writel(ctrl, priv->ioaddr + MAC_CTRL_REG);
    ...
}

The generic set_mac callbacks change the same register without reg_lock:

drivers/net/ethernet/stmicro/stmmac/dwmac_lib.c:stmmac_set_mac() {
    ...
	old_val = readl(ioaddr + MAC_CTRL_REG);
	value = old_val;
    ...
	if (value != old_val)
		writel(value, ioaddr + MAC_CTRL_REG);
}

stmmac_dwmac4_set_mac() does the same on GMAC_CONFIG, and
dwxgmac2_set_mac() does it on XGMAC_TX_CONFIG. Both registers are at
offset 0x0, the register stmmac_mac_link_up() treats as MAC_CTRL_REG.

Consider this sequence:

stmmac_xdp_open()->stmmac_mac_set(true)
    reads MAC_CTRL_REG (old speed, RE/TE clear)

stmmac_mac_link_up()
    writes the new speed/duplex to MAC_CTRL_REG

stmmac_xdp_open()->stmmac_mac_set(true)
    writes back the old speed with RE/TE set

stmmac_mac_link_up()->stmmac_mac_set(true)
    sees RE/TE already set, value == old_val, writes nothing

Couldn't this leave dwmac100, dwmac1000, dwmac4/5 or xgmac running at a
stale speed/duplex while phylink reports the negotiated mode? That would
last until the next link change.

The RX pause symptom does look sun8i-specific, because the generic
flow_ctrl callbacks write separate flow control registers. The speed/duplex
form of the same race still seems reachable, though.

The new comment says reg_lock "Serializes updates to shared MAC control
registers". However, MAC_CTRL_REG is still updated without it. Would it
make sense to do one of these?

- Narrow the comment and the commit message to the sun8i registers.

- Also serialize the generic set_mac callbacks and the MAC_CTRL_REG update
  in stmmac_mac_link_up(). fix_mac_speed() may sleep, so this would need
  to re-read the register under the lock right before the write.

- Stop the XDP path from toggling the MAC behind phylink's back.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215-submit-sun8i-rxall-v1-v6-0-784f50f01fcb%40gmail.com

