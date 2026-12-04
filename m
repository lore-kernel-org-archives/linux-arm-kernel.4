Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85A8F606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 21:24:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v2R2LaiO;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hL5T7PYb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Date:Message-Id:
	References:In-Reply-To:From:Subject:Reply-To:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bVMzKu5my7RCe+JTJkRmBiB6NDwzFStm7XpYiypjxA8=; b=v2R2LaiOUWQDD8D22hhZS38Tlx
	b+V7ZTJS/HC5oaC3sWL+/Hm6GgjMALZG5KeOP+6yplqJISHy+uxn06I0dWFZQu9CQiUcdODd8ba2R
	ZQEZOkjU9OmJij9wyjrA51zO0reHM+juWP/Xaq9GgzPSZUgd3zvIOhtGNvlahkTRXa0FIGD7+Lx0u
	yZLYXRQTrrlQ7whFGbXLjOqKSaZXuFDH5mj7KnoMbTpV1O3FrIENhoF/gS3NUmBWDnmisj6b6IrED
	/Jx3ohjmA6iOww07TrsfbkgyM720IAzvAGR57zCZMhwnqNctzXkOoocI7PPAjK/tpJ60XhtRVhhgH
	wI7TqH+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZal7-00000001Wmw-1CXW;
	Fri, 04 Dec 2026 21:24:01 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZakv-00000001WmD-1Pfr
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 21:23:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6C46D60A77;
	Fri,  4 Dec 2026 21:23:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 251CD1F00936;
	Fri,  4 Dec 2026 21:23:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796419428;
	bh=bVMzKu5my7RCe+JTJkRmBiB6NDwzFStm7XpYiypjxA8=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=hL5T7PYb9sxTo7b9qlLO3sVVrnboiSNThhLkbzwN1YldNTw/Pw25S6pBpsnu5WtF+
	 Kdnx6gq8vkDmeoZOPo1peqBFYwgZ06RVPwn8rq2SDMk1pO9JF00nIUaR/XwWzq6cBi
	 y07qamxKhs9e5VLIl4lVfbPyP/Uh9YBKArx2AJQJh2Md1BrbBJYJRaWPMJhHQa/Ewz
	 tu7Zhwvpi1jgRhi/kvHP9T81Z6A4M0HvSdLdhPLIyCnN4WlFhmhv/tJt+yIzlzKDV3
	 mgc69Z4S81yhgR5iMl5rvg4DCuTPJoP5YPvNv+y9+q92sKV0PjVUcd6IEG6BehiHb6
	 8XQEWJqB8Fs3w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CC023808236;
	Fri,  4 Dec 2026 21:23:48 +0000 (UTC)
Subject: Re: [GIT PULL] arm64 fixes for 7.4-rc6
From: pr-tracker-bot@kernel.org
In-Reply-To: <axMgXHk4Y71nBPvm@arm.com>
References: <axMgXHk4Y71nBPvm@arm.com>
X-PR-Tracked-List-Id: <linux-arm-kernel.lists.infradead.org>
X-PR-Tracked-Message-Id: <axMgXHk4Y71nBPvm@arm.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/arm64/linux tags/arm64-fixes
X-PR-Tracked-Commit-Id: caf9636865a8d7ca367d119d68459fc20d627077
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 4df3737acb8f5e3a8728d9669edfa0f738f7c05c
Message-Id: <179641942678.1896328.5549884801401216027.pr-tracker-bot@kernel.org>
Date: Fri, 04 Dec 2026 21:23:46 +0000
To: Catalin Marinas <catalin.marinas@arm.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Will Deacon <will@kernel.org>, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

The pull request you sent on Fri, 4 Dec 2026 20:19:40 +0000:

> git://git.kernel.org/pub/scm/linux/kernel/git/arm64/linux tags/arm64-fixes

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/4df3737acb8f5e3a8728d9669edfa0f738f7c05c

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

