Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D801606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 02:40:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B/dMDMnL;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cx1+aBmR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mvHxDJmksnoGIpfDm1EhRiCcG62MBz9JFxomnlqzSAo=; b=B/dMDMnL6m8O7E
	dVmDoFm6PNVkoSFcyw/EZ1VBKCMK7xkp3JtTnFrqwyJtOjPwhS+XlWWktoJ9MzvIfpbMaK0KCJBKw
	EEc7vvRY3grh+Sj2d7CRv9urT6DeguB/yK76v6KCJVDepJFGuKcz9O4ILc9N1qNvGZnKt4CbvWapl
	Iqq4JA65VWWLLsP6BtvqE9yzUCXmxs8tgebfOIwqPT4wk7f0pL1e2LO8PlST+YlMteQEA57rZnhg8
	2hmaDQ6W5mZh1RpwnJG0W7My6IOuIQT0AXLCkSFsxdQzp292DxrDOb3+n9PaAXNGatUTMSDfkl+so
	q71cwWfsWlD9REkV+mAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJDg-0000000GRoc-0VTR;
	Fri, 04 Dec 2026 02:40:20 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJDc-0000000GRnB-2zfp
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 02:40:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E3F1E621F8;
	Fri,  4 Dec 2026 02:40:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAB6B1F000C2;
	Fri,  4 Dec 2026 02:40:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796352015;
	bh=mvHxDJmksnoGIpfDm1EhRiCcG62MBz9JFxomnlqzSAo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=cx1+aBmR+CyeE6b9YNwW+a9silAzW/ZhW6/dGv/GFrcLeuRSUV0u2Ubx1xme0KR0W
	 9sl323OQSA/tqFVjeSdauHwOfuQ6Fde5/g08EPUzK5Forr8iSt86FZFgPJLkZslvl5
	 3KXUvo1CJzDR9m/yu2l4rI8pzKLWen15wp4nw+511RYCR3JuLdY7HTOwAnb3U2BEmD
	 kD5q6eUaHEDHzXFlf4je/LKTcDYcXJIjdHWDHniUel4ZYVOpoNlmZ/6iz4AThbgCU3
	 bKhSSOSLyBY7AJ++XJDL7PUQWAAb58ChB4iSQ+Q8SwP9DAmlkPRdUv9rq/tVzdczB+
	 N9ot+v1YH9F2A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 9D5333924A6F;
	Fri,  4 Dec 2026 02:40:15 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net-next v2] net: ethernet: cortina: Use
 devm_clk_get_enabled() in gemini_ethernet_port_probe()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179635201453.779478.5221702166865365006.git-patchwork-notify@kernel.org>
Date: Fri, 04 Dec 2026 02:40:14 +0000
References: <ecbd05cf-9dca-4901-b38a-897c1fc3dbb2@web.de>
In-Reply-To: <ecbd05cf-9dca-4901-b38a-897c1fc3dbb2@web.de>
To: Markus Elfring <Markus.Elfring@web.de>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 andrew+netdev@lunn.ch, christophe.jaillet@wanadoo.fr, error27@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, ulli.kroll@googlemail.com,
 kuba@kernel.org, julia.lawall@inria.fr, linusw@kernel.org,
 mirq-linux@rere.qmqm.pl, pabeni@redhat.com, linux-kernel@vger.kernel.org,
 kernel-janitors@vger.kernel.org, andriy.shevchenko@linux.intel.com,
 festevam@gmail.com, f.fainelli@gmail.com, Frank.Li@kernel.org,
 tobias.waldvogel@gmail.com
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sun, 29 Nov 2026 10:33:48 +0100 you wrote:
> From: Markus Elfring <elfring@users.sourceforge.net>
> Date: Sun, 29 Nov 2026 09:42:18 +0100
> 
> Replace the combination of devm_clk_get() and clk_prepare_enable()
> by a devm_clk_get_enabled() call.
> Delete a clk_disable_unprepare() call on an error handling path
> and in the implementation of the function “gemini_port_remove”.
> Drop the label “unprepare”.
> 
> [...]

Here is the summary with links:
  - [net-next,v2] net: ethernet: cortina: Use devm_clk_get_enabled() in gemini_ethernet_port_probe()
    https://git.kernel.org/netdev/net-next/c/7ac1e515a774

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



