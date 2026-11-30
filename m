Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 408D0606A325
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 04:29:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I72fPySv;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bh5OzGbD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AIbiRjeSNjm2oeEhpDKTx0JfGi4h3C97MgbqRAgkQkI=; b=I72fPySvWHuzLB
	+9kH26ruavo83b0rvJTMnMM4JqwDXNTD5Xciif71SIR1h7gh2ct6CJRwdhPtvliXlyHcnxvULdDBj
	BPfCUtxblVlKQ0x66/GQlPOv7CynERBMemM8FcZPDmpxl/aDG6PjYop8awmBBf3H4WGYaGfCwPft2
	sAhGo7PV6MgXfrVTh2lfnZRXomG0dPp9ngmgD5WO373ZkUJLwLA3Y4PO2nYnLmanqk26yGyDryNSW
	iul139dQOXb5/yiaxab1wzyVtvnUAK9lxIx4X4XMs5DTs0EiBqHEy49KetMOUu03VA8MHx3ujO4NH
	ZBrxGwSIlYoauuxdYKsg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXsPF-00000003A1W-404q;
	Mon, 30 Nov 2026 03:50:21 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXsPD-00000003A1C-2nhi
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 03:50:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B79A661B74;
	Mon, 30 Nov 2026 03:50:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EC571F00898;
	Mon, 30 Nov 2026 03:50:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796010618;
	bh=AIbiRjeSNjm2oeEhpDKTx0JfGi4h3C97MgbqRAgkQkI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Bh5OzGbDuDEqOCmxTRYHdZ1TlVpFQD+O81vy0BZoeP4z1xlsO56eCzPk5Fh8efUr3
	 c86XW9Rfh9ZFU3iPhkCzWKuzbnTjTiX1rJnTJQdrAUM7PG1b30QdDO5bfkUnyrVodW
	 Zm5xdnsqA0ZyXTcNX6FIJuwbvgdqiIyR3Kghs7gEeTHPwRUp6uMLRSwXAdsi8pVzJu
	 y23d5uEOhmdrhS0IGp7TQD2BYWODwMzBnjhmj0zeUgFhz8hcJeILqUgeiVLBAuwpm1
	 kPRC4dE9mTHoRCf0rCSzaQ1fckyGKVAvvdRfS/BOlbQzJF8LqAi43Izevxc2qFopKN
	 QArSYYWqX1Erg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 345FE392EA7F;
	Mon, 30 Nov 2026 03:50:18 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net v2] net: stmmac: fix uninitialized axi_blen array
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179601061674.3033121.1069362771615195273.git-patchwork-notify@kernel.org>
Date: Mon, 30 Nov 2026 03:50:16 +0000
References: <20261124150144.7505-1-jszhang@kernel.org>
In-Reply-To: <20261124150144.7505-1-jszhang@kernel.org>
To: Jisheng Zhang <jszhang@kernel.org>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 rmk+kernel@armlinux.org.uk, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue, 24 Nov 2026 23:01:44 +0800 you wrote:
> If platform doesn't provide "snps,blen" property, the axi_blen[] array
> will contain random value from stack, then the array will be converted
> to mask which will be written to DMA_AXI_BUS_MODE reg later. Fix it by
> initializing the array.
> 
> Fixes: efd3c8cc52bb ("net: stmmac: remove axi_blen array")
> Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
> 
> [...]

Here is the summary with links:
  - [net,v2] net: stmmac: fix uninitialized axi_blen array
    https://git.kernel.org/netdev/net/c/771beab0f220

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



