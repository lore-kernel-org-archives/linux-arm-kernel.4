Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77DF8606A334
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 14:48:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3FUdTE+U;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TAHfBYxL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=; b=3FUdTE+UOyi7Nu+NmQH+pyXCnS
	55Ms4Kf2rRCc5QqBXXXoul3uuuvV9lcSWlA7zt2hUZZAC86MUVqmJ8QBwCRyVESYP4TGpDM515b2P
	4grAWfzGgWXf6v4rmKlK1oOjWZgmauNw5OBXuONM2aFFZL3T5fyznUsoePwEvB6WCrafStikvOwWK
	rCeIWhEiAmPBv46bJ44OJkZFDh1tvlZePcOLVDEsP22fnIjPJgm3GWucPvmbFStSV8SlVyXvvCrjw
	syTA0r03aSsIIBLipaIGEoOXmPIPvU7aywp305/ctgI1r5wq5Iu+Q+wSJ6xSMN08gw7Teidqqs66k
	AVllNpww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcOOO-00000003CBP-2KYQ;
	Sat, 12 Dec 2026 14:48:08 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcOON-00000003CBJ-47Gv
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 14:48:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6AAD0401B5;
	Sat, 12 Dec 2026 14:48:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE1161F00936;
	Sat, 12 Dec 2026 14:48:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797086887;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TAHfBYxL7izlA+Od/iA82uLin/J4J4xP3dkN48nmXke7b1QVj2RLoLo6CyskDqOhF
	 ViUtLDweNyLsN6kebmrXTOsA0GVZNKb0TG2dtnKbzInYpN8pcX34V9PtTnuzscIw2H
	 GNFj5Tgo5cr2TkfjnwbUBAOybS5oRdUXDSNIyHC8TO6r2QRz36SUP7EvyxC2UHFCoV
	 83jmNynqmYqWk0Fpyj8v8PMQ5f5bPgCwRxrWltaS6rALapV6CCNTzUi8d8FhAItaLf
	 eK7yjMe1Y1HQ/rr7MGnK0y13j/+7l52EThDb0wSBI856ZhUVASVtj6KI5F2/Vh+dZf
	 WEp3HyQ0ducDw==
From: netdev-bot+sinfo@kernel.org
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Vladimir Zapolskiy <vz@mleia.com>,
 Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>,
 linux-arm-kernel@lists.infradead.org, netdev@vger.kernel.org,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH net] lpc_eth: initialize NAPI before requesting the IRQ
Date: Sat, 12 Dec 2026 14:48:06 +0000
Message-ID: <179708688623.3307.16798889952425145601@kernel.org>
In-Reply-To: <20261212144537.3792475-1-yuanfuxie@stu.pku.edu.cn>
References: <20261212144537.3792475-1-yuanfuxie@stu.pku.edu.cn>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.

