Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 718DD606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 00:29:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1BJLW0mR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P82lPK4s
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lBGG7U617vhe9kf1woB4dKgWU/qBCYnF/Bz8/KpayEg=; b=1BJLW0mR+UImXn
	TP/pS5bkU6IK11E6v5J25zaVwCS0klL4TA0gCGbdBs5Z6beO6SBgwutFxuo+LbU9MBWO8/J8dXYjQ
	N/5SCkx0BGDs7xE5AucsNIps6CWmo10HvzNrsQ04hXVHsNcCQBJzqtK6F8LQeL3bj5jehWOpsIaZj
	nV4Caagmvb+SfPqTOXYu0670CMemPv/tzY/i+PU9qyqmEqkrleH7xee6NSTTVi1beGWR/S1GkrKRW
	aFCnjo3bnPJ1zBe/HBfqdKybrpHZCumB3ANTZnTtHv8XlC+UgTBeiJQhom4QC9Y+Q02ihK7lVqXTG
	kReRUjavU7XPKxl2rtpw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xihZD-00000004pNW-2FyO;
	Wed, 30 Dec 2026 00:29:23 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xihZC-00000004pNM-1UrC
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 00:29:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B2AB341A54;
	Wed, 30 Dec 2026 00:29:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35A931F000D9;
	Wed, 30 Dec 2026 00:29:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798590561;
	bh=lBGG7U617vhe9kf1woB4dKgWU/qBCYnF/Bz8/KpayEg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=P82lPK4s//gPFOd6stR/PMogU8X3cLjTpCXl4vKDTZ0rPXcz7BQs9ty+mbGIdLpiW
	 bUlItvr08kk95d17I55ZGDETRoTEL1wZgfAMrLZh6/WYfj5tR7OFAje/CsSU6bcnmy
	 buJdLSMvDSvNadkDHl88KcqFlgBmuJ5/SIbIrieCMCcCl1URja3qurcJQUhI4DHcjY
	 iB47b6gLUFyPjfOdHF/WV8dLwJcZJcrWjT/yN94K2a/RouAyhwIoybx/odWpaDn8A6
	 p8hUTZ3ZP2PhylC8QSHRCsnf2kd4mn71hhALxssngWMOIcdQWXDGUR/S3QdTrwoQ+i
	 FpJzK/axj1CrA==
Date: Tue, 29 Dec 2026 16:29:20 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Maxime
 Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue
 <alexandre.torgue@foss.st.com>, Mohd Ayaan Anwar
 <mohd.anwar@oss.qualcomm.com>, Lorenzo Bianconi
 <lorenzo.bianconi@oss.qualcomm.com>, netdev@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH 0/2] net: stmmac: add FuSa error reporting
 infrastructure
Message-ID: <20261229162920.3fd23ea8@kernel.org>
In-Reply-To: <20261221-stmmac_report_fusa_via_uevent_ethtool_reset-v1-0-bdf8ec3767a5@oss.qualcomm.com>
References: <20261221-stmmac_report_fusa_via_uevent_ethtool_reset-v1-0-bdf8ec3767a5@oss.qualcomm.com>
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026 15:49:06 +0800 Hongmei Xu wrote:
> Functional Safety (FuSa) applications running alongside a stmmac-based
> Ethernet controller need two capabilities the driver currently lacks:
> 
>   1. Asynchronous notification when the hardware detects an error, so a
>      safety monitor can react without polling.
> 
>   2. A controlled path to request a synchronous full-device reset after
>      an uncorrectable error is handled.

Your series does not apply to net-next.
Please rebase. Please repost _no sooner than second week of January_.
(the development tree is closed for the duration of the merge window)

