Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCD3E606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 19:12:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IUkjxUHr;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oDDfnVua
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Date:Message-Id:
	References:In-Reply-To:From:Subject:Reply-To:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KCBI3mwgUG23Hw/fW8J8+ykoIDXZANaeWFrgFue4s6s=; b=IUkjxUHrdTydt2hwxlZynDoa0x
	E6SD1kwNZknUnazBBj0vnhPj/o8sWzclwEMQLwFEYKAlMTJEUU3gblTpyKyq+piHwfTZjlFMTi4ZU
	547cH4G6LmqzoasDQA5BFuB8yT0D68icKIF4qIJMniSyoGSr83XguxaNaQ1WhvT5G6qE0aTFAd0t2
	tuaHY0pCqW7lgrvd1d/T+ZU1MFsbXqCkmMarKK31gg+vtYNV+rpeXjfdV6J/JsJqh5q15BJKhEBsW
	rC2yasM9abZgKcXv5Ri40zbqynSjN+n3o6GuJrejn3h0emQw1BTU/UfIHiGhF0WV6jIn5bwoksZ/k
	8M/teEQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg5Hx-0000000BLFe-3UJU;
	Tue, 22 Dec 2026 19:12:45 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg5Hc-0000000BL6L-3RGB
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 19:12:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 91D904325B;
	Tue, 22 Dec 2026 19:12:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 793941F00AF9;
	Tue, 22 Dec 2026 19:12:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797966744;
	bh=KCBI3mwgUG23Hw/fW8J8+ykoIDXZANaeWFrgFue4s6s=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=oDDfnVuaUhQSMMaJRzNFRyg0hssQu0JK8l7BJkw/xdOaPcGZnh7IEvEUWdU8LxI33
	 2SVOwu0Px2qgil+1M52m9AKRxqXXr86zuRvQvCLcq9sxRwHK3Dn6wNMsBXN7LLPP46
	 YoEHCBPzISpYiE/gNSFgEKfTHn41LyZfgrPLggYRGROcAuyMzUfjI/7cA5yyIarfg1
	 zcx7OTR5FXGf+q8YRWieHLcl/mlRDNqw4iaZ6rLnSxjEziTYgRZcCb8AhaU5xuI1ra
	 dV6AvUUYQnFz6LR8eGkuDGQ4YezyB5rr8zfWDVyJS4n6/j+dGxi3oaV+oDcDxdDoMa
	 S6Jol+cAQFHKQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FA0D3808236;
	Tue, 22 Dec 2026 19:12:24 +0000 (UTC)
Subject: Re: [GIT PULL 5/5] soc: defconfig updates for 7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <d03eccff-966d-48d4-b19b-4d3b4d0f66f0@app.fastmail.com>
References: <9221c135-d5b2-47ed-bbc0-a226edc5ac10@app.fastmail.com>
 <be5bdc31-251d-429b-b211-690d58f781a5@app.fastmail.com>
 <635c4f16-b6b6-45f5-a656-e7d41d8028d6@app.fastmail.com>
 <f77ac266-08c1-463a-be3e-654bcde93e5a@app.fastmail.com>
 <9d9b755a-1db6-4f65-a62d-0dc9b505b067@app.fastmail.com> <d03eccff-966d-48d4-b19b-4d3b4d0f66f0@app.fastmail.com>
X-PR-Tracked-List-Id: <soc.lists.linux.dev>
X-PR-Tracked-Message-Id: <d03eccff-966d-48d4-b19b-4d3b4d0f66f0@app.fastmail.com>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/soc/soc.git tags/soc-defconfig-7.5
X-PR-Tracked-Commit-Id: e6553fd396a28330a017a6a961c596321b7d46b4
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: e51ed5144bffe60cda785c4f4cf1538450211eda
Message-Id: <179796674318.1112317.11265125211292761114.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 19:12:23 +0000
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

The pull request you sent on Tue, 22 Dec 2026 18:05:02 +0100:

> https://git.kernel.org/pub/scm/linux/kernel/git/soc/soc.git tags/soc-defconfig-7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/e51ed5144bffe60cda785c4f4cf1538450211eda

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

