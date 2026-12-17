Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E7E8606A323
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 17:41:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vkAY2R2F;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ms6CnglR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Date:Message-Id:
	References:In-Reply-To:From:Subject:Reply-To:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pcbPrMU7Ha0eFR/qwXCMrQvNs+kXz5iExd+8oQBRnws=; b=vkAY2R2FIOUgjbym2ZzlV0RrrR
	2DTMmngIq7GzCRlFM7dq8oX2Z2EVKpw1hltL/ZQEBgJhjAWOISeM5fVBl82up0j2wdnrfjqsxmwqC
	tai441kw1oWeri8eXqWCZrYAexFPR54ySqHF+qSCmFApRzat0ggNVWrsUtlTqYx1gjQGWalxZoM14
	BINbZqHtCETsiMckakRpui912Sm5MRGb+MqwHKuZSSwrKJalV57m4YR1cY1/yWPu05LqZJkyl1c6Q
	WqYGjg52LBASl+l6Bwy37dHxjRYrowmcL3t8yvgVflcSUpocLirWHyaOSv4AH/ttk7pHOHHQVGRly
	P2V9JPAg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeFU8-0000000HZKi-2uGp;
	Thu, 17 Dec 2026 17:41:44 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeFU5-0000000HZJx-0fN9
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 17:41:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 479F961103;
	Thu, 17 Dec 2026 17:41:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00D9A1F000D9;
	Thu, 17 Dec 2026 17:41:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797529300;
	bh=pcbPrMU7Ha0eFR/qwXCMrQvNs+kXz5iExd+8oQBRnws=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=Ms6CnglR18yGIbCodD83XXOm4C8++ReMw0x1mMp4srzwubMgUsNJxTTJbuOUBR2rE
	 gNOnzGev++1zjjbtn5NIdr7feJSxyVuMz/E3f3Lm0uxXgHjDBxGQVeBc+JEPZ3GUkE
	 0ro3YMZGMQzXwkS7pK2bsces8fQmxDFkh39kvbr/LCldobMDzWElvhmoO1a01dqF3J
	 hoJsiF3mhQtMBBKT3QgfOxSwysixpIRCCX5Z3rk1QbNiZ5oTHaxS6bSmYCrOL7IVJB
	 6HYZJdu8Sce11aYFHoVleJ8753S7i7AbPEB+mtNjTO6C7UzYkcF4nHWYTrbTFYMdw8
	 4E8UKglpuVbVg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9E5A380823D;
	Thu, 17 Dec 2026 17:41:39 +0000 (UTC)
Subject: Re: [GIT PULL] pmdomain fixes for v7.4-rc8
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261217121333.193026-1-ulf.hansson@oss.qualcomm.com>
References: <20261217121333.193026-1-ulf.hansson@oss.qualcomm.com>
X-PR-Tracked-List-Id: <linux-pm.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261217121333.193026-1-ulf.hansson@oss.qualcomm.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/ulfh/linux-pm.git tags/pmdomain-v7.4-rc7
X-PR-Tracked-Commit-Id: b04f713a9e00297db9f43b9714a3e5f9789d0033
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: c562ba94045a68f8f6040d86f37c1a86e956df89
Message-Id: <179752929863.588269.16150468057650382819.pr-tracker-bot@kernel.org>
Date: Thu, 17 Dec 2026 17:41:38 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

The pull request you sent on Thu, 17 Dec 2026 13:13:33 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/ulfh/linux-pm.git tags/pmdomain-v7.4-rc7

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/c562ba94045a68f8f6040d86f37c1a86e956df89

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

