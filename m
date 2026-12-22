Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EED4606A68B
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 19:12:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XlHoUC0I;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C8+Jmwgx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Date:Message-Id:
	References:In-Reply-To:From:Subject:Reply-To:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cvk4jHl910/lreZbeXs65dcR/4QkMBWdIrBhaYAgY9M=; b=XlHoUC0I7zkvzTHIZVV8OSm8vw
	WtoGCfbhrytAxQEyQoU7M6fh62/FCgm842pilmODd/HEI6vi7S+LYPyamrrW1fKiEDRkpkL7JMY6G
	LlL70PD3E99jWQv4f8rJUr8mJ57rLzmMNTUY0pWIZH3Z/X5RKddVfVc5w60NqAdswsLyVn6Ajjmrc
	0X89ANC4XjU69vqOpY4nfqI0MpjKf1k8JFC+xgrvHic+TT2L6CulVZ8nL5FWmFbap6yVhoqHFDDkS
	vrdmuJPRHWpQt7hnrTI12c/yEt7+4j5bCsoxTV27H94ajDIM0JXLl82WE/fVNFHvfzgkKdfHxX/rz
	RlQ9kbeA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg5HU-0000000BL4A-1grl;
	Tue, 22 Dec 2026 19:12:16 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg5HS-0000000BL40-33we
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 19:12:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1D1C6419B7;
	Tue, 22 Dec 2026 19:12:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2EDC1F000D9;
	Tue, 22 Dec 2026 19:12:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797966734;
	bh=cvk4jHl910/lreZbeXs65dcR/4QkMBWdIrBhaYAgY9M=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=C8+Jmwgxbinn71qiesRQcht8maAjrDJZnzdRFHF0xUd0Cm3iCiLtk4/bRvoYX30yt
	 0PoMPJfcYOkPQwxjKO/+B4DYv4yps+UAEoGTa0cwmFggKy6WhYHsEAauX/0eclWAoC
	 oqDKGxiLRWaaaSwybbihK0Q9QqQvA3QBZ+QSmLR7ZSw9ZPYef9/HSWnJa1MSUD/swk
	 EHQPUqmhH/nVdNJUboWw7jlW2UwdqOMygEd0cxCRCHjwFwXxLaXy8GD5QlTPIjOcTF
	 c/LMISZ/bWsVpIp12IDORhJz6F07u2TlY3KM63bJE/9INkjGY9RXE0lE9cEwg1JYZv
	 KjV83iySJPdiQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9D9F3808236;
	Tue, 22 Dec 2026 19:12:13 +0000 (UTC)
Subject: Re: [GIT PULL 1/5] soc: devicetree updates for 7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <be5bdc31-251d-429b-b211-690d58f781a5@app.fastmail.com>
References: <9221c135-d5b2-47ed-bbc0-a226edc5ac10@app.fastmail.com> <be5bdc31-251d-429b-b211-690d58f781a5@app.fastmail.com>
X-PR-Tracked-List-Id: <soc.lists.linux.dev>
X-PR-Tracked-Message-Id: <be5bdc31-251d-429b-b211-690d58f781a5@app.fastmail.com>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/soc/soc.git tags/soc-dt-7.5
X-PR-Tracked-Commit-Id: 4f023619e772f45ee3b6379dbc92fda0e64cbc84
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 2521c69a344d86524b8640edf315dd3788d88e6a
Message-Id: <179796673254.1112317.4871288035680431810.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 19:12:12 +0000
To: Arnd Bergmann <arnd@arndb.de>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, soc@lists.linux.dev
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

The pull request you sent on Tue, 22 Dec 2026 17:59:58 +0100:

> https://git.kernel.org/pub/scm/linux/kernel/git/soc/soc.git tags/soc-dt-7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/2521c69a344d86524b8640edf315dd3788d88e6a

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

