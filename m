Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E821606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 17:05:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Be1Mnzob;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E2YlCRrI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	References:In-Reply-To:Subject:Cc:To:From:Message-ID:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mqUgTaUHE0FsdHQIuNwD1Rtr0uKT3xUReovt5qEB44E=; b=Be1Mnzobn47ruBEftUqI2dhF6z
	rcouR337xK4CrCBgQbRd4pZMVc7FbuyYha1VnYKNjD5E1qBfd/luPym03ygGpwj4Bx4iXFmfyrD/g
	XoVUIVFQpew8sNhWlp14+yQhf7AW1FF76dKa5CDVc+eXkIGXj60ZPZ7xPs1yqNXnH1UzbJRcCPDMk
	7AHvPWPHUCRzNKuNu6LczDbSyLjxE3AiyJD7ddauq1p2PP88Db4AZ5b8zbkUazWkgYF+4Y12dJja0
	lpbYWg8DIVYhYqhYhkEiQOZaCKGNvIF9GeAFXVgCutwaFBgI3HUf6nKBSUMsmkz390VyVrVVCoBOi
	84P9covQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9Uf-00000008KsU-2v35;
	Mon, 14 Dec 2026 17:05:45 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9Ue-00000008Ks4-0prp
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 17:05:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9887B41971;
	Mon, 14 Dec 2026 17:05:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74D631F00936;
	Mon, 14 Dec 2026 17:05:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797267943;
	bh=mqUgTaUHE0FsdHQIuNwD1Rtr0uKT3xUReovt5qEB44E=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=E2YlCRrIUX4agrm+LpayD36PrJmxucWIeVbSI+b66/qASm5vuvqO5/lXf2qFgIpM8
	 wngn7nwRb6ietyidRvCkwsDxkCEsCVKb8SBgrjlQB6JL32ietDToSZJc+eOqZAl8PX
	 Rgr/46BmaJpn1zXBRfDgrmYijPgaoSygxjn3TloxX9D0kX7kUyhp7VRLM33yXXZ4tu
	 /uE7ROT5HBKQZAWMO6m4/VsgEX5BbiCDGOKKJSl+ZgGTjTIrt/LpCe05dcMU3AmwY8
	 Z7NmXhHsmDL4oh8FWJi0k5Ro777z8G/zVi8APThTXhcrONqlT9RqPZ2kYsOn0TNnRS
	 SBIqZbx5Z8wsw==
Received: from sofa.misterjones.org ([185.219.108.64] helo=goblin-girl.misterjones.org)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xd9Ua-0000000BJ9K-48CL;
	Mon, 14 Dec 2026 17:05:41 +0000
Date: Mon, 14 Dec 2026 17:05:40 +0000
Message-ID: <86ik0vvlln.wl-maz@kernel.org>
From: Marc Zyngier <maz@kernel.org>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Justin He <Justin.He@arm.com>,
	Wei Lin Chang <WeiLin.Chang@arm.com>,
	Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	nd <nd@arm.com>,
	Joey Gouly <Joey.Gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki Poulose <Suzuki.Poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <Catalin.Marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <Mark.Rutland@arm.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Sascha Bischoff <Sascha.Bischoff@arm.com>,
	Dan Carpenter <dan@pereq.eu>,
	Yao Yuan <yaoyuan@linux.alibaba.com>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
	"kvmarm@lists.linux.dev" <kvmarm@lists.linux.dev>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"linux-kselftest@vger.kernel.org" <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH v3 1/2] KVM: arm64: Don't load hardware vCPU state before first run
In-Reply-To: <ayAYgHuVsXnyriMG@gremlin>
References: <20261206031105.497206-1-justin.he@arm.com>
	<20261206031105.497206-2-justin.he@arm.com>
	<oqqh3xwyszpkern4hrpvrl6ydcl2c7sncito4p3c27smv5wvis@547m3aowjrbi>
	<AS2PR08MB97865C5B146B6474A85C7CD4F7572@AS2PR08MB9786.eurprd08.prod.outlook.com>
	<86jyllwlgf.wl-maz@kernel.org>
	<AS2PR08MB97864AE538CB541EA839D458F7572@AS2PR08MB9786.eurprd08.prod.outlook.com>
	<ayAYgHuVsXnyriMG@gremlin>
User-Agent: Wanderlust/2.15.9 (Almost Unreal) SEMI-EPG/1.14.7 (Harue)
 FLIM-LB/1.14.9 (=?UTF-8?B?R29qxY0=?=) APEL-LB/10.8 EasyPG/1.0.0 Emacs/30.1
 (aarch64-unknown-linux-gnu) MULE/6.0 (HANACHIRUSATO)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0 (generated by SEMI-EPG 1.14.7 - "Harue")
Content-Type: text/plain; charset=US-ASCII
X-SA-Exim-Connect-IP: 185.219.108.64
X-SA-Exim-Rcpt-To: ljs@kernel.org, Justin.He@arm.com, WeiLin.Chang@arm.com, oupton@kernel.org, fuad.tabba@linux.dev, nd@arm.com, Joey.Gouly@arm.com, seiden@linux.ibm.com, Suzuki.Poulose@arm.com, yuzenghui@huawei.com, Catalin.Marinas@arm.com, will@kernel.org, Mark.Rutland@arm.com, pbonzini@redhat.com, seanjc@google.com, shuah@kernel.org, Sascha.Bischoff@arm.com, dan@pereq.eu, yaoyuan@linux.alibaba.com, linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, linux-kernel@vger.kernel.org, kvm@vger.kernel.org, linux-kselftest@vger.kernel.org
X-SA-Exim-Mail-From: maz@kernel.org
X-SA-Exim-Scanned: No (on disco-boy.misterjones.org); SAEximRunCond expanded to false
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

On Mon, 14 Dec 2026 16:41:30 +0000,
"Lorenzo Stoakes (ARM)" <ljs@kernel.org> wrote:
> 
> On Mon, Dec 07, 2026 at 09:57:35AM +0000, Justin He wrote:
> >
> >
> > > -----Original Message-----
> > [...]
> > > > I agree, the split between kvm_running_vcpu and __hyp_running_vcpu on
> > > > VHE isn't graceful. I couldn't find a cleaner option either without
> > > > changing the generic KVM_PRE_FAULT_MEMORY path or breaking userspace
> > > > setup ordering - as you noted, finalizing early can fail and would
> > > > also block configuring ID regs, vGIC, PMU, or SVE after pre-faulting
> > > > and before the first KVM_RUN.
> > >
> > > On the other hand, we have a unique opportunity to avoid the papering
> > > over the issue:
> > >
> > > - pre-faulting is brand new, and we can still break in as much as we
> > >   want (we can even take as long as we want to fix it if I disable it
> > >   upstream right now)
> > >
> > > - injecting an event is not something that makes sense much sense
> > >   without having the state configured. Even if an SError can be
> > >   injected in the non-NV case, an SEA absolutely depends on having
> > >   VBAR and such configured.
> > >
> > > Given that, pre-faulting and event injection before having defined the
> > > state is pretty stupid. So I'd really like to explore what it takes to
> > > get these two suckers to do an early init rather than making
> > > everything else even more fragile.
> > >
> > Agreed. Performing the one-time initialization before vcpu_load() in both
> > ioctls avoids partial loading altogether. It also ensures that
> > KVM_SET_VCPU_EVENTS evaluates exception routing against properly
> > initialized state.
> 
> OK so I see that this is something of a mess then, right now, ugh. Thanks
> for looking into this.

[...]

You're late to that party. See [1], which is merged and on its way to
Paolo.

	M.

[1] https://lore.kernel.org/all/20261207142851.3709151-1-justin.he@arm.com/

-- 
Without deviation from the norm, progress is not possible.

