Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B987606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 15:29:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z9ebWwzO;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IS8F6tmw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ko7lga++Wv6i9spY3WvFUh8bzc9en8SUmH5drZ5SFug=; b=Z9ebWwzOE9Fq9h
	3iAuIk1nu7rtJOmypzR9+wn2bKzcsAdWYNW2b2i1hVcdUMpHOCY7eGMKgI5ZazaoxXmz0lCI0DroZ
	5L3jG32GfT1QxSVMtRKp/6MQ3MOhRmjTfemDE9NRLPAT81YQC6uFgOEVwxVW1PWWi+73D/kafbmqn
	Jc0bhIv8jc5DcX6LpG+fw9VRdYpdFY98bzzYxAdYwAaFVZOP6TVnTekOdusYAv39q9eek3i4v3PIW
	WA++QI/rEeuTGSYv0l0NjJaRSsXveJZWMtP/HiCUltpWVgs1PhlyVvN9qnzmcEE+LrHOaT+OpEguL
	7TLWOwX33mjtnxDVyxtg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIqw-00000006S2O-1fZs;
	Sun, 20 Dec 2026 15:29:38 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIqu-00000006S27-2fDR
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 15:29:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 12FB16148D;
	Sun, 20 Dec 2026 15:29:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 386D41F000D9;
	Sun, 20 Dec 2026 15:29:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797780575;
	bh=ko7lga++Wv6i9spY3WvFUh8bzc9en8SUmH5drZ5SFug=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=IS8F6tmwQMZV82fZdhpbC7clYwMiFx9cn5bV9xJkDvmCImYiWj21pwpq96ZTBhgC7
	 S+e/+07QUm1qvPEljkuGBz4worjFM23iNtrMTN7KZZMVp22ctO4fU6DbYzUAuE+ONd
	 +vRyIGf5WxfDSsc1vnfgxcsM5UWMNwtDU/Xyik00F5h9IrMfQushpAUrSvpWUmPAxQ
	 C3uw6fCe4S0Ec4lK2dh82U3gWeG+ti0tzWNTGGK9JPUma875VIFE+GfPxtOH3gPgZM
	 Zzykihh0eup7P23mP4dtVrOvYNPxR3En9n3Od+hf+1WkrVDZWKSKRbbfDeynCJ+6+0
	 LY14EFHtwd/GQ==
Date: Sun, 20 Dec 2026 07:29:34 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: wei.fang@oss.nxp.com
Cc: xiaoning.wang@nxp.com, claudiu.manoil@nxp.com, vladimir.oltean@nxp.com,
 andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net,
 edumazet@google.com, pabeni@redhat.com, chleroy@kernel.org,
 richardcochran@gmail.com, andrew+netdev@lunn.ch, wei.fang@nxp.com,
 imx@lists.linux.dev, netdev@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v5 net-next 00/14] net: enetc: refactor NTMP table
 handling and add generic helpers
Message-ID: <20261220072934.40f97469@kernel.org>
In-Reply-To: <20261218030841.2664848-1-wei.fang@oss.nxp.com>
References: <20261218030841.2664848-1-wei.fang@oss.nxp.com>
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026 11:08:27 +0800 wei.fang@oss.nxp.com wrote:
> This series refactors the NTMP infrastructure to improve maintainability
> and future-proof the driver.

Didn't get to reading this in time for 7.5, please repost after the
merge window, sorry.
-- 
pw-bot: defer

