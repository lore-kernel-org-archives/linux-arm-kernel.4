Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDD62606A337
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 01:08:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dvdpWMzy;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LYXJgZCd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+RJmWhDhsVp+dARFm2Li7RnXWeem0OafcN1suYSrX3Y=; b=dvdpWMzyS1967yiRjWc3lKwMwa
	3skR8GVLsYF8MI0rMjrffcpmi/syIEMTnrvzQCifCczlHPqsq2pGCIT5imp0xBPFxFNS5Ri6gcUea
	sDkSXiBJKqgcR6braWXt2+R97GCW7HbddtIWLSgflW56zrZ3iqfpovE9GqWPpn9o91PHyB3TjTu8e
	Af0t8ptHgv2BK8ASOF3ljdfKukf3VLTyE+Om1GMWkopi2mcdKujkeUY4Y79iFrJpmybVNsi8BUx9Z
	VSLSR36Mvqy9QebUXCDbyW0TMFKCDok0NuPDa3HW18mBYC708jjVi2dEJdFASnbCBEODWtgpAcArE
	UQdRfszg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYpL-00000009qbp-01Sz;
	Wed, 02 Dec 2026 01:08:07 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYpJ-00000009qbj-1kZQ
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 01:08:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C6B0D408CC;
	Wed,  2 Dec 2026 01:08:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5ACFE1F00897;
	Wed,  2 Dec 2026 01:08:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796173684;
	bh=+RJmWhDhsVp+dARFm2Li7RnXWeem0OafcN1suYSrX3Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LYXJgZCdON9CtxDk97vV9JWOkScOA+s32j7o2hKG35s4uBCXQm8nPuvl6Q0TvClRl
	 XXrqAshvYaoTrvmASKELoI2YP45YoTNieSU8DoiSXQI04zCJfpF0JqQo8ZjiyaaHcO
	 HC7HYt2k3PLykHcnQ8MVrGsySWxUTnFaaNNsVrwEmlIpsaQBvb/1Df3BrUSF5uDJdN
	 oRudDGWRXgRyPgyexeFIn0GEOttfXXPy+Zt5Lld18f1dStYJYQ3K3flW2WY+8QbgZA
	 s5shYCrGf/pNkXp5qZl2KfsTN+w5McqSpqc6vr1UZL33CxdGXR9hP4jlNkDIrS4Ivg
	 +JvQcMoNkKbYQ==
Date: Tue, 1 Dec 2026 17:08:03 -0800
From: Oliver Upton <oupton@kernel.org>
To: Colton Lewis <coltonlewis@google.com>
Cc: Marc Zyngier <maz@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>,
	Russell King <linux@armlinux.org.uk>,
	Jonathan Corbet <corbet@lwn.net>, Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	James Clark <james.clark@linaro.org>,
	Alexandru Elisei <alexandru.elisei@arm.com>,
	Mingwei Zhang <mizhang@google.com>,
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>,
	kvmarm@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org, linux-perf-users@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v10 13/33] KVM: arm64: Make __vcpu_rmw_sys_reg() atomic
Message-ID: <aw9vcwVL6DE1bGAV@kernel.org>
References: <20261119185215.632334-1-coltonlewis@google.com>
 <20261119185215.632334-14-coltonlewis@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261119185215.632334-14-coltonlewis@google.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 19, 2026 at 06:51:55PM +0000, Colton Lewis wrote:
> Use try_cmpxchg_local() in __vcpu_rmw_sys_reg() so read-modify-write
> updates to vCPU system registers are atomic with respect to local
> interrupts and GICv3 pseudo-NMIs. This prevents lost updates when a PMU
> overflow handler (which may run as a pseudo-NMI that is not masked by
> local_irq_save()) updates PMOVSSET_EL0 concurrently with vCPU register
> accesses.
> 
> Signed-off-by: Colton Lewis <coltonlewis@google.com>
> ---
>  arch/arm64/include/asm/kvm_host.h | 14 ++++++++------
>  1 file changed, 8 insertions(+), 6 deletions(-)
> 
> diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/kvm_host.h
> index 89683a690828e..103c25001c0d2 100644
> --- a/arch/arm64/include/asm/kvm_host.h
> +++ b/arch/arm64/include/asm/kvm_host.h
> @@ -1313,12 +1313,14 @@ u64 kvm_vcpu_apply_reg_masks(const struct kvm_vcpu *, enum vcpu_sysreg, u64);
>  #define __vcpu_rmw_sys_reg(v, r, op, val)				\
>  	do {								\
>  		const struct kvm_cpu_context *ctxt = &(v)->arch.ctxt;	\
> -		u64 __v = ctxt_sys_reg(ctxt, (r));			\
> -		__v op (val);						\
> -		if (vcpu_has_nv((v)) && (r) >= __SANITISED_REG_START__)	\
> -			__v = kvm_vcpu_apply_reg_masks((v), (r), __v);	\
> -									\
> -		ctxt_sys_reg(ctxt, (r)) = __v;				\
> +		u64 __old = READ_ONCE(ctxt_sys_reg(ctxt, (r)));		\
> +		u64 __new;						\
> +		do {							\
> +			__new = __old;					\
> +			__new op (val);					\
> +			if (vcpu_has_nv((v)) && (r) >= __SANITISED_REG_START__)	\
> +				__new = kvm_vcpu_apply_reg_masks((v), (r), __new); \
> +		} while (!try_cmpxchg_local(__ctxt_sys_reg(ctxt, (r)), &__old, __new)); \

Urgh, my strong preference is that we avoid upgrading all RMW patterns
to atomics. I'm guessing you only need this for the overflow flags?

If that's the case then we should just special-case the handling of the
overflow flags, stuffing them in an atomic that can be drained from the
vCPU outside of an IRQ.

You'd need to make sure those flags are architectural before re-entering
the guest or vcpu_put().

Thanks,
Oliver

