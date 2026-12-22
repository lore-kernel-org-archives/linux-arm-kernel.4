Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A5B9606A333
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 00:10:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QE0EVHl9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yoe3axoK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Date:Message-Id:
	References:In-Reply-To:From:Subject:Reply-To:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3mIdTBEtfRoKroWHbvthnimejMlBeTU14B6EjllHfT4=; b=QE0EVHl9Mqh2WIY9khbNXCGJWr
	gkTcw9uI9V8KssTnM3YZAak1GttflL7qVLwAAEyrhIFP0+ZitzQWK5UQUFewpUVSN0NodObz3inPk
	9HqPywEPbA8G0UyBZQEKxBmMOGK6MbXbv9fWnWKqubnRvuEweGD4t7EguouoWveb4a3d2FCkxeYqh
	rj3H445HRgjarXyd0ffbm7WlWeZf91/Lx3a6XIGcsXW0ZKdqF92GMj/7pu+xj1K+Dc0GatSmEJkPV
	mrLcAbshe3ANW3e4G13GG4vJcyvOQcC/QNvSMi0pvO60bkZC2OITA4WzMwv1GA+M0KiuAYHP6wpy5
	RSXaZsFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfnSe-00000009Myy-25as;
	Tue, 22 Dec 2026 00:10:36 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfnSc-00000009Myq-2Pkr
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 00:10:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 861FC610DA;
	Tue, 22 Dec 2026 00:10:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CE331F000DE;
	Tue, 22 Dec 2026 00:10:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797898233;
	bh=3mIdTBEtfRoKroWHbvthnimejMlBeTU14B6EjllHfT4=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=Yoe3axoKAxddi2WocjjitL2HrcyT9BqCYzzWAJRTM4nDLEcVuxg4EP+G08ZgZZE5I
	 ucMZPFR+HnajnIX0JYXLYFkCezUhAxfNPl0hKzbqZqJRBPlPrpZfZQ5CV0dZGmXUHb
	 M1Tb0rn0Byyh22hzeQ4cWdTap9CXz0b6hAu3tob1O2/TLWtOWWeKWRsF3hwKosdcE/
	 Kc/9yagFilv2rx/j6YrKYbz8bp58N4f6u25vIaXrA2UTFPrb8dbDX27pfc8HNn+amC
	 y5fasG+3421+1RHMwWnB4BDi49WdsL0DSzPKtQ1j6QW2KVozTQRiYJmuGz1dpZzo2j
	 HH/vgd8ZwklpA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32F953808236;
	Tue, 22 Dec 2026 00:10:33 +0000 (UTC)
Subject: Re: [GIT PULL] pmdomain updates for v7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261221131245.341128-1-ulf.hansson@oss.qualcomm.com>
References: <20261221131245.341128-1-ulf.hansson@oss.qualcomm.com>
X-PR-Tracked-List-Id: <linux-pm.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261221131245.341128-1-ulf.hansson@oss.qualcomm.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/ulfh/linux-pm.git tags/pmdomain-v7.5
X-PR-Tracked-Commit-Id: df8979f53af17d5c2e3eaeda8c751cef78ef0f87
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 79b2bd95ffec5782b041caa1b4877071948a615f
Message-Id: <179789823201.487355.17836549352431838819.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 00:10:32 +0000
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Linus <torvalds@linux-foundation.org>, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, Ulf Hansson <ulf.hansson@oss.qualcomm.com>, linux-arm-kernel@lists.infradead.org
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

The pull request you sent on Mon, 21 Dec 2026 14:12:44 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/ulfh/linux-pm.git tags/pmdomain-v7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/79b2bd95ffec5782b041caa1b4877071948a615f

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

