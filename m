Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 478DA606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 23:20:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=10w4XLQM;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iE0XwXcs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4VsTg0ArhePHDfjbD+xn7uelhDyvp7R1FqaypbbW25g=; b=10w4XLQMeEDT4q
	u8CZDQhkEfh+crOtnZ0apREjtjBglnMkvVqzX+tXrQrqi6rhWIk4e9ED3geEgNuH8rQWyRKhB5qd0
	PjAk3iqU1+iTSOIUrt4zUXpZaZYAOTa8wAY1tCJoDml9K4T6I0i3aiOPnoS8o+VvrrUyptWC4RoMX
	4JM6Nrv1imHEGa9LEdHHTHLRhtI8XTWjZYVpwpGEIHnd+wvPl+MItbX5D+X9jDWaQB3YC6RDxLaoP
	oBMwyIaaqv/WaEolG6qv7opJgyLJXM/kBNXxBwaXr3PZtkJ8M5Ynqi/p7GThr11VoGisyEIf5CUnQ
	e5o8IOesw1ILqJO06p1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg99Z-0000000BlyC-0v0h;
	Tue, 22 Dec 2026 23:20:21 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg99X-0000000Bly5-1B26
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 23:20:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A88786144A;
	Tue, 22 Dec 2026 23:20:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79E7E1F000D9;
	Tue, 22 Dec 2026 23:20:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797981617;
	bh=4VsTg0ArhePHDfjbD+xn7uelhDyvp7R1FqaypbbW25g=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=iE0XwXcs/UcEeQZbuK9iI2axxBtk+QhlKRtVRsp4+y7RBNsDp1NZ/nctpDZct+bUc
	 Q4baHO8ir6Ng/PSYIR2FrjpS5JKUwzFOPOxkvZTf51unuuhFZhqOgWwZym2pwvQty+
	 H7XIypEoJFdXAX8NU7t+dGKcXcoz/p5d5y/REQrEZYLmUm1RtQu8MKM/lTQHW+FTgo
	 PkdzOCNK29Nv+556FOszwr7yJiGPsZ2IJHOfPmx3awqufNoKqMNNQOG2HEByo1A6zd
	 oiaFK0toMvlJS+Y39dnae84eiz2gh0m7lJhyJCccl5dYX+utFiw1uKlRSG8QZEoDxq
	 v7g8rXEab8ICA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FC1C3808236;
	Tue, 22 Dec 2026 23:20:17 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net v2 0/2] net: stmmac: xgmac: fix flexible PPS outputs
 1-3
 before core 3.20
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179798161599.1339459.1569750743692945759.git-patchwork-notify@kernel.org>
Date: Tue, 22 Dec 2026 23:20:15 +0000
References: <20261217120421.1533890-1-jjc@jclark.com>
In-Reply-To: <20261217120421.1533890-1-jjc@jclark.com>
To: James Clark <jjc@jclark.com>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, 0x1207@gmail.com,
 fancer.lancer@gmail.com, jacob.e.keller@intel.com, Jose.Abreu@synopsys.com,
 lorenzo.bianconi@oss.qualcomm.com, netdev@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org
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

On Thu, 17 Dec 2026 19:04:19 +0700 you wrote:
> On XGMAC cores before 3.20, PPSEN0 switches all PPS outputs between
> fixed and flexible mode, while PPSEN1-3 are read-only 0. While PPSEN0
> is clear, every output carries the fixed mode signal (1 PPS after
> reset).
> 
> Patch 1 fixes enabling flexible PPS outputs 1-3 on these cores by
> clearing output 0's field and setting PPSEN0 when it is clear. Patch 2
> applies the same handling to the disable path, so disabling outputs 1-3
> after a MAC reset stops the fixed 1 PPS.
> 
> [...]

Here is the summary with links:
  - [net,v2,1/2] net: stmmac: xgmac: fix flexible PPS outputs 1-3 before core 3.20
    https://git.kernel.org/netdev/net/c/f81c3423e96e
  - [net,v2,2/2] net: stmmac: xgmac: fix disabling flexible PPS outputs 1-3 before core 3.20
    https://git.kernel.org/netdev/net/c/12a60aac04a9

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



