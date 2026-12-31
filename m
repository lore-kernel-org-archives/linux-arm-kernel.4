Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96CD5606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 18:12:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ys79a/Gx;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QeKOQd7L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Date:Message-Id:
	References:In-Reply-To:From:Subject:Reply-To:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sy6nOprNicoROcs9kuu5q8kLujo8IsKYL772vXT2Hr8=; b=ys79a/GxSpmu1R/G0I1b/wpAuK
	fzeN2QnEdVCBD1ECjX2vzpYQqAkEjKVGyNiL6zWUK0YmO718cTdZAUOJXwyKjc3bUkBzSVuHA2ARq
	GLelDMvwQp2N2LXvk5EnRfEPoWzm4qI3G8g0J7Rae/ndGz9gLwnhD+dflW9Ab5I4ofcZA4zOtmxyV
	ddXFn+iZdPcTtz/PN/VereP9UpmNwNu+/kJKNVfI/0ZfK8NCz26VsY4is0kHsfn+OD2Gw3VPLna2I
	A3JdSjvuo60gHlwjBHC6Y6K+OeOYCRbJcIPw0rG9cKbROZMkssstgLE7qrh65vssXsyES1A8BNZil
	7G3I9PHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjKdZ-00000000Oq2-0gKn;
	Thu, 31 Dec 2026 18:12:29 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjKdY-00000000Opv-0yG7
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 18:12:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6004C60CFA;
	Thu, 31 Dec 2026 18:12:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1870B1F000CA;
	Thu, 31 Dec 2026 18:12:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798740747;
	bh=sy6nOprNicoROcs9kuu5q8kLujo8IsKYL772vXT2Hr8=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=QeKOQd7LD6Z0aaf8jyf9+Tb/Esyzpwxy5aLiOWaZ0C1WVrNFXF3hyC/ff4fpNT0+T
	 BB1FyYqctgPZHgzm743UxNTjUmP3BtvsQMjc2Qp56N/JOlzk/zZcEUK5/PANq8mogR
	 ZxUDC9fKYSFpOO0sa0tNi9pxCnG47JSkDFFL2sU3Jr0lwOpZGhroUBMFFIhgXcloBj
	 mtzeicXec+lSzYPomPh+xTu6+jwJ3zEL8newoQvUjjIu/GAL74LuWasESSLMMOsk3S
	 shfLHIDSsKlPIziccUqigl3pQ/vPEvQj6mORCLski1CIZd/ezLKfBcNp+rxLvLJgu9
	 JYbqeCD0S33EQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id F3FAF380820F;
	Thu, 31 Dec 2026 18:12:26 +0000 (UTC)
Subject: Re: [GIT PULL] Mailbox changes for v7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <CABb+yY1t0BJa9OHo767XM3gegKfR9y6dj4jtcrZmHwt5_Lk64w@mail.gmail.com>
References: <CABb+yY1t0BJa9OHo767XM3gegKfR9y6dj4jtcrZmHwt5_Lk64w@mail.gmail.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <CABb+yY1t0BJa9OHo767XM3gegKfR9y6dj4jtcrZmHwt5_Lk64w@mail.gmail.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/jassibrar/mailbox.git tags/mailbox-v7.5
X-PR-Tracked-Commit-Id: 378d1cd62e071d086eec9aa9a0a480d432861fcd
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: cf86e7a73ca92a2cb389b52d8234bac1f68aebf6
Message-Id: <179874074572.4127815.10202724716261283762.pr-tracker-bot@kernel.org>
Date: Thu, 31 Dec 2026 18:12:25 +0000
To: Jassi Brar <jassisinghbrar@gmail.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, linux-arm-kernel <linux-arm-kernel@lists.infradead.org>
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

The pull request you sent on Wed, 30 Dec 2026 15:18:37 -0500:

> git://git.kernel.org/pub/scm/linux/kernel/git/jassibrar/mailbox.git tags/mailbox-v7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/cf86e7a73ca92a2cb389b52d8234bac1f68aebf6

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

