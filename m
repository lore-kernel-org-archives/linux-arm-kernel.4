Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C60C4606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 17:20:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BLfNUGA5;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XpMKp/LV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yLOlBoMwJgwvIJB0e3+UkvCYuvch985zy9au+UZUDP8=; b=BLfNUGA5vSqCoE
	EQhY79wlPLWmZ1bYPNBa2YDvMAB+/iZDE149YX5TpNyTmMdh1v7wfA6QczBRWNAgTWidcQLBVXVon
	fe2ky1wm/adCYu1JHxdZT5V7VweZ76yn/nrShb3ihVwcFjxauvq7O9Ct6RbxUz02Ru9zWLavd6xF6
	iLwJ0Klbo7k1H2jzgZHnvbZsuwAX1YoBwnGv57JNexdAQPrBGoJTxrA9YxDxwX8mqQWmOWIQH8g9v
	br5leNea099wKXZ7MEs8mAfFvtrdqmQldSl0UEcKdrzxqq7jcsf9cIMvz9xLDj+5vUN+4GgmiwYxl
	rzZBxVJahcQ2B90/B8xg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xixLR-0000000671C-36yK;
	Wed, 30 Dec 2026 17:20:13 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xixLQ-00000006713-3LDv
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 17:20:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A540E41F46;
	Wed, 30 Dec 2026 17:20:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 856D01F00939;
	Wed, 30 Dec 2026 17:20:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798651211;
	bh=yLOlBoMwJgwvIJB0e3+UkvCYuvch985zy9au+UZUDP8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=XpMKp/LVm5kfxfdVcF8v988u5qtKJUGJXW5HelcTF05Rlr8lbVKYjWx8b911VuUZ3
	 WLJX1U8UORbltAlRMC/LaPj2USDmaaB/KHD/b10NLSoBqjYxxDIkOEfVja/3+28IxV
	 kCRndrd9miWZSvcS9roEiq3i4+5aj/Rbs2AqRgOCYAZ7kPwaF2Wf669vU/MBhMDdUT
	 JU+ENUBPQhYjQHz/aurUExAQyWuE49izDJYIQyKvA/rlf5wWbk4f0CFSsMaWVm/Mb2
	 XonTGzYj+M01em8b59UPgJXMmEgrQNx7n/hE9qzF09FX9BKAxPsSjVL/gPv5BYpxBa
	 faTiK6f7eOJ0w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 79DAB380820F;
	Wed, 30 Dec 2026 17:20:11 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net v2 0/4] net: stmmac: Fix DMA threshold mode and TX
 underflow handling
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179865121002.3595695.7502058988697670704.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 17:20:10 +0000
References: <20261223170835.89622-1-wens@kernel.org>
In-Reply-To: <20261223170835.89622-1-wens@kernel.org>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, jernej@kernel.org, samuel@sholland.org,
 andre.przywara@arm.com, linux-sunxi@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, clabbe.montjoie@gmail.com,
 aiyengar1990@gmail.com, james.hilliard1@gmail.com, nb@tipi-net.de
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

This series was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Thu, 24 Dec 2026 01:08:30 +0800 you wrote:
> Hi,
> 
> This v2 series fixes four DMA threshold-mode and TX underflow handling
> bugs in stmmac and dwmac-sun8i found while developing and testing jumbo
> frame and cut-through / threshold DMA support.
> 
> Per Maxime's review on v1, Patches 5-6 (the irq_ctrl_lock -> reg_lock
> rename, dwmac-sun8i DMA control serialization, and dwmac-sun8i TX
> underflow threshold bumping, which depends on the serialization) have
> been moved out to a separate net-next series with the lock rename split
> into its own patch.
> 
> [...]

Here is the summary with links:
  - [net,v2,1/4] net: stmmac: Disable TX checksum offload in forced threshold DMA mode
    https://git.kernel.org/netdev/net/c/e9d14a8117cb
  - [net,v2,2/4] net: stmmac: dwmac-sun8i: Fix the RX_TH threshold encoding
    https://git.kernel.org/netdev/net/c/573e009ca5f5
  - [net,v2,3/4] net: stmmac: dwmac-sun8i: Fix DMA RX/TX threshold comparisons
    https://git.kernel.org/netdev/net/c/172507adfb5c
  - [net,v2,4/4] net: stmmac: Resume TX DMA after underflow in stmmac_bump_dma_threshold()
    (no matching commit)

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



