Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42DEE606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 04:20:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EB7PuTfo;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IsvFJNWR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gwxH3AfneTSwa+hNXkzrXnxqoPYRy3OZh8BxO5cnyJM=; b=EB7PuTfoN47nkv
	k7zcHWEMadRoRUL++k+pg318UXD3KiJjr27uWZYojVCoNaDJ0iSuJpLeSSJqGUHLjmHoABbCTVklW
	H/kmOQxw7KQgbmmNEIENV3MBdgrJq9hPcPD3+BQfqZPPlLCteDjG1Xu7oGeRLo8LPQUPzG1B3d9lL
	O8Oc+9tJQztOQhm+aV7yaQ2xzeNsBFt/zhcOoAnBs3l793LBoylq+yJB5tnlCrOhmGmhtzfetWVSD
	PKqo0ZRlNAtG52qrdF0FSB0nzddY40QSoZp77qgJ5sokGc7D8+hHUR9eoq2ebd4YoxkTXAKZ6Md+2
	tdhju1fi4UZDsS/qwshA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbs7K-0000000HFjP-0Smx;
	Fri, 11 Dec 2026 04:20:22 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbs7I-0000000HFjI-1bcl
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 04:20:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C037C4506D;
	Fri, 11 Dec 2026 04:20:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A02D71F00A11;
	Fri, 11 Dec 2026 04:20:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796962819;
	bh=gwxH3AfneTSwa+hNXkzrXnxqoPYRy3OZh8BxO5cnyJM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=IsvFJNWR13j1CpoxDnNFH4yIrvzLNvByD6HUZ51oAJ5OlFqgV4neyUnkSy5qaRCtY
	 e6qW6z5zSgOlElbbeKUPq6azGSZzFp9pk8S8fuyF2PDEWNIas29fKCHJl0xCzen7nA
	 oP9MwJhanQWD+S+MT6aPnsh7tLNtWzjATr9Yhqi7TOgepZNrTHUsL5fGLjUoKDC8eJ
	 9NbvNp3ETzLBZlir8ncLLA7iv35KHuLXY8VyCbq2MAeD/43Wqr8DmFa2Bxw0QwgBiG
	 BpoVvlxgmmHxeJRAEi8zQCQSl1hOQfMsXgTYg7EN712pBjVs2DEv7XTx7yT1uMJLAD
	 klphE6dyfHGdg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96A493803221;
	Fri, 11 Dec 2026 04:20:19 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net] net: stmmac: intel: Do not call pcim_enable_device()
 on resume
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179696281815.4064330.8910500770022750571.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 04:20:18 +0000
References: <20261201-s2p-d103-v1-1-4304d05f8af8@mbzuai.ac.ae>
In-Reply-To: <20261201-s2p-d103-v1-1-4304d05f8af8@mbzuai.ac.ae>
To: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, bhelgaas@google.com,
 kwilczynski@kernel.org, phasta@kernel.org, netdev@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, linux-pci@vger.kernel.org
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

On Tue, 01 Dec 2026 23:14:13 +0400 you wrote:
> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> 
> intel_eth_pci_resume() calls pcim_enable_device() although the device
> is enabled in probe and intel_eth_pci_suspend() does not disable it.
> Since commit 77f79ac8de0f ("PCI: Remove struct pci_devres.enabled
> status bit") each call raises the enable count. Since commit
> f748a07a0b64 ("PCI: Remove legacy pcim_release()") each call also adds
> a pcim_disable_device() devres action. Both pile up with every
> suspend and resume until the device is unbound. The call does not
> touch the hardware, because the enable count is already above zero
> there.
> 
> [...]

Here is the summary with links:
  - [net] net: stmmac: intel: Do not call pcim_enable_device() on resume
    https://git.kernel.org/netdev/net-next/c/bbf93dd265fb

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



