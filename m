Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BED63606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 15:53:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ECm0erbi;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=t+AOg1Dc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JT4igdmq+ARvgkVpJpRnsXFmMxabfKz7drxl78YOpZc=; b=ECm0erbizx9ybm2xQZ1TXiBtXR
	Ac6xMjp6fhMEUEovgXR7l1PFgoSIpixs8Y75P/XKcPgr7uXsWvQcfQgPoimCzr8ugerYyg4UTTISP
	zqvt9pMPDQHh0ZAfANqbdAe6A1qeemb+bnRtaPCN2/BFGjYWsHOLQzd3r+rGWE+XpO3OpXmurq0wj
	JX327c3byCwUHBS5CMG42LlUm86LFNJI7j0/nEiyCA0J523GPkC3L1HDimAxsFioB0/HgjHgkb7jJ
	AxQoCNYv91F/p5xG68xALdNz0s2XwhdvMyoAuRM894/WfuE5k9DIUc18SEccMU8QgHndPYIYsjxrm
	fgfREHhQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xivyx-000000060ai-3TfF;
	Wed, 30 Dec 2026 15:52:55 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xivyv-000000060aN-1gwp
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 15:52:54 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C8BF2497;
	Wed, 30 Dec 2026 07:52:49 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 3B1033F673;
	Wed, 30 Dec 2026 07:52:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798645972; bh=+PM3BA/v1GVYC4d7fvpmT/eElTOcPVUyS4LVpl5ZFIk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=t+AOg1Dcl3v3KHygiEVjq4yccpShMbSsHGqKh3pUpxOrbtgTfSZA9rJEtMV40IhJt
	 s/YTaHcOttTpjTh0w8+SKmPAsd5jHUuG7PViVXX6APmmvp9cPHzGfiv/zo59o9G26P
	 wLOyX4IQdqu5o4FE75YKWi9M/d+D2f+eswzFaBjk=
Date: Wed, 30 Dec 2026 15:52:43 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Linu Cherian <linu.cherian@arm.com>
Cc: Will Deacon <will@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	David Hildenbrand <david@kernel.org>, Dev Jain <dev.jain@arm.com>,
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>,
	Nick Piggin <npiggin@gmail.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org,
	linux-arch@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 2/2] arm64: Remove level 3 TTL hint from flush_tlb_page
Message-ID: <azUoy2DATc56T5S9@arm.com>
References: <20261222044404.275475-1-linu.cherian@arm.com>
 <20261222044404.275475-3-linu.cherian@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222044404.275475-3-linu.cherian@arm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_075253_504195_6454F45A 
X-CRM114-Status: UNSURE (   9.42  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 10:14:04AM +0530, Linu Cherian wrote:
> flush_tlb_page API callers do not guarantee the cached translation
> to be always present in level 3 of the page table.
> 
> Fix this by partially reverting commit 752a0d1d483e
> ("arm64: mm: Provide level hint for flush_tlb_page()")
> to remove the level 3 TTL hint from __flush_tlb_page().
> 
> Fixes: 752a0d1d483e ("arm64: mm: Provide level hint for flush_tlb_page()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Linu Cherian <linu.cherian@arm.com>

Reviewed-by: Catalin Marinas <catalin.marinas@arm.com>

