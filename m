Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95F75606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 01:05:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m7P66A9F;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=tNEDpo/M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=k0Hu2vPhf0vgAJTk7iHi6GaPdr7rli4BSDVCo/xcZTk=; b=m7P66A9F9BbYwA
	27eVA4CNnTyLe/XWrm79MWBxjGjdBMDFKOiK/dKbO2yTRLHh3npS9FXBAeS48PPZXActiS0AATfkf
	etO7nvOXgnN+FdwmiDyejwHBXfYGa/BiiHBCAKND0hzxOyWQyIj8bp/8k6XEnbSbub9Z1DSAskVAK
	bMnCLC1pjXcvGrpQ4MDnGKocbIEH6UzJxw559/KIG4+PJGhRrIvdSzStGGvqBWCn5y9ZS7LXqUo9G
	cC99xIMMRl39i1vRnsNkAUzmET6nJtwOTQjU8DGKv+q/P1XzUShxgSGQZYXIjVqzlY89x+WFANicP
	j5cIs0ZYrYVgsy/iFtUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNAd-00000004I0i-3ZPB;
	Mon, 07 Dec 2026 01:05:35 +0000
Received: from out30-131.freemail.mail.aliyun.com ([115.124.30.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNAa-00000004I0G-0rbw
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 01:05:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796605525; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=k0Hu2vPhf0vgAJTk7iHi6GaPdr7rli4BSDVCo/xcZTk=;
	b=tNEDpo/MxNVhe6VCY8kGlrVIXhgFgRxJNwnvA+JOAmL1rQERT8xKdNmxyZZ+zIrpE2+x5h3V1x7StH51U3R3+MGZSqyEl/BfzpmfCP+Aj+n6xuRTrOgePAsAYZTWQuDbYjih1uJ7KSB39YLr8UvlWZsn3kxa9SIFPlGJCe4EB1Y=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R121e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=42;SR=0;TI=SMTPD_---0XGMmlRm_1796605513;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XGMmlRm_1796605513 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 07 Dec 2026 09:05:23 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: Shivank Garg <shivankg@amd.com>
Cc: david.laight.linux@gmail.com,
	torvalds@linuxfoundation.org,
	ying.huang@linux.alibaba.com,
	Hrushikesh.Salunke@amd.com,
	usama.arif@linux.dev,
	ryan.roberts@arm.com,
	david@kernel.org,
	mhocko@suse.com,
	pfalcato@suse.de,
	tglx@kernel.org,
	rientjes@google.com,
	lance.yang@linux.dev,
	peterz@infradead.org,
	liam@infradead.org,
	linux-kernel@vger.kernel.org,
	catalin.marinas@arm.com,
	bharata@amd.com,
	tianruidong@linux.alibaba.com,
	x86@kernel.org,
	bp@alien8.de,
	rppt@kernel.org,
	baolin.wang@linux.alibaba.com,
	dev.jain@arm.com,
	surenb@google.com,
	nhuhuan@google.com,
	will@kernel.org,
	hpa@zytor.com,
	mingo@redhat.com,
	nico.pache@linux.dev,
	baohua@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	ziy@nvidia.com,
	vbabka@kernel.org,
	tejavojjala@google.com,
	ankur.a.arora@oracle.com,
	linux-mm@kvack.org,
	akpm@linux-foundation.org,
	kas@kernel.org,
	dave.hansen@linux.intel.com,
	ljs@kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: Re: [PATCH v4 1/6] mm/highmem: introduce copy_mc_can_batch() and __copy_mc_pages()
Date: Mon,  7 Dec 2026 09:05:11 +0800
Message-ID: <20261207010511.4091411-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <d070009c356f7c7093555f1950efff19197285bb.camel@amd.com>
References: <20261201-batpagecopy-v4-1-dd82a573e573@amd.com> <20261204034522.302814-1-jiangtianfeng@linux.alibaba.com> <d070009c356f7c7093555f1950efff19197285bb.camel@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_170532_925509_E64CFE21 
X-CRM114-Status: UNSURE (   7.24  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Shivank,

Thanks. Reusing __HAVE_ARCH_COPY_MC{_USER}_HIGHPAGE is cleaner than a
new Kconfig symbol, and I am happy to go with your version.

Checked against the arm64 series:

  https://lore.kernel.org/all/20261205012435.1406255-1-jiangtianfeng@linux.alibaba.com/

  - 6/9 "arm64: support copy_mc_[user]_highpage()" defines both
    macros in arch/arm64/include/asm/page.h, under
    #ifdef CONFIG_ARCH_HAS_COPY_MC. Nothing else in the tree defines
    them, so x86-64 and ppc64 keep the fast path with no change, as
    you said.

  - The same 6/9 also adds the #ifndef __HAVE_ARCH_COPY_MC_HIGHPAGE
    and #ifndef __HAVE_ARCH_COPY_MC_USER_HIGHPAGE guards around the
    generic copy_mc_highpage() and copy_mc_user_highpage() in
    include/linux/highmem.h, and it is the patch that selects
    ARCH_HAS_COPY_MC on arm64. So the macro, the guards and the
    Kconfig select arrive together; there is no window where arm64
    has ARCH_HAS_COPY_MC but not the macros.

  - With those guards in place there is no reverse gap either: an
    architecture that provides its own copy_mc_highpage() has to
    define __HAVE_ARCH_COPY_MC_HIGHPAGE, otherwise the generic static
    inline and the arch version are both defined and the build
    fails.

  - include/linux/highmem.h reaches arch/arm64/include/asm/page.h
    through linux/mm.h, so the macros are visible at the point where
    copy_mc_can_batch() would live in the same header.

One thing to be aware of: the test asks whether an arch helper
exists, not whether it carries extra semantics, so an architecture
whose copy_mc_highpage() is a plain raw-copy wrapper would lose the
fast path unnecessarily. Conservative, and fine by me.

The arm64 series still needs a respin on my side. That respin keeps
the arch-specific per-page helpers, so copy_mc_can_batch() returns
false on arm64.

Thanks,
Jiangtian

