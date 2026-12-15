Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFF2A606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 13:42:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ez2uxMNu;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ItXnWMho
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OAzzWF/1usjQ84J42uMbnmEmycp1cZ87SRQrs4jt2xE=; b=ez2uxMNuML6pTMxIr8W6RwXBYX
	PvslXbpcA6y7EbpKnJe8j6wIFCKRY+KD/9i1xzNfYv1bB9HV026xM3ctunyYJaQPzKg2zHd6yVLwx
	lJUNLS8/6a+0teXFM/fC8Z3jbcsN4PuWVxJk8DfOYSzsnTWapw0wpJYHRSc3mzkJbklCxBpUl5S2J
	7y8onx+27+vv0zBcVqJ+Akd4rdLWrciEVUxrENchM2nVNjhww5JhTwlRG4w+gb3QNGnTxTyILsqWO
	5MTkL29YVLD4bgFe9gq92Zdy9rlwzZCbhvwdBCB2CVLjZBagjRL9SxO2Y2v88eURsARD6cLhc2LwB
	zA9VX9cg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdSn1-0000000AgpS-2bcF;
	Tue, 15 Dec 2026 13:41:59 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdSn0-0000000AgpI-37h1;
	Tue, 15 Dec 2026 13:41:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E2A6861883;
	Tue, 15 Dec 2026 13:41:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BBB91F01564;
	Tue, 15 Dec 2026 13:41:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797342117;
	bh=OAzzWF/1usjQ84J42uMbnmEmycp1cZ87SRQrs4jt2xE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ItXnWMhoTEFcmXQKml4jsE5TDZUPmtrLSaCBhTczFVeaxNpaeKUF33REyA2w7PW94
	 Rwi0yLMH/8RNBM6vYh7N90n3G5J4JE/aDroLC26aGB2p+M+POQaajL1cnPvIc+cpWz
	 WFT4dx+le2o98pHe992VSQWQVD951MEF+oDamybr7ajiNob3FK0JdqDeFh0AalfJ7+
	 eCZM1cZpPBFhZxkRS8Ul/VCtwCJHEHcwHovRcGRiLbiFSWCKCHCEtzARJmtO5gfuLR
	 3dadDMht2CITM6YSnPRTnGZzv6UrDrjaFTbapPolNK747ww3I8PSL2n4vmth+qPTRZ
	 OETK/mq2eVaoA==
Date: Tue, 15 Dec 2026 13:41:49 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Christian Brauner <brauner@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, 
	linux-fsdevel@vger.kernel.org, Josef Bacik <josef@toxicpanda.com>, 
	Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, Thomas Gleixner <tglx@kernel.org>, 
	x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, 
	David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org, 
	Linus Torvalds <torvalds@linux-foundation.org>
Subject: Re: [PATCH RFC 08/10] mm: give mmap_lock the page fault wait type
Message-ID: <ayE53ie-R8kvX1Sq@gremlin>
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <20261214-work-lockdep-nofault-v1-8-0c9180dc78a5@kernel.org>
 <ayE141yVBHzTEt52@gremlin>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayE141yVBHzTEt52@gremlin>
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

On Tue, Dec 15, 2026 at 12:54:50PM +0000, Lorenzo Stoakes (ARM) wrote:
> On Mon, Dec 14, 2026 at 07:38:21PM +0100, Christian Brauner wrote:
> > might_fault() takes mmap_lock for lockdep and so does everything else
> > that may fault in user memory, e.g., gup. And whoever waits for
>
> I think 'takes mmap_lock for lockdep' isn't really quite accurate, and you
> _really_ have to mention VMA locks here, as it's what most modern systems are
> using for userland page faults now.
>
> might_fault() -> __might_fault() does:
>
> 	if (current->mm)
> 		might_lock_read(&current->mm->mmap_lock);
>
> Which all the userland faulting should call ahead of taking _either_ the VMA
> lock or mmap lock.

Oops, no, wrong :) my fault for not checking, only for the kernel.

>
> And slow GUP fallback for GUP-fast in gup_fast_fallback() does:
>
> 	if (!(gup_flags & FOLL_FAST_ONLY))
> 		might_lock_read(&current->mm->mmap_lock);
>
> So really just needs clarifying that the mmap_lock covers both cases :)
>
> Actually VMA locks do some lockdep stuff themselves, but the read locks are
> all trylocks (and the canonical way of ENSURING a VMA read lock is to take
> an mmap read lock first then drop it after acquiring the VMA lock, and VMA
> write locks require mmap write lock, so I think the VMA lock-specific
> lockdep stuff can be left alone here.

OK so the series is about kernel locks, but I think VMA locks remain
pertinent in that it's both about 'will the lock holder fault' and 'will I
have to wait for somebody else's fault' and the latter is where they come
into play.

You'll wait if you're a reader waiting for a writer, or a writer waiting
for a reader.

And in this case we're considering only kernel-side so it's:

	| Our lock   | Their lock | Have to wait? |
	|============|============|===============|
	| mmap read  | mmap read  | No, mostly*   |
	| mmap read  | VMA read   | No            |
	| mmap read  | mmap write | Yes           |
	| mmap read  | VMA write  | Yes           |
	| mmap write | VMA read   | No, but yes** |
	| mmap write | mmap write | Yes           |
	| mmap write | mmap read  | Yes           |
	| mmap write | VMA write  | Yes           |
	|============|============|===============|

* If there's a queued writer the reader will typically have to wait for
  that.

** But the kernel will then have to acquire a VMA write lock to operate on
   the VMA which _will_ need to wait.

So I think TL;DR this approach is valid for both from a kernel perspective,
actually.

--
Cheers, Lorenzo

