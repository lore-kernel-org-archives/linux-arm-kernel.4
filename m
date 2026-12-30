Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA5A7606A691
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 15:35:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ftGGNTeb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Osaz4qk0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=r/nVWyo7ugMJa4iZKEcTRZfnjHQJn1ZewCKcjxKzh5o=; b=ftGGNTebHXiVoZ
	aRrEITV4EqCYttttkAfgYgmsRZy6XbJX8Ncqu8vVkNLzXzUw3Iwp3rU9fyDVmSX65xo4Pyw0g9M8c
	on6RcDvboHLBjWSqchIUGmlr7OARJ3t43ZBBUCMKj0hR1zwyW6rjXyj7mhFs7BBbtCkXnC3RuyZEd
	0AOp7k4HxojfxPMh9iCKxEXyLI4BCh2hVfBRyf4sp32giZIHM+9li/KPPeyknXHIxcM+MKGMwJxZv
	6oHojrK/LKt0EF2ZSqqhMMAVL7Hm333u+YUWCHJdgfQWEtTSvrBmx4reO6qF0Wela4VLsBGHHxe+T
	At/t9OM1hdCBQGD7mFDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xivht-00000005yht-3fiN;
	Wed, 30 Dec 2026 15:35:17 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xivhr-00000005ygt-1RPe
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 15:35:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6F2B76198A;
	Wed, 30 Dec 2026 15:35:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 941641F000DE;
	Wed, 30 Dec 2026 15:35:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798644914;
	bh=r/nVWyo7ugMJa4iZKEcTRZfnjHQJn1ZewCKcjxKzh5o=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Osaz4qk0B5No0B+lSQM+KjtfpIcVEWpDGmtUFKr3ynrQa8zL4l1Q1MhALgCfIZLt7
	 UXWDxm3mVayL6yGzP3yd5xv4NKwdqDU3pnpzUJ3l17QRwo8cGYTvh+a3WuyYrgY541
	 WBqNjuqBNSb+Ub5tIW0/Qxjk6xFMjdLe+lVffztwEU6rhb1iMrbCvcjfY+0pPklOS6
	 JvhL3X0NSFL0gbSY98GfhY6QS8YTS0Us0LmZeprzQaD/5KFFEF11H//sESpiq9hYcY
	 RYhyAaxI7NcbqOGeE9lnkGwrpRfhYPqtOUt7WjYS7fqfJKZj3JBrghaSs0zufoH5OT
	 s7Awk3PAIS03A==
Date: Wed, 30 Dec 2026 07:35:12 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Marek Vasut <marex@nabladev.com>
Cc: netdev@vger.kernel.org, "Christophe Leroy (CS GROUP)"
 <chleroy@kernel.org>, "David S. Miller" <davem@davemloft.net>, Andrew Lunn
 <andrew@lunn.ch>, Clark Wang <xiaoning.wang@nxp.com>, Claudiu Manoil
 <claudiu.manoil@nxp.com>, Conor Dooley <conor+dt@kernel.org>, Eric Dumazet
 <edumazet@kernel.org>, Frank Li <Frank.Li@nxp.com>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring
 <robh@kernel.org>, UNGLinuxDriver@microchip.com, Vladimir Oltean
 <olteanv@gmail.com>, Wei Fang <wei.fang@nxp.com>,
 devicetree@vger.kernel.org, imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org
Subject: Re: [net-next,PATCH v2 1/3] dt-bindings: net: dsa: Document
 optional MDIO clock
Message-ID: <20261230073512.5be05b96@kernel.org>
In-Reply-To: <20261230145707.213850-1-marex@nabladev.com>
References: <20261230145707.213850-1-marex@nabladev.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 30 Dec 2026 15:56:59 +0100 Marek Vasut wrote:
> Document optional MDIO reference clock and clock-frequency property
> which allows configuring of the MDIO bus MDC clock from DT.

tree's closed, unfortunately, and a cover letter please.

## Form letter - net-next-closed

net-next pull request for v7.5 has already been merged, and therefore
the net-next tree is closed for new drivers, features, code refactoring
and optimizations. We are currently accepting bug fixes only.

Please repost when net-next reopens after January 4th.

See: https://www.kernel.org/doc/html/next/process/maintainer-netdev.html#development-cycle
-- 
pw-bot: defer
pv-bot: closed


