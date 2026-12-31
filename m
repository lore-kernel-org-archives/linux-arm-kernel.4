Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 098E8606A689
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 19:00:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h1niRd7C;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DgnyfEx0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QOjg/xM/y636RyIevPtZz3n8mgotrJf1IsbW2EdP+OM=; b=h1niRd7CCT3yDT
	uXGIP3JLvTi/Y4TuWRmbI2f0hdUDfu61Gjezzj57Ku2Lq8za5fKyXUA3AzY1jBYjCYyjDkbgjui8m
	dwI7sgq5/qsxAiqzBr5OXUdSrintuh8plcTGd/KELGfffFuabg9qAdUj7zc4CP6YuF3oGm1vB62m/
	yMs13F/tWfq/p5mN/YpNzLrID1xHjJ04uDvb2iOT77xA/v2m8/CZpHor+g2iv5gkeGTGmh9ZjBpPL
	HT+nKqf9+r6EplodqQnq8AOee4/8lfKiLwIFqohiW8mJma0jPYQTxyrCDbQX3iK/9WTG0/drbG0xZ
	Ut1Xe9joF0NuuGsKGWfw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjLNy-00000000R6Q-2ZIG;
	Thu, 31 Dec 2026 19:00:26 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjLNx-00000000R68-1wh4
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 19:00:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BB2BC40789;
	Thu, 31 Dec 2026 19:00:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26BE61F000CA;
	Thu, 31 Dec 2026 19:00:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798743624;
	bh=QOjg/xM/y636RyIevPtZz3n8mgotrJf1IsbW2EdP+OM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=DgnyfEx01NUjLJXdi6kTOzC0sG1kfaDFxpbMJmJOpT4/XRU5mPIz0bSwrQwgbDg8q
	 FiFxQH5S7s9uswNAzXq57Utw3Lsj/soGUGsHzv3XyN+9SDmdsQAGmaGLoHnT83xzqf
	 9T27V7Ijor5lPFEE0mTUg0xbnA82IRrLgV5lh2+8zsebNveshuhHvH4GikQmqXfu/5
	 ahWnzC8gYTXeV/ToqfTg53cHrujXoMmlYpIOXpChRL6uU1urLx1NN7CtcxUI09NhgM
	 usi9OcUokPmPdtnPSiF+sCtBWF2jcGgsvEpcqwAeJND+I3kv0yXzc3rZVvH/jYa+gv
	 y2ERDUQoPvx2g==
Date: Thu, 31 Dec 2026 11:00:23 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Conley Lee <conleylee@foxmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec
 <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, Rob
 Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor
 Dooley <conor+dt@kernel.org>, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 devicetree@vger.kernel.org, Corentin Labbe <clabbe.montjoie@gmail.com>
Subject: Re: [PATCH] net: sun4i-emac: add TX DMA support
Message-ID: <20261231110023.06772667@kernel.org>
In-Reply-To: <tencent_32965FD37C812A1B82C7C4BB70816129C706@qq.com>
References: <tencent_32965FD37C812A1B82C7C4BB70816129C706@qq.com>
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 29 Dec 2026 18:32:07 +0800 Conley Lee wrote:
> Add TX DMA support to the Allwinner sun4i EMAC driver and enable the
> RX/TX dedicated DMA channels in the sun4i-a10 device tree.

net-next is closed. And this submission needs to be chopped up into 
multiple patches. Please do that and try again in ~a week.
-- 
pw-bot: defer

