Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36165606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 20:17:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EP3BItzi;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LdZD3VzM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Gm2Us4Mh18rKdIbCrpyiu8dY3Z7oQx4Gj8dIcYEy9LA=; b=EP3BItziPBZ7yl5xQpzztbtQ1d
	UsJVJmFAhZBDYMAFwxnYrCvc/PTGv2tlS948xCpODiEHbwRkkcKYUkOGz9Y6d0Y41lBxCavsQC7ph
	e3GA3Mk8fTO1Dr4lcLJxHF/AeW9HbFCe3lvv/IAZ0VF1zkB4tUYy/t52OXrcWo+7tGHpulB/K/pN/
	jWUUl5hOqRgF71TwR9+JWopK0Pogm0QO+xDn4N22AVGkDcEHkS7bSBMqvqkW0Aa3CETHijy7zx2QF
	qjc4SAnNCewWz7MNf/DGDxv9GhSHQmOoiTOG8Tfidq60SdJjVAR+/wreFKBxksAhVn5tUu7l37syf
	ekl3zSYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcq0P-00000005eUW-362v;
	Sun, 13 Dec 2026 20:17:13 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcq06-00000005eF0-2TNb
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 20:16:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5A46741E5C;
	Sun, 13 Dec 2026 20:16:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD96E1F01563;
	Sun, 13 Dec 2026 20:16:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193014;
	bh=Gm2Us4Mh18rKdIbCrpyiu8dY3Z7oQx4Gj8dIcYEy9LA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LdZD3VzMlCByFFi0RbgmTnnbJtVsPUWMytjJ2JNqNvNuICM5hMA8vEBYp+4rnb+c9
	 XkeQvg98WGxHiyy6FAQ5R2UF8KTVxX4XD1yUQwFVmR3EN/uDnGeX5PbYQfPpQjQ4ni
	 i4bkS/lBsMp5K5UkohByDEz/zQNduPoBcO3wovnii1+SDlbEvbwShekVULzORjdb4z
	 emlV+GRFr8S6D3TYaSZdHk9cq+YHzCr75WSoEvRueaq5/Byqt/jzzAo4wpVRt4UQ+0
	 m/SYnKUGWMV6U/PxbLNma5wHKJBSNXOuSnuEQDiveAeDH7xWNW7lbx6HS4ZATNPBI1
	 WslDgVGbuMXcQ==
Date: Sun, 13 Dec 2026 20:16:48 +0000
From: Will Deacon <will@kernel.org>
To: Anshuman Khandual <anshuman.khandual@arm.com>
Cc: linux-arm-kernel@lists.infradead.org, catalin.marinas@arm.com,
	Ryan Roberts <ryan.roberts@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Linu Cherian <linu.cherian@arm.com>, linux-kernel@vger.kernel.org,
	linux-mm@kvack.org, kasan-dev@googlegroups.com
Subject: Re: [PATCH V5 1/4] arm64/mm: Use pmdp_get() for PMD accesses
Message-ID: <ax79MEQT5E0VDNCm@willie-the-truck>
References: <20261117012758.3814093-1-anshuman.khandual@arm.com>
 <20261117012758.3814093-2-anshuman.khandual@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261117012758.3814093-2-anshuman.khandual@arm.com>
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 17, 2026 at 06:57:55AM +0530, Anshuman Khandual wrote:
> Replace READ_ONCE() with pmdp_get() for PMD accesses in preparation for
> supporting both D64 and D128 translation table formats.
> 
> READ_ONCE() cannot currently be used for 128-bit page table entries on
> arm64 because it does not provide the required 128-bit single-copy
> atomicity, causing builds to fail for accesses wider than 64 bits.
> 
> Although LDP/STP provide the required atomicity when FEAT_LSE is
> available (as required by FEAT_D128), extending READ_ONCE() to support
> 128-bit accesses is undesirable. READ_ONCE() is a general-purpose API,
> so doing so could encourage other 128-bit users that would either fail
> to build in configurations without D128 support or, if D128 becomes a
> runtime option, silently permit tearing on systems without the required
> hardware support.

I'm not entirely sure I buy this argument. How is it different from a
32-bit architecture without single-copy-atomic 64-bit access doing a
READ_ONCE() on a 64-bit scalar? It sounds pretty similar to me, and we
allow that so why should this be any different?

In fact, why not have architectures opt-in to 128-bit atomics? You'll
need to do some homework to figure out what the set of atomics looks
like, but we already have cmpxchg128 so that's a start. If an
architecture supports cmpxchg128, that's a pretty good hint that you
probably want READ_ONCE() to work (i.e. not fail to build). You could
even help s390 out by removing READ_ONCE_ALIGNED_128().

Making this all specific to page-tables seems to miss opportunities to
use larger atomics for other purposes which, frankly, is a lot more
interesting than wasting more memory on page-tables right now.

Will

