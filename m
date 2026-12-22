Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2B2D606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 19:12:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4wr92bnH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GqHxiOat
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Date:Message-Id:
	References:In-Reply-To:From:Subject:Reply-To:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xBdbgrLyWXe3nihb5m6w5d/TaKv7WHh7X+RWj6DSZF4=; b=4wr92bnHUYZWKW+KkKWX+cMwKH
	MRUSSPpSFmuJjRfeSA2rar6NbltChj60XtUMHiKHuh2Q8McU1ZCQyQq+vl0/Fb/FN2HwssrBA9KCh
	M4bqR0Au5zZ+booeeAJuFsnsDc3ALTfcfIdwsWOuFNAoN/FlE67VeBCvFW+LDS2rlfbPoL3V4gVk4
	4JIYPfkGk68DcuEIafcys8t8qcVbAxZce7UR9tfNq8lMHHB+MCna2eHILtNxEUvQ08WfWBBvoISW7
	zlPOh3LZmmPs0ecJcY50uexiUYRFQlemtXeLejjKm0RXPZHT6SXTIcKGEPeKmKYia8s7fh41lQvVf
	4EAWbxiA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg5Hd-0000000BL6k-2Ugr;
	Tue, 22 Dec 2026 19:12:25 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg5HY-0000000BL52-0OMC
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 19:12:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 88068605F8;
	Tue, 22 Dec 2026 19:12:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E9381F000D9;
	Tue, 22 Dec 2026 19:12:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797966739;
	bh=xBdbgrLyWXe3nihb5m6w5d/TaKv7WHh7X+RWj6DSZF4=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=GqHxiOatv3feGvoCoqZZpPlKoraD3odM6MqRj3BO6FPMzypWDGwP26v9+Rx34VSej
	 KeLTaMQnisnpczhpIW/fAGvO4ekMgd6yKDMLF1qsTEtzM/l3RlKppXb+VtWUOjSlO0
	 3rgLcki6fipcL07eeNCLvYWlPv2ExN4EPzMnpgKpA1j+W9ino6fclFyamHQ2YfN7E3
	 mnK3r0uCJxCP/Oy08v+Ti7XNgDaea+9jMCZDsGGyFbsPhEFQM3XWAPb92Ft5bGyoV7
	 noPBiOpOuIvmgR08uMlGN163hUVS6/5aJ+CqpcmezCoKNzCckTIXC1NQleEa0CFluu
	 yVagzaFrEWuwQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 329E63808236;
	Tue, 22 Dec 2026 19:12:19 +0000 (UTC)
Subject: Re: [GIT PULL 3/5] soc: driver updates for 7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <f77ac266-08c1-463a-be3e-654bcde93e5a@app.fastmail.com>
References: <9221c135-d5b2-47ed-bbc0-a226edc5ac10@app.fastmail.com>
 <be5bdc31-251d-429b-b211-690d58f781a5@app.fastmail.com>
 <635c4f16-b6b6-45f5-a656-e7d41d8028d6@app.fastmail.com> <f77ac266-08c1-463a-be3e-654bcde93e5a@app.fastmail.com>
X-PR-Tracked-List-Id: <soc.lists.linux.dev>
X-PR-Tracked-Message-Id: <f77ac266-08c1-463a-be3e-654bcde93e5a@app.fastmail.com>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/soc/soc.git tags/soc-drivers-7.5
X-PR-Tracked-Commit-Id: 68ab942374ed99a17bba38906cf993c8b5fc3013
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: b4c988386be9c4d19ff2c806f54e3835215c65b3
Message-Id: <179796673791.1112317.13385020898841184336.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 19:12:17 +0000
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

The pull request you sent on Tue, 22 Dec 2026 18:03:08 +0100:

> https://git.kernel.org/pub/scm/linux/kernel/git/soc/soc.git tags/soc-drivers-7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/b4c988386be9c4d19ff2c806f54e3835215c65b3

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

