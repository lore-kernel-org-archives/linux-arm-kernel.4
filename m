Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99928606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 16:41:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bT7o+enV;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KawzztMi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=U3dtjwZ/Ne4t+IlWaFHq35kJAc+73fnkl3aLZaj7xh4=; b=bT7o+enVQEYUBI
	AL1o+cHOVSAmVvXNJlfgIw2qGj+i0hU48W3fqIq1v8Dpj1SiQVulKWJzk/WxJJX1V8CjdHqmbip8N
	/+YbULqnGRXTcvQ5KdlhtoLEDQ2ZgVzu2ua7oxBiouwwNvILmSegM79rAfFv4BHv6I0i0y8qMCVew
	PxiYFshaa8/2f4s2R1GFTt+KY/XVBmvohqDxlewJkJ5IHwiZqx3cEi2Ns7Oeuo2INtqRLGbNtbDVk
	vun7Xp7Pq/ZTjjspmm4yWkwChlVAIkuXmrVgnpRBWxCfJnq4FYnvUAllOvfK0xafOzUrxnNX6I8hg
	Jl0apn12gVmifB6729vA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xexUq-000000058zY-10V7;
	Sat, 19 Dec 2026 16:41:24 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xexUB-000000058ov-1CnO
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 16:40:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6EB2561535;
	Sat, 19 Dec 2026 16:40:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E3CC1F000D9;
	Sat, 19 Dec 2026 16:40:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797698442;
	bh=U3dtjwZ/Ne4t+IlWaFHq35kJAc+73fnkl3aLZaj7xh4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=KawzztMiHJmNOlU7+uN6NYx4k9vkgNLnlUvMOLCBvduU7Tn9rPkXBOUvtnQ83/ai7
	 9zlxVbeMCtbBtdkhRl3QmgH4bbJpi1wN400CcQGXqoCh/IFem9dK4GqajnNKQwpzX7
	 87gEggWDaxON/EuRAztHZr1BLYg8LRX5vsa/Te46JLFoM7o9jIU3K6wELJTy8Pxqa7
	 5GoTXl2x/yFFVFtbyeY/Q2tCcLxPA2TVl5Qk0xbeV0LISzpuO6hjUqTlNqr4ZTElu9
	 kfFCaZmd8C1qKE+V47ppLuPHnzPGfAs3yMW+0sGbwdjPcBmpTSQwdL+HzJf8RpBfVy
	 pLMoZbUi8PV0A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32B7D39D0C2D;
	Sat, 19 Dec 2026 16:40:42 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net-next v2] net: stmmac: dwmac-tegra: Disable clocks if
 reset deassert fails in resume
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179769844082.2390732.14397345451896724160.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 16:40:40 +0000
References: <20261211-dwmac-tegra-v2-1-ae1957265cf6@gmail.com>
In-Reply-To: <20261211-dwmac-tegra-v2-1-ae1957265cf6@gmail.com>
To: Suyuan Wang <shyckless@gmail.com>
Cc: jonathanh@nvidia.com, davem@davemloft.net, kuba@kernel.org,
 p.zabel@pengutronix.de, maxime.chevallier@bootlin.com, pabeni@redhat.com,
 edumazet@kernel.org, mcoquelin.stm32@gmail.com, thierry.reding@kernel.org,
 alexandre.torgue@foss.st.com, andrew+netdev@lunn.ch,
 linux-arm-kernel@lists.infradead.org, james.hilliard1@gmail.com,
 linux-stm32@st-md-mailman.stormreply.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-tegra@vger.kernel.org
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri, 11 Dec 2026 13:18:49 +0000 you wrote:
> From: Suyuan Wang <stevewong@hust.edu.cn>
> 
> tegra_mgbe_resume() enables the MGBE clocks first and then deasserts
> the MAC reset. If reset_control_deassert() fails, the function returns
> without disabling the clocks again:
> 
> 	err = reset_control_deassert(mgbe->rst_mac);
> 	if (err < 0)
> 		return err;
> 
> [...]

Here is the summary with links:
  - [net-next,v2] net: stmmac: dwmac-tegra: Disable clocks if reset deassert fails in resume
    https://git.kernel.org/netdev/net-next/c/52d2d38366a7

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



