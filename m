Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 206DD606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 02:42:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vXXQiAMG;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BXYOs/q3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vLdhKbP6IWTb/9GsUVRzoAMl3iYXjHWyKokcPtLPmyw=; b=vXXQiAMGtzJ4ty
	zNB3HpgSk/KJe7DYfKeFgmwU3E47jxXjsloPEF167onhc9NHfi9uPd5ca6jisVflrbiKa7XIbIcIO
	u6y+0adipYTZfNZVsmvw9QAbWvGuR7ag73wt4G/IZiNk6vezUoukma1RGb6aBKIV3hpj3bnpHYkKP
	1+DrZn6/yYzrCPzxfUFTbVE4viu1hml1iOQzeejNczYa45H7qOrXELzjz6IpjdrQAWF9Mnp6DVl3R
	62MjI+0DEWbuM47Ai1m7sAnwAHIk6YP1dNeiKtTU0P6ZlzO/pi64u2IcJ7qA+2j6EKTOfQhzM29dm
	XXtQNLLhEwM+EHX4cLHQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcw0s-000000063V4-022W;
	Mon, 14 Dec 2026 02:42:06 +0000
Received: from out-84.mta0.migadu.com ([2001:41d0:1004:224b::54] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcw0n-000000063UK-1iEe
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 02:42:03 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=0YS/pdO4j8l1fZggY4vxkDFprkVeaiRBO8xb+cCEqsI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797216116; v=1; x=1797820916;
 b=BXYOs/q3x9Ig1nEOfYEeUHAKq8h0utgVrhYdC+i3Aoi2lZG1qAqft4iU/K/HK9CVgnqI53Jf
 YhUFvR+Hx69kxBQ+Km1BwSIQ3WTTksNQ4tr0jSVb+Uvq3Ja/uw0xC2fH+vYa7U4pjXzUaR/Cwib
 ztEr1lszN1zMr0At+wqWPqZY=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 226c19252bc84618;
	Mon, 14 Dec 2026 02:41:56 +0000
X-Mizu-Trace-ID: 226c19252bc84618
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: david@kernel.org,
	ptosi@google.com
Cc: ziy@nvidia.com,
	hughd@google.com,
	catalin.marinas@arm.com,
	ryan.roberts@arm.com,
	will@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	baolin.wang@linux.alibaba.com,
	nico.pache@linux.dev,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	kas@kernel.org,
	akpm@linux-foundation.org,
	mark.rutland@arm.com,
	ljs@kernel.org,
	willy@infradead.org,
	mst@redhat.com,
	samridh@modal.com,
	linux-mm@kvack.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/4] mm: Zero anon THP tags together with data on fault
Date: Mon, 14 Dec 2026 10:41:48 +0800
Message-ID: <20261214024148.71062-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <aed95796-af99-4691-b93d-3998ef04f8f4@kernel.org>
References: <aed95796-af99-4691-b93d-3998ef04f8f4@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_184202_371738_CB5203D5 
X-CRM114-Status: UNSURE (   7.21  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sat, Dec 12, 2026 at 04:57:10PM +0100, David Hildenbrand (Arm) wrote:
>On 12/11/26 20:45, Pierre-Clément Tosi wrote:
>> (Based on my series skipping user folio zeroing with init_on_free=1 [1])
>> 
>
>Sorry, way to many core-mm changes to optimize an arch feature. We have plenty
>of that already, no thanks.

Agreed. Doing data and tags in one pass is nice, though pushing it into
vma_alloc_folio() gives up what folio_zero_user() buys us today ...

A few things come to mind:

1) Zeroing after mem_cgroup_charge() succeeds, instead of clearing folios
   we drop on charge failure (and repeating that across mTHP fallback
   orders).

2) cond_resched() on non-preemptible kernels (clear_contig_highpages()
   yields, tag_clear_highpages() doesn't).

3) Keeping the faulting page hot in cache by zeroing it last
   (vma_alloc_folio() just zeroes in order from start to end).

Cheers, Lance

