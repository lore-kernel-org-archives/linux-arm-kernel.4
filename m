Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE40D606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 23:41:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EGAHltLk;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=agI5LqmK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9GYLtt95VWS7wp8437bmuLfwUZv3sUu7ksW/yGjBwp4=; b=EGAHltLk8vhaEo
	+FAR41rEuutIDEMk3dwTrzpwOkqfly0YSwrYzBarmhlYotT6MxxiUitTMjeA8n/0g16iHlRRUMaLz
	PeVxri5s6i3GehqdZoBVZb0as+7s3fnd3+PslDW8PE0RrQhQPxE8akw0YQ1DY5NCl+wDrsRRDOx7d
	QC72/zEc6+VlrYFT8S5edcQBIKpxJOQM1rNEYWcIDb5Es4ydGX7EtqLMFRRa8L81UJZtgHRgLBZ5L
	JLMjgZUgbSt86dppVnvQRA+Opp33TyWFIjV8HGK/WLLk8S/UOJW2WJrxb+0u+i74jXSYMIsrYcaTe
	uxSWQXdIHwmspbySQmdw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeL5z-00000000lX2-3LGA;
	Thu, 17 Dec 2026 23:41:11 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeL4w-00000000l3H-0Ytj
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 23:40:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DBCC340C10;
	Thu, 17 Dec 2026 23:40:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8E741F000DA;
	Thu, 17 Dec 2026 23:40:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797550805;
	bh=9GYLtt95VWS7wp8437bmuLfwUZv3sUu7ksW/yGjBwp4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=agI5LqmKEW+zKiL1z89G8mdjiknMMh1AITdbxLsUIn2NAi02fp1nmsiRJ81umBJn5
	 yb2ACO9Dgfueq7ixifFTeStWSk46VdI3x0KJiPt89eq1H7bDcxgNOiumjtPxxEfoR0
	 QdV4eTcRpOeJK3rSSUs1siE4ISGk/bauviLyXCMhtTPsUtsVEL+Mad73qZGCwia8nw
	 4fXh7hvoEfZ38KjtTIHXFoV1aFq9fuvH+j9CjphaN4eiGUmmB0mAK2/X1PXsoUqXfW
	 4jwwEdH9lt6CB3Kq3xeopVhtcVDQKmDk9LPy4iscQh/axwdimVhOjJQmeKXAJtdCfC
	 WozM91VTI4baw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACB9F380823D;
	Thu, 17 Dec 2026 23:40:05 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net-next] dt-bindings: net: sun8i-emac: Require the
 mdio-mux node on H3 and V3s
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179755080449.780663.13389428774553971444.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 23:40:04 +0000
References: <20261128-sun8i-emac-mux-required-v1-1-187490b1aa45@gmail.com>
In-Reply-To: <20261128-sun8i-emac-mux-required-v1-1-187490b1aa45@gmail.com>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, wens@kernel.org, jernej.skrabec@gmail.com,
 samuel@sholland.org, mripard@kernel.org, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Sat, 28 Nov 2026 19:00:43 +0000 you wrote:
> From: Arun Iyengar <aiyengar1990@gmail.com>
> 
> Commit 0569929d9799 ("dt-bindings: net: sun8i-emac: Convert the binding
> to a schemas") dropped the mdio-mux requirement for H3 and V3s, but the
> driver fails the probe without the node. Restore it.
> 
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
> 
> [...]

Here is the summary with links:
  - [net-next] dt-bindings: net: sun8i-emac: Require the mdio-mux node on H3 and V3s
    https://git.kernel.org/netdev/net-next/c/b8e0cb21dabd

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



