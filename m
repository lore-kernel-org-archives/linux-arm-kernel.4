Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DF03606A323
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 22:00:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mkwGYpM5;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L4lrKpxw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xN7ZSc/8Vruu7flrnzDLX4Ke/n+HGuwfGPllkvCbiuY=; b=mkwGYpM53vzDdu
	ft46TF647iKZDNBc1miV95XgUk2h7Oj7mRgYYVt3bU4Nmv37DTmL+iOO8L71wMRSzmhX5cnt4qFQ0
	i0Cmondqn/wX8HUBujTsQnyy0fhjUncQweV/sJs7UhKI5N7vd+k4eVfHOY2yKPm/EvOYE615OkdWc
	ETgfsztMPf06gAzEIWcViPmLf1KRkSN5Uj4Yqk5Md+oaLX6j5Eo7uSrHEPK/p+UyFMUNXHmwgTn6w
	A2opfIe2Y+OA7mb8lLAt9gLHjZPZHgSEzdTXN9RWSTy1dv14jvzVTR4wJMq2bfxVC5NZws12gY1/8
	jlHF9GBoLkQ/hfq7uaSg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeJWE-00000000UxU-30MU;
	Thu, 17 Dec 2026 22:00:10 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeJWC-00000000UxO-2wCZ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 22:00:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 238D042A5D;
	Thu, 17 Dec 2026 22:00:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 029F11F000DA;
	Thu, 17 Dec 2026 22:00:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797544808;
	bh=xN7ZSc/8Vruu7flrnzDLX4Ke/n+HGuwfGPllkvCbiuY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=L4lrKpxw8L0DFxOvCiRKoSLlLygkHbYQ0wIw/dPaB+GLid/PG6TyNhz3dw1tEzZfl
	 SFzwN6pA2n6RDVjIJreuqJI8zeCaBuGHHETYoguyrihZkfKktrDPLQdMatSGoqtKOb
	 gu4TaMC3iliD67ZQTzKvjNtZ4sA233gUckK6PNPDfTZDcjz1Vpj+G5GkjKoo45h4cT
	 JfSuD/fzK3tS1fUJAEwLUwE1pXXo/r9LrpMioovB493+ucuDCUR8JGT6rwAkD7L/RI
	 stzu+kGECDz4ZX3p9sEzP6qYHlMYlmlYRmi7am2s4CAH3NH59754viQYj/gK6HD/my
	 GLINaOgsEP1wA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9EE8380823D;
	Thu, 17 Dec 2026 22:00:07 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net-next v8 0/2] net: stmmac: add SL2610 ethernet support
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179754480648.737902.5864702009285769277.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 22:00:06 +0000
References: <20261215130541.17085-1-jszhang@kernel.org>
In-Reply-To: <20261215130541.17085-1-jszhang@kernel.org>
To: Jisheng Zhang <jszhang@kernel.org>
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 sebastian.hesselbarth@gmail.com, maxime.chevallier@bootlin.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 richard.genoud@bootlin.com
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
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue, 15 Dec 2026 21:05:39 +0800 you wrote:
> This series add Synaptics SL2610 ethernet support.
> 
> A consolidated MAINTAINERS update will follow once the subsystem series
> have merged, avoiding overlapping changes to the Synaptics entry.
> 
> since v7:
>   - update the description to address the latest netdev-bot+sashiko
>     issues.
> 
> [...]

Here is the summary with links:
  - [net-next,v8,1/2] dt-bindings: net: Add Synaptics SL2610 DWMAC
    https://git.kernel.org/netdev/net-next/c/d01dbe76fed3
  - [net-next,v8,2/2] net: stmmac: Add glue layer for Synaptics SL2610 SoC
    https://git.kernel.org/netdev/net-next/c/74620ee31890

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



