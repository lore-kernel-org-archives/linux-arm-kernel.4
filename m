Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4FF9606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 16:06:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Csk9lSmS;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=crUf31kF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aq4r53o/bwBjaHTy/0e3DMT7KpEJPc5v7I4M4O+Yzdo=; b=Csk9lSmSw44JYQWtoAjBWuyjKu
	ROJjWJXsd7Z71p2WprxfVUj9BMNps0d5YMpq0zeIyHerqL8Muwijt8/i3htof2PW5ondxamnnIP4+
	ZDgtL7IRiUpMgmqgXIhipJG8TwHo2Eptbzw4ypr2es9D3oxDm+ZxzbI/b389ZU2L04RXuX51/sL4Y
	mF2BvFWqMwXjb/FmM7gEIow637A9Uu8gOdF8JW0hvk7yf2S8e89sqQET4VbvjzawERiw9qZ1oUMsJ
	xr2sIh9PcvapSldNzvraHneOr2kvJHsSCVGbFN6nMRFrGM335Gx/dvIe66mvh3b42HKywUthazmkC
	NJEZzgbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd8Z7-000000088OK-2j4Y;
	Mon, 14 Dec 2026 16:06:17 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd8Z6-000000088Nx-18d2
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 16:06:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A7B3A40D56;
	Mon, 14 Dec 2026 16:06:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC7F61F01564;
	Mon, 14 Dec 2026 16:06:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797264375;
	bh=aq4r53o/bwBjaHTy/0e3DMT7KpEJPc5v7I4M4O+Yzdo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=crUf31kFty+p4tLZqX2lhxQ3bGU8H5TDD96xjDFSKlhbLqycGBWHbCNBPhfnaOmZ0
	 LpHMyWfEhRfInM3ZmirEmNwfNFlGseNwuqlHMxtMzvZEz5xI9mE9TBLr8TfwPISaxM
	 7A3FwNCA/SYkwlBdc0+Ao+PbnJbQd3EDrc2TUeg4kpjOPhsr7kQotPc5/joioskQVM
	 AtkQ0SN4/gsazm7EOVcJRF06R/JMeJDtyNebDVl3Cua5ukH370S02MLM1yYLBMgePu
	 g4PRg8mBarLxtZER6O67tqf/JEwrdksilhLTtvxdeSPX9qS9ay0+sJCVhxO+WGKnww
	 9hWDjqk/O5+rQ==
Date: Mon, 14 Dec 2026 16:06:09 +0000
From: Will Deacon <will@kernel.org>
To: Vincent Donnefort <vdonnefort@google.com>
Cc: Fuad Tabba <fuad.tabba@linux.dev>, Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>, kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Quentin Perret <qperret@google.com>
Subject: Re: [PATCH] KVM: arm64: Retry a long-term pin of a protected guest
 page on -ENOMEM
Message-ID: <ayAT8ZBHSnGbqChZ@willie-the-truck>
References: <20261209082612.248647-1-fuad.tabba@linux.dev>
 <axpsPsUK67f2h7HA@google.com>
 <axx4FRMNEwMseO3Q@willie-the-truck>
 <CA+EHjTzgWUNkoB3vcqabjLxWmTHqfo2VV7P3mgbvoWkAw0MBfA@mail.gmail.com>
 <ax-3T4S_yZ1cfld9@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ax-3T4S_yZ1cfld9@google.com>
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 09:30:55AM +0000, Vincent Donnefort wrote:
> On Mon, Dec 14, 2026 at 07:54:13AM +0000, Fuad Tabba wrote:
> > On Fri, 11 Dec 2026 at 22:24, Will Deacon <will@kernel.org> wrote:
> > >
> > > On Thu, Dec 10, 2026 at 09:09:18AM +0000, Vincent Donnefort wrote:
> > > > On Wed, Dec 09, 2026 at 08:26:12AM +0000, Fuad Tabba wrote:
> > > > > KVM resolves a protected VM's stage-2 fault by taking a long-term pin
> > > > > on the page and donating it to the guest. For a page in CMA or
> > > > > ZONE_MOVABLE, GUP pins it, finds that it has to migrate the folio, and
> > > > > drops the pin to do so. However, if another vCPU's pin_user_pages()
> > > > > holds its pin on the same folio, the migration fails and
> > > > > pin_user_pages() returns -ENOMEM to the vCPU that was migrating it.
> > > > > That vCPU's KVM_RUN then fails.
> > > > >
> > > > > Rather than return to the guest to take the fault again, which would
> > > > > repeat for as long as something else holds a reference to the page,
> > > > > retry the call once under the mmap write lock. Other vCPUs make the call
> > > > > under the mmap read lock, so they are kept out of pin_user_pages()
> > > > > during the retry. A second -ENOMEM fails KVM_RUN as before.
> > > >
> > > > It feels like we might as well take the write lock directly? The hypervisor
> > > > abort path is serialized anyway.
> > >
> > > Is it? It really shouldn't be, so I'd rather fix that than make it worse.
> > > Which serialisation are you referring to?
> 
>   mmu_lock
>     host_lock_component
>        guest_lock_component
> 
> That's why I am not sure the read_lock before really changes anything.

Sorry, I thought you were saying that the whole vcpu-exit-to-host path
was serialised. The host/guest lock above are only taken when we actually
call back into EL2 to install the new mapping, right? For the concurrent
faulting case we're talking about here, I think the mappings tree should
avoid that, so it's really just the mmu_lock that is the pain and I'd
rather not make it worse.

Will

