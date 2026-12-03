Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73B30606A681
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 04:50:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SZCRjPF7;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jhBYhA3T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3//MW5DbwX1z1JQzPLOmzljodACwatpVgOAy6ks6eRA=; b=SZCRjPF7uXY6CJ
	7RR7NY32zKnt99ovUWR/JDhKATi3AgPynZd22Y9ZFEc3sPp/VgdE8eyTMJ7hgyAm5cHZXt6gxNbkK
	HYjNcP3v7Epm3zchaqaRokBXecDCkw5j4mEO97HAkoEK4tUk0XsAnSzIDdW+VZTrYOb7SmuP74YY/
	bve8qV4T3oIofSitXTwM+m+4c/hQrBD2JlqMqpQPZCohhKvgX2gJhHzg+UWIbTAhJM9CDHOmv34tN
	IaLT52tISMy2dBtA5eM63SWeXzs1KVt4aGBUaPSGniA9/hS0k0bq3Djgdlav+UJMZwxdk9up/Hn0r
	0r/389KK9IAqGhP5fi7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYylo-0000000DXRc-0utR;
	Thu, 03 Dec 2026 04:50:12 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYylm-0000000DXRB-10BM
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 04:50:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A291B41830;
	Thu,  3 Dec 2026 04:50:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80C741F00899;
	Thu,  3 Dec 2026 04:50:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796273409;
	bh=3//MW5DbwX1z1JQzPLOmzljodACwatpVgOAy6ks6eRA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=jhBYhA3Tu287m/YQcwLGPYD08sX5fap8RADIgn1WgmJfuBYH2k+0b0BL2sbvEn+o4
	 Bcw1RzwN8hdv92dLRjWQ/jFmkA2CyHUjsLLcvw9xgIJLeaOObzROMrtO68OQArHPpY
	 uJOc3g6kXHaGb+PCIaVwrbMOXUM0JjVFU8EuHvRKYwa7XIbUnzBqq6K8Rvy3GNMeVm
	 kX9fgiITp5XLlirBaglX0RSSBm3oxVVXLx7Pq3dRJftgPoREOlB00b/KlzM8dn1Cln
	 M8uNgzEI3T8bn4efMznSahq/T7SWn/ksMzZs1+JIK6drkB+Le2We0oBQR5t0KHXK0S
	 GNRebzqjigs0w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 718183808236;
	Thu,  3 Dec 2026 04:50:09 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net] net: stmmac: dwmac-socfpga: disable split header on
 Agilex 5
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179627340799.2363143.16513928345050538946.git-patchwork-notify@kernel.org>
Date: Thu, 03 Dec 2026 04:50:07 +0000
References: <20261126031300.211248-1-jjc@jclark.com>
In-Reply-To: <20261126031300.211248-1-jjc@jclark.com>
To: James Clark <jjc@jclark.com>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 rohan.g.thomas@altera.com, netdev@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, alex.cramt@gmail.com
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

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu, 26 Nov 2026 10:13:00 +0700 you wrote:
> On Agilex 5, received IPv4 fragments are corrupted when RX checksum
> offload is on.
> 
> This was observed as corrupted downloads on a Terasic DE25-Nano over
> a PPPoE connection with TCP MSS not clamped. It can be reproduced by
> running ping -s 2000 to another host on the LAN: ping reports every
> reply as corrupted.
> 
> [...]

Here is the summary with links:
  - [net] net: stmmac: dwmac-socfpga: disable split header on Agilex 5
    https://git.kernel.org/netdev/net/c/aad22dd62f2e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



