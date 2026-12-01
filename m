Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81C5D606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 17:59:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i5ienh1E;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FcXnduiD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Date:Message-Id:
	References:In-Reply-To:From:Subject:Reply-To:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mpQXxJ6ZSmaDFxMZuJLqJTKDXK8PVgpcqUigngs5ilk=; b=i5ienh1EbIJEd2BzV/zizHbPvn
	0abPenDw8C6HkqvH6Fc30Z8gni/CDqd/kXXQNvk6xrj0I6+8/VWsUiAT4LgKGPKSxtP7kTLC3BZDe
	x0c9N/MXJWXrT8pz0uFeTCewN2MC/cdw9tpLDC0A/DlFZeB9cXzWFfdYTquOibAk115ZaIxQjsCeH
	DAnLQmPENV4efGFU14PBhm/59qT5zlFnWyP5hnZCcjhDf6xN+HhU/ElWFIhqKaKsYzrLn9Twf4+Nh
	ovtHHpqHWZ7lEjzjDV+YQm3As0Fn4u4yPqsLpgjoifxDfInsKUBVdfuzVQAf1YF3jSvX15/VQLsfL
	+P2wGfLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYS86-000000090QM-0kXg;
	Tue, 01 Dec 2026 17:59:02 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYS84-000000090QD-3Hke
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 17:59:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5DA5A4108A;
	Tue,  1 Dec 2026 17:59:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4128C1F000C1;
	Tue,  1 Dec 2026 17:59:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796147940;
	bh=mpQXxJ6ZSmaDFxMZuJLqJTKDXK8PVgpcqUigngs5ilk=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=FcXnduiD/BExYmccYX7hIyU3eBhc66U4fC52wT6imsKXpuhO/n5opfu4M/2gBxRTB
	 +P/hgGyEs9kXLFLZWlCGmpFImFX9q2fXhRzBF2sLGJGrkb+nkh6zNNUILFAa30LIqv
	 km27CNeFmheCxZrRDZgmEipuqceYf42mGwvmogPdMLDPTUfEmSmRCrUykoFcgIxQaf
	 KXTHFSK8WSR4r4oPPEdlC8qytvNhkR29AjsBkvX+kMrhBOQeAYbqV+ZXnePnc91RAd
	 uheXSGcdmPit3sA1+U+kJ8rU2feXJYjsgJKzHaw+W4cN6iVg5RZUATRRWmqHv4G+m2
	 amMjE5Bu+5JDQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 348EE380821E;
	Tue,  1 Dec 2026 17:59:00 +0000 (UTC)
Subject: Re: [GIT PULL] pmdomain/cpuidle-psci fixes for v7.4-rc6
From: pr-tracker-bot@kernel.org
In-Reply-To: <CAPx+jO9_jWqFA3nnA++faQQL2Aer1K9QmiTgU-8moZptdDLU2Q@mail.gmail.com>
References: <CAPx+jO9_jWqFA3nnA++faQQL2Aer1K9QmiTgU-8moZptdDLU2Q@mail.gmail.com>
X-PR-Tracked-List-Id: <linux-arm-kernel.lists.infradead.org>
X-PR-Tracked-Message-Id: <CAPx+jO9_jWqFA3nnA++faQQL2Aer1K9QmiTgU-8moZptdDLU2Q@mail.gmail.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/ulfh/linux-pm.git tags/pmdomain-v7.4-rc2
X-PR-Tracked-Commit-Id: 249b101e717607a60904d46101916133997e3ceb
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 1ec0c4729b0d5827e0f1049295333cd07d8bf968
Message-Id: <179614793874.911788.2206104062620692078.pr-tracker-bot@kernel.org>
Date: Tue, 01 Dec 2026 17:58:58 +0000
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Linus <torvalds@linux-foundation.org>, Linux PM <linux-pm@vger.kernel.org>, "open list:ARM/Mediatek SoC support" <linux-kernel@vger.kernel.org>, Ulf Hansson <ulf.hansson@oss.qualcomm.com>, "moderated list:ARM/Mediatek SoC support" <linux-arm-kernel@lists.infradead.org>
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

The pull request you sent on Tue, 1 Dec 2026 16:48:22 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/ulfh/linux-pm.git tags/pmdomain-v7.4-rc2

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/1ec0c4729b0d5827e0f1049295333cd07d8bf968

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

