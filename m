Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8493606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 03:22:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jFDoGN9q;
	dkim=pass (2048-bit key) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=BEGJSCos
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JNHDM2engaiti/u+XiWtltqdiDFLYEt80HWegbue4Bo=; b=jFDoGN9qJoW3MVH4QO7TDJ3IsO
	cJxzB695fIIJovNHKJ7fT8KcirTdqiBa5HeRgo6qovhlbk3rqmgv7O/qiV8uk7TQi4tCSEFZv3P65
	uoTKiZDmYp4rc8bEeMOAfQ+NMaiFwXF+rn9yCcYtcyNrm21jM9ctTuHmiprK3gl6rQjAwiQj4nC1c
	9aoRC9sDas9wYJIBY6SEcuQgC/6rrDYVEucL3kX94t2y08KwHspeZmSNVcvadhTx16G+Jupfe8tmC
	Jt+0IBHcQZ1WNDMrJlAUeSVthYatjd7J8iKFahbfxEDquT3QgOANSfN8v+gu1WNAo8A79LF3Rb/kr
	I8bQRyJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xalmy-000000084gx-3htg;
	Tue, 08 Dec 2026 03:22:48 +0000
Received: from esa1.hc1455-7.c3s2.iphmx.com ([207.54.90.47])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xalmw-000000084gS-1W5Q
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 03:22:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1796700167; x=1828236167;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=I9H1JeSQFPFVQwDuSY4T8fIRE8xv2g92wHRCDblvPO8=;
  b=BEGJSCosOnCPrJlC569+idlIqOAlJMVpu2afS3MDAepF1Z36wRhvQefp
   WspLmwE1kf+C3mjxXt9Z0Y9m4YNz3i4w11j+aNgG0BE83KR7FHbvywN/g
   UKkjVEd7v1tbtX9zqfQLjxd0KeG2U+9KO3JIrWQblK5qjJnPxZ1Uaubq5
   NmPV7pg6pUbIVOUko8MAKywBz7pOt6cRwUbiToVpafMhbbVcO5ZbYBycD
   1sZPnX1I7VY2Du2uNJhaID47XBHz7j4hTfq+yNt7MH8w7SSqIAK7IBMev
   Wjnh40wqK4V+R/Fx7Xw1iEa74S58P/KT6QZypr3kh5EDTKAEnIfu6VGtm
   g==;
X-CSE-ConnectionGUID: x0jmNN52RSKqk5O2ayW7Ag==
X-CSE-MsgGUID: nCYYoLvKQRaK+A0pOa6LFA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="264597783"
X-IronPort-AV: E=Sophos;i="6.29,85,1794841200"; 
   d="scan'208";a="264597783"
Received: from gmgwuk01.global.fujitsu.com ([172.187.114.235])
  by esa1.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 12:22:45 +0900
Received: from az2uksmgm1.o.css.fujitsu.com (unknown [10.151.22.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gmgwuk01.global.fujitsu.com (Postfix) with ESMTPS id 10A4B1C1C716
	for <linux-arm-kernel@lists.infradead.org>; Tue,  8 Dec 2026 03:22:44 +0000 (UTC)
Received: from az2nlsmom4.fujitsu.com (unknown [10.150.26.201])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2uksmgm1.o.css.fujitsu.com (Postfix) with ESMTPS id BF3DD8D6D93
	for <linux-arm-kernel@lists.infradead.org>; Tue,  8 Dec 2026 03:22:43 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.9.100.101])
	by az2nlsmom4.fujitsu.com (Postfix) with SMTP id 1E91720002A9;
	Tue,  8 Dec 2026 03:22:32 +0000 (UTC)
Date: Tue, 8 Dec 2026 12:22:30 +0900
From: Kohei Enju <enju.kohei@fujitsu.com>
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev, 
	Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>, 
	James Morse <james.morse@arm.com>, Oliver Upton <oliver.upton@linux.dev>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, Joey Gouly <joey.gouly@arm.com>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Christoffer Dall <christoffer.dall@arm.com>, 
	Fuad Tabba <tabba@google.com>, linux-coco@lists.linux.dev, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, Gavin Shan <gshan@redhat.com>, 
	Shanker Donthineni <sdonthineni@nvidia.com>, Alper Gun <alpergun@google.com>, 
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>, 
	Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com, Lorenzo Pieralisi <lpieralisi@kernel.org>
Subject: Re: [PATCH v6 04/11] KVM: arm64: CCA: Add basic infrastructure for
 creating a realm
Message-ID: <axd1ixjHudReH9Pm@FCCLS0092175.localdomain>
References: <20261204115725.45272-1-steven.price@arm.com>
 <20261204115725.45272-5-steven.price@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261204115725.45272-5-steven.price@arm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_192246_714861_E487E0E8 
X-CRM114-Status: GOOD (  35.85  )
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/04 11:57, Steven Price wrote:
> Introduce the skeleton functions for creating and destroying a realm.
> The requested IPA size is checked against both the KVM and RMM limits.
> 
> The actual work of constructing the realm will be added in future
> patches.
> 
> Signed-off-by: Steven Price <steven.price@arm.com>
> Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
> 
> ---
> Changes since v4:
> - Simplify RD teardown now that a created Realm always has an RD.
> 
> Changes since v3:
> - Use the preceding destruction dispatch instead of a temporary
>   Realm-specific check in kvm_stage2_destroy().
> 
> Changes since v2:
> - Move ARM_RMM_RMI selection and rmi.o build registration here.
>   Store the RD physical address from the outset and free SRO state
>   on Realm teardown errors.
> 
> Changes since v1:
> - Cap the Realm IPA size at the smaller KVM and RMM limit, and record
>   the selected IPA size when initializing Realm state.
> ---
>  arch/arm64/include/asm/kvm_rmi.h | 23 +++++++++++++
>  arch/arm64/kvm/Kconfig           |  1 +
>  arch/arm64/kvm/Makefile          |  2 +-
>  arch/arm64/kvm/arm.c             |  9 +++++
>  arch/arm64/kvm/mmu.c             |  7 +++-
>  arch/arm64/kvm/rmi.c             | 58 ++++++++++++++++++++++++++++++++
>  6 files changed, 98 insertions(+), 2 deletions(-)
>  create mode 100644 arch/arm64/kvm/rmi.c
> 
> diff --git a/arch/arm64/include/asm/kvm_rmi.h b/arch/arm64/include/asm/kvm_rmi.h
> index 67f16793b4d0..4ac1af622872 100644
> --- a/arch/arm64/include/asm/kvm_rmi.h
> +++ b/arch/arm64/include/asm/kvm_rmi.h
> @@ -6,6 +6,9 @@
>  #ifndef __ASM_KVM_RMI_H
>  #define __ASM_KVM_RMI_H
>  
> +#include <linux/arm-smccc-rmi.h>
> +#include <linux/kvm.h>
> +
>  /**
>   * enum realm_state - State of a Realm
>   *
> @@ -50,10 +53,30 @@ enum realm_state {
>  /**
>   * struct realm - Additional per VM data for a Realm
>   *
> + * @rd_phys: Physical address of the RMM-managed Realm Descriptor (RD) granule
> + * @sro: Preallocated SRO state context for Realm MMU operations
>   * @state: The lifetime state machine for the realm
> + * @ia_bits: Number of valid Input Address bits in the IPA
> + * @start_level: Starting level of the Realm Translation Table
>   */
>  struct realm {
> +	phys_addr_t rd_phys;
> +	/*
> +	 * Reused by RTT map/unmap SRO commands. Those commands are only
> +	 * issued from Realm stage-2 map/unmap paths while kvm->mmu_lock is
> +	 * held for write, including Realm fault handling where
> +	 * kvm_fault_lock() takes the write side, so concurrent use is
> +	 * serialized.
> +	 */
> +	struct rmi_sro_state *sro;
>  	enum realm_state state;
> +	unsigned int ia_bits;
> +	int start_level;
>  };
>  
> +u32 kvm_rmm_ipa_limit(void);
> +
> +int kvm_init_realm(struct kvm *kvm);
> +void kvm_destroy_realm(struct kvm *kvm);
> +
>  #endif /* __ASM_KVM_RMI_H */
> diff --git a/arch/arm64/kvm/Kconfig b/arch/arm64/kvm/Kconfig
> index cecea0820e52..d067063a3686 100644
> --- a/arch/arm64/kvm/Kconfig
> +++ b/arch/arm64/kvm/Kconfig
> @@ -34,6 +34,7 @@ menuconfig KVM
>  	select GUEST_PERF_EVENTS if PERF_EVENTS
>  	select KVM_GUEST_MEMFD
>  	select KVM_GENERIC_PRE_FAULT_MEMORY
> +	select ARM_RMM_RMI
>  	help
>  	  Support hosting virtualized guest machines.
>  
> diff --git a/arch/arm64/kvm/Makefile b/arch/arm64/kvm/Makefile
> index 7aaeeb84e788..66a719ab5b6b 100644
> --- a/arch/arm64/kvm/Makefile
> +++ b/arch/arm64/kvm/Makefile
> @@ -16,7 +16,7 @@ CFLAGS_handle_exit.o += -Wno-override-init
>  kvm-y += arm.o mmu.o mmio.o psci.o hypercalls.o pvtime.o \
>  	 inject_fault.o va_layout.o handle_exit.o config.o \
>  	 guest.o debug.o reset.o sys_regs.o stacktrace.o \
> -	 vgic-sys-reg-v3.o fpsimd.o pkvm.o \
> +	 vgic-sys-reg-v3.o fpsimd.o pkvm.o rmi.o \
>  	 arch_timer.o trng.o vmid.o emulate-nested.o nested.o at.o \
>  	 vgic/vgic.o vgic/vgic-init.o \
>  	 vgic/vgic-irqfd.o vgic/vgic-v2.o \
> diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
> index d79e5451923d..7c22d9474a38 100644
> --- a/arch/arm64/kvm/arm.c
> +++ b/arch/arm64/kvm/arm.c
> @@ -300,6 +300,13 @@ int kvm_arch_init_vm(struct kvm *kvm, unsigned long type)
>  
>  	bitmap_zero(kvm->arch.vcpu_features, KVM_VCPU_MAX_FEATURES);
>  
> +	/* Initialise the realm bits after the generic bits are enabled */
> +	if (kvm_vm_is_realm(kvm)) {
> +		ret = kvm_init_realm(kvm);
> +		if (ret)
> +			goto err_uninit_mmu;
> +	}
> +
>  	return 0;
>  
>  err_uninit_mmu:
> @@ -364,6 +371,8 @@ void kvm_arch_destroy_vm(struct kvm *kvm)
>  
>  	kvm_destroy_nested(kvm);
>  	kvm_arm_teardown_hypercalls(kvm);
> +	if (kvm_vm_is_realm(kvm))
> +		kvm_destroy_realm(kvm);
>  }
>  
>  static bool kvm_has_full_ptr_auth(void)
> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index df79d7dfb720..5e34555d4fa6 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c
> @@ -981,10 +981,14 @@ static struct kvm_pgtable_mm_ops kvm_s2_mm_ops = {
>  
>  static int kvm_init_ipa_range(struct kvm_s2_mmu *mmu, unsigned long type)
>  {
> +	struct kvm *kvm = kvm_s2_mmu_to_kvm(mmu);
>  	u32 kvm_ipa_limit = get_kvm_ipa_limit();
>  	u64 mmfr0, mmfr1;
>  	u32 phys_shift;
>  
> +	if (kvm_vm_is_realm(kvm))
> +		kvm_ipa_limit = min(kvm_ipa_limit, kvm_rmm_ipa_limit());
> +
>  	phys_shift = KVM_VM_TYPE_ARM_IPA_SIZE(type);
>  	if (is_protected_kvm_enabled()) {
>  		phys_shift = kvm_ipa_limit;
> @@ -1097,6 +1101,8 @@ int kvm_init_stage2_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu, unsigned long t
>  		return -EINVAL;
>  	}
>  
> +	mmu->arch = &kvm->arch;
> +
>  	err = kvm_init_ipa_range(mmu, type);
>  	if (err)
>  		return err;
> @@ -1105,7 +1111,6 @@ int kvm_init_stage2_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu, unsigned long t
>  	if (!pgt)
>  		return -ENOMEM;
>  
> -	mmu->arch = &kvm->arch;
>  	err = KVM_PGT_FN(kvm_pgtable_stage2_init)(pgt, mmu, &kvm_s2_mm_ops);
>  	if (err)
>  		goto out_free_pgtable;
> diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
> new file mode 100644
> index 000000000000..6a8bff1d8d46
> --- /dev/null
> +++ b/arch/arm64/kvm/rmi.c
> @@ -0,0 +1,58 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Copyright (C) 2023-2026 ARM Ltd.
> + */
> +
> +#include <linux/arm-rmi-cmds.h>
> +#include <linux/kvm_host.h>
> +
> +#include <asm/kvm_emulate.h>
> +#include <asm/kvm_mmu.h>
> +#include <asm/kvm_pgtable.h>
> +#include <asm/virt.h>
> +
> +u32 kvm_rmm_ipa_limit(void)
> +{
> +	return u64_get_bits(rmi_feat_reg(0), RMI_FEATURE_REGISTER_0_S2SZ);
> +}
> +
> +void kvm_destroy_realm(struct kvm *kvm)
> +{
> +	struct realm *realm = &kvm->arch.realm;
> +	size_t pgd_size = kvm_pgtable_stage2_pgd_size(kvm->arch.mmu.vtcr);
> +
> +	if (!kvm_realm_is_created(kvm))
> +		goto out_free_sro;
> +
> +	kvm_set_realm_state(kvm, REALM_STATE_DYING);
> +
> +	if (WARN_ON(rmi_realm_terminate(realm->rd_phys, realm->sro)))
> +		goto out_free_sro;
> +
> +	if (WARN_ON(rmi_realm_destroy(realm->rd_phys, realm->sro)))
> +		goto out_free_sro;
> +	rmi_free_delegated_page(realm->rd_phys);
> +
> +	if (WARN_ON(rmi_undelegate_range(kvm->arch.mmu.pgd_phys,
> +					 pgd_size)))
> +		goto out_free_sro;
> +
> +	kvm_set_realm_state(kvm, REALM_STATE_DEAD);
> +
> +out_free_sro:
> +	kfree(realm->sro);
> +	realm->sro = NULL;
> +}

Hi Steve,

Maybe it's not an issue, but I don't understand the meaning of
REALM_STATE_DEAD here.

What does it mean here?
 1. rmi_realm_destroy() succeeded
 2. Both the RD and root RTT pages were undelegated (and the RD was
    also freed)

From the previous patch, I understand it means "Realm has been
destroyed", but I'm not sure what exactly "Realm" refers to here.

An RD undelegation failure still allows the transition to DEAD, while a
root RTT undelegation failure leaves the state in DYING. Is that
distinction intentional?

Thanks,
Kohei

