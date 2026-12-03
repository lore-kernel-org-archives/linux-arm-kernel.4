Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59AEF606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 01:50:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xy+77Uxl;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=5YsHSdez
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:CC:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qKZ5g3iIjPg1hB3Ff3RAWxiNNvHaTItMurSorN4HvFg=; b=xy+77UxlRij3ky
	ZvuorhkaPMxaatXH/jmzq0UrV1fJpSmfFOv8Dv4sxU8LVfbDK4QCB3F2wgUwGucTdUGbiB4sS++Qt
	1eOVEXKVShDD3XlWAgxt8sFvGENdmgcmYFLUuFJXf9wGtIOXPHFrFAzPXnozjZPuTFavOgNQDelUo
	UbiNa2Sc71k8UR0DCYSIC7GdduJBh/tSZXA6mhV0IQ03GHUoy3x3dv5798Ho8A4j9C1f6vWOjzmPO
	f7Q1Ec+g1dTaBMgKUo3RxkzjGhIwuHP4U+IpGoFUvUdz3vaK/q8jHfHEfUuAftgZ0yhv0QhMJyZPQ
	Ko34PcOe1H2YOaRuzpdQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYvxL-0000000DA1v-16Mv;
	Thu, 03 Dec 2026 01:49:55 +0000
Received: from canpmsgout05.his.huawei.com ([113.46.200.220])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYvxH-0000000DA1a-25Lk
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 01:49:53 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=qKZ5g3iIjPg1hB3Ff3RAWxiNNvHaTItMurSorN4HvFg=;
	b=5YsHSdez44QDSt0pAwzKSV/wN6K1KS+vEbc0M2gh8n2bTml7lIMTMLJWAsBd2SaMLuLUizEuM
	DxNaSZkOit76IDxQUtR75fNBNlWma+do8wj2A6ql6xSubsYigcfz+4UaRMuciJDLCWqUVpppkJa
	yDYtYI7WHPtyzr0yt74TiX4=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout05.his.huawei.com (SkyGuard) with ESMTPS id 4jfyGM4wP2z12LdW;
	Thu,  3 Dec 2026 09:48:59 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 60C334057D;
	Thu,  3 Dec 2026 09:49:43 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 09:49:42 +0800
Message-ID: <2b793ca2-bd61-46ba-adef-271d2241ceae@huawei.com>
Date: Thu, 3 Dec 2026 09:49:42 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 02/44] arm64: acpi: Drop redundant IRQ state check from
 apei_claim_sea()
To: Vladimir Murzin <vladimir.murzin@arm.com>,
	<linux-arm-kernel@lists.infradead.org>
CC: <catalin.marinas@arm.com>, <will@kernel.org>, <mark.rutland@arm.com>,
	<lpieralisi@kernel.org>, <liaochang1@huawei.com>,
	<ashok.raj@oss.qualcomm.com>, <maz@kernel.org>, <kas@kernel.org>
References: <20261130155506.118408-1-vladimir.murzin@arm.com>
 <20261130155506.118408-3-vladimir.murzin@arm.com>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <20261130155506.118408-3-vladimir.murzin@arm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_174952_196628_B9B6A569 
X-CRM114-Status: GOOD (  26.20  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



在 2026/11/30 23:54, Vladimir Murzin 写道:
> Currently, apei_claim_sea() can be invoked from two places: KVM and
> the arch fault handling code.
> 
> The former always calls apei_claim_sea() with IRQs enabled:
> 
> | /*
> |  * Give APEI the opportunity to claim the abort before handling it
> |  * within KVM. apei_claim_sea() expects to be called with IRQs enabled.
> |  */
> | lockdep_assert_irqs_enabled();
> | if (apei_claim_sea(NULL) == 0)
> |	return 1;
> 
> Since KVM does not pass regs, apei_claim_sea() relies on the live
> interrupt state:
> 
> | return_to_irqs_enabled = !irqs_disabled_flags(arch_local_save_flags());
> 
> which always evaluates to true.
> 
> The latter guards the call with a user_mode() check:
> 
> | if (user_mode(regs) && apei_claim_sea(regs) == 0) {
> |	...
> | }
> 
> In this case, regs_irqs_disabled(regs) cannot be true.
> 
> Thus, return_to_irqs_enabled is always true for both callers.
> 
> Drop the redundant check and simplify the code.
> 
> Signed-off-by: Vladimir Murzin <vladimir.murzin@arm.com>
> ---
>  arch/arm64/include/asm/acpi.h |  4 ++--
>  arch/arm64/kernel/acpi.c      | 28 ++++++++--------------------
>  arch/arm64/kvm/mmu.c          |  2 +-
>  arch/arm64/mm/fault.c         |  2 +-
>  4 files changed, 12 insertions(+), 24 deletions(-)
> 
> diff --git a/arch/arm64/include/asm/acpi.h b/arch/arm64/include/asm/acpi.h
> index 8a54ca6ba602..2ca5221bdd52 100644
> --- a/arch/arm64/include/asm/acpi.h
> +++ b/arch/arm64/include/asm/acpi.h
> @@ -118,10 +118,10 @@ int get_cpu_for_acpi_id(u32 uid);
>  
>  static inline void arch_fix_phys_package_id(int num, u32 slot) { }
>  void __init acpi_init_cpus(void);
> -int apei_claim_sea(struct pt_regs *regs);
> +int apei_claim_sea(void);
>  #else
>  static inline void acpi_init_cpus(void) { }
> -static inline int apei_claim_sea(struct pt_regs *regs) { return -ENOENT; }
> +static inline int apei_claim_sea(void) { return -ENOENT; }
>  #endif /* CONFIG_ACPI */
>  
>  #ifdef CONFIG_ARM64_ACPI_PARKING_PROTOCOL
> diff --git a/arch/arm64/kernel/acpi.c b/arch/arm64/kernel/acpi.c
> index 681aa2bbc399..2f36f2aafb7b 100644
> --- a/arch/arm64/kernel/acpi.c
> +++ b/arch/arm64/kernel/acpi.c
> @@ -384,24 +384,18 @@ void __iomem *acpi_os_ioremap(acpi_physical_address phys, acpi_size size)
>   * Claim Synchronous External Aborts as a firmware first notification.
>   *
>   * Used by KVM and the arch do_sea handler.
> - * @regs may be NULL when called from process context.
>   */
> -int apei_claim_sea(struct pt_regs *regs)
> +int apei_claim_sea(void)
>  {
>  	int err = -ENOENT;
> -	bool return_to_irqs_enabled;
>  	unsigned long current_flags;
>  
>  	if (!IS_ENABLED(CONFIG_ACPI_APEI_GHES))
>  		return err;
>  
> -	current_flags = local_daif_save_flags();
> -
> -	/* current_flags isn't useful here as daif doesn't tell us about pNMI */
> -	return_to_irqs_enabled = !irqs_disabled_flags(arch_local_save_flags());
> +	lockdep_assert_irqs_enabled();
>  
> -	if (regs)
> -		return_to_irqs_enabled = !regs_irqs_disabled(regs);
> +	current_flags = local_daif_save_flags();
>  
>  	/*
>  	 * SEA can interrupt SError, mask it and describe this as an NMI so
> @@ -413,19 +407,13 @@ int apei_claim_sea(struct pt_regs *regs)
>  	nmi_exit();
>  
>  	/*
> -	 * APEI NMI-like notifications are deferred to irq_work. Unless
> -	 * we interrupted irqs-masked code, we can do that now.
> +	 * APEI NMI-like notifications are deferred to irq_work.
>  	 */
>  	if (!err) {
> -		if (return_to_irqs_enabled) {
> -			local_daif_restore(DAIF_PROCCTX_NOIRQ);
> -			__irq_enter();
> -			irq_work_run();
> -			__irq_exit();
> -		} else {
> -			pr_warn_ratelimited("APEI work queued but not completed\n");
> -			err = -EINPROGRESS;
> -		}
> +		local_daif_restore(DAIF_PROCCTX_NOIRQ);
> +		__irq_enter();
> +		irq_work_run();
> +		__irq_exit();
>  	}
>  
>  	local_daif_restore(current_flags);
> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index 86aa0b6fa8b5..e53d99c3bc4b 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c
> @@ -2364,7 +2364,7 @@ int kvm_handle_guest_sea(struct kvm_vcpu *vcpu)
>  	 * within KVM. apei_claim_sea() expects to be called with IRQs enabled.
>  	 */
>  	lockdep_assert_irqs_enabled();
> -	if (apei_claim_sea(NULL) == 0)
> +	if (apei_claim_sea() == 0)
>  		return 1;
>  
>  	if (host_owns_sea(vcpu, esr) ||
> diff --git a/arch/arm64/mm/fault.c b/arch/arm64/mm/fault.c
> index b22736853fcd..6438532b6909 100644
> --- a/arch/arm64/mm/fault.c
> +++ b/arch/arm64/mm/fault.c
> @@ -881,7 +881,7 @@ static int do_sea(unsigned long far, unsigned long esr, struct pt_regs *regs)
>  
>  	inf = esr_to_fault_info(esr);
>  
> -	if (user_mode(regs) && apei_claim_sea(regs) == 0) {
> +	if (user_mode(regs) && apei_claim_sea() == 0) {


This make the code more clear.

LGTM
Reviewed-by: Jinjie Ruan <ruanjinjie@huawei.com>

>  		/*
>  		 * APEI claimed this as a firmware-first notification.
>  		 * Some processing deferred to task_work before ret_to_user().


