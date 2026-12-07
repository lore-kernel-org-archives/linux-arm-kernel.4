Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05F99606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 22:27:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2PFXRjmB;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=fBmR0jE4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YOFZj2mXsTseo/SzHOXexr2D05pp4axkQYlsHZjmnVI=; b=2PFXRjmBUDGomwnKhk/o0v3p5z
	TrPG62f7Gz5+okQFy/KmJiCCDVdyb/oytQVBWRQY7IL+gmoAKSB6roe+5PmCyo9pEqtvFP5xVGYM6
	KBLP+TnCdlx9D+03iUTerHwQoNePSBguiJ+2WPSXKko+DP9S8gzqosjoHa9iCSsWLtKyb2W7eRWp0
	Y+fn0KVAoE7I4c4/uuoh0mmuoSvtk5cz3xgWtOpEA63/nI9/ms8T2yrisnVwElEe6AC4CjFJEh0C8
	H8Ec4uqdn0nKvwn/eFAceYqARo96B3/Sjl3V7u5/yczTeMudLAc5/IGOqpX7/uCmy5LzAgdbF70jD
	LibEYWlQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xahAY-00000007dqm-2WRG;
	Mon, 07 Dec 2026 22:26:50 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xahAV-00000007dqC-1loo
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 22:26:48 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 068B71476;
	Mon,  7 Dec 2026 14:26:42 -0800 (PST)
Received: from thinkpad-e142931.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 73F343F86F;
	Mon,  7 Dec 2026 14:26:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796682404; bh=fhxmc4qQUZ3hY4IFspHPFGI+rnc4+H/aNG2UmHkfBfI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=fBmR0jE4m71xO3fTec/CDpd2iZ/6jR1CR7JrFj1IxO+iPxPtxMRnPi9NjUp1klqjw
	 akykb10PoIOJ5UIgF0zG3XkXpcEcLZ4kDtO9ocbM2rthsL2UHmhs2geLT39jir8auc
	 3XxCLjY2QjGBUheUrIAz1GuN39c/7U6nxa8b8o6U=
Date: Mon, 7 Dec 2026 22:26:25 +0000
From: Wei-Lin Chang <weilin.chang@arm.com>
To: Jia He <justin.he@arm.com>, Marc Zyngier <maz@kernel.org>, 
	Oliver Upton <oupton@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>
Cc: nd@arm.com, Joey Gouly <joey.gouly@arm.com>, 
	Steffen Eiden <seiden@linux.ibm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Zenghui Yu <yuzenghui@huawei.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Sean Christopherson <seanjc@google.com>, 
	Shuah Khan <shuah@kernel.org>, Sascha Bischoff <Sascha.Bischoff@arm.com>, 
	Lorenzo Stoakes <ljs@kernel.org>, Dan Carpenter <dan@pereq.eu>, 
	Yao Yuan <yaoyuan@linux.alibaba.com>, linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH v4 1/3] KVM: arm64: Initialise vCPU state before
 vcpu_load() in KVM_SET_VCPU_EVENTS
Message-ID: <afsrpuxcn2s2q3to4dlrrp54ecq5tcn43qdidrpovwsd4lvbvp@6z7gtrerpnpf>
References: <20261207142851.3709151-1-justin.he@arm.com>
 <20261207142851.3709151-2-justin.he@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207142851.3709151-2-justin.he@arm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_142647_580066_59232C44 
X-CRM114-Status: GOOD (  16.83  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 02:28:49PM +0000, Jia He wrote:
> KVM_SET_VCPU_EVENTS calls vcpu_load() before the first KVM_RUN, whereas
> arm64 only initialises sysreg_masks, trap configuration, vncr_tlb,
> nested vGIC state, timers and PMU on the first KVM_RUN in
> kvm_arch_vcpu_run_pid_change().
> 
> Running vcpu_load() before then reads unsanitised guest sysregs and
> touches uninitialised nested state. For instance, if userspace clears
> ID_AA64MMFR4_EL1.NV_frac to 0 (so vncr_tlb is never allocated), sets
> HCR_EL2.NV=1 at EL1 and calls KVM_SET_VCPU_EVENTS,
> kvm_vcpu_load_hw_mmu() queues KVM_REQ_MAP_L1_VNCR_EL2. The first
> KVM_RUN then dereferences a NULL vncr_tlb in kvm_map_l1_vncr() with
> preemption disabled and kvm->mmu_lock held for read:
> 
>   [   73.636014] Unable to handle kernel NULL pointer dereference at virtual address 0000000000000078
>   [   73.801972] pc : kvm_map_l1_vncr+0x48/0x2d0
>   [   73.884820] Call trace:
>   [   73.887253]  kvm_map_l1_vncr+0x48/0x2d0 (P)
>   [   73.891422]  check_nested_vcpu_requests+0xb8/0x168
>   [   73.896200]  check_vcpu_requests+0x2a0/0x428
>   [   73.900458]  kvm_arch_vcpu_ioctl_run+0x2d8/0x6d8
>   [   73.905062]  kvm_vcpu_ioctl+0x388/0xaf0
> 
> In addition, for nested vCPUs, KVM_SET_VCPU_EVENTS evaluates exception
> routing against unfinalised sysreg masks if called before the first run.
> 
> Extract the one-time initialisation from kvm_arch_vcpu_run_pid_change()
> into kvm_vcpu_first_run_init(), tracked by a dedicated VCPU_HAS_RUN_ONCE
> flag rather than vcpu->pid (which is only set by KVM_RUN). All existing
> vcpu_has_run_once() users check whether this one-time initialisation has
> completed rather than relying on vcpu->pid.
> 
> In __kvm_arm_vcpu_set_events(), return 0 early when no exception is
> pending, validate the input before running the one-time init, and only
> run kvm_vcpu_first_run_init() and vcpu_load()/vcpu_put() for NV vCPUs.
> Non-NV event injection does not switch EL1/EL2 contexts or need loaded
> hardware state; for protected VMs, running kvm_vcpu_first_run_init()
> early would call pkvm_create_hyp_vcpu() and make pkvm_filter_vcpu_ioctl()
> reject subsequent KVM_SET_ONE_REG/KVM_GET_ONE_REG/KVM_ARM_VCPU_INIT
> calls with -EPERM.

Given that injecting an event is not something that makes much sense
without having the state configured, how about we do the first run init
and load/put both unconditionally? I'd say do it outside of
__kvm_arm_vcpu_set_events().

This avoids all of the changes in __kvm_arm_vcpu_set_events() and makes
the change simpler.

Thanks,
Wei-Lin Chang

> 
> Fixes: 5651590be08a ("KVM: arm64: Load the vcpu in KVM_SET_VCPU_EVENTS")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jia He <justin.he@arm.com>
> ---

[...]

