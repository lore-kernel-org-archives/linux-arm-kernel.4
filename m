Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83E84606A334
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 03:20:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zKW+YmfY;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ATEJKoKn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZreI957np7BKYUWnj5II1ZYJosfn+nWFkHgEEJ7LDv8=; b=zKW+YmfY9TxTF+
	VDGvYwaoNeRBwu8AnxZz+CBdJl/wqcORSqLABq2AcWboS+SbY4zHSkOABZw59dH0PAhmgiEvUegnc
	qk3txxkt2Ar6h/fwN1zQtOd2Wj5CIKLWIkMdhGjcF5hNBrevdA+U15B49QLKAkcgG16R5i9f5NDtb
	eH3QtdEwaLPxc09BZNpR7lxudfcNEIxXBSrKL8sANBtaIIwM+YzRQhgih/K2YIhm48d/HVSUiBx+Z
	VyBwCYRf9Ouk/QiKYnYfMyycphtrwtQ/dR7uZWKUiQrNWeH3gydqJxRmH/rSVChd3DVdRdK5lc5d1
	QHKJ/xtkr2aydpwrQPFg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xalkR-000000084Xf-2BH4;
	Tue, 08 Dec 2026 03:20:11 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xalkP-000000084XR-3dly
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 03:20:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EEC4C6149B;
	Tue,  8 Dec 2026 03:20:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2A491F0092B;
	Tue,  8 Dec 2026 03:20:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796700008;
	bh=ZreI957np7BKYUWnj5II1ZYJosfn+nWFkHgEEJ7LDv8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ATEJKoKnKGp17VNfaM1faKFri+kw1+xXpZgYWLPHrvpsMVOEh0GGtTbiyfJ+aRsE+
	 9CEKiasNVNfoKAqCzD7/CxZHBTJtjeasu4+hPpN+Gst+YEWHsL51bgk479YVEEgfq2
	 DUvepqM3OnRkn8bddniHNQmSg21oz7TIg6ki46XnwbePjeKLrLw40sIgb6sHi6zTkT
	 BjDgJDcO1LgGsrqjvGwPaD2Q0ZeTGBdnTRHEKUuN4QXXUpdGC1zZ1NVjIAjtRKpzcE
	 ONM2usdSSm15XBnmpi0n8NJIhp1mn3Lpupvvu2zkfjuPw8jlOZDRA2J4Ea6TMjRYbj
	 Y0HlPIB692evQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96BFC3924A6D;
	Tue,  8 Dec 2026 03:20:08 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net-next] net: stmmac: dwmac-sun8i: set the RX FIFO flow
 control in the RX mode setup
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179670000714.439357.14711772461701534226.git-patchwork-notify@kernel.org>
Date: Tue, 08 Dec 2026 03:20:07 +0000
References: <20261203073137.958539-1-maxime.chevallier@bootlin.com>
In-Reply-To: <20261203073137.958539-1-maxime.chevallier@bootlin.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: andrew+netdev@lunn.ch, kuba@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, pabeni@redhat.com, horms@kernel.org, willemb@google.com,
 wens@kernel.org, jernej.skrabec@gmail.com, samuel@sholland.org,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 linux@armlinux.org.uk, lorenzo.bianconi@oss.qualcomm.com, nb@tipi-net.de,
 thomas.petazzoni@bootlin.com, alexis.lothore@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu,  3 Dec 2026 08:31:36 +0100 you wrote:
> On dwmac sun8i, the TX pause behaviour is controlled via 2 registers:
> 
>  - TX_FLOW_CTL_EN, to enable/disable TX pause and set a few extra pause
>    params,
> 
>  - EMAC_RX_CTL1, that configures the fifo thresholds to start/stop
>    sending pause frames
> 
> [...]

Here is the summary with links:
  - [net-next] net: stmmac: dwmac-sun8i: set the RX FIFO flow control in the RX mode setup
    https://git.kernel.org/netdev/net-next/c/fa54bbfafb9e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



