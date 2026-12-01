Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A18A4606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 03:00:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b5sQm0c5;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L1W6nGsy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=X57rjat6X3p+onDM33GqimKictXPtBMfTLDVhn3IdC0=; b=b5sQm0c5YYNt3t
	gH6N65HrQPE4OwOqgKPOqM9SimV9opQ5VaO7mFO8BrGLth64tXl5A93P/l5ayWbBlF20pxPE7QgLU
	OORB+3PvQHnYQigJN9j3I/YJwap4fhsF8EvlBtq1fDk6jMegI4xXBcYH7lKRG71kQoWQDjICKtObG
	k8Axc7Y8GcOf3p4Lo2ZiVFgbtip87uvfbgId9KXMIaS9BdbbE/+quUiog2bZjF8nuZ8fig2NvlXCd
	hsUx2QDHqP/6lOb/tbAx7qU/wLk0STSpZpBwMKxHJBcApak0qEfsN5LFx7oArIpDiczxB/+W3I7D3
	0MmfKxnJrxRob5LvXuGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYE6Q-00000006OHk-3zUF;
	Tue, 01 Dec 2026 03:00:22 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYE6Q-00000006OHb-0p7q
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 03:00:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E5AA543690;
	Tue,  1 Dec 2026 03:00:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEDC31F00923;
	Tue,  1 Dec 2026 03:00:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796094021;
	bh=X57rjat6X3p+onDM33GqimKictXPtBMfTLDVhn3IdC0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=L1W6nGsy9LKaiuwOo677xpWGK9nN9ifnFcpP7hr/ScUtuPB9HYJN9yI2OVu2b0JH0
	 DxTamQmJfugnaD+t0Mt04uNKfJLnQRVTH++tTaBesRuiqM+YKojAQ3m4+q2Y0SLJkv
	 N/o8LS3A9i4tCZtIcX82DVaMFIbxZy6RGc8WDHBJ/IjJYX0mbFD0n7ElIHOGVGRaqP
	 5Kz1s01aYCVZ9VDiXNzFtVFW9hhi9qjQ2jjv2nCR9hvTYLbM5v0bD9OWWBgqLwvsRs
	 bhdPVrsvLrOmVXLCqAZos5yC4qGFeqgZnjQc4L8dKRcfWAjsQvM97BVQkuccndrwZO
	 gq4RYhJNyE+Xw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AE90638068C0;
	Tue,  1 Dec 2026 03:00:21 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net] net: ti: icssm-prueth: Retain port node references
 until
 remove
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179609402024.4152033.509373486323324758.git-patchwork-notify@kernel.org>
Date: Tue, 01 Dec 2026 03:00:20 +0000
References: <confirmed-20261105-26-ee6bb3813c44@gmail.com>
In-Reply-To: <confirmed-20261105-26-ee6bb3813c44@gmail.com>
To: Yige Jiang <yigejiang86@gmail.com>
Cc: danishanwar@ti.com, parvathi@couthit.com, rogerq@kernel.org,
 pmohan@couthit.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux-arm-kernel@lists.infradead.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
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

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue, 24 Nov 2026 00:31:30 +0800 you wrote:
> icssm_prueth_probe() takes a reference to each available port node and
> stores the nodes in prueth->eth_node[]. Those references are released
> both at the end of a successful probe and in icssm_prueth_remove(), leaving
> one excess put per port after unbinding the driver.
> 
> Keep the references after a successful probe, since the stored nodes are
> used during teardown. The existing remove path and probe error path then
> each release the references only when they own them.
> 
> [...]

Here is the summary with links:
  - [net] net: ti: icssm-prueth: Retain port node references until remove
    https://git.kernel.org/netdev/net-next/c/48566dcaaee0

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



