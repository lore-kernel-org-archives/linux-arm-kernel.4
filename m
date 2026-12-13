Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 261E6606A33A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 04:40:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QcJ1JEMV;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xuqg0ecz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FBgpvfoM/VDd7sDDdT5B3eTOHf1/KxPbkizNm9dQK1I=; b=QcJ1JEMVaXHP+d
	vljmJUtDIqkyCqrleZQySYcId+guEdNcRKZfY5Z6RuRkeqT6qdIhne/VW7//ghnaoq4cPfYBSWRfI
	+yw+JECGk4PPAIdIFTlquL2N9JTyx6+sDLeC/DAAMI2CJquXWFWj/AhpvPQyf2374gM1V4biVfQ6w
	lvaxcJ8HXdnePTjt8ceK+DxMD2/yQfzk/u+YUw/QWLDUlKCcQJp5Kc5Jd9B9UcN3MFegg527RnWIR
	THK/ndZmcurCpos+ohSp+z29jmXp74/TvVOoGlBERC0lghrWeNOav4sRluNSMSn5Mk5LDoaSZXfC2
	xR3Ms+veng3lmlo9L6pA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcbNm-00000003xjg-2sdR;
	Sun, 13 Dec 2026 04:40:22 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcbNl-00000003xjT-2ArZ
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 04:40:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F01B660DED;
	Sun, 13 Dec 2026 04:40:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2DDA1F00936;
	Sun, 13 Dec 2026 04:40:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797136820;
	bh=FBgpvfoM/VDd7sDDdT5B3eTOHf1/KxPbkizNm9dQK1I=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Xuqg0eczlm9kLHbKM+RvTg1DAp8m9NH0jVB5F40oTgxO58jmc8gRfbr1jjQYu6Q7+
	 ea7WZL3qj22ta7uuN7m8Gjq/7EThNk5mMkBCUHpPxf5+GSjBXyayDgXMV72Nd64/uW
	 B07Rtx50kQkM4jl8Y6s90GdTPUzo16CMSYOvuAUJ4CENQ+E+qNu8emsDjsZA48gDgL
	 ywYNDjY7tWCJE7yORVyhErdNdbCd9tAxs91uU/svP47niYBQ+DRSlYsyhw95ZT+j3S
	 DBw5c4FnX2ooz/0B6+/7hulzrdu6do7ZqTwGB1qLLt3RJeTctxsbmT3k1Lypt0D9xJ
	 qN3DefT4r0/lg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96BA53808236;
	Sun, 13 Dec 2026 04:40:20 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net v6] net: stmmac: preserve RX checksum capability when
 offload is disabled
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179713681914.1630761.14642702391011228606.git-patchwork-notify@kernel.org>
Date: Sun, 13 Dec 2026 04:40:19 +0000
References: <20261207-submit-stmmac-rx-checksum-capability-v1-v6-1-92458d03b9c9@gmail.com>
In-Reply-To: <20261207-submit-stmmac-rx-checksum-capability-v1-v6-1-92458d03b9c9@gmail.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: netdev@vger.kernel.org, maxime.chevallier@bootlin.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, mcoquelin.stm32@gmail.com,
 alexandre.torgue@foss.st.com, peppe.cavallaro@st.com, wens@kernel.org,
 jernej.skrabec@gmail.com, samuel@sholland.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-sunxi@lists.linux.dev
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

On Mon, 07 Dec 2026 12:35:37 -0700 you wrote:
> The GMAC, GMAC4 and XGMAC rx_ipc callbacks return whether checksum offload
> is enabled after programming the requested state. A zero return is
> therefore expected when hw->rx_csum is zero.
> 
> stmmac_hw_setup() treats every zero return as a lack of hardware support
> and clears plat->rx_coe. Disabling RX checksum offload with ethtool and
> then reopening the interface loses the saved capability. Subsequent
> attempts to enable offload are rejected by stmmac_fix_features(), which
> uses plat->rx_coe to filter NETIF_F_RXCSUM.
> 
> [...]

Here is the summary with links:
  - [net,v6] net: stmmac: preserve RX checksum capability when offload is disabled
    https://git.kernel.org/netdev/net-next/c/3c559a33bc33

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



