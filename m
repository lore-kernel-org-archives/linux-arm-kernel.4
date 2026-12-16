Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8181E606A68A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 03:40:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cFgewXnT;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N4wuwB69
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GklRm60RAP+NUAubdsJPogM/rgeOuQoef8UpqwqSJBc=; b=cFgewXnTUasOpT
	Bpcs9LirGwIea6lE6XL3ZLa9kKFkmIBUkTYIVI/OadoaoCp/lwwGctSHaO3dupBAiIkqZxZ6U5AaZ
	iLNh6yqc4QtgG+UAmJjvAY5YbjKF9rS7bZdtB/kY4HWM5dnMVl5/wuf2Tt80rTZsLH33Xgegtfgtc
	9xl85YPg48n+e4rE1XM8z9xbFbiWSZyoxuoed5r0bJARNDAhZa+4fgIEk9HITGBYtv/n28uCFOW08
	ChJkiPm/TJWibr2ijw5Ow90BVYI4iOrkY74zXXoQxL3VQ7nLC4meyGVjTG086tat+HzSMLJDbXLYS
	tHiequ/MyfnW5jBkir0g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfsB-0000000CIsU-2SmR;
	Wed, 16 Dec 2026 03:40:11 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfs9-0000000CIs6-3LnG
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 03:40:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 44AD9401CC;
	Wed, 16 Dec 2026 03:40:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25E781F00936;
	Wed, 16 Dec 2026 03:40:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797392409;
	bh=GklRm60RAP+NUAubdsJPogM/rgeOuQoef8UpqwqSJBc=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=N4wuwB69DTVsCURFIY2Qz84YF7InlXrir6GyJ9VQmgSjPyavJSu+ZZhfoVpSn2vAg
	 patcBxJeoYBQfWcQBD0F7u6EdCtHwEq6BzzhlnTRDfaKCrPZXuTIQ4AnhT9Fo9Ke4Q
	 2aPhAxRpA2+OAwiWTeZrNW4oKhb+FIbw/ywQA/0kx1uhE/AltnbtJh6uKhWNmAmp7A
	 0KtByz0T+gfY5oBw3S7nwbIJ8r7kp8VjMF9ei7f1mwds0/kV4yazFIQqMgyY6TbR9O
	 am0d9H1hTE3BUwMwBWiPlfonaotfaTWr9gp3bpsvqJ9sRL/v8vDNfHRTfX7PmBJbhw
	 kaNTtI84RC0ww==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C9C1392ED48;
	Wed, 16 Dec 2026 03:40:09 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net-next v2] net: stmmac: dwmac-socfpga: complete
 cross-timestamp on ATSNS
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179739240765.837537.4570131286876213146.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 03:40:07 +0000
References: <20261211123621.939253-1-jjc@jclark.com>
In-Reply-To: <20261211123621.939253-1-jjc@jclark.com>
To: James Clark <jjc@jclark.com>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, zxyan0222@gmail.com,
 rohan.g.thomas@altera.com, muhammad.nazim.amirul.nazle.asmade@altera.com,
 netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri, 11 Dec 2026 19:36:21 +0700 you wrote:
> From: Zxyan Zhu <zxyan0222@gmail.com>
> 
> On Agilex 5, PTP_SYS_OFFSET_PRECISE can time out if an external
> timestamp channel is enabled or disabled while it runs, or while the MAC
> is sending many packets with hardware timestamps. It can also report
> success with a device time that is not from its own snapshot, if a
> channel is enabled or disabled while it runs. This has been the case
> since commit fd8c4f645496 ("net: stmmac: socfpga: Add hardware
> supported cross-timestamp"). Found in a local Sashiko review of the
> XGMAC external timestamp series.
> 
> [...]

Here is the summary with links:
  - [net-next,v2] net: stmmac: dwmac-socfpga: complete cross-timestamp on ATSNS
    https://git.kernel.org/netdev/net-next/c/ae7f8a02ab65

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



