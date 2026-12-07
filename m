Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AA3F606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 04:30:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SmIojdYV;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YrZbCyhq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zOlO6SGqLOngsXhsC179cTVwYOQAzejksw6LTe6OxMA=; b=SmIojdYV5VbrDe
	oTQANUk/MPysmqjVxVf/XGoQg/ioVx7zpHxiX/Gco45C2f3JFWhJ/EUahVWAFWauosP6XR37pBoOp
	t4YYImeznMRBcgPpjDZWZEbZU+kfMfiNU2gGVzbVx+ClUFEe9AU+RmAbl3cpS6xcU1rzc6em5umkr
	BwT9ulNOpjnCtjXPuU2bcIPu8N76yhr8OatL412uLU2P90Q8tAvAr/OB6oZqLHTduHyXeKPpJ+gsZ
	5+VmhlFTKjXd7eCCsCkDIZSmCqESPgq25igyxbflEM+CrLFNwhPuYAFgEP49L5ZEjklUPbC7jvO6M
	TDmeWW769LA8t1jHUe9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaQMh-00000004bk3-3s9Q;
	Mon, 07 Dec 2026 04:30:16 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaQMg-00000004bjv-20ks
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 04:30:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D27AB601D4;
	Mon,  7 Dec 2026 04:30:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2D491F00A13;
	Mon,  7 Dec 2026 04:30:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796617813;
	bh=zOlO6SGqLOngsXhsC179cTVwYOQAzejksw6LTe6OxMA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=YrZbCyhqd6BmEN2OEiqPLOQFP/G2lHihXqoFK5XRhAHQRsL9VuXd/b3e1XO90KDTw
	 ufiYAZgotPIQXkhqpbPajJ/y7iIYe5i6qpje7Ly9Mc7RPA2+VtUp3J28j2CAvltRMw
	 BcgMuefbFFFY9i1pm2HO94lXLFqcsFA21+0pLX81TnCX3ahqXIidaVqenrl5Q1kvm7
	 yLaruGGtAco3nOQfU/aXYkt9a5lrDvbA7kPndhixLpcjNbP/UYO/aTx6K0UboA10pW
	 amwI8qS/hoFQ9a0VKqjpoFplnbmnjWWEXAe7eluqv+MKB9XMAE203LUgJSeh0Ha/6C
	 Ah2l4b7sp79hA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96BC13808236;
	Mon,  7 Dec 2026 04:30:13 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net] net: stmmac: remove STMMAC_DOWN
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179661781215.3387864.4262140343375257412.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 04:30:12 +0000
References: <20261201091256.3000677-1-zxyan0222@gmail.com>
In-Reply-To: <20261201091256.3000677-1-zxyan0222@gmail.com>
To: zhu xin <zxyan0222@gmail.com>
Cc: maxime.chevallier@bootlin.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 andrew+netdev@lunn.ch, Jose.Abreu@synopsys.com, mcoquelin.stm32@gmail.com,
 alexandre.torgue@foss.st.com, bigeasy@linutronix.de, clrkwllms@kernel.org,
 rostedt@goodmis.org, ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
 john.fastabend@gmail.com, sdf@fomichev.me,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue,  1 Dec 2026 17:12:56 +0800 you wrote:
> STMMAC_DOWN was introduced by commit 34877a15f787 ("net: stmmac: Rework and fix
> TX Timeout code") to mark the window where stmmac_reset_subtask() runs
> dev_close()/dev_open().  However, the flag is only ever set and cleared
> inside stmmac_reset_subtask(), yet most of its call sites treat it as if
> it meant "interface is down".  That mismatch is not just misleading, it
> is the source of an interrupt storm.
> 
> [...]

Here is the summary with links:
  - [net] net: stmmac: remove STMMAC_DOWN
    https://git.kernel.org/netdev/net/c/86639dd80105

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



