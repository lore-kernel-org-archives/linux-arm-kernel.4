Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57BD3606A320
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 05:20:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=q68FFes7;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LB5E0cRc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cUkQfMNFujAUhfye7vBXcpyFgJFbYRjQBmLGtM4asxQ=; b=q68FFes7TA2Gwq
	9BBMy+Wr30gzCoeDOWglOKTl0nrdXK60aN3RcSTGW++4Qslnc+63wK8JlZROfP349L0FV1OMxW/pD
	u1ePa+ofz+/qTyWEl7hwEtZP/THje8ojTDQCgi+LXnezn4Q6irrYZKypl98CsK16Ux8QzMQn65rP6
	pgb8itY/c1kGd89fY7G05pGysnFOkEUeG823XUjjlCEm91TppUUriMHIrOzFABzb/oJ+ShaHvLhx4
	6zeTd9/HfORME5pqrXNZGbv8YlBTreQDSv9rynzcWIRatlkAi3i08Qk4wVamOIz+BJ6wIxJfaEtzm
	HunZUVRRw+V1QuRtzQzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbA6C-0000000AsIr-3Vh8;
	Wed, 09 Dec 2026 05:20:16 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbA6C-0000000AsHv-0WI3
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 05:20:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3652660DED;
	Wed,  9 Dec 2026 05:20:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E006D1F00936;
	Wed,  9 Dec 2026 05:20:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796793614;
	bh=cUkQfMNFujAUhfye7vBXcpyFgJFbYRjQBmLGtM4asxQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=LB5E0cRcR16b4QtuvWoeGxP1g4lHO0lTUvyQDpf8qr9ayqEDocWp4djBTpESLb3lE
	 GpDzs9OjJt+tAN3iSywpyU3hWdo/zbj92+Q5nBgpThYSELWN5Kj56PlZSQ4nsjiGjY
	 qocRFR1pZ1FbOVwtIRsaxmmr1vGd8NQVTp+OVRevMFgE4EWdX8p+W5Zfy9/LCrDk6q
	 SA8WKTL3CNkM9ewy2jZKRm2NCNT5DUiav/ikZBsTF0A02D5xKAAyAB2GMGtr3CO5nh
	 +5RmVBg2U0ddqYFrd+ZWWNueyJzhssqUWP4Mkw5OfW271DiHp1SmoY5FTOJqbAg1B8
	 cFldrJEa7ijtw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3B113808236;
	Wed,  9 Dec 2026 05:20:14 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net] net: sparx5/lan969x: don't report host FDB entries to
 the bridge
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179679361339.1636849.5206936219896035431.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 05:20:13 +0000
References: <20261204-sparx5-host-fdb-report-v1-1-6fb6ec0f9b5f@microchip.com>
In-Reply-To: <20261204-sparx5-host-fdb-report-v1-1-6fb6ec0f9b5f@microchip.com>
To: Daniel Machon <daniel.machon@microchip.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, Steen.Hegelund@microchip.com,
 UNGLinuxDriver@microchip.com, casper.casan@gmail.com, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, kees+treewide@kernel.org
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

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri, 4 Dec 2026 13:35:18 +0100 you wrote:
> Since commit 9f01cfbf2922 ("net: sparx5: Use Switchdev fdb events for
> managing fdb entries"), the driver handles the FDB events of every
> netdev in the system. The entries of a netdev that is not a sparx5 port
> are trapped to the CPU as host entries, and, like port entries,
> reported back to the bridge with SWITCHDEV_FDB_ADD_TO_BRIDGE on that
> netdev.
> 
> [...]

Here is the summary with links:
  - [net] net: sparx5/lan969x: don't report host FDB entries to the bridge
    https://git.kernel.org/netdev/net/c/8a1263432522

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



