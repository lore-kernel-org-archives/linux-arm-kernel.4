Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9567C606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 20:30:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZzuO9Nq1;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SsggPt5i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gCQh1XT5KjUIJwhkeawRC4txXmhOjCTjIFNlRdBYazs=; b=ZzuO9Nq1j6OeLN
	97uePSprMz85zclwz2mlqV4oblqbfGk/N4w9elSuHepEPu58yaoW9mFCK5tbbbzOXrZLc++5fi/bz
	8Gxcsajs9XgFrAd+GMinfiIjlOu4kNi1n9osBjjpDbtCn4oX2SuyldWrkxijwdXZUeputn4RzzMVl
	otvQwgzvTREFNu5uqhomn+TBRATpN7IK5+q9sMkKc+dc0u18VIlY76vTuBmbyTWUkt4UTI6KBUwRP
	L62waASV9EegPvi2LDC1rCMrDsjVcYsgiHrWAE1mi672KUZqDXQ/lvzuU1//Z/s6LBpUJnO6SEOhA
	up8mQKQRFP3I2G7Utb9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeean-00000003cUy-3QBH;
	Fri, 18 Dec 2026 20:30:17 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeeah-00000003cRX-0RUd
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 20:30:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 259FF4598B;
	Fri, 18 Dec 2026 20:30:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 054C11F01821;
	Fri, 18 Dec 2026 20:30:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797625810;
	bh=gCQh1XT5KjUIJwhkeawRC4txXmhOjCTjIFNlRdBYazs=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=SsggPt5iDUzFdY2GbHZRfFBZyfxQyIQkbaQOxftOfjT8/u2pMwoWMwDA5yCX64gu8
	 k5vxJ48KkJKiUJpWg4+iwXr1E/HNo9NqjDfIKsTPQ3LnATPuB7tlc3Xh9Jxbx6nKLi
	 0D9LYOt2cP+UX7YU+aeXJgNoevl+9Z3T6LYoITdto6JEKXzYf5JSi41gjh03sNEl5i
	 5PflJXCRWzKnmAAuH01U1ZwLL9QSeLacKlXyS/hPMMg6ZBF5Jix4NX28FAJbL3X3fJ
	 zxjITtlOkRXfbrMu3OeGs41HARmPkGruglxNQD8X+rQj/L0dOY2pYuygUHq6PHYf04
	 40ReNMgHmS10A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EFEB8392ED58;
	Fri, 18 Dec 2026 20:30:09 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net-next v3 0/2] net: stmmac: dwmac-socfpga: route the
 auxiliary snapshot trigger from the FPGA
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179762580874.1942103.5861004652852282468.git-patchwork-notify@kernel.org>
Date: Fri, 18 Dec 2026 20:30:08 +0000
References: <cover.1797033254.git.jjc@jclark.com>
In-Reply-To: <cover.1797033254.git.jjc@jclark.com>
To: James Clark <jjc@jclark.com>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, mcoquelin.stm32@gmail.com,
 alexandre.torgue@foss.st.com, richardcochran@gmail.com,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org,
 muhammad.nazim.amirul.nazle.asmade@altera.com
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sat, 12 Dec 2026 07:29:02 +0700 you wrote:
> On Agilex 5, an external timestamp trigger driven by the FPGA design
> never reaches the EMAC. The EMAC's trigger input takes its signal from
> an HPS pin unless a bit in the System Manager selects the FPGA fabric.
> Nothing in the kernel sets that bit.
> 
> Patch 1 adds a boolean device tree property for an EMAC whose trigger
> is driven by the FPGA design. Patch 2 makes dwmac-socfpga set the bit
> from it.
> 
> [...]

Here is the summary with links:
  - [net-next,v3,1/2] dt-bindings: net: altr,socfpga-stmmac: add altr,f2h-ptp-aux-trig
    https://git.kernel.org/netdev/net-next/c/85bce15f95dd
  - [net-next,v3,2/2] net: stmmac: dwmac-socfpga: route the auxiliary snapshot trigger from the FPGA
    https://git.kernel.org/netdev/net-next/c/06d88ff060db

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



