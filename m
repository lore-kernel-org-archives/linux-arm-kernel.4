Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D32D6606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 12:50:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pzJ9csde;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Fyysh9Pg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hQxuoVKoi4NgnUAycerWZOPOKVliFssCF/hGcOO4tic=; b=pzJ9csdeWwy7+1ued0YDgS57Co
	k+lY7s1bUO88/oOluGX2oLGBG5nzXbRQLhGUjmf0GgAskDgcYqFNfc/i+D46GYIm2aEJUFRdH8vox
	pWZiWcQewrMqqCDqsCYW0DrDKBWA3t7Z+pm24HMUSmDimPldKTySlxixJJSW6SEMGcKiskMM/Jgpw
	XUC+gJUjeyXlHCS1HBux47LDJfw1mXL808VkebUJmWh2n4cQv5tVrX8jLuyMlDljQJhcHtQIw6u4t
	2t1jKZrhhaZIyeZfWtpS+OBqIAp9KPRyhBseacoaeB+CT6dJqgNGSoDLZhASflpnd2+AFIUw2LdBx
	yxKt1lIQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRzM-0000000AYCP-3Aev;
	Tue, 15 Dec 2026 12:50:40 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRzK-0000000AYBw-1Wz9
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 12:50:39 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id F289F143D;
	Tue, 15 Dec 2026 04:50:34 -0800 (PST)
Received: from localhost (a079125.arm.com [10.164.21.43])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id E2A353F86F;
	Tue, 15 Dec 2026 04:50:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797339037; bh=KUjcyIxup2UuR9wjmF4cGKaMGbwxKpgeLB7z772Oo0I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Fyysh9Pgmrbx20zpfcJlNfbYXSiNeUhLs1G9wN1KqkuaN9VzZ+c8/d0eox/4WcxSU
	 iwHKui/PBqi+hIAFWymaHbda+4s8MgAmdKrXMsmXYgwyKmXPir89VHAjV1+7wrbJrf
	 gW9iuMiBtfA1qzlA2jNuFUNhk9VUdBk47bCI/vAg=
Date: Tue, 15 Dec 2026 18:20:33 +0530
From: Linu Cherian <linu.cherian@arm.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	Kevin Brodsky <kevin.brodsky@arm.com>, Vlastimil Babka <vbabka@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>, Zi Yan <ziy@nvidia.com>, 
	Cenk =?utf-8?Q?Y=C4=B1lmaz?= <cenk@deepfinresearch.com>, linux-mm@kvack.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] mm/memory: Flush stale TLB entries before installing
 file folios
Message-ID: <gzcfimt57nzzdtqioyfdt6vf55morusb7eigbb4bdrmv7qxn7r@xntezyvvhwns>
References: <20261215065636.3559103-1-linu.cherian@arm.com>
 <20261215065636.3559103-3-linu.cherian@arm.com>
 <1df9aa0e-46c2-4c2e-a465-d0835d55bf0a@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1df9aa0e-46c2-4c2e-a465-d0835d55bf0a@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_045038_487421_D8A0C3D8 
X-CRM114-Status: GOOD (  26.48  )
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 01:08:48PM +0100, David Hildenbrand (Arm) wrote:
> On 12/15/26 07:56, Linu Cherian wrote:
> > A file fault racing with an invalidate would normally find the
> > folio in page cache. But then, an overlapping invalidate could
> > remove the now-unmapped folio from the page cache while the
> > first invalidation's TLB flush is still pending. A fault can then
> > install a new folio before the pending TLB flush gets completed.
> 
> Isn't this the problem I reported in my series?
> 
> https://lore.kernel.org/r/20261201-file_folio_flush-v2-0-994d587aec8e@kernel.org

Yes, it's the same issue.  I missed it. Thanks for pointing out.

> 
> "
> Remaining Problem
> -----------------
> 
> There is one remaining known problem that is not handled by this
> series:
> 
> Zapping (e.g., unmap_mapping_range()) removes the rmap of clean
> page-cache folios before performing the deferred TLB flush. If the
> mapcount drops to 0, a concurrent invalidation (e.g.,
> invalidate_inode_pages2_range()) will skip the unmapped folio and can
> remove it from the page-cache before the pending TLB flush.
> 
> A page fault (except a CoW fault, see patch #1) can then map a new folio,
> or write() can modify it, while other CPUs still read the old folio through
> stale TLB entries.
> 
> I think that this is low priority: it requires two concurrent invalidations
> of the same file range while another process has the file mapped, and CPUs
> can only read stale data until the zapper flushes the TLB; writes are never
> lost.
> 
> It could maybe be fixed in the invalidation code? unmap_mapping_*() holds
> the i_mmap_rwsem in read mode until it flushed the TLB, so
> folio_unmap_invalidate() could briefly take it in write mode iff the folio
> has unexpected references. But dropbehind (RWF_DONTCACHE) invalidates
> folios on writeback completion while holding an additional reference, where
> we must not sleep on the i_mmap_rwsem, so that would need some care.
> 
> Something for the future :)
> "
> 
> I don't want us to flush in random hot paths simply because of some corner case
> thing that never happens in practice.
> 
> There must be a better way than this.

Ack.

> 
> -- 
> Cheers,
> 
> David


