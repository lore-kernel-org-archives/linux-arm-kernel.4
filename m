Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FEE7606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 03:00:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sDSEXFVa;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=beHn8hfW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TrnDfa5l9vKi3A5h/BgECfCzNQ0pxprH3RZTts3tXFY=; b=sDSEXFVa85KSVT
	uj5OJu/vVLYqaQYevEU+gqDnGq9n4nAxC809kAIg+51wqVpXa3CxD8ZLZ0bNjxOaUUS+hT/v631dz
	Hg1yg6yo7FcJ2C5sSQab8LZkbPMgfPI7dEtT5mdMCJmA2zNHrRNbGw4L8fCVapXmVB+6ttSLNQh//
	lEwwrX8pmgg70I7kWFCryvxH6Z8fSEybIeBb8l9AejUcJ433gmZwsfI2lD6b8Iqh2nJh3n9fSY4U7
	aD9HTJ6FWkFqUTlSE96Nc/Ef6dEXBn1zJRuZv2t+9pDQcO5sKQpcgySw/NxqSNYY8uHl3L41tpE0S
	8GAoJE3vBiLLQH4B/eBQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdIlu-00000009V5R-1gvu;
	Tue, 15 Dec 2026 03:00:10 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdIls-00000009V5H-3EeM
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 03:00:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EDE8D6192C;
	Tue, 15 Dec 2026 03:00:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1A381F01564;
	Tue, 15 Dec 2026 03:00:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797303607;
	bh=TrnDfa5l9vKi3A5h/BgECfCzNQ0pxprH3RZTts3tXFY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=beHn8hfWSRHn5pVmPprgcomf1RY2YGgeDg5mIZAyR0QOVDLIGgyheQ1ZUQ4VfwYQa
	 JDy9n96F4p4UVXaXv8Qopz8NH+i6ll3i3xEwrYi0dFUelCF2Nd653JfuUCrrwYViH7
	 Yr5CoSb1WBjVVAA2JpmwzevQZnLdME02Wfh1JZZ9itF640zp8/1c8WQvgHkSOb+f1h
	 G01tttRN0U7z2CDI076Oib2n73cTwW2W0GeZCwounhADfPbvLfB1sNYyLUuVaQo9qN
	 Zt0tKFzF9/9JfT5glOzFQkqhToyZsa2HbWi7g44UT5G8AissLbni8FNKTm7tKe8KjT
	 PGjngdc6vh2OA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96A513805CDB;
	Tue, 15 Dec 2026 03:00:07 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net-next v4] net: sparx5/lan969x: remove MDB entries on
 last bridge leave
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179730360640.3819725.5027150184027357577.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 03:00:06 +0000
References: <20261209-sparx5-mdb-bridge-leave-v4-1-baadb8a6d645@microchip.com>
In-Reply-To: <20261209-sparx5-mdb-bridge-leave-v4-1-baadb8a6d645@microchip.com>
To: Daniel Machon <daniel.machon@microchip.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, Steen.Hegelund@microchip.com,
 UNGLinuxDriver@microchip.com, casper.casan@gmail.com, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, haoxiang_li2024@163.com,
 jensemil.schulzostergaard@microchip.com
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed, 9 Dec 2026 22:52:23 +0100 you wrote:
> sparx5_port_bridge_leave() clears hw_bridge_dev when the last port
> leaves the bridge. The bridge deletes the permanent MDB entries of a
> port only after the port has left it, in br_multicast_del_port(), and
> the deletes reach the driver from the switchdev deferred work.
> 
> Before this patch, sparx5_handle_port_mdb_del() then calls
> br_vlan_enabled() on the NULL hw_bridge_dev, so deleting a bridge with a
> permanent MDB entry on one of its ports crashes the kernel:
> 
> [...]

Here is the summary with links:
  - [net-next,v4] net: sparx5/lan969x: remove MDB entries on last bridge leave
    https://git.kernel.org/netdev/net-next/c/afb3174556ac

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



