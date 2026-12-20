Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95EBB606A339
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 16:30:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kklECMrj;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EePghide
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DPDbWhrZTF3uvZlmmBu6s/znHYhOga1PFVerO6I/yes=; b=kklECMrjN2SpI1
	Hgk+v7ozpr8dGeX0+UUoHffgic50HOrrsVLKRF7+2jQdItAAOjWeQ0C0ZXa7ffuzDTNwv09B3MhVA
	1s8XnSLX01x6b+2puROmeCixIAWUbmbHRKuEn4VnAi3+FXn2BfJu6yeK7PH3SzHk1DZ/Nyng93IVX
	j+aXD7xKrMAUTAYBXPahk/Br7qOPyTdNIx9oglybVgbTqHmBrX0L0aHTQAsHMXjey1H0g5YFcKHMw
	JKTYdBUWNlRldAs/in+PCfQynOJ6BrYu7Pw5RM5VbFFRJ57Mcmomx+2Scl8s8+RVvKJNwf5CVKMe2
	ap0xvO3sG1kp/D4gA2Rg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJnb-00000006YWg-0vn9;
	Sun, 20 Dec 2026 16:30:15 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJnZ-00000006YWG-2zeG
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 16:30:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 24F3C41922;
	Sun, 20 Dec 2026 16:30:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 002691F000D9;
	Sun, 20 Dec 2026 16:30:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797784213;
	bh=DPDbWhrZTF3uvZlmmBu6s/znHYhOga1PFVerO6I/yes=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=EePghideJvPozJrmTd76KNoJluMnkl+7Kex31kz6OEkIa7ZFpDgUl230a8qoe+las
	 FE8u/SExjmqbHZqrTpZEu7Zw9dJ/f3x6ZoWfPswFXblK6nnkJngxZzWkqjdB76Po8o
	 S/mw454FLb9pt6ksGA9nZ639sd7eTW8nU0xloSdKKZg1JsB3ze3w5FLZRPIr8WX60f
	 xXuylfYVpLac0JLClheI+3WMck0gydjKHo62Iy6GRSErA24l/utYl9NE7oGS9T+F/N
	 H9VvdHBLhGboqEn06MoJV9xBJg0YXVaQ+KJ2p4SwkHe9zmYIety3eOftYZDiAFgSxo
	 aVt24PiuyQuog==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9BE63AA9433;
	Sun, 20 Dec 2026 16:30:12 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net-next v16 0/5] net: stmmac: introduce XDP rx multi-buff
 support
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179778421150.2853779.676204617074415572.git-patchwork-notify@kernel.org>
Date: Sun, 20 Dec 2026 16:30:11 +0000
References: <20261218-stmmac-rx-mb-v16-0-7b4c8bcc18c3@oss.qualcomm.com>
In-Reply-To: <20261218-stmmac-rx-mb-v16-0-7b4c8bcc18c3@oss.qualcomm.com>
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me, Jose.Abreu@synopsys.com, boon.leong.ong@intel.com,
 horms@kernel.org, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com,
 martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev,
 jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 matthew.gerlach@altera.com, boon.khai.ng@altera.com, linux@armlinux.org.uk,
 willemb@google.com, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, bpf@vger.kernel.org,
 he.peilin@zte.com.cn, nb@tipi-net.de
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
by Jakub Kicinski <kuba@kernel.org>:

On Fri, 18 Dec 2026 11:05:36 +0100 you wrote:
> Rework stmmac_rx() to build the xdp_buff from all the descriptors that make
> up a frame, so the XDP program runs on the whole (possibly fragmented)
> packet instead of the first buffer only. Fix possible rx_q state leaks
> when closing/opening the interface.
> 
> ---
> Changes in v16:
> - pass 0 as truesize to xdp_buff_add_frag()
> - Link to v15: https://lore.kernel.org/r/20261211-stmmac-rx-mb-v15-0-ab1c157583c7@oss.qualcomm.com
> 
> [...]

Here is the summary with links:
  - [net-next,v16,1/5] net: stmmac: selftests: Prevent RXC from being disabled in LPI
    https://git.kernel.org/netdev/net-next/c/800541c66c2d
  - [net-next,v16,2/5] net: stmmac: remove software VLAN tag stripping
    https://git.kernel.org/netdev/net-next/c/5fdf704fbde9
  - [net-next,v16,3/5] net: xdp: add xdp_buff_shrink_tail() helper
    https://git.kernel.org/netdev/net-next/c/69bec03bfa4e
  - [net-next,v16,4/5] net: xdp: add __xdp_return_buff() helper
    https://git.kernel.org/netdev/net-next/c/46eabb3c2cb3
  - [net-next,v16,5/5] net: stmmac: rework stmmac_rx to support XDP rx multi-buff
    https://git.kernel.org/netdev/net-next/c/1f2ce5312d3a

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



