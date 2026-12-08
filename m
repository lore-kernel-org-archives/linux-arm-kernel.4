Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24FA8606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 09:50:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rdKAHIxh;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aBR7Wj5Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4N5AkSjtAPRkuwQskkYlbzaaJM+4xaL8L0cz1gjGoH4=; b=rdKAHIxhm0jA+5
	fSRSZKWM48/48nr3vXbICaIBndtzOArDU7Fq3AZBF0XGkGFHUs72j2jjvDicmR1xOH9cX3xRq+PHF
	euexoPgywcpcfjGnUf0Q9W9G8o7z3pFKcJgocLuNS4QtjYitC31WxRhoFxVeJz15niSIhazAQTwWd
	voeHzWfjMFNXz/sQutuMwCyvCAmpqkGFRjMaLlSaVEuRbPWx9CKhWBs/k2F9MIhFEOekNqpvbI+oj
	Cjgkt8oh+XRXermkBl9SJn1hzdau/lHEwQ9qKyv+mySXcdAHzNh9jirwD/E3HPP1liIRji/oeqbqr
	xZiSxaRJQ+Q9E5Dtq9Jg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarpo-00000008fTl-47p9;
	Tue, 08 Dec 2026 09:50:08 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarpn-00000008fSv-0EKP
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 09:50:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 34047618B0;
	Tue,  8 Dec 2026 09:50:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCCDA1F00A06;
	Tue,  8 Dec 2026 09:50:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796723405;
	bh=4N5AkSjtAPRkuwQskkYlbzaaJM+4xaL8L0cz1gjGoH4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=aBR7Wj5ZR54BTXVtBTHZHzglnc7K4cRDQwXytN7t0c9I59MgXv2MpfRjbJM79KFkD
	 Bc/3mzxVBgfnYdq35uDipbmc8kHNseClDdbAo0HVWHGhQ0b6XeRRXPE+Y+W5f0qMO5
	 LTXKA8JOnJM1mbeEUJvtFGt91oNCqH/0KULiUSgm0Sx3fQBXv+R385oXOMXgzRIFHt
	 y6HVV8b7CKuZNgiYawWSYzg0mAWQhpO+3DDYFgkiYeG+2CsUurITzaA5O8EGDDuhXb
	 wPqa43BSCINBL/kzoWe3ku3qhv1ctNiwH4IEqWvg+Kt6OSHE8CUAq91DJD1kEwWicp
	 Y/mzyCjBe45mg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3BCB3924FC7;
	Tue,  8 Dec 2026 09:50:05 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net] net: stmmac: hold the MDIO bus lock during the MAC
 soft
 reset
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179672340466.604023.4666494783867128408.git-patchwork-notify@kernel.org>
Date: Tue, 08 Dec 2026 09:50:04 +0000
References: <20261202170439.2911343-1-setairidis@gmail.com>
In-Reply-To: <20261202170439.2911343-1-setairidis@gmail.com>
To: Savvas Etairidis <setairidis@gmail.com>
Cc: netdev@vger.kernel.org, maxime.chevallier@bootlin.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, mcoquelin.stm32@gmail.com,
 alexandre.torgue@foss.st.com, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, saet@hms.se, andpr@hms.se, besc@hms.se,
 miet@hms.se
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
by Paolo Abeni <pabeni@redhat.com>:

On Wed,  2 Dec 2026 18:04:39 +0100 you wrote:
> From: Savvas Etairidis <saet@hms.se>
> 
> The MAC soft reset in stmmac_init_dma_engine() stops the MDIO master.
> If an MDIO transaction is in flight at that moment, it is cut off in
> the middle of a frame. On a Realtek switch managed over MDIO (SMI),
> this was seen to store a value in the wrong register (0x00bb written to
> 0x08a2) or leave the switch not answering.
> 
> [...]

Here is the summary with links:
  - [net] net: stmmac: hold the MDIO bus lock during the MAC soft reset
    https://git.kernel.org/netdev/net-next/c/05827910a899

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



