Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E3B606A321
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 04:20:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QaLMvb8s;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dhs87T14
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vvjp+2hOmF/a+noppERTuGL8AjZX1HKaUyfw70GhGls=; b=QaLMvb8stD4dVf
	KpKiwkDSySeix7RlBut3Mp0J7XpZowsDIwRRMqFsABGyghvHwuRehITXG7Mif7jJhlsfmjtR3O2Me
	9gKKcDHkrRStKLrxtkVLrd6NOfBJCxeOI4HOZlgP5TxfYm10vF/YfuJmvBzS4H4+lTvPw++8MwQrE
	3GQ8nh8N9DKJ6fGh6AsbZTb4E/7UaleNEcPlj2uO+w++rv98WSMLI/81AjsSVv07MQ9q+bSSzS0VX
	M5Rqk6SVFgEacBUZIhHc8ydJNGaeyyKKLEcZkJ2fej9ZraJu0ZtmucEqjJpBdXHq/YIekxEH1jyaO
	sSY+uHLYFFAuNC+7QahA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa3jX-00000003DOn-0ed4;
	Sun, 06 Dec 2026 04:20:19 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa3jV-00000003DOb-10vm
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 04:20:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 196EE61449;
	Sun,  6 Dec 2026 04:20:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE2051F00A20;
	Sun,  6 Dec 2026 04:20:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796530815;
	bh=vvjp+2hOmF/a+noppERTuGL8AjZX1HKaUyfw70GhGls=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Dhs87T14KbRlygSsxaRP3euga3bOXCLyxWDGds9LcY0p7rmODPM9Yxa4bRvJfwQsN
	 mnvEvizkOMrwth+hS09USWMmehhEcn2Oe0uiFo+DwSLLjk/YZMx0ANEoUKmuRz4omG
	 XKoQTNl00Uf7ARZ3kxGkJGVi6W2veDuy6oMiWXDDrdZ8MHdIBTAlNZupOpE61GOGol
	 zihqaFGjVLDnBKi/5oTI2g+BP/S6Kg6tvT14+Ds1bHShQUjX2MFdXPp+F9p+rDCJyT
	 zAZYsWdccH9ZfDDQ+CDz0TLCUar939ZkE2zlewapOXrxf7XWcGAxCrfENd30RMgxHk
	 cZqZeQ9D5Wf+g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3BD03808236;
	Sun,  6 Dec 2026 04:20:15 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net-next v3 0/2] net: stmmac: dwmac-motorcomm: shutdown
 hook
 and Wake-on-LAN from S5
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179653081439.2477196.13316243298222188132.git-patchwork-notify@kernel.org>
Date: Sun, 06 Dec 2026 04:20:14 +0000
References: <20261130101700.1715598-1-magnusleatti@kernelriot.com>
In-Reply-To: <20261130101700.1715598-1-magnusleatti@kernelriot.com>
To: Magnus Leatti <magnusleatti@kernelriot.com>
Cc: me@ziyao.cc, maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 saikrishnag@marvell.com, g.nespolino@gmail.com, netdev@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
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
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 30 Nov 2026 07:16:58 -0300 you wrote:
> YT6801 accepts "ethtool -s eth0 wol g" today, but ignores magic packets.
> This series makes S5 Wake-on-LAN work. My patches here touches only the
> glue.
> 
> v1 called stmmac_suspend() from .shutdown and Yao rejected that [1].
> This is the design proposed by Yao, remove the device at shutdown, reset
> the chip and let it arm itself.
> 
> [...]

Here is the summary with links:
  - [net-next,v3,1/2] net: stmmac: dwmac-motorcomm: remove the device at shutdown
    https://git.kernel.org/netdev/net-next/c/3f8cb720740a
  - [net-next,v3,2/2] net: stmmac: dwmac-motorcomm: support Wake-on-LAN from S5
    https://git.kernel.org/netdev/net-next/c/4cc65f8c010b

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



