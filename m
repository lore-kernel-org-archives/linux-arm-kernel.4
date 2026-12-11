Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A452606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:44:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1GLOH0k7;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ExYyrtDZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Date:Message-Id:
	References:In-Reply-To:From:Subject:Reply-To:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VF9ESHYefRKsNlRZQwBo56lgZzAM+W/SimmbK8lUabg=; b=1GLOH0k7F1TQtkW0+v1Bh9Ww8o
	wej/1qzYept3Z6lsfYDiyF47MW3NK28CkBB2wJNmskXFGjlF5okjF5PDhc5436DsiDGf7XKSZ09PX
	XKtINzykTnH7cuSPPfBhZUWh9oBySVCUxhkE6OKJ+2K10yDWYDzceJWzxvSTocvkJbP8afHcdvmnv
	iI4+yobj9+3090+IcKKSIl2DSqoZpMp6JekzTTnsu4ozG274Grtgj8VrXVXMnjJMMmmnPhBs9otNu
	L4b2njhHLbM1bjrnekz0HEgr3UiNf7mwmnBcnvj59ctdi5pRgkEYSkCLPTz77GJeTfNATbAds9+ZP
	rDGps8ZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4fS-00000001VmH-1FX2;
	Fri, 11 Dec 2026 17:44:26 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4fR-00000001VlU-0LqQ
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 17:44:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8622060D11;
	Fri, 11 Dec 2026 17:44:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F3071F01564;
	Fri, 11 Dec 2026 17:44:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797011064;
	bh=VF9ESHYefRKsNlRZQwBo56lgZzAM+W/SimmbK8lUabg=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=ExYyrtDZonIG+D9cyrJeYoN3CV9WYHm6DjzNaVVRxXDg8GCL15TPTwXxf7vBpVINo
	 slOZKNIFnuSOaOcEngclBU96n6hGk2n1LVDa9oaA7KL7dYzZ+3MnhRY1tWgFyHgIks
	 kyJqMF37gDlebIkroALi8ms4hKL1nJSb/uycVPNbNjKLCGEZdedA+WoSEusIdQ4Q0z
	 WecoojdxEK9zVCW7qmCSFnH1iXeu+WrwE2pesRciFLtIYX9ePkoGgQ/kBnncv8R0Xk
	 aOcmi8x8l2bHarhNLWCgATTLvofs96D9BoXdzwYU24fBY9iNgIW5go8yHdr70VvqCt
	 eiQFDzfwBNNGw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CB3A391B071;
	Fri, 11 Dec 2026 17:44:24 +0000 (UTC)
Subject: Re: [GIT PULL] soc: fixes for 7.4, part 2
From: pr-tracker-bot@kernel.org
In-Reply-To: <3cc368eb-e97f-427f-a6f6-b2903422c664@app.fastmail.com>
References: <3cc368eb-e97f-427f-a6f6-b2903422c664@app.fastmail.com>
X-PR-Tracked-List-Id: <soc.lists.linux.dev>
X-PR-Tracked-Message-Id: <3cc368eb-e97f-427f-a6f6-b2903422c664@app.fastmail.com>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/soc/soc.git tags/soc-fixes-7.4-2
X-PR-Tracked-Commit-Id: 3d2181855c9afbde630e876f204a0ad8038fe676
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 80c9866ee460b253a89d97bb726e3d711b219d6b
Message-Id: <179701106279.839526.6733639927837121407.pr-tracker-bot@kernel.org>
Date: Fri, 11 Dec 2026 17:44:22 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

The pull request you sent on Fri, 11 Dec 2026 16:53:10 +0100:

> https://git.kernel.org/pub/scm/linux/kernel/git/soc/soc.git tags/soc-fixes-7.4-2

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/80c9866ee460b253a89d97bb726e3d711b219d6b

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

