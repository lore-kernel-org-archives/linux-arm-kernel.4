Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A036606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 18:14:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4ZsXjI/2;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qmi4DeA6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1x9S0nwKpvkB/EI+WkFlTBzRj9Lp6Jsgpu9G9GP3+JY=; b=4ZsXjI/2VKDHSxI8UahKQszVEs
	swI72Joyb2oNdtCSThGBzZPm+5kHZJ3xNgRujV0nsL+ihj6fGCXANrMKxxSaLRIVISOsEFgXGQ1u0
	/4stOzYG8Q6u6aOsV7xFvVvmoU2R+0a5FQOu7yH6/qpJ0P7+BlEgqMHb97WyKLy5xuMbydV07jboZ
	+SY4OtpBmwYmNQWs6iuElynOxWuUNqok8evfErsd5AYIq61CW1appMVol/3f+5BRW0iZu4m8HwDPO
	VVheBjKpf+bfasg3fUQ1kNYWpJNqWhI6IxFnxbj+XE+Yqq18W3Z62DBLNcueBg5oz4RCNfDTA2FSF
	G0NByXBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAZR-00000008Tsi-2924;
	Mon, 14 Dec 2026 18:14:45 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAZQ-00000008TsM-0HqL
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 18:14:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2D3566235D;
	Mon, 14 Dec 2026 18:14:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B1BC1F00936;
	Mon, 14 Dec 2026 18:14:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797272082;
	bh=1x9S0nwKpvkB/EI+WkFlTBzRj9Lp6Jsgpu9G9GP3+JY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Qmi4DeA6ABQthB/0GYweHFe6wYNklQ2EM2IWOe4T+jcoi3YYsO86D97qSX6IMg+26
	 6sfpesyr10o3eX1vyQ2fFLOKEKbwL5DA1Nv5zBbJSZegIrV1sCs5MbLC9S1wG7hTdG
	 uBHSon06ZEeKAyLQEIasxlJRojxRJq0aqu6n8IRSZo9VLAhyKyUHfeZWM592ADPEmb
	 HXhCO1DcQGiLYNbRk7ehT3Yr7pYo8mcjf+2iORIMJMWbq91DnRBS2jMdehfmKDjaJh
	 X4IKrrkO90k1L4sbarjHX20irtC/e9RXpXAdjQSfU+b1a12XG8HjIjSjxrPUHiNSdb
	 PFOBTr31Dp1Vw==
Date: Mon, 14 Dec 2026 18:14:37 +0000
From: Will Deacon <will@kernel.org>
To: Ayubjon Qosimov <ayubjon@amazon.de>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org, nh-open-source@amazon.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: hw_breakpoint: Reset the debug registers on all
 CPUs at once
Message-ID: <ayAyDSul0dkNIYY9@willie-the-truck>
References: <20261204183014.79514-1-ayubjon@amazon.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204183014.79514-1-ayubjon@amazon.de>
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 06:30:14PM +0000, Ayubjon Qosimov wrote:
> arch_hw_breakpoint_init() runs after SMP bringup, so cpuhp_setup_state()
> invokes hw_breakpoint_reset() on each online CPU in turn: it kicks that
> CPU's hotplug thread and waits for it to finish before moving on to the
> next one. The time grows linearly with the number of CPUs, and most of
> it is spent where accesses to the debug registers trap to a hypervisor:
> in a 96-vCPU KVM guest the initcall takes about 1.0 ms, around 10 us
> per CPU.
> 
> This is on the boot path of a kernel started by kexec with Kexec
> HandOver for a live update (Documentation/core-api/liveupdate.rst),
> where the preserved workloads stay paused until the new kernel is up.
> 
> Reset the online CPUs with a single on_each_cpu() call instead, so that
> they all run the reset at the same time, with interrupts disabled as in
> the STARTING callback, and register the callback for CPUs that come up
> later with cpuhp_setup_state_nocalls_cpuslocked(). With the hotplug
> lock held across both, no CPU can come up in between and every online
> CPU is past the STARTING states, so the same CPUs are reset as before.
> 
> In the 96-vCPU KVM guest on a Graviton4 host, arch_hw_breakpoint_init()
> goes from about 1.0 ms to 0.085 ms (13 boots each).
> 
> Signed-off-by: Ayubjon Qosimov <ayubjon@amazon.de>
> ---
> The same could be done for every STARTING state in the CPU hotplug core,
> since STARTING callbacks cannot fail. I kept the change local to this
> file, but can look at kernel/cpu.c instead if that is preferred.
> ---
>  arch/arm64/kernel/hw_breakpoint.c | 18 +++++++++++++++---
>  1 file changed, 15 insertions(+), 3 deletions(-)
> 
> diff --git a/arch/arm64/kernel/hw_breakpoint.c b/arch/arm64/kernel/hw_breakpoint.c
> index 32b38967433e..7d54e2f35cf7 100644
> --- a/arch/arm64/kernel/hw_breakpoint.c
> +++ b/arch/arm64/kernel/hw_breakpoint.c
> @@ -1003,6 +1003,11 @@ static int hw_breakpoint_reset(unsigned int cpu)
>  	return 0;
>  }
>  
> +static void __init hw_breakpoint_reset_ipi(void *unused)
> +{
> +	hw_breakpoint_reset(smp_processor_id());
> +}
> +
>  /*
>   * One-time initialisation.
>   */
> @@ -1019,10 +1024,17 @@ static int __init arch_hw_breakpoint_init(void)
>  	/*
>  	 * Reset the breakpoint resources. We assume that a halting
>  	 * debugger will leave the world in a nice state for us.
> +	 *
> +	 * The online CPUs are reset here, the ones that come up later by the
> +	 * hotplug callback. Holding the hotplug lock keeps a CPU from coming
> +	 * up in between.
>  	 */
> -	ret = cpuhp_setup_state(CPUHP_AP_PERF_ARM_HW_BREAKPOINT_STARTING,
> -			  "perf/arm64/hw_breakpoint:starting",
> -			  hw_breakpoint_reset, NULL);
> +	cpus_read_lock();
> +	on_each_cpu(hw_breakpoint_reset_ipi, NULL, 1);
> +	ret = cpuhp_setup_state_nocalls_cpuslocked(CPUHP_AP_PERF_ARM_HW_BREAKPOINT_STARTING,
> +						   "perf/arm64/hw_breakpoint:starting",
> +						   hw_breakpoint_reset, NULL);
> +	cpus_read_unlock();

I don't think drivers should be second-guessing the core hotplug logic
like this. Maybe you want something more like:

https://lore.kernel.org/r/20261212124607.1623011-9-ssengar@linux.microsoft.com

?

Will

