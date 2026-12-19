Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2D93606A333
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 22:40:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Uh5h9Ven;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IEX2YXOV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5TKrpxHSeLI1FU9fQSi6jqkMhdNrQhPG/RZPjektzQ8=; b=Uh5h9Ven8Pd4mK
	qt2DEG6zvD9zgDOrLqmmPjg+yefF1NlCdGwtOSqiQFL0XUFsPpRUQHs7uKhjtYWET8fstBb9G7AQc
	kFS5tOakcuUepsxvW1tXeIENSsn0zvbCeB81MioY5idWqXKe+uSwS2nv9qLcNqdtuGXtiIi+wfWw0
	3QeBuFq3gtTBWDzdpNEiRzxwlMPvKGzdp8Csmf+UQnU1teG6fyBlufLi86jzNhOg2h1SwOuE5wufY
	MPxD9p5GN2pQyXRN1IDjtGQ5J+ZnQqSlk9SjvkapAhAaR6sVwxmGmDhYZZv1ZNObMadgwu/iwXRaY
	JjQGbO+2oBPUSbCgvhLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf368-00000005O0U-3ZLA;
	Sat, 19 Dec 2026 22:40:16 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf366-00000005O0N-3MZw
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 22:40:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C666A600B1;
	Sat, 19 Dec 2026 22:40:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A9A11F000D9;
	Sat, 19 Dec 2026 22:40:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797720013;
	bh=5TKrpxHSeLI1FU9fQSi6jqkMhdNrQhPG/RZPjektzQ8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=IEX2YXOVhmycRGopx4sRDXivwhLycw5ZVtxfmBM5pViSImujzPkxcok9ht2fc7U00
	 /4j65KeQxhm7dtb6FhGWiMvzB4NKiCfAYimGCkHLEKlJWUg7/PDt5x3tnmfTpTuMJp
	 mpHdK+3G1ztj2Z0OLLp6PmacRRtHIh+jLadFfW2/o4GGemXBFutKAI2kVlboAhcIDE
	 vqCgDGPBEDl04a+Ll/RrBs8mToYCLkoCUAmhaJRTQwneIGdyhRsNQaVKXiVgoaemsJ
	 r6sX85EilN+xYZr2FSxCZWDDRi0xs3wumi4r6J8kX63C2xVFlc+stHbFeVgy3b7wMX
	 CQeRZcHJ/adJQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FB3B39D237B;
	Sat, 19 Dec 2026 22:40:13 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net-next v3 0/3] net: stmmac: preliminary RXC gating fixes
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179772001200.2503627.4323425345801176872.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 22:40:12 +0000
References: <20261215-stmmac-rxc-clock-fix-p0-v3-0-1abd8c0394ad@oss.qualcomm.com>
In-Reply-To: <20261215-stmmac-rxc-clock-fix-p0-v3-0-1abd8c0394ad@oss.qualcomm.com>
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, wens@kernel.org,
 jernej.skrabec@gmail.com, samuel@sholland.org, mcoquelin.stm32@gmail.com,
 alexandre.torgue@foss.st.com, linux@armlinux.org.uk, netdev@vger.kernel.org,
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue, 15 Dec 2026 11:46:00 +0100 you wrote:
> This is a preliminary series to fix MAC/DMA registers configuration
> while RXC clock is gated. Please note EST and PTP configurations
> are not fixed yet.
> 
> ---
> Changes in v3:
> - Fix possible race between stmmac_suspend() and
>   stmmac_set_rx_mode_async()
> - Rely on stmmac_set_rx_mode() in stmmac selftests
> - Move selftest changes in a dedicated patch
> - Link to v2: https://lore.kernel.org/netdev/20261210-stmmac-rxc-clock-fix-p0-v2-0-eded2a70d723@oss.qualcomm.com/
> 
> [...]

Here is the summary with links:
  - [net-next,v3,1/3] net: stmmac: implement ndo_set_rx_mode_async callback
    https://git.kernel.org/netdev/net-next/c/c8d543d9c844
  - [net-next,v3,2/3] net: stmmac: selftests: program the RX filter synchronously
    https://git.kernel.org/netdev/net-next/c/71683ce84c3e
  - [net-next,v3,3/3] net: stmmac: keep RXC running while accessing VLAN registers
    https://git.kernel.org/netdev/net-next/c/d9033222bd50

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



