Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF60C606A332
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 10:00:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KrpV2Rko;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cOUjuwvS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ypuwiBESmLiYDRRikNLtyUSZVK2oM2MIKA6J6Bspbv4=; b=KrpV2Rko6VxryY
	Lx9g+HPVIYgzSF2C25xZ74L9uYJmikJLUQfM6IbsHfK0xzrDzuhXQcGm9GIu+0V5GIHvgPQKESW+f
	ywX5n3RmkdODi6fsSj1P8Wr36lSCyJHinasojzMhxJu6COCnTKwbn/qYQ9dq/SW136p0J95qce57g
	1lG+TBPfhlyEb9RnGm8Gik4jKZssSnVvdnPvLneOfAgOqLZ5lH5Mo78iPE2ZAO05aYHqSosGYEHOg
	6zPaJje9YAu6D8cja5SDTmKsGo4RrKPV3Iq1+QhLoQlEMPytUxxp3NZrOFmxQFecdKzaEr4o3Hif3
	Epnh7KgGsqD1cMjraUQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xerEY-00000004Z18-0fzD;
	Sat, 19 Dec 2026 10:00:10 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xerEW-00000004Z0y-3DTf
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 10:00:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 25BB7441EF;
	Sat, 19 Dec 2026 10:00:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01A7D1F000D9;
	Sat, 19 Dec 2026 10:00:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797674408;
	bh=ypuwiBESmLiYDRRikNLtyUSZVK2oM2MIKA6J6Bspbv4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=cOUjuwvSglHzSMez/TTkdI3AUEJQ3iOxV7LxXJ0PODRTwtBAcf+dzhsEtvGs+oMWT
	 AtZQdW4A/LRf5O/JBtLamxVaU05jeVFFdCWazuSUG7s80pwpLA1wLRse+C2fbZwXWw
	 vWRj4h2ogOSefcdiGku3VImlXlOI9Z6Wlw4o8Qoq8yKYH2M8AugWbEFOSMh4Decfpl
	 36PwGYcXGySDeCEsmsWOIaCyNM0zfCu9ewmGYQj9/poIhzsNzbGqeb12NTm84NmON4
	 EYcFyYC1OWU9SyT/2kJ73CDolYEk/V2w/NllIr1Z2P15c27ZV/ra1oDC2peSsaClAo
	 gkKL/LPQ3n9SQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9CA739302FE;
	Sat, 19 Dec 2026 10:00:07 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net-next] net: stmmac: dwmac-socfpga: fix FPGA PTP clock
 select on Arria 10 and later
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179767440655.2245450.8322984275887968654.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 10:00:06 +0000
References: <20261213131847.1084001-1-jjc@jclark.com>
In-Reply-To: <20261213131847.1084001-1-jjc@jclark.com>
To: James Clark <jjc@jclark.com>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 richardcochran@gmail.com, dinguyen@kernel.org, netdev@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org,
 muhammad.nazim.amirul.nazle.asmade@altera.com, matthew.gerlach@altera.com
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

This patch was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Sun, 13 Dec 2026 20:18:47 +0700 you wrote:
> On Arria 10, Stratix 10, Agilex 7 and Agilex 5, setting
> altr,f2h_ptp_ref_clk on an EMAC node does not switch its PTP reference
> clock to the FPGA: the PHC keeps counting the Clock Manager's clock.
> 
> This was found while developing an FPGA PTP clock design for a Terasic
> DE25-Nano (Agilex 5) using altr,f2h_ptp_ref_clk on gmac0: checking the
> driver against the HPS documentation and reading the System Manager
> registers on the board showed tsn_global (0x40) stayed 0 while bit 8 of
> tsn0 (0x44) was set instead.
> 
> [...]

Here is the summary with links:
  - [net-next] net: stmmac: dwmac-socfpga: fix FPGA PTP clock select on Arria 10 and later
    https://git.kernel.org/netdev/net-next/c/a303a0bfdc0a

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



