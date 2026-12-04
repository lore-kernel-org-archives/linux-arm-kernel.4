Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6087D606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 19:57:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DgmoR/tY;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YJRtLBHs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Dpl8CPD+MBWzhLhwZ/ZeegaSsXcBHLLGew3AQL6kPlI=; b=DgmoR/tY0Tjbqf7BTM5JaiBUD1
	8QTV3CMnxcVEXQfF/3B3C7WkGD2u2yHL18A6Zov2JiGadfqIjQm/73r9UrgafXQZWjO2Js8UFSVUM
	1hLjgFZTVJ5Pd2/p6Iz5WG4OrnHKtX+ltx1hJihkZr5cKirSPBMMFDkIQOQ3SpjWnZMWJ0YzQcDqx
	YwyultsMJvhNztsmUwgBdRPr+QMOZpV7ZaNYre1u67Z2ErtcNGrSYCfiePZfb1FJ2ejUKHDGjf4ik
	aAXrgNO7Xz80mdKc/HJr/X/7tcXMZA8ww139RisrvHCVNF4+S1r9Xw1nH1hNZ5FbtfhuuePbBIvVD
	e69j02FQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZZOx-00000001Mw9-19Gc;
	Fri, 04 Dec 2026 19:57:06 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZZOv-00000001MvX-2Igx
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 19:57:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C895A431C5;
	Fri,  4 Dec 2026 19:57:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4862B1F0093B;
	Fri,  4 Dec 2026 19:57:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796414220;
	bh=Dpl8CPD+MBWzhLhwZ/ZeegaSsXcBHLLGew3AQL6kPlI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YJRtLBHs4h3IEsBsIIxR0yc8yFLfCHmcCEHA0KAtwgbz2+82TDMZu5WQhQkHnzDzw
	 sJLIGRJ/xP4Jqhn8T59m2lA2+zaEheTMJU8eY60ym3C9/8/Y+3P5t0ybr9Uh0GeG01
	 5vZcN0ZGhxT/YVNvS5Rgjy0uwRnP++Qs/zDGMDOEHa+zxebqjGf64YxhfLu/VmuyTt
	 HdXE57IdCnU5dhqPfJDhVuIap38iJyjq+v2Nm/LXRIjo4k0gQjpr2osp8P1cmLPX8K
	 K9fC9DQTtTm8huJuI2XwZ7CCeQBCbmyW0GUr4JU9g3nGiiXgSQsftnGJWtJ+4szEV1
	 eywMrSwuyTucg==
Date: Fri, 4 Dec 2026 11:56:59 -0800
From: Oliver Upton <oupton@kernel.org>
To: Christian Borntraeger <borntraeger@linux.ibm.com>
Cc: Marc Zyngier <maz@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Andreas Grapentin <gra@linux.ibm.com>,
	Janosch Frank <frankja@linux.ibm.com>,
	Claudio Imbrenda <imbrenda@linux.ibm.com>,
	David Hildenbrand <david@kernel.org>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Friedrich Welter <fritz@linux.ibm.com>,
	Gautam Gala <ggala@linux.ibm.com>,
	Hariharan Mari <hari55@linux.ibm.com>,
	Hendrik Brueckner <brueckner@linux.ibm.com>,
	Nico Boehr <nrb@linux.ibm.com>,
	Ulrich Weigand <Ulrich.Weigand@de.ibm.com>,
	Arnd Bergmann <arnd@arndb.de>, Paolo Bonzini <pbonzini@redhat.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org,
	linux-s390@vger.kernel.org,
	Nina Schoetterl-Glausch <nsg@linux.ibm.com>,
	Jens Remus <jremus@linux.ibm.com>
Subject: Re: (subset) [PATCH v4 00/25] KVM: s390: arm64: System Registers
Message-ID: <axMbCythRYj658hj@kernel.org>
References: <20261127-sysreg-v4-0-a6318d18aab5@linux.ibm.com>
 <179633874508.2758552.6348810893886804231.b4-ty@kernel.org>
 <3b865c31-1659-4d88-9d01-4de049b15643@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <3b865c31-1659-4d88-9d01-4de049b15643@linux.ibm.com>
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 12:20:25PM +0100, Christian Borntraeger wrote:
> Am 04.12.26 um 00:05 schrieb Oliver Upton:
> > On Fri, 27 Nov 2026 15:22:03 +0100, Steffen Eiden wrote:
> > > Add system register handling for KVM/arm64 on s390. Share KVM/arm64
> > > code, introduce ARM guest management functions for s390 hosts, and
> > > implement host system register & exception handling.
> > > 
> > > This is the second series on the way to arm64 guests on s390. The first
> > > series laid the KVM foundation (basic module, vCPU run, simple page
> > > faults) and is included in v7.4. This series builds the system register
> > > layer on top and closes the biggest of the remaining gaps towards a
> > > functional guest support.
> > > 
> > > [...]
> > 
> > Next time around, can you please base your patches an rc tag? That's
> > usually how we handle patches in the kvmarm tree.
> > 
> > Christian, I've pushed a topic branch out for everything going
> > through kvmarm for you to take into s390. Let me know if you need
> > anything else from my end.
> 
> No that is perfect, thank you.
> 
> > 
> > git://git.kernel.org/pub/scm/linux/kernel/git/oupton/linux.git kvm-arm64/sysregs-s390
> 
> will merge into kvms390/next as soon as the question below is settled.
> 
> > 
> > Applied to next, thanks!
> > 
> > [01/25] KVM: arm64: Route VM ID register accesses through helpers
> >          https://git.kernel.org/kvmarm/kvmarm/c/41787ce90104
> > [02/25] KVM: arm64: Refactor idreg caching into dedicated structure
> >          https://git.kernel.org/kvmarm/kvmarm/c/47c2f45631cc
> > [03/25] KVM: arm64: Extract number of sys_reg_desc into a constant
> >          https://git.kernel.org/kvmarm/kvmarm/c/b82cf2ec0c50
> > [04/25] arm64: sysreg: Convert OSLSR to automatic register generation
> >          https://git.kernel.org/kvmarm/kvmarm/c/4441f11a5ae9
> > [05/25] arm64: vdso: Define ARM64_S390_COMMON=1 for all vdso builds
> >          https://git.kernel.org/kvmarm/kvmarm/c/49a53572b2c5
> > [06/25] arm64: Prepare headers for sysreg sharing with s390
> >          https://git.kernel.org/kvmarm/kvmarm/c/40e9057890e3
> 
> Regarding Marc's comment. Are you going to respin or just provide an on top
> fix?

I took Steffen's patch and threw it on top which is now on that topic
branch.

https://lore.kernel.org/kvmarm/20261204125945.4088167-1-seiden@linux.ibm.com/

Thanks,
Oliver

