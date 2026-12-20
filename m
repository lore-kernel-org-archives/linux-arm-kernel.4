Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DF8C606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 15:10:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LJxGK92D;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S7FX5xJa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZSRVh2xTaCbNcUnqz6y6nCeCdWcpdHwhw9ZW4jNb9r0=; b=LJxGK92D2zzNNC
	CCtdoLFLCPzGBu3KWMexZlRV3KUjpFpTn4JHaCN1gRdrO54rEEtCHli3rP1SkTPiCaGUOrIt12bw2
	jyGPmBpdVgWiWrpOewLJsFBiXkcRBZyKFAwGDDq02s2Rf+ZbhIWr/WqIhyoa23rnTCg9WDf0uiuS6
	fizXB06xbB0ilEMf7MkAc6CIDjGG+XMS+TilwanyIfEzkKt+WrI5tudB0ondf64QcjbJn4mMVDAfa
	adM4EXEvuW0b6/2ltIxM3Sddez3HR/GwuNWsnTa+/SfbLRvA6PB2w7dCeDGWJ99PLB3giVyPIrkU3
	bX0xYfEZycQuqRC5ewFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIYL-00000006QBS-3GPR;
	Sun, 20 Dec 2026 15:10:25 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIYK-00000006QB4-1bYI;
	Sun, 20 Dec 2026 15:10:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 877876181C;
	Sun, 20 Dec 2026 15:10:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DF911F000DA;
	Sun, 20 Dec 2026 15:10:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797779423;
	bh=ZSRVh2xTaCbNcUnqz6y6nCeCdWcpdHwhw9ZW4jNb9r0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=S7FX5xJa84Z/HRFt2ggkSdWVnw0x3X7G7UX74vWmc8RqUo4S1PBKF5ehwfnOyiT3I
	 /n7xyr81Kixbr6l9SLBxFGoosQKuvx0BG2nEMK21MdTcdu0EwTd0xA88KtEC1lhNc/
	 +7fptwvmGnEPBdhsgs5/3RAvGXMqpgDoUlT3rPzhFnXiQvwOmt8iDNfSn+LH/UY4G4
	 euJY2oV7xiDtbMQ3ilbUKrkhr1di1mZ5dmv0YwUSvuSy/VpNEPvQ/jhUfrCx1+crKf
	 EE81nlyxKbjLJ+lxNPJhUtGSraEG3hHVNBkox2zm1FclKDizCZujEopwrELV29L0p6
	 BplL5FKTHlR2A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32D473809A18;
	Sun, 20 Dec 2026 15:10:23 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net-next v2 0/2] net: ethernet: mtk_eth_soc: fix the PPE's
 flow accounting setup
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179777942174.2821431.6437568195617781584.git-patchwork-notify@kernel.org>
Date: Sun, 20 Dec 2026 15:10:21 +0000
References: <20261216-mtk-ppe-mib-counting-v2-0-9c013ce46845@gmail.com>
In-Reply-To: <20261216-mtk-ppe-mib-counting-v2-0-9c013ce46845@gmail.com>
To: coderbri coderbri <coderbri@gmail.com>
Cc: nbd@nbd.name, lorenzo@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
 daniel@makrotopia.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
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
	SPF_HELO_NONE,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This series was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Wed, 16 Dec 2026 12:05:52 -0500 you wrote:
> Two fixes to how mtk_eth_soc sets up the PPE's per-flow counters (MIB),
> both dating from the commit that added them, 3fbe4d8c0e53 ("net:
> ethernet: mtk_eth_soc: ppe: add support for flow accounting").
> 
> Patch 1 turns on the MIB counter cache, which mtk_ppe_start() means to
> enable but leaves off, and turns it off again in mtk_ppe_stop(). On
> MT7986 that takes about 150 ns off each packet the PPE forwards.
> 
> [...]

Here is the summary with links:
  - [net-next,v2,1/2] net: ethernet: mtk_eth_soc: enable the PPE MIB cache
    https://git.kernel.org/netdev/net-next/c/161d2c41746b
  - [net-next,v2,2/2] net: ethernet: mtk_eth_soc: set MIB counting before a PPE entry binds
    https://git.kernel.org/netdev/net-next/c/6ed628e598a2

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



