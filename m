Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 696E1606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 19:44:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QSwgJFSc;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dAswuC76
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PYprkb/roLy1ZyLO9RUQA8XXq23kuDLMVDuqfBOq5p8=; b=QSwgJFScjeh7Y7J3K2MXDS/lKe
	8VYDcBSEHZpX+tK9keUfAuPv7+ja32vZxHfJ+cIZ5rJ1s1ngwLCZ+At8PluZsLV8lbqICxG3eg/Ef
	o9zpCDrWGnOQR6AJknYa2C06SzEWtgy/A4Ji07m1PXygk1kVlRjUpJf4EvI7O3MOkp/IG1oIGLBpt
	MyVpd8byO6fOTobQ1Ocypr8GGTyKCRgCYKiH7C0VrrHce94VKSfS7iXbgM1U43kiIyPRjHsxNyuGP
	E0fET9z2DOHxrqLiX/wNlLmtWf9Ra2dFBOGTfaX75N1RzYIWqI0NExtF8g14jPYdMkRFiEd/dbro0
	DYKn+9dQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgSGK-0000000E3Y0-3vD8;
	Wed, 23 Dec 2026 19:44:37 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgSGI-0000000E3Xu-48cy
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 19:44:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6EB2D40635;
	Wed, 23 Dec 2026 19:44:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 102AF1F000D9;
	Wed, 23 Dec 2026 19:44:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798055074;
	bh=PYprkb/roLy1ZyLO9RUQA8XXq23kuDLMVDuqfBOq5p8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dAswuC76GSr8+AMo6WX4fhJNR2N7yI2eNIow3G439ntRo7eX7wQcOpRr6s2I6hAp5
	 a8MQm7mS1R86CrSENIcvgJjQZqtpRsDEuoW3OVQCxqrbF4d2YeR5TsH5QUbZgjXlqV
	 QHAEqHZ8DIqgY4dcVXcg+rJ/BYWMhh5tCFKtxAOERQYKljFFTCHKeLy8mxOpWXRJa/
	 hCgUdlypBsjjoeAkkys8jAZUjUiCXLrzl1m0GiWEVqs0o6vA2QuBy2KcCR6+LHez0c
	 F70hSlMQI6Iqoa2mowBw0c9VXKU329iHG39f6pI9F9gAE60kw5MkaXKccW/xa92LKR
	 VCDTtZY3ALY0w==
Date: Wed, 23 Dec 2026 11:44:32 -0800
From: Oliver Upton <oupton@kernel.org>
To: Kunkun Jiang <jiangkunkun@huawei.com>
Cc: Marc Zyngier <maz@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Will Deacon <will@kernel.org>, kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org,
	xiexiaodong16@huawei.com, chenlijun42@huawei.com,
	liangjiechao@huawei.com, huyuyi1@huawei.com, lutong14@huawei.com,
	yangqinxiong@huawei.com, wanghaibin.wang@huawei.com,
	wangyanan55@huawei.com
Subject: Re: [RFC PATCH 00/86] KVM: arm64: Run guests at EL0 when EL2 is
 unavailable (PVM)
Message-ID: <aywkoI1J3m1yS_4A@kernel.org>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261223032939.2588-1-jiangkunkun@huawei.com>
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
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Wed, Dec 23, 2026 at 11:28:08AM +0800, Kunkun Jiang wrote:
> Hi all,
> 
> Running KVM-based sandboxes inside an arm64 cloud VM (L1) normally
> requires access to virtual EL2. The underlying CPU may lack support
> for nested virtualization, or the cloud provider may not expose
> virtual EL2 to L1.
> 
> This RFC introduces PVM (Pagetable-based Virtual Machine), a new
> KVM/arm64 mode that allows a VMM in L1 to run an AArch64 guest
> (L2) through /dev/kvm without virtual EL2 or changes to the
> underlying hypervisor (L0). The name PVM is borrowed from the
> x86 proposal [1].

I really wish you stated intentions on list prior to sinking time into a
full blown implementation if your goal is upstreaming. The x86 PVM
implementation hasn't gone anywhere and I'm not sure why the expectation
is for it to be any different on another architecture.

> PVM aims to protect L1 and other L2 VMs from a compromised sandbox.
> Within a sandbox, the L2 kernel and its userspace form a single
> trust domain. Mutually untrusted workloads require separate VMs.

Does this actually accomplish the stated goal in the end? The usual
argument against nested holds here IMO: doing PV requires a bunch of
emulation and shadow paging, both of which are prime candidates for
hypervisor escape bugs. Seriously, look at the track record for the past
year.

>   1. PVM allows cloud tenants to isolate sandboxes in separate KVM
>      guests within a single cloud VM. It requires neither virtual EL2
>      nor changes to the underlying hypervisor. Would the KVM/arm64
>      community be open to supporting PVM upstream?
>

Ultimately this is a problem best solved in the L0. That can either be a
fine-grained implementation of the architecture (i.e. nested virt) or
some coarse-grained PV interface exposed to the L1.

I don't see a lot of appetite for this upstream. You're a paying customer
for your cloud infrastructure and can ask your provider to do the right
thing instead. We are barely treading water on maintaining the *current*
pile of crap that actually sees a bit of usage.

Thanks,
Oliver

