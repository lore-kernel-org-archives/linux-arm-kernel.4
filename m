Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EC58606A684
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 13:23:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eSPYTdNT;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JhNHxvxR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pDP/T6MQRSvU0WZkgbHSa4rhRL+6/BA1tDZ3tr86Quk=; b=eSPYTdNTzXg3vR
	MNxWzw8OWrjvubhWrAgT3sBqVE0nPdmo88jYcucQTWELG8+TKxhRHncVDdlUhoDF+sYfDYsV5KTca
	LA33RmS+kGryY/Ep8/yP5J4UKroOQLEN4setUS2ldCesl3tCWQuX1qYE8VVRFTpNfizypCy8MOymZ
	O1iHLoZmHjc1mjcfYMmGnL56ij8dqZx2fDBhts8EmRTU+yelbGGJLP9L+wsnn9v9H06Y4cjBBYkFX
	Aw/Gq7VYqTRIfErkcjT8kfyUV05SeUhk1i7E4l76XYPJZKUdR7IhL/an+RFUB9jVs5YPzM7mwCC0Y
	20FckLTBKaXGE/yId4CA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjYJ-00000004y71-1tM7;
	Sun, 13 Dec 2026 13:23:47 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjYE-00000004y1y-3Qwt
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 13:23:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4F38E61294;
	Sun, 13 Dec 2026 13:23:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7754A1F01567;
	Sun, 13 Dec 2026 13:23:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797168220;
	bh=pDP/T6MQRSvU0WZkgbHSa4rhRL+6/BA1tDZ3tr86Quk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JhNHxvxRdTVIJ5HaxK6i2OJc5Qd3LAA214CyrIoOLO5mDPJeZm7NQab4xUxIOSiuy
	 UvMUiVEkUGsDiKfSzrzZdZBQO5EsoosLi8J2Daf2LOZelg5ReVXQlxCyxdwuxVRrXT
	 59J2rWInDQOvQ2eHAJdMJxVmraae+bD9609d4DxwKSkwETG36o2Xh69l0ZVhu7fZ3G
	 Ps4uqKtsG1C1lm+qb3RqC2cAldewCwBjHP6O2z1VKwqj2iz/duJS3Br/RJmi8XwAKZ
	 iNwZMhxip2Otc3+h0d3UpOIeHNvRn2mqu5hzJKR/O0u5C2/PhTt6ZxAa9RSLLWGYn5
	 tJTRZCbkOSl+g==
From: Will Deacon <will@kernel.org>
To: Robin Murphy <robin.murphy@arm.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	linux-perf-users@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] perf: Process subdirectory Makefiles unconditionally
Date: Sun, 13 Dec 2026 13:22:46 +0000
Message-ID: <179710219865.2964618.989768676292930372.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <4b2e518499270b2a6cab3e04a1123458d82d2759.1793990977.git.robin.murphy@arm.com>
References: <4b2e518499270b2a6cab3e04a1123458d82d2759.1793990977.git.robin.murphy@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 06 Nov 2026 18:49:37 +0000, Robin Murphy wrote:
> Our subdirectories here are purely for file-level organisation rather
> than any particular build structure, and everything in the Makefiles
> is already conditional on the appropriate config options. Plus they're
> not exactly big and complex, so for simplicity let's just drop the
> top-level conditions.
> 
> 
> [...]

Applied to arm64 (for-next/perf), thanks!

[1/1] perf: Process subdirectory Makefiles unconditionally
      https://git.kernel.org/arm64/c/eb6892b96b30

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

