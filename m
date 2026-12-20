Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3A0C606A338
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 01:41:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZI3ZA8d8;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L97LjiSe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=m9etsPeDD4JV6600f6Qm0LVfG+qdZDnLaSGTSCZsqKE=; b=ZI3ZA8d8VqSUQD
	iuHzYO2S1u7ThHlTAKMu0AOrIrl9RqsbO4Z4lSh0C0cnqnBadtIVcsjsdcJql9p/ZHix5p4rRNP2q
	/0WtJ4tMbnlQzkKhDoQfwD4lDnNLM3Hw9WLIPwhFg4biiF1NoxQgm+lS+K6TSeK+aMIXwxaBa0hDM
	4HFxfKeBJpymzqy7SmhYkRwkvT36daQe8JSUuNtJTz26qaP8kiO8aJt+1ohndW49SkwkDY5EaYKyk
	1OuHFeQWSFS6eeUUq1nxLmJVmonoae+euNEPLFR/4lqlgu4mysuraHj9lj12gflvU+Qs2Nm5445mQ
	lG9m6iBbzjhYddXuhpMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5v8-00000005ZsS-3Jn6;
	Sun, 20 Dec 2026 01:41:07 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5v6-00000005ZsA-33Mz
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 01:41:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1EF63414DC;
	Sun, 20 Dec 2026 01:41:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 009F71F000D9;
	Sun, 20 Dec 2026 01:41:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797730864;
	bh=m9etsPeDD4JV6600f6Qm0LVfG+qdZDnLaSGTSCZsqKE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=L97LjiSewj+fJB+67eIKo9wjPfYXLPL6HwDyJtEaSQ9ZMjbeXNBdVtDHGyfepYNNf
	 H1eEP8i2+yCW/sSER2KezsY5KQseNuWkC4mTTbzjNqgrHidx8F7aDLcEwHo+VKsUmr
	 wBuj9rlbOWwJpy9KRRDvamsKRNCgmcXnWNHqBntK5zxmM4sLBcTX1udTaTtIwUt7bQ
	 tFIp8AOs8vTVJ16v3xsXoiOeeFrTTr8tHLgBriVbf+PO+Q/tNznIBiMc2tvlYJ8kSs
	 LNl82Hoh0w4pOdLRMCMv03uoCnbEw9skpt9qKH2OA5V6ZdF38y/CmvXki+Flyp7wu8
	 qLurCcXUK9HGA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9DA739D5FDB;
	Sun, 20 Dec 2026 01:41:03 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net-next v3 00/10] net: sparx5: track FIB entries and trap
 them to the CPU
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179773086253.2565756.12763807255141576253.git-patchwork-notify@kernel.org>
Date: Sun, 20 Dec 2026 01:41:02 +0000
References: <20261215-sparx5-l3-fib-tracking-v3-0-5f6325333bea@microchip.com>
In-Reply-To: <20261215-sparx5-l3-fib-tracking-v3-0-5f6325333bea@microchip.com>
To: =?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard_=3Cjensemil=2Eschulzostergaard=40?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org,
	=?utf-8?q?microchip=2Ecom=3E?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org
Cc: Steen.Hegelund@microchip.com, daniel.machon@microchip.com,
 UNGLinuxDriver@microchip.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horatiu.vultur@microchip.com, linux-arm-kernel@lists.infradead.org,
 netdev@vger.kernel.org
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
by Willem de Bruijn <willemb@google.com>:

On Tue, 15 Dec 2026 10:10:01 +0100 you wrote:
> This is the second series adding L3 unicast routing offload for IPv4 and
> IPv6 to Sparx5 and LAN969x. This series adds the LPM VCAP, tracks every
> route of the main and local tables, and gives each one an LPM rule that
> traps to the CPU. The kernel still routes every frame, but the hardware
> now holds a rule for every prefix it has room for, which the later
> series turn into forwarding rules.
> 
> [...]

Here is the summary with links:
  - [net-next,v3,01/10] net: microchip: vcap: fix rule move for rules of coprime size
    https://git.kernel.org/netdev/net-next/c/5892225f6325
  - [net-next,v3,02/10] net: microchip: vcap: rate limit the messages of a full VCAP
    https://git.kernel.org/netdev/net-next/c/c421884d2f12
  - [net-next,v3,03/10] net: microchip: vcap: index rule ids with an xarray
    https://git.kernel.org/netdev/net-next/c/dabb04455037
  - [net-next,v3,04/10] net: microchip: vcap: add lpm vcap to autogen vcap api
    https://git.kernel.org/netdev/net-next/c/b695c91c45d1
  - [net-next,v3,05/10] net: microchip: vcap: make vcap actionset decoding type_id aware
    https://git.kernel.org/netdev/net-next/c/9e6bfdebd5ac
  - [net-next,v3,06/10] net: microchip: vcap: add vcap_val_add_rule() and LPM debugfs output
    https://git.kernel.org/netdev/net-next/c/065a36a8d4f8
  - [net-next,v3,07/10] net: sparx5: vcap: add lpm vcap implementation
    https://git.kernel.org/netdev/net-next/c/48236d0a7bdd
  - [net-next,v3,08/10] net: sparx5: track IPv4 and IPv6 FIB entries
    https://git.kernel.org/netdev/net-next/c/2b3a141884d4
  - [net-next,v3,09/10] net: sparx5: trap tracked FIB entries to the CPU
    https://git.kernel.org/netdev/net-next/c/00f7c496e0f7
  - [net-next,v3,10/10] net: sparx5: report the offload state of trapped routes
    https://git.kernel.org/netdev/net-next/c/5af7ba8efcd7

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



