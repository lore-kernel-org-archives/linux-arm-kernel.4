Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C3D6606A6A3
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 19:30:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SmPvZQOC;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EffpxNz+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7JlgFiONiGLqIys46BhmLDXGyKzGossDfy7NiLDtibo=; b=SmPvZQOCBXLum1
	2otrHjjo/dQ3Ce/mw9NPt1k7od7w20qMf75uea5jRzGrB66uIr6H66C7G7TfUbaERNGvm4RDioYpt
	I2dQkrXZt3CPO7zz0yeCT/wGHzEhnMEWPLas9YMqC7w0xRx3F2b5qTqj70VXwQZ7LVAMkT8By9rnY
	Uz6ayr5YCuhT09w6yqjhrj18sZ9oyrtA4eHkvfq/mAEcOc6CeYZ/BI2HWv+ILFxXDJYj4hvpk5RTP
	xKIewkFjyzNq/ybXZQ1UcwEFgIVRpVzozRY50KdVRBwIFmK1+IHrVLgaoAK1jM+ZuUxlQvLRH/LKh
	UEZJAdpO1Y43dPJMvLUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjLqt-00000000SZG-3w1f;
	Thu, 31 Dec 2026 19:30:19 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjLqs-00000000SZ3-221K
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 19:30:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DB37B43B8F;
	Thu, 31 Dec 2026 19:30:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC4041F000D3;
	Thu, 31 Dec 2026 19:30:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798745417;
	bh=7JlgFiONiGLqIys46BhmLDXGyKzGossDfy7NiLDtibo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=EffpxNz+YDCw6k5fhNWW0MmkCnFUIGDY5spHm0oNqcotiWX1Ay9ukxJSk/ikfK6O8
	 LqZd4nGoe0TJ0prhC4Dat4RaWRt6A+3La5baxROhA0LjE/SOCVnp72oAD/0BgFRzYh
	 8ljBjA7MdCHhGIHoz5ZNdrBe4vW/jnA+QSYuwjFmqAiHjUoDtu4qQyPshitrTm4h56
	 ptB6kqDoy2YJy61Rz48yAIfMMELGBOUo5WRw1OSPZL8EFMgUYV6lwTu6BGwJogbwpL
	 iNKSKvimEb50d0aNK/3wFG4smYr6pBB10siVJ9G0m+OLLWVWMOuII++YcF0w2h9A14
	 dy+PcWc119GBA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B6C6D380820F;
	Thu, 31 Dec 2026 19:30:17 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net] net: stmmac: xgmac: add missing dma_rmb() after RX
 descriptor OWN check
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179874541628.4157065.5965071878054030299.git-patchwork-notify@kernel.org>
Date: Thu, 31 Dec 2026 19:30:16 +0000
References: <20261225-stmmac-fix-dma-own-v1-1-d09d20abf9f2@oss.qualcomm.com>
In-Reply-To: <20261225-stmmac-fix-dma-own-v1-1-d09d20abf9f2@oss.qualcomm.com>
To: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 Jose.Abreu@synopsys.com, muhammad.nazim.amirul.nazle.asmade@altera.com,
 rohan.g.thomas@altera.com, jacob.e.keller@intel.com, netdev@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, hongmei.xu@oss.qualcomm.com,
 sagar.cheluvegowda@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
 abhishek.chauhan@oss.qualcomm.com, stable@vger.kernel.org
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Fri, 25 Dec 2026 16:59:22 +0800 you wrote:
> dwxgmac2_get_rx_status() checks the OWN bit in RDES3 with no dma_rmb()
> after it, and since commit 903db046d557 ("net: stmmac: xgmac: report
> L3/L4 filter match count in ethtool stats") it also reads RDES2 before
> the check. stmmac_rx() and stmmac_rx_zc() then read more words of the
> descriptor, such as RDES1 and RDES2, and the packet data in the RX
> buffer, without a dma_rmb() in between. Documentation/memory-barriers.txt
> says "do not read data until we own descriptor", so these reads can
> return stale data.
> 
> [...]

Here is the summary with links:
  - [net] net: stmmac: xgmac: add missing dma_rmb() after RX descriptor OWN check
    https://git.kernel.org/netdev/net/c/3742f6f18e9a

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



