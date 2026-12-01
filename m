Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4792606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 14:31:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Oa9J3LtW;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=MK4om0NT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vnfD49j41H4kZEhXaV74CKS8onsJ6EJQheGCgj2jmGA=; b=Oa9J3LtWDqYtbM
	FSvWOKZvWh3COpxKKEkqx/M8EHxfUhT6uqB038wcESqFMbfB3baJ0m5Lh0xd93eI3tMXjAmQkQiVM
	Hf+xPEZA7Rn2/S93ll477Ot+EU79IGvY+ZIKuEPTM+BsvpjdZyxPjhPWiJUn3WOcMp5Wo0ym7di/6
	mZAMuVIQdMLFzHxH4AwGZ6nMCSiKsriIIzaLkAiY0c8AqRtW4/F21+Xw3f7rMe+MKlgHeQkLE5GDb
	Kwk3GQ77jb2xL8mKwfHyEyHt2Lgn4yhx6jQ33NTggo2qVmBa2uHFDdJnIQOnSJuRHZVmcn6ELQPjV
	US/9OlE+Ag2FOq/Ta/aQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYOsi-00000008OQF-23if;
	Tue, 01 Dec 2026 14:30:56 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYOsc-00000008OPr-15yB
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 14:30:55 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 08CD9152B;
	Tue,  1 Dec 2026 06:30:46 -0800 (PST)
Received: from LeoBrasDK.cambridge.arm.com (LeoBrasDK.cambridge.arm.com [10.2.212.21])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id E728C3F86F;
	Tue,  1 Dec 2026 06:30:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796135448; bh=v22feSMb5MUkcAGm5Brq5CNKIPlcoKLNdIFjWeS67RQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=MK4om0NTOywg4fSOldd++tG++VXoB2vSBKgx8wA76YFnsoYSfPrg+Wj52ZcXeiT4E
	 QX5Obznb2tjyFuQZ4wOg1oPHlOQUESIShXHR/TqCjmrjKErukNgixHq1tRHSM4dXya
	 3WjXKBmqRafoeidED93IDyCcDpcoxEc90sQohqZw=
From: Leonardo Bras <leo.bras@arm.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Leonardo Bras <leo.bras@arm.com>,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Christoffer Dall <christoffer.dall@linaro.org>,
	Jintack Lim <jintack.lim@linaro.org>,
	Wei-Lin Chang <weilin.chang@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Usama Arif <usama.arif@linux.dev>,
	stable@vger.kernel.org
Subject: Re: [PATCH] KVM: arm64: Top up the mmu memcache on user fault for NV
Date: Tue,  1 Dec 2026 14:30:29 +0000
Message-ID: <aw7aBZ-WHK6VY0bl@LeoBrasDK>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <aw2plpf6T34llnBK@gremlin>
References: <20261126-fix-nv-cache-topup-v1-1-a22c936872fe@kernel.org> <awlwTGHVjoO72YFw@LeoBrasDK> <awl76RV-OOU7i0xm@gremlin> <aw1mDe8J1w3C6EE2@LeoBrasDK> <aw2plpf6T34llnBK@gremlin>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_063050_402080_B058A856 
X-CRM114-Status: GOOD (  37.49  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 04:52:14PM +0000, Lorenzo Stoakes (ARM) wrote:
> On Mon, Nov 30, 2026 at 12:03:25PM +0000, Leonardo Bras wrote:
> > On Fri, Nov 27, 2026 at 01:09:11PM +0000, Lorenzo Stoakes (ARM) wrote:
> > > On Fri, Nov 27, 2026 at 11:58:04AM +0000, Leonardo Bras wrote:
> > > > On Thu, Nov 26, 2026 at 05:28:29PM +0000, Lorenzo Stoakes (ARM) wrote:
> > > > > The S2 user fault path tops up the MMU memcache (used for page table
> > > > > pre-allocation as the point at which page tables are installed may not
> > > > > allocate) except when:
> > > > >
> > > > > * It's a permission fault AND
> > > > > * dirty page logging is disabled AND
> > > > > * pKVM is disabled
> > > > >
> > > > > At which point it is assumed no page table will be allocated.
> > > > >
> > > > > However nested virtualisation adds another edge case - the mapping size of
> > > > > a shadow S2 is clamped to that of the guest's own S2. If the guest
> > > > > hypervisor replaces a block mapping with a table, a permission fault on the
> > > > > shadow block has to be mapped at PAGE_SIZE, which requires a page table to
> > > > > collapse the block into.
> > > >
> > > > Can you please expand on how would that happen?
> > > >
> > > > IIUC when a guest hypervisor replaces a block mapping with a table, it
> > > > calls a tlbi in the range, and L0 will trap and remove the Shadow S2 entry,
> > > > then next access shouldn't be a permission but a translation fault.
> > > >
> > > > What am I missing?
> > >
> > > That's a great point, actually :)
> > >
> > > But nothing really enforces that L1 does that for sure, even a bug could produce
> > > that, and you really want to avoid the host getting in bother in that case.
> > >
> > > (The host kernel has to behave properly no matter what guests do).
> >
> > Oh right, there can be malfunctioning guests :)
> >
> > >
> > > I was able to (get claude to) repro this easily.
> > >
> > > But actually I think there's another case too, even assuming everything's
> > > well-behaved:
> > >
> > > * vCPU B: Writes to a read-only shadow block -> permission fault, exits
> > >   to the host.
> > >
> > > * vCPU A: Concurrently does its break/TLBI/make on the L1 S2, replacing
> > >   the block with writable pages. The TLBI clears the shadow block.
> > >
> > > * vCPU B: Now handles the fault. It's still a permission fault as far as
> > >   the ESR is concerned so we skip the top-up, but the L1 S2 now says
> > >   page rather than block, so we go to map a page and have to allocate
> > >   page table(s) for it.
> > >
> > > This needs the mapping size to have changed (otherwise we just try to relax
> > > permissions, which doesn't allocate) which can happen when splitting,
> > > replacing pages with a THP page, etc.
> > >
> > > In general I think just topping up regardless is the better route, but for
> > > a backport this is the least big change to fix this.
> > >
> >
> > Ok, fair enough.
> >
> > FWIW:
> > Reviewed-by: Leonardo Bras <leo.bras@arm.com>
> 
> Thanks! I plan to send a v2 with unconditional topup as per the discussion with
> Usama, would you be OK with me propagating the tag to that?
> 

Sure, an even better idea, as it simplifies things :)
I suppose it won't negatively impact throughput, but it would be nice to 
see some numbers. (it can be even faster :))

Thanks!
Leo

