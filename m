Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48670606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 17:40:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3EoX/GXc;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jdNMINes
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cMVZ2yWEOvXArOzDukdJz98fAnPZ246TlNAIDc0+rlQ=; b=3EoX/GXcDhTRqn
	yY7P+2EKzFJAPpnjzN7QWTb9rLQw2fx8b/YdwdVDS0wqgaOzCMcJXiBurwbTvtYQlHFFEdU8MaA4K
	gyfB/D728c0pVhnILjOmm4BiwLOeGtOTStfB7rXo/mcF1uRkMvwVe73lGkCJhAefttMBaofhptRCc
	FDxxON8JTfSlAKK3K8MilNGJUKlQXbhUS5MuMdUVtJgg6muHJtvQSLlftvOHRH8wW8aXkef/svcWZ
	juVJcHd/EBxOQLvxkRRfML8MvjRLSdQKxvxj6ms4wyrlIB/+BbxUbm79bsxBOBxthMTD4hIkTnkmz
	SClcDOXqzmqIl5GD41wA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXit5-00000002JiJ-3rJv;
	Sun, 29 Nov 2026 17:40:31 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXist-00000002Jek-2Eia
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 17:40:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 029246181C;
	Sun, 29 Nov 2026 17:40:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B0231F00931;
	Sun, 29 Nov 2026 17:40:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795974018;
	bh=cMVZ2yWEOvXArOzDukdJz98fAnPZ246TlNAIDc0+rlQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=jdNMINesOzjMN/P1ddVs55uM5jJGG9ksfpRsdcjdcIy1W5j1EzwhgaQ2Enh8em5QR
	 OvqUOGU1CdiOQ/dULImth/ZSvndf5Lgmqjciet9RpGgotRd5GccsNMs8HZi2JyKeDq
	 VLrFiJKMT+6i+cpNcbPAK1aWjJ9RfmYRGi++KYhZIOX1uYtXMMfeq1hOgcgkSpWMeV
	 Wbp+OOfGb7SZEOX8V9sBfutmGsl1SvdbWUxIkuP63WERkgEd7big2QHRdBsU42Itsw
	 w8aaSwAcJDKxvKd2+WLipvBD3mmuhSIWY+HsCogJSNjF+n19pOukaBpzz5+bTOQmYx
	 I1RoNNOeLSOZw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 71874392B1FE;
	Sun, 29 Nov 2026 17:40:18 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net-next] net: microchip: vcap: initialize the top address
 of every VCAP
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179597401699.2373400.2418002757558145283.git-patchwork-notify@kernel.org>
Date: Sun, 29 Nov 2026 17:40:16 +0000
References: <20261123-microchip-vcap-top-address-v1-1-fd1953fad422@microchip.com>
In-Reply-To: <20261123-microchip-vcap-top-address-v1-1-fd1953fad422@microchip.com>
To: Daniel Machon <daniel.machon@microchip.com>
Cc: horatiu.vultur@microchip.com, UNGLinuxDriver@microchip.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, Steen.Hegelund@microchip.com,
 netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org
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

On Mon, 23 Nov 2026 15:55:04 +0100 you wrote:
> The sparx5 and lan966x block init helpers initialize the address range
> of each VCAP instance, from first_valid_addr to last_valid_addr, with
> the VCAP initialize command. They pass the range as a count of
> last_valid_addr - first_valid_addr addresses.
> 
> The range is inclusive at both ends and holds one more address than
> that, so the top address is never initialized. It keeps whatever the
> TCAM held after reset, where it can match traffic until a rule is placed
> there.
> 
> [...]

Here is the summary with links:
  - [net-next] net: microchip: vcap: initialize the top address of every VCAP
    https://git.kernel.org/netdev/net-next/c/9b9cf2aa834e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



