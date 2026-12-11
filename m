Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B9BF606A68D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 05:00:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jJGDWwwX;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MqovHtDN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2FjyV+vy6M30rW90P3muYGxWF7vja35s+Dfhaoea77E=; b=jJGDWwwXF8WjK2
	udZQyP6yK4GtfwUWp8XGxDH9jqGszDGSua3vPezyksu+eeNMA6641wB6mQ1dXFW0+mcTR8Ba7hRqu
	5SpJ2loOeawa6vcW5lYpzQBqWpKxdjov2ON/Hrhd6MZ1RgWJBqxrlnihDfhjeVhbXKWTK951oXaCX
	niYhRN+8ZtNArXUVIlzHl5nM6CzqxU3rocDX+dA2/iOupB5tL8xtKdVSwQfRKxk2EJUfipfPGL/3T
	hjKQzZ5DG2SM03f0HzuF1HlEeiqvxxn7Rd5HodkpuXayTfMBClzng2CWP25zBNYOruNpR4JY7w62a
	7skAFlu/w/k/vE0i831Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbsk2-0000000HJHF-3VpO;
	Fri, 11 Dec 2026 05:00:22 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbsk1-0000000HJH1-2OTb
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 05:00:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4541A45982;
	Fri, 11 Dec 2026 05:00:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 272371F0093B;
	Fri, 11 Dec 2026 05:00:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796965221;
	bh=2FjyV+vy6M30rW90P3muYGxWF7vja35s+Dfhaoea77E=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=MqovHtDNxO08+w3Y14kF67Tr1SElg3whaG2mpzhsvEbh4USJLZOj2zW7RGY+iYxK9
	 X0hT6sJYbOqXpobrmGxGAELNYcRkUyPL2olcvJo2vq9stYRJJMED9c49kncC9SD5Qk
	 GCpDHB8FWQc3/YYSiK2BByKskjqxnRiF4t4E98evwIgrv5q1A45g9gT8uYDpgXDKL0
	 1xbEkV2Naxs6H99TeZuSUyjYX9c9LwxlnR5pSHLXuJdSfxCty0c3v9NWln1QIpiaBb
	 gggeMEi+c0jZEv29RJ6Z4kY4Ugp3pj2BsLz2D9/8AyXB9YRvFtfNiwg5PlUMu6pj4m
	 6xMHTSFD3r+qw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA923800449;
	Fri, 11 Dec 2026 05:00:21 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net-next v3 0/2] net: stmmac: dwmac-socfpga: Add Agilex5
 TSN
 GMAC support
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179696521964.4077431.3799510272593781705.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 05:00:19 +0000
References: <20261203050900.32211-1-muhammad.nazim.amirul.nazle.asmade@altera.com>
In-Reply-To: <20261203050900.32211-1-muhammad.nazim.amirul.nazle.asmade@altera.com>
To: Muhammad Nazim Amirul Nazle Asmade
 <muhammad.nazim.amirul.nazle.asmade@altera.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, maxime.chevallier@bootlin.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 dinguyen@kernel.org, mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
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

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed,  2 Dec 2026 21:08:58 -0800 you wrote:
> From: Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>
> 
> This series adds support for the gmac1 TSN port on the Intel SoCFPGA
> Agilex5 SoCDK TSN Config2 board.
> 
> The TSN port (gmac1) connects to its PHY through a GMII-to-RGMII converter
> implemented as FPGA soft IP. The converter presents GMII to the MAC and
> adds both RGMII TX/RX delays, so the MAC interface selector must be set to
> GMII and "rgmii-id" is the only valid RGMII phy-mode for this port.
> 
> [...]

Here is the summary with links:
  - [net-next,v3,1/2] dt-bindings: net: altr,socfpga-stmmac: Add altr,socfpga-stmmac-agilex5-tsn compatible
    https://git.kernel.org/netdev/net-next/c/9974fd11f05a
  - [net-next,v3,2/2] net: stmmac: dwmac-socfpga: Add support for Agilex5 TSN GMAC with FPGA converter
    https://git.kernel.org/netdev/net-next/c/92c4366a7bc8

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



