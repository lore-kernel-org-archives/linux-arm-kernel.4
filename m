Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D49D606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 17:20:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cbANgJx5;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UEphR3fD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NBfOxUDL7kry7oaCQfPCQw8PY4NE3wi0mGeUy76ZjJQ=; b=cbANgJx5r8yUCt
	3H2R/WtW9Sd40S0nsu2RlV0GxvPqT/wzr6MHLTBbJIpvBcCfzf02ILPPYvsOf4RfrNmlmvxXNHOkk
	oc4Iyz2jBkqxyTb6D+QZZ4MIn7Su9v0NX2Q7TDLaNTYkYJiLrreolVN7bqc8z5VAzIUVoJHQHPFW8
	MN2PWKItBmxV+zDFHbgZT8Vnn2amELJcJYhLZcvtXY6tSKSD+ixHmxOuZQZ3Kvrt8PMwWAYBoYmUI
	AQxqAzLvlFcphhiQFx6sgQuWpJ166nuhc35ci7l4JYGOx94GkBq3m3EY0z8t546VG8I8igoe4hYdW
	LdFccYoIJGzKY1EBiAGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xixLb-0000000672I-3m2D;
	Wed, 30 Dec 2026 17:20:23 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xixLS-0000000671B-0UN4
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 17:20:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5860F60D3B;
	Wed, 30 Dec 2026 17:20:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D2BA1F00937;
	Wed, 30 Dec 2026 17:20:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798651213;
	bh=NBfOxUDL7kry7oaCQfPCQw8PY4NE3wi0mGeUy76ZjJQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=UEphR3fDN1xXbS6WEzTatZHlcBuoAMyLpvwPtAbfy4VCV+MKxtkfjGxa1Y31kv0tk
	 zGa8h5nad9lTwujxn5pBdMfRqLfsQcBcTRG2A/xjJMeIUnJFiMkWFc4o4l6bYrZDg8
	 oJzK7SnYpB8dtLV7uPEhziOWERVM8ZbqFZ+pH4fzvlCVgO/gnEIsP9vvSvXBsd57fE
	 zNx1wPWeASpEVhaBhWaqscFXDS0tHhuwIyORlhXaav1TDZjAtDlCgi/8QC10OHpaag
	 ztgKMwMgAwW88uxOb+LdIdj5PdKr00HEnhYiggkz2xUSb7Zm+NvcerCHI9n456vytd
	 mCmaM0GAEY1UA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id F3D70380820F;
	Wed, 30 Dec 2026 17:20:12 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net] net: stmmac: dwmac4: don't try to dump extended
 descriptors
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179865121153.3595695.9457116167443893122.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 17:20:11 +0000
References: <20261223153712.1605730-1-maxime.chevallier@bootlin.com>
In-Reply-To: <20261223153712.1605730-1-maxime.chevallier@bootlin.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: andrew+netdev@lunn.ch, kuba@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, willemb@google.com, pabeni@redhat.com, horms@kernel.org,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 linux@armlinux.org.uk, lorenzo.bianconi@oss.qualcomm.com, nb@tipi-net.de,
 thomas.petazzoni@bootlin.com, alexis.lothore@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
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

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Wed, 23 Dec 2026 16:37:11 +0100 you wrote:
> When enabling the log messages with ethtool -s eth1 msglvl 0x7fff on
> imx8mp, we get a crash upon setting the interface admin up:
> 
> [ 1461.081953]  TX Queue 1 rings
> [ 1461.081958] TX descriptor ring:
> [ 1461.081961] 000 [0x00000000fe210000]: 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0
> [ 1461.081971] 001 [0x00000000fe210020]: 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0
> 
> [...]

Here is the summary with links:
  - [net] net: stmmac: dwmac4: don't try to dump extended descriptors
    https://git.kernel.org/netdev/net/c/0524f1131c58

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



