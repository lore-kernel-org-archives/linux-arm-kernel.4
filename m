Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ECCF606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 00:00:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2quCqW3q;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PdV0bYeA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VncLX8vQrrUWohlwl3OQwdj/v407ei+zs1GV4hwVZU8=; b=2quCqW3qmqzG9g
	S0biM81Tyts2VRdKt5Z9oj5u1Hs+D9nDTKvK0d2SclF4xE60mbEHJxS1pIavxZQCWGopNTCe5zBnh
	5pMDu37c+qFp7G7qCam59SYlbzgCId5ulsjD0H2jnnq1LQeFrLBbVlgfAr0hssbn8cOb/rQCKwTrz
	TlG5voU1TENWxee/GFV5vHn3gGnm1o1ibZZ+Mkk7D4szNqzQs1rfJYfbUXkBrCduaPUk11cIxsOuj
	wjuNFL5MCDD0YlggNXB4iwOCFttmlE8VX6N/B1PoctlYeNdrcTDaHUfcwMaQSqpEbD59uKKx4fDgE
	LVlY2UvCDLSS9uYS3sAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhbgJ-00000000Lol-089E;
	Sun, 27 Dec 2026 00:00:11 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhbgH-00000000Lod-18zX
	for linux-arm-kernel@lists.infradead.org;
	Sun, 27 Dec 2026 00:00:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3DFAA41AFF;
	Sun, 27 Dec 2026 00:00:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 130061F000D9;
	Sun, 27 Dec 2026 00:00:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798329608;
	bh=VncLX8vQrrUWohlwl3OQwdj/v407ei+zs1GV4hwVZU8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=PdV0bYeAIYh0jdcThrU69U7X/epTZfjNOi3rKimtrGJwodh8/VFNWDfczJcbsmOiW
	 SUe8ipWZ/y2MhybMR+oCqlUwg63XS87/AlXi4CoewgA7PFoHZHMxME/86tVo3zr+fT
	 WLaUSrW8HlwjzfDVkFevekcYqQTfz9/tr2Z2j75cv4uvM5FWJXIzCDGQ7Te7+mgr5V
	 65rXFQN4h7ObTDkPu/zQlfC88VmqGT5agkstQ6viVXmVlJwM66I4ui09VMoViXlEzy
	 /JcDzqcQoXfmCk3tr8A+yLk/yJoMYzJdTJ4P67DPbgyj2u0x6S7PwQtY5JGqIMh+kP
	 zJLW3mBekJIZg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id F3CFC392653D;
	Sun, 27 Dec 2026 00:00:07 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net v3 0/2] net: stmmac: Fix normal descriptor and 8 KiB
 DMA
 buffer sizes
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179832960654.1083781.15460722936201967661.git-patchwork-notify@kernel.org>
Date: Sun, 27 Dec 2026 00:00:06 +0000
References: <20261221184837.3003136-1-wens@kernel.org>
In-Reply-To: <20261221184837.3003136-1-wens@kernel.org>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 aiyengar1990@gmail.com, david.laight.linux@gmail.com,
 james.hilliard1@gmail.com, lorenzo.bianconi@oss.qualcomm.com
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

This series was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Tue, 22 Dec 2026 02:48:32 +0800 you wrote:
> Hi,
> 
> This is v3 of the two standalone fixes ensuring stmmac RX DMA buffer
> sizes fit within their descriptor bitfields and satisfy the 4/8/16-byte
> DMA bus-width alignment requirement across all DWMAC cores.
> 
> Patch 1 leaves BUF_SIZE_2KiB (2048) untouched so enhanced-descriptor,
> GMAC4, and XGMAC cores are unaffected, defines a new macro for the
> 16-byte-aligned 11-bit RX buffer size limit (2032 bytes) used in
> stmmac_setup_dma_desc() (without calling stmmac_set_bfsize()) and
> ndesc_init_rx_desc(), removes the broken RBS2 programming in
> ndesc_rx_set_on_ring(), and replaces BUF_SIZE_2KiB - 1 with
> FIELD_MAX(TDES1_BUFFER1_SIZE_MASK) (2047) in
> norm_set_tx_desc_len_on_ring().
> 
> [...]

Here is the summary with links:
  - [net,v3,1/2] net: stmmac: Explicitly limit normal descriptor buffer sizes
    https://git.kernel.org/netdev/net/c/71da2bd997c1
  - [net,v3,2/2] net: stmmac: Align BUF_SIZE_8KiB to 16 bytes within 13-bit descriptor field
    https://git.kernel.org/netdev/net/c/3d9d0f41cbc3

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



