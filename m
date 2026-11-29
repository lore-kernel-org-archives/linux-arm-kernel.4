Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3405606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 17:40:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ckMLcWEI;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XyVIv1BV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CgLdydDS4he//JrCUn1vKQsgcKXOlK7VVcrbIr+yzs8=; b=ckMLcWEIRtUmTc
	0sBDWXNNc7cDQ6yOFQKlCcVPxKj0yL2gy1subg+NWhYQ9AdE9FZLUE1OYftE1GrW/YURIyckWuPD7
	vrp9VR1YJdlXzjLa5IFIy8ExtrwKTQFdx3mRG2QJriLoOifNEpfZLF64KqO3hDIpe5JaJtwpoD9vU
	xFAXZXhDGC5m9c9jDjthpFzf0f3CA2ABMEleVEXs186UBGFKQw7INGky1oXIL9pVsKIpD/7asDkR3
	msj0arZRDpfWrXyx8YC1pLiLIJ4NJqqNgsPiGimf24nneobxh74kwcnzjCtueyIuVopWZBZM6TB+g
	5IO8xh8HqbZ3xoDWYMVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXiso-00000002JdF-2vpg;
	Sun, 29 Nov 2026 17:40:14 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXisn-00000002Jd3-1NNQ;
	Sun, 29 Nov 2026 17:40:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B4E4661812;
	Sun, 29 Nov 2026 17:40:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B7941F00933;
	Sun, 29 Nov 2026 17:40:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795974012;
	bh=CgLdydDS4he//JrCUn1vKQsgcKXOlK7VVcrbIr+yzs8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=XyVIv1BVnMoIxiYpOBWwWuFr27LxWMw1QEcNdQaD0ylpWP3M2eswNRT/kkV8UPUNl
	 pIDzpTQWxCR0VYqO//Uw3rODkRoEaC/R8D4Hay3b83qlF2hvVFV4mFRl5bSbcrcPeg
	 PgE1uS5egOXnvjQnB/GxHmjDMYMstRkY6KWdRDf0ksXsbTP+6VmgeaHwFbFjWLcJiN
	 Q3ueTZqel2SJnwe970Aedw/Gkc9FN+k35DPaFNMD9hgrDQluvSa8VnNyzNe7cLOHLp
	 JeDIEbd12I5xXynBFCZjx0mMrB36meGjnN1Hv5t9uofOnkWn7ZezaX4AcCeQjSwFCD
	 EqJRaGH6Nxk9w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 71853392B1FE;
	Sun, 29 Nov 2026 17:40:12 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net-next v5 0/2] net: stmmac: Add RK3572 support
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179597401099.2373400.6081340083448116083.git-patchwork-notify@kernel.org>
Date: Sun, 29 Nov 2026 17:40:10 +0000
References: <20261123-add-board-ok3572-c-net-v5-0-8ec9012b578f@qq.com>
In-Reply-To: <20261123-add-board-ok3572-c-net-v5-0-8ec9012b578f@qq.com>
To: Cunhao Lu <1579567540@qq.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, heiko@sntech.de, david.wu@rock-chips.com,
 alexandre.torgue@foss.st.com, peppe.cavallaro@st.com, joabreu@synopsys.com,
 maxime.chevallier@bootlin.com, mcoquelin.stm32@gmail.com,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 andrew@lunn.ch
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 23 Nov 2026 11:07:26 +0800 you wrote:
> This is one of the subsystem submissions for RK3572 support.
> 
> This series adds the RK3572 GMAC bindings and support for both Ethernet
> controllers in the Rockchip stmmac glue driver. It provides RGMII and
> RMII mode and clock control, with MAC RGMII delays disabled.
> 
> The RK3572 SoC has eight CPU cores: two Cortex-A73 cores and six
> Cortex-A53 cores. It also integrates an Arm Mali-G310V2 MC1 GPU.
> The OK3572-C board provides two Gigabit Ethernet ports, three USB3 Type-A
> ports, a Type-C dual-role port, eMMC, microSD, and UART.
> 
> [...]

Here is the summary with links:
  - [net-next,v5,1/2] dt-bindings: net: rockchip-dwmac: Add RK3572
    https://git.kernel.org/netdev/net-next/c/1c901175bc48
  - [net-next,v5,2/2] net: stmmac: dwmac-rk: Add RK3572 support
    https://git.kernel.org/netdev/net-next/c/026158755435

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



