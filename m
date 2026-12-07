Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0EA0606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 03:20:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VM0Nay16;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C4eoSPGh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=J1b0DJJrZ6F3oebcHUctStc+mepM7HIp2kDwHtRBB9k=; b=VM0Nay16SGcLIo
	Y8CIJ3A3kvtmXwBzG1rIgvJHfk6DtZlsXnYpTNLdVH9DKLts+QUpoKkSTmxE/AL5sqo6UQwaQoOXh
	knDt9+rkWV3n332gJLfR1ayukVxpQ1Fk9ksALVW46OXc38ZsL3LqRVMqxEB6VkZDpsbbVnPWcOVGM
	5TK7Dq8A8TegMZHYMPK6sJz2BAhFP74AKevXVkIoWJ1BYkxElCJk/QdhJzAfd7EvD81jtQZrmJN7M
	23LbUqu/Jd9wgjIJIfSb00ew55uTcGJc8tGOa6qhn1YzHjNA6OGGBT13a6MlonKsdoAdH9iR8N9aP
	HlCdsksaq2tqBav5oy4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaPGx-00000004WgF-3Hvw;
	Mon, 07 Dec 2026 03:20:15 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaPGw-00000004Wfk-0q4e
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 03:20:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EA94661425;
	Mon,  7 Dec 2026 03:20:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0E4E1F00A07;
	Mon,  7 Dec 2026 03:20:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796613612;
	bh=J1b0DJJrZ6F3oebcHUctStc+mepM7HIp2kDwHtRBB9k=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=C4eoSPGhi7zRB8AY3jTzLyJDlBwvzWk50rDucrP0jMdaIwN/LX+hVtisoPStcNWRV
	 +46mkDpVHdSd0aZnZ5+jKMJugAdjoVA/Qjaju69qepU8vxPuatmiz/HpOHs3jsM7nI
	 SCcEio3T8l3ACcf7XpVKGq9Vbucyz3+u+751ifeqflPWSHT1l64y12GUESNB0jGIFz
	 BQWbj23BoDZZ590+cXKdLXemA+8WoDxjf4qcc9E5jFfEc6P1U9k/Y2P1QkNRQjRWiw
	 G9Ayrg4I1+OYw9q0Yyt5QjfMAHdqXYa2InfJAVyHfHJbhs/nWZ/E3ZOsxPKehhZvv6
	 tnjUF3IC+IlLg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96AEC3808236;
	Mon,  7 Dec 2026 03:20:12 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net-next v2] net: stmmac: dwmac-sun8i: Drop received MAC
 control frames
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179661361115.3364559.341028820660175283.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 03:20:11 +0000
References: <20261128-sun8i-emac-ctl-frames-v2-1-fdfb23123c38@gmail.com>
In-Reply-To: <20261128-sun8i-emac-ctl-frames-v2-1-fdfb23123c38@gmail.com>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, wens@kernel.org,
 jernej.skrabec@gmail.com, samuel@sholland.org, mcoquelin.stm32@gmail.com,
 alexandre.torgue@foss.st.com, clabbe.montjoie@gmail.com,
 netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sat, 28 Nov 2026 17:28:09 +0000 you wrote:
> From: Arun Iyengar <aiyengar1990@gmail.com>
> 
> sun8i_dwmac_set_filter() sets CTL_FRM_FILTER to "receive all control
> frames", so every PAUSE frame reaches the stack and is counted in
> rx_dropped. Leave it at 0, "drop", as the Allwinner BSP does; the MAC
> still obeys PAUSE.
> 
> [...]

Here is the summary with links:
  - [net-next,v2] net: stmmac: dwmac-sun8i: Drop received MAC control frames
    https://git.kernel.org/netdev/net-next/c/77591cd15c22

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



