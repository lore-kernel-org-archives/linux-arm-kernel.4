Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF748606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 00:42:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UoL/9sIU;
	dkim=pass (2048-bit key) header.d=mleia.com header.i=@mleia.com header.a=rsa-sha256 header.s=mail header.b=UyVp76eX;
	dkim=pass (2048-bit key) header.d=mleia.com header.i=@mleia.com header.a=rsa-sha256 header.s=mail header.b=UyVp76eX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0rmZ+0aVW67varGGWoWG0RCrQDScVY92RiYXIngBH1k=; b=UoL/9sIUIolO21
	men11vSC2jVx3vO9BmzVqdKSY8Rt4cahXWunvIEU926eUQBEi0I2SQkwBHxwi/SQ4vljUP++iK+LX
	B+zVmi5U3RFj2FSpMkgud+MmZeCoBa9skC8lJI6jy37pyFJpPbWTvxvNE3c3r2WVsz1FNF2TOJcVu
	r/I4Gev2PuCsh2V+/JyPKdzjOzf+3BlgN0msGHUtOx2GDCwwLqypIwLqjfOHkU0whBdGZLRfzLS7/
	BqjGEJ21yMLX5nN0900fVjkqkOn/XNv7L2KHU9eOQwEvelKrA4yfmKaFmWKFwshtrc+/j2803OW3F
	UdMbwLwBPlnvFdcrEzDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaMnk-00000004HPU-1c8r;
	Mon, 07 Dec 2026 00:41:56 +0000
Received: from mleia.com ([178.79.152.223] helo=mail.mleia.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaMng-00000004HOj-1Wip
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 00:41:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=mleia.com; s=mail;
	t=1796604110; bh=lrxug+wv4NUr7qmKRBeRWrXsqggVRQUYHyLAzNTA9/0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=UyVp76eXjvCMP3c7/B9a7s8pN+7MTItSuTo7/jyh83PibXfWXcekifeHOOaqTh8qR
	 N3yQ9WpF2UsnuomNNLHJq4rq9hxvCaSy4xLjg8IRRhtVnQWh/pU4/jdspswYQshZqk
	 ROXe95B8uT7dYsqy3yJhQdFeXhfwCtdGs8W+6BBdO0eKx4SB4yi/U1Urft/2ah9wUy
	 QFEQJlI3HXosXdAzFFGWhdJGcFjOqy1ildbosmmMWM8FbIBBRM7BjYdP4kXczhWNBu
	 1Q+J64xgs6hyLM1fwas86fSmF82imcDDCuRu5kG7EJ1Xq3IcK98mQH0JVrwqSk0YdB
	 Rmc7AnMY1AG0g==
Received: from mail.mleia.com (localhost [127.0.0.1])
	by mail.mleia.com (Postfix) with ESMTP id C659C417118;
	Mon,  7 Dec 2026 00:41:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=mleia.com; s=mail;
	t=1796604110; bh=lrxug+wv4NUr7qmKRBeRWrXsqggVRQUYHyLAzNTA9/0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=UyVp76eXjvCMP3c7/B9a7s8pN+7MTItSuTo7/jyh83PibXfWXcekifeHOOaqTh8qR
	 N3yQ9WpF2UsnuomNNLHJq4rq9hxvCaSy4xLjg8IRRhtVnQWh/pU4/jdspswYQshZqk
	 ROXe95B8uT7dYsqy3yJhQdFeXhfwCtdGs8W+6BBdO0eKx4SB4yi/U1Urft/2ah9wUy
	 QFEQJlI3HXosXdAzFFGWhdJGcFjOqy1ildbosmmMWM8FbIBBRM7BjYdP4kXczhWNBu
	 1Q+J64xgs6hyLM1fwas86fSmF82imcDDCuRu5kG7EJ1Xq3IcK98mQH0JVrwqSk0YdB
	 Rmc7AnMY1AG0g==
Message-ID: <9bafd781-0be6-48c9-935c-bba06214139f@mleia.com>
Date: Mon, 7 Dec 2026 02:41:48 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] net: ethernet: replace GPLv2 license headers with
 SPDX-License-Identifier
To: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
 Paolo Abeni <pabeni@redhat.com>, bui duc phuc <phucduc.bui@gmail.com>,
 Li Youhong <liyouhong@kylinos.cn>, Frank Li <Frank.Li@nxp.com>,
 Andrew Lunn <andrew@lunn.ch>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Jakub Kicinski <kuba@kernel.org>, Rosen Penev <rosenp@gmail.com>,
 Marek Vasut <marex@nabladev.com>, Bjorn Helgaas <bhelgaas@google.com>,
 Takashi Sakamoto <o-takashi@sakamocchi.jp>,
 Danilo Krummrich <dakr@kernel.org>,
 =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig_=28The_Capable_Hub=29?=
 <u.kleine-koenig@baylibre.com>, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 linux-stm32@st-md-mailman.stormreply.com
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>,
 Marcin Wojtas <marcin.s.wojtas@gmail.com>,
 Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Simon Horman <horms@kernel.org>
References: <20261206222830.341855-1-enelsonmoore@gmail.com>
From: Vladimir Zapolskiy <vz@mleia.com>
In-Reply-To: <20261206222830.341855-1-enelsonmoore@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.8.0 (BSD) ) MR-49551924 
X-CRM114-CacheID: sfid-20261207_004150_848630_DB113712 
X-CRM114-Status: UNSURE (   9.29  )
X-CRM114-Notice: Please train this message. 
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_004150_848630_DB113712 
X-CRM114-Status: UNSURE (   9.86  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 00:27, Ethan Nelson-Moore wrote:
> Many Ethernet-related files in contain GPLv2 boilerplate text in their
> header comments. Replace this text with SPDX-License-Identifier
> comments. Also take the opportunity to remove the file path from the
> header of one file, which is bad form, and fix a small formatting issue.
> 
> These changes were largely scripted.
> 
> Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
> ---
>   drivers/net/ethernet/allwinner/sun4i-emac.c         | 5 +----
>   drivers/net/ethernet/allwinner/sun4i-emac.h         | 5 +----
>   drivers/net/ethernet/freescale/fec_mpc52xx.c        | 6 +-----
>   drivers/net/ethernet/freescale/fec_mpc52xx.h        | 8 ++------
>   drivers/net/ethernet/freescale/fec_mpc52xx_phy.c    | 5 +----
>   drivers/net/ethernet/freescale/xgmac_mdio.c         | 5 +----
>   drivers/net/ethernet/marvell/mvmdio.c               | 5 +----
>   drivers/net/ethernet/marvell/mvneta.c               | 5 +----
>   drivers/net/ethernet/marvell/mvneta_bm.c            | 5 +----
>   drivers/net/ethernet/marvell/mvneta_bm.h            | 5 +----
>   drivers/net/ethernet/moxa/moxart_ether.c            | 5 +----
>   drivers/net/ethernet/moxa/moxart_ether.h            | 5 +----
>   drivers/net/ethernet/stmicro/stmmac/dwmac-generic.c | 5 +----
>   drivers/net/ethernet/stmicro/stmmac/dwmac-lpc18xx.c | 5 +----

Acked-by: Vladimir Zapolskiy <vz@mleia.com> # NXP LPC18xx

>   include/linux/davinci_emac.h                        | 7 +++----
>   15 files changed, 18 insertions(+), 63 deletions(-)
> 

-- 
Best wishes,
Vladimir

