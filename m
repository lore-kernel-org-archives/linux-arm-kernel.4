Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53B5B606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 10:07:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t37VD+0Y;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=pi63OpJX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=58CHBvapB9Kxu1JhqYGCNMDu6oBWy/76UQ/IFw9KsuQ=; b=t37VD+0YIyJp0p
	nQO7GzOYgRC1WETrWFGYnAs/kMR9/W4FSu+xlJHpLX+lvLk1Hq7cLZQXMrLY2lrGGcEhlwnsXR6bJ
	2cwhwzTtP77j92+4XLId8eWRwJjYJDH7VScCmWzN9DgL32/Ls2sUGwllrf+MWRiIR6C2ntVEV6z6g
	X6Uns3FifQQPc6KN33r6DViJ5Rvx+fEdIllwu9wqqbmgbFB1fsn914SWjwLc5q3cPu9lh62W6JpRK
	s0FzuyGsSjewGPLg16c1FlBHz6G5MBftBtWX4neXHQmhy3jMyKLZgL45nb4s9Nizi1wXr3Or6gwjM
	T2PkeUiSIqmDbp0RyqrQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8Oj-0000000GNb0-0YX7;
	Thu, 17 Dec 2026 10:07:41 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8Od-0000000GNa5-3aWq
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 10:07:39 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 302991476;
	Thu, 17 Dec 2026 02:07:32 -0800 (PST)
Received: from [10.211.55.3] (unknown [10.57.92.171])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 8E5ED3F628;
	Thu, 17 Dec 2026 02:07:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797502054; bh=vaq14Et6ZGahpPsq03ugND7Eh049LkwRveTM/2LOqrQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=pi63OpJXZ8PsWQQrxwQPET1lvh8jqoCKlaYYBctn75b+/HsPJAFg2YfgMFR2eD85e
	 iVmPLBTLJiqc+ygtn0InFexO+3Xit+WsDgdMAt8jFbNrHPoOrwHWdeoyAHkeAb17HT
	 KdPX+CVw7kNF9iDn8MU1QF1n2sjniSjH1Rz2MrrA=
Message-ID: <c7b274b1-1fe9-487e-aacc-9aeafb2ee8e2@arm.com>
Date: Thu, 17 Dec 2026 10:07:30 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Thunderbird Daily
Subject: Re: [RFC PATCH] arm_mpam: Share error IRQ actions among MSCs
To: clarke.li@hj-micro.com, james.morse@arm.com, andre.przywara@arm.com
Cc: reinette.chatre@intel.com, fenghuay@nvidia.com,
 srivathsa.rao@oss.qualcomm.com, jonathan.cameron@oss.qualcomm.com,
 gshan@redhat.com, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261126020029.686144-1-clarke.li@hj-micro.com>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <20261126020029.686144-1-clarke.li@hj-micro.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_020735_979033_31350BCD 
X-CRM114-Status: GOOD (  40.65  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Hongnan,

On 26/11/2026 02:00, clarke.li@hj-micro.com wrote:
> From: Hongnan Li <clarke.li@hj-micro.com>
> 
> On our arm64 platform, 128 L3 cache MSCs share one error interrupt. The
> MPAM driver registers an IRQF_SHARED | IRQF_ONESHOT action for each MSC.
> On this 64-bit system the IRQ core has 64 ONESHOT thread-mask bits per
> IRQ, so registering the 65th MSC fails with -EBUSY and MPAM does not
> initialize:
> 
>   mpam_msc.195: error -EBUSY: request_irq(58) ...
>   mpam_enable_once: Failed to register irqs: -16
>   mpam_disable: MPAM disabled due to Failed to enable.
> 
> MSC 195 is the device identifier in the log; it was the 65th MSC
> requesting this shared IRQ.
> 
> Register one action per shared Linux IRQ and dispatch it across the MSCs
> protected by the existing SRCU list. Process MMIO MSCs in the hard
> handler and firmware-backed MSCs in the thread. Preserve the ONESHOT
> masking required by firmware accesses and release the shared actions
> after disabling the MSC interrupt sources.
> 
> On the test platform, running a kernel based on Linux 7.4-rc4, MPAM
> initialized and /proc/interrupts showed one MPAM action for the IRQ
> shared by 128 MSCs. Basic resctrl L3 allocation and occupancy monitoring
> also worked.
> 
> An error was injected into one of the MSCs sharing that IRQ. The driver
> reported the expected MSC and error, disabled MPAM, and released the
> shared IRQ actions. No IRQ storm or kernel warning was observed in this
> test. Error-path testing has so far covered one MMIO MSC; firmware-backed
> MSCs and all teardown scenarios have not yet been tested.
> 
> 
> Fixes: 453654684a0d ("arm_mpam: change MPAM-Fb error IRQ to use a threaded IRQ handler")
> Signed-off-by: Hongnan Li <clarke.li@hj-micro.com>
> ---
> We could not find a limit on the number of MSCs sharing an interrupt in
> either the MPAM MSC specification or the MPAM ACPI specification.

I think the guidance is that you can use the interrupt sharing that is provided for the os. If you're asking about what
arm recommends to build then that's a question for support@arm.com. Do you have an existing platform that shares an
error interrupt with more than 64 MSC?

> 
> Should the driver support platforms where more than 64 MSCs share an
> interrupt?

The 64 MSC limit looks to come from an implementation detail of how the ONESHOT masking is done. Have you looked into
changing the oneshot mask to a reference count and allowing more shared ONESHOT interrupts in general?

 If so, does grouping the MSCs under one IRQ action look like
> a reasonable approach?

It doesn't seem terrible but I would like to know whether or not extending the general irq support is workable first.

Thanks,

Ben

> 
>  drivers/resctrl/mpam_devices.c  | 125 +++++++++++++++++++++++++-------
>  drivers/resctrl/mpam_internal.h |   1 +
>  2 files changed, 100 insertions(+), 26 deletions(-)
> 
> diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
> index 27abf60f4d67..e0f14f33868e 100644
> --- a/drivers/resctrl/mpam_devices.c
> +++ b/drivers/resctrl/mpam_devices.c
> @@ -2959,49 +2959,124 @@ static irqreturn_t mpam_ppi_handler(int irq, void *dev_id)
>  	return __mpam_irq_handler(irq, msc);
>  }
> 
> +/* One action per shared Linux IRQ, regardless of the number of MSCs. */
> +struct mpam_shared_irq {
> +	struct list_head list;
> +	int irq;
> +	bool requested;
> +	bool has_fb;
> +	atomic_t hard_handled;
> +};
> +
> +static LIST_HEAD(mpam_shared_irqs);
> +
>  /*
> - * MMIO based MSC accesses must run in non-preemptible context, as they
> - * might have affinity requirements to check.
> - * MPAM-Fb based MSC accesses must NOT run in hard-IRQ context, as they
> - * can sleep.
> - * So split the IRQ handling up, depending on the MSC access type.
> + * The MSC list is protected by SRCU, including during device removal.
> + * MMIO accesses must run in hard IRQ context for the CPU affinity check;
> + * firmware accesses must run in the thread because they can sleep.
>   */
>  static irqreturn_t mpam_shared_hard_irq(int irq, void *dev_id)
>  {
> -	struct mpam_msc *msc = dev_id;
> +	struct mpam_shared_irq *shared = dev_id;
> +	struct mpam_msc *msc;
> +	irqreturn_t ret = IRQ_NONE;
> +
> +	guard(srcu)(&mpam_srcu);
> +	list_for_each_entry_srcu(msc, &mpam_all_msc, all_msc_list,
> +				 srcu_read_lock_held(&mpam_srcu)) {
> +		if (msc->error_shared_irq != irq || msc->iface != MPAM_IFACE_MMIO)
> +			continue;
> +		if (__mpam_irq_handler(irq, msc) == IRQ_HANDLED)
> +			ret = IRQ_HANDLED;
> +	}
> 
> -	if (msc->iface == MPAM_IFACE_MMIO)
> -		return __mpam_irq_handler(irq, msc);
> +	if (!shared->has_fb)
> +		return ret;
> 
> +	/* Preserve hard IRQ handling for the threaded spurious-IRQ accounting. */
> +	if (ret == IRQ_HANDLED)
> +		atomic_set(&shared->hard_handled, 1);
>  	return IRQ_WAKE_THREAD;
>  }
> 
>  static irqreturn_t mpam_shared_thread_irq(int irq, void *dev_id)
>  {
> -	struct mpam_msc *msc = dev_id;
> +	struct mpam_shared_irq *shared = dev_id;
> +	struct mpam_msc *msc;
> +	irqreturn_t ret = IRQ_RETVAL(atomic_xchg(&shared->hard_handled, 0));
> 
> -	if (msc->iface == MPAM_IFACE_MMIO)
> -		return IRQ_HANDLED;
> +	guard(srcu)(&mpam_srcu);
> +	list_for_each_entry_srcu(msc, &mpam_all_msc, all_msc_list,
> +				 srcu_read_lock_held(&mpam_srcu)) {
> +		if (msc->error_shared_irq != irq || msc->iface == MPAM_IFACE_MMIO)
> +			continue;
> +		if (__mpam_irq_handler(irq, msc) == IRQ_HANDLED)
> +			ret = IRQ_HANDLED;
> +	}
> 
> -	return __mpam_irq_handler(irq, msc);
> +	return ret;
> +}
> +
> +static int mpam_add_shared_irq(struct mpam_msc *msc, int irq)
> +{
> +	struct mpam_shared_irq *shared;
> +
> +	list_for_each_entry(shared, &mpam_shared_irqs, list) {
> +		if (shared->irq == irq)
> +			goto found;
> +	}
> +
> +	shared = kzalloc_obj(*shared);
> +	if (!shared)
> +		return -ENOMEM;
> +	shared->irq = irq;
> +	list_add_tail(&shared->list, &mpam_shared_irqs);
> +
> +found:
> +	msc->error_shared_irq = irq;
> +	if (msc->iface != MPAM_IFACE_MMIO)
> +		shared->has_fb = true;
> +	return 0;
>  }
> 
>  static int mpam_register_irqs(void)
>  {
> -	int err, irq;
> +	struct mpam_shared_irq *shared;
>  	struct mpam_msc *msc;
> +	int err, irq;
> 
>  	lockdep_assert_cpus_held();
> +	lockdep_assert_held(&mpam_list_lock);
> 
>  	guard(srcu)(&mpam_srcu);
> +	/* Complete every group before any shared IRQ can invoke its handler. */
> +	list_for_each_entry_srcu(msc, &mpam_all_msc, all_msc_list,
> +				 srcu_read_lock_held(&mpam_srcu)) {
> +		irq = platform_get_irq_byname_optional(msc->pdev, "error");
> +		if (irq <= 0 || irq_is_percpu(irq))
> +			continue;
> +		err = mpam_add_shared_irq(msc, irq);
> +		if (err)
> +			return err;
> +	}
> +
> +	list_for_each_entry(shared, &mpam_shared_irqs, list) {
> +		err = request_threaded_irq(shared->irq, mpam_shared_hard_irq,
> +					   mpam_shared_thread_irq,
> +					   IRQF_SHARED | IRQF_ONESHOT,
> +					   "mpam:msc:error", shared);
> +		if (err)
> +			return err;
> +		shared->requested = true;
> +	}
> +
>  	list_for_each_entry_srcu(msc, &mpam_all_msc, all_msc_list,
>  				 srcu_read_lock_held(&mpam_srcu)) {
>  		irq = platform_get_irq_byname_optional(msc->pdev, "error");
>  		if (irq <= 0)
>  			continue;
> 
> -		/* The MPAM spec says the interrupt can be SPI, PPI or LPI */
> -		/* We anticipate sharing the interrupt with other MSCs */
> +		/* The MPAM spec says the interrupt can be SPI, PPI or LPI. */
>  		if (irq_is_percpu(irq)) {
>  			if (msc->iface != MPAM_IFACE_MMIO) {
>  				dev_err(&msc->pdev->dev,
> @@ -3018,14 +3093,6 @@ static int mpam_register_irqs(void)
>  			smp_call_function_many(&msc->accessibility,
>  					       &_enable_percpu_irq, &irq,
>  					       true);
> -		} else {
> -			err = devm_request_threaded_irq(&msc->pdev->dev, irq,
> -							&mpam_shared_hard_irq,
> -							&mpam_shared_thread_irq,
> -							IRQF_SHARED | IRQF_ONESHOT,
> -							"mpam:msc:error", msc);
> -			if (err)
> -				return err;
>  		}
> 
>  		guard(mutex)(&msc->error_irq_lock);
> @@ -3041,8 +3108,9 @@ static int mpam_register_irqs(void)
> 
>  static void mpam_unregister_irqs(void)
>  {
> -	int irq;
> +	struct mpam_shared_irq *shared, *tmp;
>  	struct mpam_msc *msc;
> +	int irq;
> 
>  	guard(cpus_read_lock)();
>  	guard(srcu)(&mpam_srcu);
> @@ -3062,13 +3130,18 @@ static void mpam_unregister_irqs(void)
>  			if (irq_is_percpu(irq)) {
>  				msc->reenable_error_ppi = 0;
>  				free_percpu_irq(irq, msc->error_dev_id);
> -			} else {
> -				devm_free_irq(&msc->pdev->dev, irq, msc);
>  			}
>  			msc->error_irq_req = false;
>  		}
>  		mutex_unlock(&msc->error_irq_lock);
>  	}
> +
> +	list_for_each_entry_safe(shared, tmp, &mpam_shared_irqs, list) {
> +		if (shared->requested)
> +			free_irq(shared->irq, shared);
> +		list_del(&shared->list);
> +		kfree(shared);
> +	}
>  }
> 
>  static void __destroy_component_cfg(struct mpam_component *comp)
> diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
> index 1f86cc158100..698632ee7859 100644
> --- a/drivers/resctrl/mpam_internal.h
> +++ b/drivers/resctrl/mpam_internal.h
> @@ -83,6 +83,7 @@ struct mpam_msc {
>  	bool			has_extd_esr;
> 
>  	int				reenable_error_ppi;
> +	int				error_shared_irq;
>  	struct mpam_msc * __percpu	*error_dev_id;
> 
>  	atomic_t		online_refs;
> --
> 2.43.0
> 


