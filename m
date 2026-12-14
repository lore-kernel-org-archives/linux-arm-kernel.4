Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A193606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 16:41:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=M5jlkGJy;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dn0Am1dv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JsGw0DTIRbXASDOPlFRzcxooE3qUeAtYedirewLrsVI=; b=M5jlkGJygzgG1kmYfkVdzmzkvd
	HO4O8k/D5rg8VZ6hp90FbWciYV5Fe5WU455Uy0YjVPPQ7SP68KifOWqVRjxxHdgi02acOpjDhJbmK
	U4S6yBrxqOCnmHMIMiVj8UKyBFv2wZhytmV0VOOiln0ByZnQ8ytApYm72oijkj5QD5PGr5cVI4knP
	yfWz/8Ku5HMYw3uRdW9Jl86ye86bpBbqh9a7d+W132wMIacbREZyWIwl9IH2BNMjhbR1DtGbnlToK
	4Oad9y2XmzyQ/fD22v3d04nkHtkH8yvdITOiDx3V+oYyTwcYddJFL1lIHn084z89PYNzg1Lzx627V
	/B8Y/cJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd97M-00000008ECk-1k4U;
	Mon, 14 Dec 2026 16:41:40 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd97L-00000008EBq-0ii8
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 16:41:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 29AE2601F6;
	Mon, 14 Dec 2026 16:41:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDD8D1F01564;
	Mon, 14 Dec 2026 16:41:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797266497;
	bh=JsGw0DTIRbXASDOPlFRzcxooE3qUeAtYedirewLrsVI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dn0Am1dvIJUy07J9QT65BN5YNgNR9McddOEG72Oq9/Xcxiq1lc9mDosvSuqonY5xH
	 7aQGUwTxvUnt0R45FHhcjbxFXk7xaLs/+ATLCYOOClLwC/jDJGP6nGAw8+Cohlte93
	 C+fGO/Gys8OsUQY5rxg3weWajmoDdr7TA+sp4cEAOzfNURK0FwTtuQuD4znx3C6Ipd
	 IykXjox+s+KUSMNMGK5dWsTspQhHoigIOABJe8cYHde5f5o8XmZfUjnOQVOaOGdR2/
	 ycfzVmo370nH/x+Ftz0dFxE42xqwnwRxPpYwTRwmKnjC5S6L9k7k10Vz66TJRNUFid
	 skd07YiSDKWcA==
Date: Mon, 14 Dec 2026 16:41:30 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Justin He <Justin.He@arm.com>
Cc: Marc Zyngier <maz@kernel.org>, Wei Lin Chang <WeiLin.Chang@arm.com>, 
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
Message-ID: <ayAYgHuVsXnyriMG@gremlin>
References: <20261206031105.497206-1-justin.he@arm.com>
 <20261206031105.497206-2-justin.he@arm.com>
 <oqqh3xwyszpkern4hrpvrl6ydcl2c7sncito4p3c27smv5wvis@547m3aowjrbi>
 <AS2PR08MB97865C5B146B6474A85C7CD4F7572@AS2PR08MB9786.eurprd08.prod.outlook.com>
 <86jyllwlgf.wl-maz@kernel.org>
 <AS2PR08MB97864AE538CB541EA839D458F7572@AS2PR08MB9786.eurprd08.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <AS2PR08MB97864AE538CB541EA839D458F7572@AS2PR08MB9786.eurprd08.prod.outlook.com>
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

On Mon, Dec 07, 2026 at 09:57:35AM +0000, Justin He wrote:
>
>
> > -----Original Message-----
> [...]
> > > I agree, the split between kvm_running_vcpu and __hyp_running_vcpu on
> > > VHE isn't graceful. I couldn't find a cleaner option either without
> > > changing the generic KVM_PRE_FAULT_MEMORY path or breaking userspace
> > > setup ordering - as you noted, finalizing early can fail and would
> > > also block configuring ID regs, vGIC, PMU, or SVE after pre-faulting
> > > and before the first KVM_RUN.
> >
> > On the other hand, we have a unique opportunity to avoid the papering
> > over the issue:
> >
> > - pre-faulting is brand new, and we can still break in as much as we
> >   want (we can even take as long as we want to fix it if I disable it
> >   upstream right now)
> >
> > - injecting an event is not something that makes sense much sense
> >   without having the state configured. Even if an SError can be
> >   injected in the non-NV case, an SEA absolutely depends on having
> >   VBAR and such configured.
> >
> > Given that, pre-faulting and event injection before having defined the
> > state is pretty stupid. So I'd really like to explore what it takes to
> > get these two suckers to do an early init rather than making
> > everything else even more fragile.
> >
> Agreed. Performing the one-time initialization before vcpu_load() in both
> ioctls avoids partial loading altogether. It also ensures that
> KVM_SET_VCPU_EVENTS evaluates exception routing against properly
> initialized state.

OK so I see that this is something of a mess then, right now, ugh. Thanks
for looking into this.

So kvm_arch_pre_fault_allowed() already checks kvm_vcpu_initialized() and
kvm_arch_vcpu_run_pid_change() (which establishes state that we need) runs
afterwards at first KVM_RUN.

I remember (I think, maybe :P) looking at this when working on the series -
the concern was that if we do perform the initialisation there on
pre-fault, that could be out of order for the user who maybe wants to setup
other stuff (register settings, etc.) _after_ a pre-fault.

OTOH - Marc, am I understanding you correctly that you think that'd be a
silly thing for the user to do anyway, so it makes sense to do this
regardless?

I think you'd definitely need to update the documentation to explain that's
what's happening (in the KVM_PRE_FAULT_MEMORY section of
Documentation/virt/kvm/api.rst).

I agree that injecting a fault _then_ wanting to change how the VM is
configured is a pretty braindead thing to try... :)

But for KVM_SET_VCPU_EVENTS, isn't doing something similar there quite
dangerous? VMMs are presumably running that whenever, and locking the
configuration at that point could therefore be problematic?

>
> I'll rework the series along these lines, separating the one-time
> initialization tracking from vcpu->pid, and send v4 after testing.

Thanks!

>
> ___
> Best Regards,
> Jia He (Justin)
>

--
Cheers, Lorenzo

