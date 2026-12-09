Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5CAD60A2605
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 18:33:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=29tajJQ7;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MoC0VZl3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1hYVIi+wgT7vftGkf3j7yk/K7ylO+R9ed2MxHmbokMo=; b=29tajJQ7yCZb9+
	TIlY3V9FeFsnMCLaoscN3WQW7CYgBRyEg5d3po/jyRVDPxTIog56G5l76znv+ot/bh5IC9IE3yoL7
	0YNXlsR0l8+AJvX5oXFpOsmsHr2xHLieJgiGdXeF/w8EKdEGZ7K91fhFn9t1bPH+5UUKtH5ai3YEb
	ph3xj5YFRqUg6hrBSBhxktZ0pKryqO7LBJUI5nkIbLtckR2OsU2I2iFcQxmKukk8HAKiv/K6cTQ5I
	0gvrnt8TZQHllPvKNYXewOXwpMpmPcf0Xqcg1gIo7xlsk7UTcMuilg3lmNCT+V+6/g2ck57JuZoSS
	aQvNiagq4l2b3hqrraSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbMTP-0000000CyLz-2AeZ;
	Wed, 09 Dec 2026 18:33:03 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbMTO-0000000CyLV-1VLK
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 18:33:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 93CA960E28;
	Wed,  9 Dec 2026 18:33:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7C651F00A06;
	Wed,  9 Dec 2026 18:32:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796841181;
	bh=1hYVIi+wgT7vftGkf3j7yk/K7ylO+R9ed2MxHmbokMo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MoC0VZl33wn3xViJ4MkjUdL6SZ8khRha+qXi0QfXvaN0r2lkbytApYsk15v+W0NoY
	 YtVgMMaiAdBkLYqItj1LJXLstZrYNKoROLtANWblQYS0cVrSOFPUIqlQ8wOegIy9ML
	 KkSLq67+BTfdgQT6garW/lcoUbXm3ORhaTEB8Ru26V94NVkqd69iuKIRmfl+o5YAFQ
	 44XZBdAOkNsGyR9FpXDup6VYNFoPxRWXDKShXEFc98NlMxSoM+gImkHB6dgSuPB3H1
	 YrIaQCi4t8mHB19AIvJv2cbLNoT1s2qM2V1MV13Ljn2dx0ToUHrBbAy66vxo5JRR//
	 0zdp6dPoEEeUA==
From: Sasha Levin <sashal@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linux-arm-kernel@lists.infradead.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Fuad Tabba <tabba@google.com>
Subject: Re: [PATCH] arm64: barrier: Hide the ternary nospec helpers from the compat vDSO
Date: Wed,  9 Dec 2026 13:32:58 -0500
Message-ID: <20261209183258.874429-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAHk-=wgcro99UyPOiYs3dkjUW_iuUm51o3=-9pc=131dBDojQQ@mail.gmail.com>
References: <20261209092740.1055831-1-fuad.tabba@linux.dev> <CAHk-=wgcro99UyPOiYs3dkjUW_iuUm51o3=-9pc=131dBDojQQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 09:00:04AM -0800, Linus Torvalds wrote:
> It built fine for me, but I guess I don't do the compat-vdso. Neither
> of my builds do (I have both a 'allmodconfig' build and my actual
> config that I boot).

arm64 defconfig with LLVM=1 is enough to hit it. The six commits were
committed 19 minutes before b83b037f934e ("Merge branch
'ternary-nospec'"), after -rc6, and were never in linux-next.

With how much you push back on last second commits in our pull requests,
you should probably avoid them too.

And now that you're developing more yourself, how about a next branch of
your own that gets tested before you merge it, even briefly?

-- 
Thanks,
Sasha

