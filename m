Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 454CD606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 20:02:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HuUl9VdZ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S9Oa6ESX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iZCPabD8NARQ6Mj49Exx622MAipxYG3eE4SN/oGyeC4=; b=HuUl9VdZTNS5RzgIFjAdjozmql
	gzovmG2VZrZRUSImDt8tyahS3LWnmh/Q85Ls3XboJWc5QXQXvAcW/ia6ILvhe5EeIpltXSuAPBVM1
	Yr3J9Mn/0li1j0ZqW5tfplv9Ze7sOadsIqd+sI9hU+kOPU1CZcc7IvyTUOk/T01FJwOOuG+uS8oPC
	NyQ+f9oSeZmNoCv4dRXFQClB27Bibfeqtx2ut4LS+nOtwaixsqyCDXrc/c59ESnucpBmaxSJM5U9G
	wyFjfjybZp8Z1rjrxgs+QicRLblDK1ddjnWF9Mcy1OyOyw404wYVSG6TvCGM63tSJSaChqVyDXQ+B
	RoxZE14A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgSXn-0000000E4JP-44qj;
	Wed, 23 Dec 2026 20:02:40 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgSXl-0000000E4JH-0Enf
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 20:02:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3518761C65;
	Wed, 23 Dec 2026 20:02:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9966F1F000D9;
	Wed, 23 Dec 2026 20:02:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798056155;
	bh=iZCPabD8NARQ6Mj49Exx622MAipxYG3eE4SN/oGyeC4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=S9Oa6ESXK99wKa/TdHAejdcJEJFPDdjRwUMUaNExJdBVu8Atwwcm5PTfkKb84mvu6
	 cdgQ9cNtzS9m1IH8univ97YvD/rnnjSiJzGrQ1nyMd+181ZXw/6gtdTtAZKqXzJBZ4
	 sUGHX8TAZW/ymJ++T65bQjshoIf24G2LpFdUO2RQlmkkXaHZ0DURpX/X9lJqEO2vJz
	 nn+jL004cHUc8QAQIMDly+zkQFUH5nuUFko+7TVqW2x8PYUrH0SotG5PDV3tFtRg9y
	 khf0I3ko1G0c1hPQH8SnjKxQUQJrvLmonwQ4fxRM9+FaiqGw3OKt+bRerhBgWkf+Oc
	 rJyGTBauWOR+w==
Date: Wed, 23 Dec 2026 12:02:34 -0800
From: Oliver Upton <oupton@kernel.org>
To: Dan Carpenter <dan@pereq.eu>
Cc: Marc Zyngier <maz@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Eric Auger <eric.auger@redhat.com>,
	Andre Przywara <andre.przywara@arm.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Sascha Bischoff <Sascha.Bischoff@arm.com>,
	Karthik Bhargavan <karthik@pereq.eu>,
	=?iso-8859-1?Q?Cl=E9ment?= Blaudeau <clement@cryspen.com>,
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
	kvm@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 2/5] KVM: arm64: vgic: Don't lower max_vcpus when
 kvm_vgic_create() fails
Message-ID: <aywo2nSprwVmuhoS@kernel.org>
References: <20261218-vgic-setup-v1-0-b4fac7ab895f@pereq.eu>
 <20261218-vgic-setup-v1-2-b4fac7ab895f@pereq.eu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218-vgic-setup-v1-2-b4fac7ab895f@pereq.eu>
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dan,

On Fri, Dec 18, 2026 at 02:21:04PM +0300, Dan Carpenter wrote:
> The kvm_vgic_create() function updates kvm->max_vcpus at the start
> of the function but doesn't reset it back to the original value on
> any error paths.

<snip>

> I'm going to go out on a limb here and say that I suspect most VMMs
> will give up if KVM_CREATE_DEVICE fails instead of continuing to try
> use the bogus VM.  Thus, this has very limited impact on real life.
> However our internal model is a special kind of stupid and will keep
> doing stuff.  ;)

</snip>

This is useful context for review but I'd leave it out of the changelog.

Thanks,
Oliver

> Delay setting the ->max_vcpus until the end of the function.
> 
> Fixes: 3caa2d8c3b2d ("arm/arm64: KVM: make the maximum number of vCPUs a per-VM value")
> Signed-off-by: Dan Carpenter <dan@pereq.eu>
> ---
>  arch/arm64/kvm/vgic/vgic-init.c | 13 ++++++++-----
>  1 file changed, 8 insertions(+), 5 deletions(-)
> 
> diff --git a/arch/arm64/kvm/vgic/vgic-init.c b/arch/arm64/kvm/vgic/vgic-init.c
> index 7050e274b742..4af558a20751 100644
> --- a/arch/arm64/kvm/vgic/vgic-init.c
> +++ b/arch/arm64/kvm/vgic/vgic-init.c
> @@ -72,6 +72,7 @@ int kvm_vgic_create(struct kvm *kvm, u32 type)
>  {
>  	struct kvm_vcpu *vcpu;
>  	unsigned long i;
> +	int max_vcpus;
>  	int ret;
>  
>  	/*
> @@ -130,15 +131,16 @@ int kvm_vgic_create(struct kvm *kvm, u32 type)
>  		goto out_unlock;
>  	ret = 0;
>  
> +	max_vcpus = kvm->max_vcpus;
>  	switch (type) {
>  	case KVM_DEV_TYPE_ARM_VGIC_V2:
> -		kvm->max_vcpus = VGIC_V2_MAX_CPUS;
> +		max_vcpus = VGIC_V2_MAX_CPUS;
>  		break;
>  	case KVM_DEV_TYPE_ARM_VGIC_V3:
> -		kvm->max_vcpus = VGIC_V3_MAX_CPUS;
> +		max_vcpus = VGIC_V3_MAX_CPUS;
>  		break;
>  	case KVM_DEV_TYPE_ARM_VGIC_V5:
> -		kvm->max_vcpus = kvm_vgic_global_state.max_gicv5_vcpus;
> +		max_vcpus = kvm_vgic_global_state.max_gicv5_vcpus;
>  		break;
>  	}
>  
> @@ -149,13 +151,13 @@ int kvm_vgic_create(struct kvm *kvm, u32 type)
>  	 * creates them.
>  	 */
>  	kvm_for_each_vcpu(i, vcpu, kvm) {
> -		if (vcpu->vcpu_id >= kvm->max_vcpus) {
> +		if (vcpu->vcpu_id >= max_vcpus) {
>  			ret = -E2BIG;
>  			goto out_unlock;
>  		}
>  	}
>  
> -	if (atomic_read(&kvm->online_vcpus) > kvm->max_vcpus) {
> +	if (atomic_read(&kvm->online_vcpus) > max_vcpus) {
>  		ret = -E2BIG;
>  		goto out_unlock;
>  	}
> @@ -219,6 +221,7 @@ int kvm_vgic_create(struct kvm *kvm, u32 type)
>  		kvm_timer_init_vm(kvm);
>  	}
>  
> +	kvm->max_vcpus = max_vcpus;
>  	goto out_unlock;
>  
>  out_free_private_irqs:
> 
> -- 
> 2.53.0
> 

