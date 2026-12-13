Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0C8F606A338
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 20:16:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OuM4Klf5;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pu5H/LB+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KYl8XK/BsPpXmqY7lr09Qle8kIP1x5dXrkgtM0PrRac=; b=OuM4Klf5BqVxka
	xd33TrmTZEyz4l1kxb45LsdEVAMs9N/zX6e4Pe0V7Yb+x0hRSV7Wl6Qerrtta/gkgzLSJJwOiel2M
	T3pB7MLcDgTXk9gA62DOovi6WvHeDN5wlc9YKa22h7iaQ5wKNa7y1lzIPZnSGMJNgVB0HwkEG2ueZ
	LHHLeL99H4CDrf9h64CGEFA3OWbrQMj7TLnH5xEjkn/jgemXJy1qM1Wac1F8aeFIpeY5d8rtXkBUp
	WDBtHUhRim4WvMWdrzmMQgePP9MaCpmHw+nymvWZcfZdo9IZBCo/DZJQap8VmsChXkASzv6/6rfGw
	RL5AF0YZw7NZsJRY4mHQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcpzY-00000005dsY-23QO;
	Sun, 13 Dec 2026 20:16:20 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcpzW-00000005dqU-2jAH
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 20:16:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 682A4434B5;
	Sun, 13 Dec 2026 20:16:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95B371F00936;
	Sun, 13 Dec 2026 20:16:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797192978;
	bh=KYl8XK/BsPpXmqY7lr09Qle8kIP1x5dXrkgtM0PrRac=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Pu5H/LB+bSWYmll8Nsn+8OccKJ6lhSWXKcYjROjx89r+Hg8c5j9TC0iArvTRnn9ME
	 HvHbiYWI4PMzkLxi9JqKSSK8F2kebZKZkdeh3LH1tD8RQ0WMaLPt23Kyllc+65WYBD
	 jSzkVgDpf0nVvyf+20kgB7vkipwynB3WbRj3/6TwoceJW9pOxy8VMMWlSEz1abCV53
	 SNwDwAb52fvUwOXCE3VeDWaPRgmWpKFu28tRAaT7LGyyAnXLnXsdKzdPfWAbIFclhJ
	 PX3nHOxhyoXVN2+lMTUSjBX6Iy4QviR36UV3JJTZLaay+LKM8xKgIxU7znifnR3Aua
	 KFr28tehZorEQ==
From: Will Deacon <will@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>
Cc: mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	Ard Biesheuvel <ardb@kernel.org>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	Kevin Brodsky <kevin.brodsky@arm.com>,
	Vladimir Murzin <vladimir.murzin@arm.com>,
	Carl Worth <carl@os.amperecomputing.com>,
	Linu Cherian <linu.cherian@arm.com>,
	Yeoreum Yun <yeoreum.yun@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] arm64: mm: Fix a TLBI operand and a TTBR1 write in the KPTI nG rewrite
Date: Sun, 13 Dec 2026 20:15:31 +0000
Message-ID: <179717974971.1335841.16003101612599210423.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203132517.428942-1-fuad.tabba@linux.dev>
References: <20261203132517.428942-1-fuad.tabba@linux.dev>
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

On Thu, 03 Dec 2026 13:25:15 +0000, Fuad Tabba wrote:
> This series fixes a TLBI operand and a TTBR1_EL1 write in
> idmap_kpti_install_ng_mappings(). Both came up while I was working on
> the ISB fix to the same code [1].
> 
> The first masks the TLBI operand in kpti_map_pgtbl(). Its upper bits
> hold a wrong TTL hint on 4K and 16K kernels, which can leave kernel
> mappings global. I couldn't find a CPU with FEAT_TTL that requires
> KPTI, so hitting this takes kpti=on. The Falkor workaround in
> tramp_map_kernel has the same unmasked operand. I left it alone, as
> AFAICT the CPUs with that erratum predate FEAT_TTL.
> 
> [...]

Applied to arm64 (for-next/mm), thanks!

[1/2] arm64: mm: Mask the TLBI operand in kpti_map_pgtbl()
      https://git.kernel.org/arm64/c/2c38d0b69572
[2/2] arm64: mm: Convert the temporary KPTI pgd address for TTBR1_EL1
      https://git.kernel.org/arm64/c/e43072d656fa

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

