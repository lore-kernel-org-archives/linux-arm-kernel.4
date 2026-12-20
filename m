Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EE52606A332
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 17:10:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u17yahAk;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YKlp+Eic
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=D2W6wEWlDgimtzznoPlfAFqcj8WoPrTdPHrX2wxxHtM=; b=u17yahAkcLb5Ik
	tJCI2JqFd1/+vcJBtZCuj50OhDFNiYgcoWoCyvTy0RUy9RUVnSFdUOq+fer3MxiFFZWGkhD/R7qdN
	/ZTCOfHBZ/Ss+8jsfSPohw6GKIwQgt08mJ61qy3C6hX5MqF3201jU8W5Tr4yLUmYLZl8eTGiq8VHV
	vUAG0bi4StMLMX8iVX9olMzPJlVX2bhEafulKXKiZgDn0eGUz6hZBO2HK2LIA9dgCRm11RV3W8OUd
	s4Eq1gyBeMhvYz4D4F3gj/rXJLk+3AILo0wQuCSUwe748vilXrAlM3WGR0Cm3hGI/pnoLLYyk/TJE
	PJYF7du3zKULNoDnXmBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfKQE-00000006aS1-20c3;
	Sun, 20 Dec 2026 17:10:10 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfKQC-00000006aRk-3sD9
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 17:10:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0B9A861196;
	Sun, 20 Dec 2026 17:10:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6F201F000DA;
	Sun, 20 Dec 2026 17:10:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797786607;
	bh=D2W6wEWlDgimtzznoPlfAFqcj8WoPrTdPHrX2wxxHtM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=YKlp+Eic8cv13GEv9tHCEj4feKqIYqmpYY9FgQeZgjp5hQxsnc9HOpt3EhJyEmPJ3
	 JTbHUd9+S6JODjM0+94ikfDA+mqkCCkEP0wdUCZBsJfqsekRWCMu1/H2l9ryftIbJd
	 MyPrbs9p+Jxy4lqrw12QgqB6JybRjZk3WJhFe6sNsFKFOETqNc1U1ouQJ4Bjj6iRWZ
	 8X+mD/O0+zgb+pQScj8YnM1f2AcjLDpKSHL+aNtEnWdr1+/fG97gGKr+apNYhQ0p2S
	 IJHtaq8VPeqbPIrv5D4mVbZ/Ipu4z9lZmo8vdg9AfcnruyS8gg7jm1QtV5vEYW+B6T
	 0tZrNP2VMEr+w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACC033AA9434;
	Sun, 20 Dec 2026 17:10:07 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net-next v2 0/3] net: stmmac: xgmac: deliver external
 timestamp events
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179778660651.2867260.3312369318210403894.git-patchwork-notify@kernel.org>
Date: Sun, 20 Dec 2026 17:10:06 +0000
References: <cover.1797505982.git.jjc@jclark.com>
In-Reply-To: <cover.1797505982.git.jjc@jclark.com>
To: James Clark <jjc@jclark.com>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 richardcochran@gmail.com, zxyan0222@gmail.com,
 muhammad.nazim.amirul.nazle.asmade@altera.com, rohan.g.thomas@altera.com,
 netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org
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
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This series was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Thu, 17 Dec 2026 18:14:52 +0700 you wrote:
> On an XGMAC core, external timestamp events are not delivered after
> being enabled with the PTP_EXTTS_REQUEST ioctl. There are two causes.
> The interrupt handler reads the timestamp status register at the GMAC4
> address, and the timestamp interrupt is never enabled. Patch 1 fixes
> the first, and patch 3 fixes the second.
> 
> But a local Sashiko review of the fix for the second revealed a further
> problem, which was confirmed by testing. With patches 1 and 3 alone,
> with ptp4l transmitting and an external timestamping channel enabled,
> the XGMAC timestamp interrupt fired continuously, a CPU stalled for
> about 20 seconds, and the TX watchdog reset the adapter. This is
> because a TX timestamp waiting in the MAC holds the interrupt asserted
> until it is read. So patch 2 makes the interrupt handler collect TX
> timestamps and hold them for the TX path.
> 
> [...]

Here is the summary with links:
  - [net-next,v2,1/3] net: stmmac: xgmac: read the timestamp status register at the XGMAC address
    https://git.kernel.org/netdev/net-next/c/a291cd00a5aa
  - [net-next,v2,2/3] net: stmmac: xgmac: collect TX timestamps in the timestamp interrupt handler
    https://git.kernel.org/netdev/net-next/c/dba080d5164b
  - [net-next,v2,3/3] net: stmmac: xgmac: enable the timestamp interrupt for external timestamps
    https://git.kernel.org/netdev/net-next/c/e443faf58315

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



