Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E95F6606A330
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 12:46:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VXrQnKk+;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=ZvFO/YZg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Content-Type:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Eg7sNRv2Ry1CGYMrbcTTSifuT5UcnZTWXcfszRk5cd4=; b=VXrQnKk+On0PA5
	oUh0YZiXXKbqnkZ22KMzSxi2Gg7N1dt+rG/LWYOFabZ8sfcqcz+5BD80qUt4VXgUNN73lUr59cBwD
	Wb30CmFIC1JJaVWE62BnuJparEeoj7PqaYADQ9ImVzCsmDe0Za4bGJ+mXwzTld0X2bxJetcN+kCqx
	e19wDNqCdbH/8bq5aIoe3FUBKnmQ38MRIli85PpqVMxlnVL9Wsv1xAL2keUYywDiKZ8wqokY6OfWz
	VmaSRiedAe5FkHrWo2+UVd4qpuZb7qjNiJ57nf3F2gddNK2tzbp+fZ/7EFz5h3St2GZ3NcbJxR5zE
	UKymeqMIkoi1/mm7fk9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdXJ-0000000F4yV-1qz9;
	Thu, 10 Dec 2026 12:46:13 +0000
Received: from mail-m49198.qiye.163.com ([45.254.49.198])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdXG-0000000F4wt-2hB3
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 12:46:12 +0000
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7076a6992;
	Thu, 10 Dec 2026 20:46:06 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: netdev-bot+sinfo@kernel.org
Cc: boon.khai.ng@altera.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	michal.simek@amd.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net 0/2] net: Keep MDIO resources until netdev removal completes
Date: Thu, 10 Dec 2026 20:46:05 +0800
Message-ID: <20261210124605.151740-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179492685179.3291.7664135046736995469@kernel.org>
References: <20261117-571e631490-net-0@mail.sdu.edu.cn> <179492685179.3291.7664135046736995469@kernel.org>
Content-Type: text/plain; charset="us-ascii"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa25ffd519b03a1kunm81904ac993476
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCQx9LVklJHRhDHRlISU9NHVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=ZvFO/YZggv1X5rn87zzfcdsHQ+wZz3txrYY+EozrMkCb0FXFwtkM4GF1s+Qt0/JSq83yOeQe+MYwidZff094D6MjcYTOVpZiaDSEPaLXh3KtMCCgCmF7xcf/ChYodydw4cBFI4HEZ0NlfpXNiBxgxOO0hVPI6BehPEJWz3mCYlM=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=Eg7sNRv2Ry1CGYMrbcTTSifuT5UcnZTWXcfszRk5cd4=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_044611_477207_93357DCA 
X-CRM114-Status: UNSURE (   4.01  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Sorry, I don't have the Altera or EmacLite hardware here. I haven't
tested either patch on a board.

Thanks,
Guangshuo

