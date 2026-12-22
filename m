Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00F43606A334
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 19:12:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A2C4nRN5;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lGInCf5s
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Date:Message-Id:
	References:In-Reply-To:From:Subject:Reply-To:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CNyVxOJhjAlZ4POaz7LQED4v0jf19Ps16tC6HOUSg/Y=; b=A2C4nRN5iZHyaQNE9KhMalL8j/
	apkQLwf86yNjl8pKiTgLkWeXVZ7qg3ScykQpHYxepny+39+eltOdxz0gpLGusGhBqKVqtBBUZgDLH
	RdxqVL26o/ORTKuGwWJ4UJsdvpdHtuDi2NX97E5KIbPJKDgQ9bdxb785RtqewQLEgg/hm8jylW5Zu
	2/2YsGBJPi6miksI4mNL0eynXFoaJSmMqPrYOWWSBR/5K1yaVPMxqqPzoyM6SBpUG4D6z9DVYah4A
	vgIWHTSKsNVnGrqZQTcyxuV0Ai1F8/dDNJMQSWeywV3m3rpwwFGFqWBBxW2B8/3OWhf5eJnNHkkSR
	CP6pHKeQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg5Hd-0000000BL6o-2rrP;
	Tue, 22 Dec 2026 19:12:25 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg5Ha-0000000BL5g-1KDu
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 19:12:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1859D451F1;
	Tue, 22 Dec 2026 19:12:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F39371F01540;
	Tue, 22 Dec 2026 19:12:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797966742;
	bh=CNyVxOJhjAlZ4POaz7LQED4v0jf19Ps16tC6HOUSg/Y=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=lGInCf5sl0IBe0+C+uVKg1ywQP+aPbLHuNYsUzktMnR48M4Fw6ZwhaEl5vtNounVw
	 pEuHoug/mdy4UntnvLmmNWrDytfPf7e0mKDH3DmEQsCVRH0+2Ylfw8zmn6WP4y493o
	 RPlNxxg2ClFZirc3l/Vp/t5j8YMZZIyUl/uTEeNJSJc/8Qqm1Q+2EYUOUFoBQ+lBjT
	 Hq5RRyZQxQMSm3znJB3DcuVayhf2yAsGLmynluXs4js2e4Ixkh/C1N3mamTlB4CMak
	 SGx23quHEykAvMdIOsgxOjCkSOHGg/iBZbsOS2NjievwyKFb69GLBc8YWuOw/tAxl7
	 My3k+r5qfC9VQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9B103808236;
	Tue, 22 Dec 2026 19:12:21 +0000 (UTC)
Subject: Re: [GIT PULL 4/5] soc: arm updates for 7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <9d9b755a-1db6-4f65-a62d-0dc9b505b067@app.fastmail.com>
References: <9221c135-d5b2-47ed-bbc0-a226edc5ac10@app.fastmail.com>
 <be5bdc31-251d-429b-b211-690d58f781a5@app.fastmail.com>
 <635c4f16-b6b6-45f5-a656-e7d41d8028d6@app.fastmail.com>
 <f77ac266-08c1-463a-be3e-654bcde93e5a@app.fastmail.com> <9d9b755a-1db6-4f65-a62d-0dc9b505b067@app.fastmail.com>
X-PR-Tracked-List-Id: <soc.lists.linux.dev>
X-PR-Tracked-Message-Id: <9d9b755a-1db6-4f65-a62d-0dc9b505b067@app.fastmail.com>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/soc/soc.git tags/soc-arm-7.5
X-PR-Tracked-Commit-Id: e1e83c74d8313076e6ba7ee872631c1e8cd87413
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 935eb70bd3bdb1008233e89847115b6ac085d10a
Message-Id: <179796674042.1112317.9464401536384005835.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 19:12:20 +0000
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

The pull request you sent on Tue, 22 Dec 2026 18:04:14 +0100:

> https://git.kernel.org/pub/scm/linux/kernel/git/soc/soc.git tags/soc-arm-7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/935eb70bd3bdb1008233e89847115b6ac085d10a

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

