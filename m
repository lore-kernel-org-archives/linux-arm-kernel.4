Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2B4F606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 22:40:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1sT5vc3/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kY43UiZh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tMKkw+fmxpMxW/CEgvYiFgIlbhcA2/GLaZJuamhwiE8=; b=1sT5vc3/AufU/u
	dpVB9/gb41mRyj343tvHEqy5WPKcKiaZ/rApr319O7FWXAFTCfC95K2M0k0BiCFnXxNuAgUMMNBeP
	RmTersk7yS8x0FAAdN6+td1jWD1H8j6k5203qkP7y14hj2gkoJgRJ+qPmJcXtzpUAn7ArAuUw44Gz
	G0ZGpk8yuK6sfBXiwjlKGiEdjvMw4Xg2DPWlA2a4Lpe4pMJ1oTyiSznlnLEHKYwvJGRK6S+bqubGs
	uwUidieFiMnwgoCAtaXrXqGFEjtesdEZVikB7Tv9SU5vgEQ82wpdy0l85yeiMVUqvrt85lMW985Hj
	+0DIUCx8YTP62iwLsQ0g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc9Hq-00000002744-25dU;
	Fri, 11 Dec 2026 22:40:22 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc9Hi-0000000270S-1NmS
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 22:40:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 76AB260F90;
	Fri, 11 Dec 2026 22:40:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28A3D1F01563;
	Fri, 11 Dec 2026 22:40:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797028813;
	bh=tMKkw+fmxpMxW/CEgvYiFgIlbhcA2/GLaZJuamhwiE8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=kY43UiZhHLIvjZQs4Vfto3Fc5DjY5KUzzSb9RqdvykWmFuJPX9myK3D0G0GYv9mGg
	 Y4ZLuHq8JrhkFmzyyFgRxBEZj0EGeHwgxHhG8oHX+IDee/YcMkFwCi+jBZFR7HUKf7
	 hMAZhewl6DlMt8iXhkiYakX1adrX2U2Xss3TpbYRgsVLWveqQzw/I9Hfp1jtF2xIRl
	 aOnERw6uKU/BUg9dlzEKBM/i/dJL5plgxwT5da4U9mXxV6VHFU/xawkBpQEqF6Psbe
	 KH7rtqJuX/a62x1VTlmQbl1I45qnudJzg5/gcbMrO42SXdRjXKHBNwlMtcFVlbK7ih
	 fsmLw20Agn1tQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CABB3808236;
	Fri, 11 Dec 2026 22:40:13 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net] net: stmmac: update dev->mtu before reopening
 interface
 on MTU change
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179702881164.989612.13038147935477312391.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 22:40:11 +0000
References: <20261208145747.2358314-1-wens@kernel.org>
In-Reply-To: <20261208145747.2358314-1-wens@kernel.org>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 ansuelsmth@gmail.com, aiyengar1990@gmail.com, james.hilliard1@gmail.com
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
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue,  8 Dec 2026 22:57:47 +0800 you wrote:
> When changing the MTU on a running interface, stmmac_change_mtu() tears
> down and reopens the device via __stmmac_open() before updating dev->mtu.
> __stmmac_open() calls stmmac_core_init() (e.g. dwmac1000_core_init()),
> which inspects dev->mtu to program MAC jumbo frame control bits such as
> GMAC_CONTROL_2K and GMAC_CONTROL_JE. Because dev->mtu still holds the old
> value at that point, jumbo frame bits are not updated until the interface
> is bounced down and up again.
> 
> [...]

Here is the summary with links:
  - [net] net: stmmac: update dev->mtu before reopening interface on MTU change
    https://git.kernel.org/netdev/net-next/c/82560a7ce5dd

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



