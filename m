Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 417FC606A334
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 17:18:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=toWKB44t;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N2DIDBFg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jDJZaSMe1Qlw4kH+hYC7sInqDe1TyscOTnpsvdSyvr0=; b=toWKB44tBSkC41XzYqLJ38cyyf
	RhkmwJc2Pwu6n0WAEK/JkUadvPF/7r0pr7LlqvzuMTYK3yxmEUeyQujBsJZsYxJKQoWAU/2feJMpi
	rvPscpBim3/aX7dALiGHifmxEpnQgdwEoCPGW0XKjlyFPrGix7Wq0RY6EdbNsei5e37tyi7o+lP1e
	JdYj0gsO8wG7HnefCB0UkdkwOqT1iF3J7TXIOrCdafumT/ug9g+w0wF2IyRT991BgkerBCU9fKtCL
	CLBCFTIuaS2nUU/gecxXZP8oyEx6dC/6eUHABZ+0EgE8HaxQrOWBea3tJXuaGDL/OlWkN7DbXasFe
	DLaGMqeA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9hJ-00000008MD6-1DZs;
	Mon, 14 Dec 2026 17:18:49 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9hH-00000008MC9-2HEL
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 17:18:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CB2F561F24;
	Mon, 14 Dec 2026 17:18:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77E221F0156B;
	Mon, 14 Dec 2026 17:18:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797268726;
	bh=jDJZaSMe1Qlw4kH+hYC7sInqDe1TyscOTnpsvdSyvr0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=N2DIDBFg13PwcFdqmbsw2FnyuYEZVXaTwauyqII8cMhOpWPX3hmf1ltyiNkZelEIA
	 xRa/IUIKd1OJjyHFO2/hVjOZIsYUgQnmdJbCW8ZetN7r67bu1NOhDWggSE11fV2ejk
	 AkWRp9NCUBE6mogHA7Bs6QF4xVRYdWCmeNw37K700ZsXAoBXIlgOsPOnEBQXETl7GX
	 KncRZFTI3m9FSzAzvcobYkaExckW+oq9eiXF0TfJoJ8m61WNs7wxKWL+QFBFysj0pu
	 Q6lKCg3LkXhs/WkP8rAtZ70lg698LAMOA3I22+MkmcUsgkuLSAnrg018mbqhQZRTEK
	 M1YNAfFDAxaIg==
Date: Mon, 14 Dec 2026 17:18:38 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Marc Zyngier <maz@kernel.org>
Cc: Justin He <Justin.He@arm.com>, Wei Lin Chang <WeiLin.Chang@arm.com>, 
	Oliver Upton <oupton@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>, nd <nd@arm.com>, 
	Joey Gouly <Joey.Gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki Poulose <Suzuki.Poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Catalin Marinas <Catalin.Marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <Mark.Rutland@arm.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>, 
	Sascha Bischoff <Sascha.Bischoff@arm.com>, Dan Carpenter <dan@pereq.eu>, 
	Yao Yuan <yaoyuan@linux.alibaba.com>, 
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>, "kvmarm@lists.linux.dev" <kvmarm@lists.linux.dev>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "kvm@vger.kernel.org" <kvm@vger.kernel.org>, 
	"linux-kselftest@vger.kernel.org" <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH v3 1/2] KVM: arm64: Don't load hardware vCPU state before
 first run
Message-ID: <ayAki9ona6DT51Wi@gremlin>
References: <20261206031105.497206-1-justin.he@arm.com>
 <20261206031105.497206-2-justin.he@arm.com>
 <oqqh3xwyszpkern4hrpvrl6ydcl2c7sncito4p3c27smv5wvis@547m3aowjrbi>
 <AS2PR08MB97865C5B146B6474A85C7CD4F7572@AS2PR08MB9786.eurprd08.prod.outlook.com>
 <86jyllwlgf.wl-maz@kernel.org>
 <AS2PR08MB97864AE538CB541EA839D458F7572@AS2PR08MB9786.eurprd08.prod.outlook.com>
 <ayAYgHuVsXnyriMG@gremlin>
 <86ik0vvlln.wl-maz@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <86ik0vvlln.wl-maz@kernel.org>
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

On Mon, Dec 14, 2026 at 05:05:40PM +0000, Marc Zyngier wrote:
> On Mon, 14 Dec 2026 16:41:30 +0000,
> "Lorenzo Stoakes (ARM)" <ljs@kernel.org> wrote:
> >
> > On Mon, Dec 07, 2026 at 09:57:35AM +0000, Justin He wrote:
> > >
> > >
> > > > -----Original Message-----
> > > [...]
> > > > > I agree, the split between kvm_running_vcpu and __hyp_running_vcpu on
> > > > > VHE isn't graceful. I couldn't find a cleaner option either without
> > > > > changing the generic KVM_PRE_FAULT_MEMORY path or breaking userspace
> > > > > setup ordering - as you noted, finalizing early can fail and would
> > > > > also block configuring ID regs, vGIC, PMU, or SVE after pre-faulting
> > > > > and before the first KVM_RUN.
> > > >
> > > > On the other hand, we have a unique opportunity to avoid the papering
> > > > over the issue:
> > > >
> > > > - pre-faulting is brand new, and we can still break in as much as we
> > > >   want (we can even take as long as we want to fix it if I disable it
> > > >   upstream right now)
> > > >
> > > > - injecting an event is not something that makes sense much sense
> > > >   without having the state configured. Even if an SError can be
> > > >   injected in the non-NV case, an SEA absolutely depends on having
> > > >   VBAR and such configured.
> > > >
> > > > Given that, pre-faulting and event injection before having defined the
> > > > state is pretty stupid. So I'd really like to explore what it takes to
> > > > get these two suckers to do an early init rather than making
> > > > everything else even more fragile.
> > > >
> > > Agreed. Performing the one-time initialization before vcpu_load() in both
> > > ioctls avoids partial loading altogether. It also ensures that
> > > KVM_SET_VCPU_EVENTS evaluates exception routing against properly
> > > initialized state.
> >
> > OK so I see that this is something of a mess then, right now, ugh. Thanks
> > for looking into this.
>
> [...]
>
> You're late to that party. See [1], which is merged and on its way to
> Paolo.

Oops! This cycle has my inbox even more of a disaster than usual :)

I'll go take a look to familiarise myself, at least...

--
Cheers, Lorenzo

