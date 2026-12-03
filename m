Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C892B60A2605
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 04:40:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eNvlPBd6;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mvpawW0F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=o2OoK70ttK3aiDAtpp283WXg0Yrr2t2kTpT48jG15hg=; b=eNvlPBd6b+9mlz
	mE2M8xRZ3aqsAtGNEv98VckwZ3b5h4iTnXvlSzvn86nJ7jPwFv3ON+AjMFQy+/BY6plKXK19rRy9O
	Leizs0a6Fpq+ZQrZykQWTlwJHEL+0vr9eUqx9RjxZyLXMBLTnbZcKVapsJNl1bWmwiX8fn2yL5gds
	brqD7ub9Mf45Be1P8C87NYFEsXoe6U7+D8M+r+qztn+pCcNWfPAC1IcXxY/8glxLu1jOgm974Fmfy
	alS4mWRfCRm9+roQaFlgemclyHPkQxAd0DGrUTN4OZd0TR9m4KnflKjh6qk0Yot8X+1dn9Zc7erRR
	S44Co75mBXuA9eRVbeWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYyc6-0000000DWsw-45PC;
	Thu, 03 Dec 2026 04:40:11 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYyc6-0000000DWso-1plB
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 04:40:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 89209611EB;
	Thu,  3 Dec 2026 04:40:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C7CA1F000C1;
	Thu,  3 Dec 2026 04:40:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796272809;
	bh=o2OoK70ttK3aiDAtpp283WXg0Yrr2t2kTpT48jG15hg=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=mvpawW0FWWk6+ltoDDD16bXhTmvEutOMG2382QnQrVy/GqqIFTRp2thTqXr73yDVr
	 w22nfzIch0WjcpqWLi2vTkoGT0kmFIBsdDx0l6UIX3/n6FSLvQgHceOdYvRCCERYsY
	 k9dKQyhV0TAqy/cYw7N9rTXNgk61hEUcMtVg+vmAPt6QFpg5uvTU2t5gEgUZM5tUY9
	 Tv+uc4VGsNPm1RuhSrTinozKRu6phH8tL/3NTQG5wTaNBT+rtubyef6lOG5U4h2rnh
	 XFxZHhgZoLDpIQyke4v3ZDpImukofazy4MTCrejrmDkyRTOHas3YKVeGsP1C2VO0M8
	 9zxdi2DNf+qhQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 347E73808236;
	Thu,  3 Dec 2026 04:40:09 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net-next v4 0/3] net: sparx5: add router legs for L3
 routing offload
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179627280774.2359732.15240984311199002064.git-patchwork-notify@kernel.org>
Date: Thu, 03 Dec 2026 04:40:07 +0000
References: <20261125-sparx5_l3_routing-v4-0-86a9bac28fcf@microchip.com>
In-Reply-To: <20261125-sparx5_l3_routing-v4-0-86a9bac28fcf@microchip.com>
To: =?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard_=3Cjensemil=2Eschulzostergaard=40?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org,
	=?utf-8?q?microchip=2Ecom=3E?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org
Cc: horatiu.vultur@microchip.com, UNGLinuxDriver@microchip.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, kuba@kernel.org,
 pabeni@redhat.com, daniel.machon@microchip.com, Steen.Hegelund@microchip.com,
 kees@kernel.org, gustavoars@kernel.org, robert.marko@sartura.hr,
 edumazet@kernel.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-hardening@vger.kernel.org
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

On Wed, 25 Nov 2026 14:35:05 +0100 you wrote:
> This is the first series adding L3 unicast routing offload for IPv4
> and IPv6 to Sparx5 and LAN969x. It adds the routing registers and
> the router legs, the hardware interfaces where routing happens. No
> route is offloaded yet. Routing is enabled in the chip, but with no LPM
> rule a routed frame misses the lookup and is redirected to the CPU, so
> the kernel keeps routing every frame in software.
> 
> [...]

Here is the summary with links:
  - [net-next,v4,1/3] net: sparx5: add l3 routing registers
    https://git.kernel.org/netdev/net-next/c/0b54fec6d3c6
  - [net-next,v4,2/3] net: sparx5: add L3 router legs
    https://git.kernel.org/netdev/net-next/c/00465eaa4f49
  - [net-next,v4,3/3] net: sparx5: keep router legs in sync with the bridge
    https://git.kernel.org/netdev/net-next/c/e955e3e7dca4

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



