Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B63B606A698
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 02:41:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FxqVWms2;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RsF4fGsx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7ZwAB/EYlJioxPUP3Tp7g6M6w349/AzZvdp9ClxF5wk=; b=FxqVWms2858NXg
	YogeCc2Rw9EhLB2P4ecPPjIhvqHTVpKO4rfElsr2kGj5wi6HNVYYczqstZ0lud+Mfl8fumNRmDAn+
	G01xGVoaL2YDPJ3ShyLH+T78q0pkMoiyNfQMjYUir/Fxy7LsnlibdVyJcz4vdO65zjCREkua5U+qD
	bm7w79eEkjiGgbRvfjMWnwtcXQrwBk4FfreTTi5tAHT8JVmwrcG96uRkIcchM800zvb5xJlVBYab5
	1EE8U0CJAVM8fS9q7FKPXYIH7IrI9CzkmngwHodlYeMsdQSBO6AjHty17ZlImviOzbHKjNUQyyFtC
	09C5tXidI4RMCUJsQjvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xijcp-00000004xxt-1S9u;
	Wed, 30 Dec 2026 02:41:15 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xijcm-00000004xwn-2j3d
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 02:41:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6605940BA3;
	Wed, 30 Dec 2026 02:41:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4546F1F000DD;
	Wed, 30 Dec 2026 02:41:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798598472;
	bh=7ZwAB/EYlJioxPUP3Tp7g6M6w349/AzZvdp9ClxF5wk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=RsF4fGsxWo4GFWLAO8F1PLyZtujPJccScnZn5D/e+sfskPMdAMo9kICMwaeu/eBCW
	 4xwSABjF7H/SzsSnmvzElC6UMh+EFIOdhf0izxYAE90wUQjajsrezTry9GliDMQL/b
	 NPt6Dm36Qn3xdsf5gYzkL3NCAMIZBrwy5h2ssL/U69jErWuoDoIpzdSsyOgCHfSjEL
	 hsKdtd9Kk4/aMSHE8lngTh7Qh0Z5mSeIgMW0YxtkobxixYckTM52DrSYyqNXsZRUfC
	 f0eVvbXImbYSf0mvzDvHneQ/jkd2nYX/TRtlNOEdKRmLWBMuAuMvI6Av/FHUdA26hF
	 Kaq9/PqDZrJCw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3CCD2380820F;
	Wed, 30 Dec 2026 02:41:12 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net v4] net: stmmac: bound XDP TX buffers to the
 descriptor
 length limits
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179859847078.3146947.5353559988780204464.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 02:41:10 +0000
References: <20261223-stmmac_xdp_tx_unmap_fix-v4-1-b0358259cbd8@oss.qualcomm.com>
In-Reply-To: <20261223-stmmac_xdp_tx_unmap_fix-v4-1-b0358259cbd8@oss.qualcomm.com>
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me, boon.leong.ong@intel.com, wens@kernel.org,
 netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 bpf@vger.kernel.org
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

On Wed, 23 Dec 2026 13:59:27 +0100 you wrote:
> The XDP TX path programs each buffer into a single TX descriptor and
> stores its length in the buffer1 length field. The width of that field,
> and whether a second buffer is usable, depends on the descriptor type and
> DMA mode:
> 
>  - GMAC4/XGMAC use a 14-bit B1L; the driver caps it at BUF_SIZE_16KiB.
>  - Legacy enhanced descriptors use 13 bits (ETDES1_BUFFER1_SIZE_MASK) in
>    chain mode. In ring mode a buffer larger than BUF_SIZE_4KiB is split
>    into buffer1/buffer2, but the XDP path never programs des3 (the buffer2
>    DMA address), so the DMA would read buffer2 from a stale or zero
>    address.
>  - Legacy normal descriptors only have 11 bits (TDES1_BUFFER1_SIZE_MASK),
>    and ring mode has the same buffer2 problem.
> 
> [...]

Here is the summary with links:
  - [net,v4] net: stmmac: bound XDP TX buffers to the descriptor length limits
    https://git.kernel.org/netdev/net/c/b7c4466894b2

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



