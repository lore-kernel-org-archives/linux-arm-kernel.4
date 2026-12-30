Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ECBD606A68C
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 02:41:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h+PlNEaW;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VJAS4gvK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CXRLRTmYChWjPiCq1EaX8IgODpqEwwMAMUTw2VAJisQ=; b=h+PlNEaWRdQFMA
	pMSI7IyBEinT/AT1NhR8OAaKwETiHj7utQcG8QMz5K263HV1fROyu39W4O1e5aivA4o63xipreeX4
	Zmo2tvIHUEIoKzMTkv20jTWznM0dDJIuf4owCGxIp7EPu9QmXk40bm1WpHJcGIP81Osr0ZxvriR0H
	gljtePsPGncqwK556M9x0VuRJiS6mPEiJ5N4a+AL15XSHtLCVoE/NpsSDxmuGdcQjcd1qmnVgZA5g
	qxH7mkMTQN+ikG5JYwVhA1NIJUzVcVpv+Z1UV4l4FdljlhwMDWSZrpKJ7rjNsiaJtfRajiu1f8DNK
	Y5dE5yB58AiHJtKmGUmg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xijcf-00000004xti-100i;
	Wed, 30 Dec 2026 02:41:05 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xijcd-00000004xtO-42tx
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 02:41:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 67B9842F51;
	Wed, 30 Dec 2026 02:41:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 488411F000D9;
	Wed, 30 Dec 2026 02:41:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798598463;
	bh=CXRLRTmYChWjPiCq1EaX8IgODpqEwwMAMUTw2VAJisQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=VJAS4gvK7MyqT6/Zz/CAfNJanVKM+TnYdgUabGPC10Snaap7WKu/gdL2SKntK4l6z
	 0rpaL3aE2ZeLdd+po1LBxDTdjjCax77+ZllpFmgdSSHbP4Bbt78FqVYt9b79tSN3LG
	 OA6HyuazVmbhaBtFli4tYFFZkVPdsrauwPjc2NuDNCkpxM5X4PD2TcB+13iXQDQE8D
	 WQr2WRyATDwngmvy5zs2q5Vy/xKGN4zmODYT8O+oSCn3DanSqro/4ZxryIBHFWMtXu
	 WVhCxtbiKrqGsJhOt/VXtQ/1xbw1E4ve4JT5i7mbnK76ebtr3uTk9KhWhJeaBl4Q92
	 TQJi3fvZHf41Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3D2B4380820F;
	Wed, 30 Dec 2026 02:41:03 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net] net: stmmac: restore xmac RX checksum depth limit for
 DWXLGMAC
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179859846180.3146947.12128403194144426058.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 02:41:01 +0000
References: <20261223-stmmac-fix-vlan-coe-dwxlgmac-v1-1-f02b13b92346@oss.qualcomm.com>
In-Reply-To: <20261223-stmmac-fix-vlan-coe-dwxlgmac-v1-1-f02b13b92346@oss.qualcomm.com>
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 he.peilin@zte.com.cn, netdev@vger.kernel.org,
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

On Wed, 23 Dec 2026 14:18:46 +0100 you wrote:
> Commit 5fdf704fbde9 ("net: stmmac: remove software VLAN tag stripping")
> made stmmac_has_ip_ethertype() trust the RX checksum engine for a single
> in-payload C-tag (VLAN_ETH_HLEN) on every core without RX VLAN offload,
> as reported by stmmac_rx_8021q_offload(). The intent was to keep the
> previous behaviour, where only MAC100/GMAC, which used to strip the
> C-tag in software before this check, accepted such frames.
> 
> [...]

Here is the summary with links:
  - [net] net: stmmac: restore xmac RX checksum depth limit for DWXLGMAC
    https://git.kernel.org/netdev/net/c/c5728cd172c8

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



