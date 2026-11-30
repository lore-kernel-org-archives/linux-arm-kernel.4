Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AE75606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 22:37:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qwtrUvx4;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=2XV/eqYz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lLNkyttafVJwCghxtV9SBves2jAJQ0t/nqNJrspdGsY=; b=qwtrUvx4br1Co6
	VlYoMfeZMzVgqKfpmfW05r7Gl/M/YPUUxp78xASJ63RcEEozSE2il/oAipNcxxAIoeYktfILy8bw0
	iG4FbP17VXseqOMuqHpSDpwLerrCDrHVv6uzJfloyAYHITMlFVdq/eo0qLjd8PX8s+Wl0zQ5HWM/o
	8zipJt53YJ+DzFgwGD3YrF2UIwFkIOt7k+BbOC2WY4g/cPzVynh2e4DKIsXfdPi3ar6JfcSGtb/I5
	onFInsBPcTb8SaWawJDKWqC1MdNH3zjd6qiUNEHwGcpe/5RCOyM+vvy0/hnOdu/FPxkDBZ7SqyaaO
	AQFQuUgSw95XRLCzSz0Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY9zZ-00000005z84-08eZ;
	Mon, 30 Nov 2026 22:37:01 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY9zV-00000005z7R-1SgY
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 22:37:00 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 839EC4E41828;
	Mon, 30 Nov 2026 22:36:52 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3D41C6007C;
	Mon, 30 Nov 2026 22:36:52 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3541711EA0205;
	Mon, 30 Nov 2026 23:36:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796078207; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=lLNkyttafVJwCghxtV9SBves2jAJQ0t/nqNJrspdGsY=;
	b=2XV/eqYzjVcwDLvEetA5ZpkYHDC679rKd1TJogRgOLlthUFIyFtzw5zwqk8ozie+4WAInK
	EI+l8Dr1wC5qoSy7nOUiVNz41mWDXhgxeJ/SRZOhc/Km4tAZ7QzEK5OYt1tdP9Vd5j87D1
	VLuUANgv46hXtgt+qEMnb0CZqOEc4KBYCavz8kpd8r9uLVIf15BMHDfA2NAnT8xPvXbAz3
	4vfjJAMtvumkHmaLSJ3zRh5cmQTPU2YJ0bBFh896dlXIg/nEqVXrnNaPAOVk85VTOZRT1v
	QGJnedcDMJ/rSvo+thrwvg4euodDx5lFywt3lZTMsbQ5LY8yCQd0tR7KC/tvFw==
Message-ID: <d7e4461f-384c-492b-b926-3591050f2ba5@bootlin.com>
Date: Mon, 30 Nov 2026 23:36:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v5] net: stmmac: preserve RX checksum capability when
 offload is disabled
To: James Hilliard <james.hilliard1@gmail.com>, netdev@vger.kernel.org,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Giuseppe CAVALLARO <peppe.cavallaro@st.com>, Chen-Yu Tsai <wens@kernel.org>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-sunxi@lists.linux.dev
References: <20261125-submit-stmmac-rx-checksum-capability-v1-v5-1-5bb1a9e2cb9c@gmail.com>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261125-submit-stmmac-rx-checksum-capability-v1-v5-1-5bb1a9e2cb9c@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_143657_694064_25E71D1B 
X-CRM114-Status: GOOD (  26.14  )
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 11/25/26 10:14, James Hilliard wrote:
> Disabling RX checksum offload with ethtool and reopening the interface
> can make it impossible to enable offload again. GMAC, GMAC4 and XGMAC
> return the IPC enable bit after programming it. A clear bit is expected
> on disable, but stmmac_hw_setup() treats it as a missing capability and
> discards the detected checksum type.
> 
> Keep the detected type and pass the requested setting directly to the
> MAC. Publish a nonzero checksum type only after a successful enable
> readback. If the MAC rejects an enable, mask RXCSUM in subsequent
> feature negotiation. Finish applying the other features in the same
> request and report the resulting active mask. This lets an ethtool
> request change VLAN stripping even when it cannot enable RXCSUM.
> 
> On open and resume, probe a previously failed checker before starting
> reception. If it still fails, the active feature mask already reflects
> that and there is nothing to report. If its availability changes, let
> the network core reconcile the current request before starting RX.
> 
> Found while investigating RX checksum offload on H616. Maxime
> Chevallier reproduced the capability loss on AgileX5, CycloneV and
> STM32MP1.
> 
> In a host test with mocked XGMAC registers, a rejected enable left
> only RXCSUM unmet and repeated resets sent no feature notifications.
> 
> Fixes: d2afb5bdffde ("stmmac: fix the rx csum feature")
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---
> Changes in v5:
> - Base on posted Sun8i checksum-delivery v3 and retain its always-on
>   checker while adding the callback's enable argument.
> - Apply unrelated features in the same request when a live RX checksum
>   enable fails; report the active mask to ethtool.
> - Recheck a previously failed checker before RX starts. Recalculate
>   features only when the checker's availability changes.
> - When merging the RXALL series mentioned below, apply RXALL alongside
>   VLAN stripping even if RXCSUM is refused.
> - Link to v4: https://patch.msgid.link/20261122-submit-stmmac-rx-checksum-capability-v1-v4-1-b729bef2695d@gmail.com
> 
> IPC readback confirms the register state, not whether frames already in
> the FIFO or ring were checked. The live NAPI and FIFO transition is
> unchanged.
> 
> Changes in v4:
> - Repeat feature negotiation after a reset-time RX checksum retry fails,
>   so RXCSUM is masked before unrelated requested features are applied.
> - Link to v3: https://patch.msgid.link/20261120-submit-stmmac-rx-checksum-capability-v1-v3-1-e9e1fd85f380@gmail.com
> 
> The sun8i checksum-delivery fix for net [0] renames the RX IPC callback.
> When merging, keep its new name and body, and add the bool enable
> argument from this patch. The RXALL series for net-next [1] also changes
> stmmac_set_features(); apply the RXALL setting after the RX checksum
> change succeeds.
> 
> [0] https://lore.kernel.org/r/20261122-submit-sun8i-rx-features-v1-v2-1-24a2564f6edf@gmail.com/
> [1] https://lore.kernel.org/r/20261122-submit-sun8i-rxall-v1-v1-0-607789772c56@gmail.com/
> 
> Changes in v3:
> - Check a live enable before reporting hardware-verified checksums;
>   defer requests made while down to hardware setup.
> - Keep a failed enable from blocking unrelated feature changes and
>   recheck the saved request before RX starts on open and resume.
> - Pass the requested state directly to the MAC and document the
>   callback's return value.
> - Link to v2: https://patch.msgid.link/20261117-submit-stmmac-rx-checksum-capability-v1-v2-1-059f9499c386@gmail.com

I fail to see how we got there. This was a one-liner in V2.

Now there are changes in the internal API, new fields to check if a configuration
action failed before, stuff in the resume path...

You're trying too hard to please sashiko here, without looking at the quality
of the code being produced.

Frankly, V2 was fine, it fixed a real problem. After that, it goes to fixing
theoretical issues and it seems way too complicated, especially for something
that goes to net...

Sorry not I'm not confortable with that, should've said so earlier but man is
there a lot of stmmac stuff lately.

Feel free to do the more advanced reworks on net-next. I would definitely not go
with "bool rx_csum_failed". We have the rx_coe and rx_csum fields already to track
the HW caps and enable status. We write to rx_coe upon failure and it's very likely
not a good idea :

ret = stmmac_rx_ipc(priv, priv->hw);
if (!ret) {
        netdev_warn(priv->dev, "RX IPC Checksum Offload disabled\n");
        priv->plat->rx_coe = STMMAC_RX_COE_NONE; <<<<< We probably don't want that
        priv->hw->rx_csum = 0;
}

that would be a cleaner approach to build on that ground instead of tracking if
we failed IPC config.

pw-bot: cr

Maxime


