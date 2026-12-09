Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACA64606A68E
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 05:20:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IzfHk6mU;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Utgex1wk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GozfArjltk6iIKXcSQpd/xp+Makr27Cst5yxVdzWwBw=; b=IzfHk6mUalhwM2
	/sMUou3PpnDJpQ+/D7mtLgIWo5l9cJaqJh3RUsMlOftwLPJYObWkjoanPtHjFnGWqkVJlx41xkgnq
	MdIiWjH5+OT+tNfnjDIyw62K9US6vHA/SDmPeFdMD/re/SW7uzMAri1c/N2tGlw/GcWKyhsPoK+XQ
	e7ShF3TDHC63Z9mj/CQCOzu3ATCKUxfAyG3MfHLni4CjWxOYVNTyJGB/iuMx4K/VYS03mK/CdsIPo
	LWBIbp7BfWfem1jHr8Vb+hqapGHKm3wlYq3FnnNXpEXyDmBGFcNQ5zV5tBDeP/8FoYEetBi/6Kwm8
	cnyk2F7SirbOEfNemxyg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbA6R-0000000AsPg-48Ib;
	Wed, 09 Dec 2026 05:20:31 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbA6D-0000000AsIh-0Zeg
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 05:20:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 848A843596;
	Wed,  9 Dec 2026 05:20:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63DD41F00A06;
	Wed,  9 Dec 2026 05:20:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796793616;
	bh=GozfArjltk6iIKXcSQpd/xp+Makr27Cst5yxVdzWwBw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Utgex1wkv1Qh79V0iyVg92SntvM/VGIVlnNqs4SVWsN+SsK4LOMZAFDmRtjxdvGhc
	 bmIL2Y1k1Ezf2x7i/YO0l13NPNXUke4rX5V5cAt1bkjaRe1e02MR43WbI1iZvjFVQ0
	 EnHCqKj9jTcbALunB0iKU4nRf+lBmeO432U8Bnsic9ZXvAZTltzOBB0wY0kg732tei
	 C4Dl6uT4PhK4DqRiAmgrWmBerX0ksrmaS93IeHDfY7t3VmSd79QCH3M4gy1AN85kbQ
	 Yl/e6f4lKvJVHkHd/1+xs3Zx9zRC3xVE5H3tNm+ETTmTwJetkqKrlMlku0yF9lmNz1
	 NuhUvnGDTX0TA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59AC13808236;
	Wed,  9 Dec 2026 05:20:16 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net] net: stmmac: xgmac: fix disabling flexible PPS output
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179679361489.1636849.15128463509554025228.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 05:20:14 +0000
References: <20261205092716.17734-1-jjc@jclark.com>
In-Reply-To: <20261205092716.17734-1-jjc@jclark.com>
To: James Clark <jjc@jclark.com>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 Jose.Abreu@synopsys.com, netdev@vger.kernel.org,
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sat,  5 Dec 2026 16:27:16 +0700 you wrote:
> On a Terasic DE25-Nano (Agilex 5, XGMAC core 3.10), disabling PPS
> output 0 with PTP_PEROUT_REQUEST leaves about 15 pulses a second on the
> pin instead of stopping it.
> 
> In the XGMAC register MAC_PPS_CONTROL, bit PPSEN0 selects what bits 3:0
> mean. When PPSEN0 is set, they are PPSCMD0, a command to the flexible
> PPS logic. When it is clear, they are PPSCTRL0, the frequency of output
> 0 in fixed PPS mode. The disable path in dwxgmac2_flex_pps_config()
> clears PPSEN0 and then writes the stop command (0x5). The MAC reads
> this as PPSCTRL0 = 5, so output 0 switches to fixed mode at that
> frequency setting.
> 
> [...]

Here is the summary with links:
  - [net] net: stmmac: xgmac: fix disabling flexible PPS output
    https://git.kernel.org/netdev/net/c/5b9348168b13

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



