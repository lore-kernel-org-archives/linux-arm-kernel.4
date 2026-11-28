Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29C49606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 28 Nov 2026 16:52:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zeD+lxkA;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=JXMOXZAZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From
	:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=v2uit/kKLQEF6WpXD9qavwurhXxTwzb4SoHUnkTxWBU=; b=zeD+lxkAvpobbR
	beI/hJPZhubo9GHvgQqgDvPyMWt/BODfO0SqneaCDeZUBPeedyCtuWstq1Pb/9gB9cROIMdQdB9PU
	wkfeC7dndbUi2HuMlA9ti95cQKSBuvtiycFB4aipeo3m+ACTRIl+EGHgb1XTv1I+9+2fIlu9b6RIV
	54bL64wFzu2XL58m1ixGgVS4WZTv6XX/oEZtHU1khHJoYP7Ag4hp28KkEEPRLYdDQ0PL5mRakUPGK
	cjGUXPvUaJj9NCzQFNAhIpCcXo0wK0Y6BBftxYVcgg1fxQWEWRHY3s8vjAP8Khf2XbYtkITa5FkSy
	whFcHg7oagjmKzC3GIYA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXLep-00000000zVm-2z1Q;
	Sat, 28 Nov 2026 16:52:15 +0000
Received: from linux.microsoft.com ([13.77.154.182])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXLem-00000000zVM-2M6R
	for linux-arm-kernel@lists.infradead.org;
	Sat, 28 Nov 2026 16:52:14 +0000
Received: from [192.168.1.10] (unknown [52.172.102.187])
	by linux.microsoft.com (Postfix) with ESMTPSA id 32A5720B7166;
	Sat, 28 Nov 2026 08:51:57 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 32A5720B7166
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1795884723;
	bh=v2uit/kKLQEF6WpXD9qavwurhXxTwzb4SoHUnkTxWBU=;
	h=Date:Subject:To:References:From:In-Reply-To:From;
	b=JXMOXZAZGYRH7aNN3h/atbh1M4IvVYXeJcg8tiBa+MAJDqRBxLzOfeUclEBmjzHs7
	 2MIKtxZZGajBK58V0fJHiHx/bEGTQ+I6H5k3t2n42EkFUL1D6B7xMHUyyzY08OR27o
	 yqTck2se/jNcl9pr5PDBwnPkb2ymY1cII+MtoVeg=
Message-ID: <b8ac7469-4edb-4ddc-8e63-754961022c16@linux.microsoft.com>
Date: Sat, 28 Nov 2026 22:22:02 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] arm64: sdei: add sdei_nmi.disabled= to keep the GIC
 NMI path reachable
To: Jinjie Ruan <ruanjinjie@huawei.com>, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org, james.morse@arm.com,
 rppt@kernel.org, arnd@arndb.de, kmehltretter@gmail.com,
 dapeng1.mi@linux.intel.com, elver@google.com, enelsonmoore@gmail.com,
 bp@alien8.de, jlayton@kernel.org, catalin.marinas@arm.com,
 sean@starlabs.systems, suzuki.poulose@arm.com, will@kernel.org,
 tzungbi@kernel.org, kas@kernel.org, wenst@chromium.org,
 steven.price@arm.com, tzimmermann@suse.de, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 vladimir.murzin@arm.com
References: <20261125080812.1225194-1-ruanjinjie@huawei.com>
Content-Language: en-US
From: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
In-Reply-To: <20261125080812.1225194-1-ruanjinjie@huawei.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_085212_635910_7122B80F 
X-CRM114-Status: GOOD (  25.28  )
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



On 25-11-2026 13:38, Jinjie Ruan wrote:
> While the SDEI cross-CPU NMI provider is active it claims every
> cross-CPU backtrace, so on a platform whose firmware exposes SDEI
> event 0 the irqchip NMI path can never be used.  There is no way to
> opt out.
> 
> Add a boot parameter "sdei_nmi.disabled".
> 
> With sdei_nmi.disabled=1, the SDEI NMI will not be registered, so
> sdei_nmi_available stays false and the hooks decline on their own, which
> lets arch_trigger_cpumask_backtrace() fall through to its IPI path.
> 
> Suggested-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> ---
> v2:
> - Alphabetical order.
> - Simplify the code by return before registering event 0.
> ---
>   Documentation/admin-guide/kernel-parameters.txt |  8 ++++++++
>   drivers/firmware/Kconfig                        |  4 ++++
>   drivers/firmware/arm_sdei_nmi.c                 | 17 +++++++++++++++++
>   3 files changed, 29 insertions(+)
> 
> diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
> index 176648941aec..4f07c771b46b 100644
> --- a/Documentation/admin-guide/kernel-parameters.txt
> +++ b/Documentation/admin-guide/kernel-parameters.txt
> @@ -6934,6 +6934,14 @@ Kernel parameters
>   			non-zero "wait" parameter.  See weight_single
>   			and weight_many.
>   
> +	sdei_nmi.disabled= [ARM64,EARLY]
> +			Disable SDEI-based cross-CPU NMI and leave the GIC NMI
> +			path in place. Requires the kernel to be built with
> +			CONFIG_ARM_SDEI_NMI.
> +			Format: { "0" | "1" }
> +			0 -- enable (default).
> +			1 -- disable.
> +
>   	sdw_mclk_divider=[SDW]
>   			Specify the MCLK divider for Intel SoundWire buses in
>   			case the BIOS does not provide the clock rate properly.
> diff --git a/drivers/firmware/Kconfig b/drivers/firmware/Kconfig
> index 43e2e2a64594..4c8b917867dd 100644
> --- a/drivers/firmware/Kconfig
> +++ b/drivers/firmware/Kconfig
> @@ -58,6 +58,10 @@ config ARM_SDEI_NMI
>   	  regardless of the target's PSTATE.DAIF -- forced delivery into a
>   	  CPU wedged with interrupts locally masked.
>   
> +	  This provider takes over every cross-CPU backtrace; set the
> +	  kernel parameter "sdei_nmi.disabled" to 1 to use the irqchip
> +	  NMI path instead.
> +
>   	  If unsure, say N.
>   
>   config EDD
> diff --git a/drivers/firmware/arm_sdei_nmi.c b/drivers/firmware/arm_sdei_nmi.c
> index 038eb79e28ac..0e146e603354 100644
> --- a/drivers/firmware/arm_sdei_nmi.c
> +++ b/drivers/firmware/arm_sdei_nmi.c
> @@ -62,6 +62,18 @@
>   
>   static bool sdei_nmi_available;
>   
> +/*
> + * Mirrors irqchip.gicv3_pseudo_nmi=: the architected NMI path
> + * is preferred when asked for, and SDEI stays out of the way.
> + */
> +static bool sdei_nmi_disabled __initdata;
> +
> +static int __init sdei_nmi_disable_setup(char *str)
> +{
> +	return kstrtobool(str, &sdei_nmi_disabled);
> +}
> +early_param("sdei_nmi.disabled", sdei_nmi_disable_setup);
> +
>   #define SDEI_NMI_EVENT			0
>   
>   /*
> @@ -222,6 +234,11 @@ static int __init sdei_nmi_init(void)
>   	if (!sdei_is_present())
>   		return 0;
>   
> +	if (sdei_nmi_disabled) {
> +		pr_info("SDEI cross-CPU NMI disabled by sdei_nmi.disabled.\n");
> +		return 0;
> +	}
> +
>   	err = sdei_event_register(SDEI_NMI_EVENT, sdei_nmi_handler, NULL);
>   	if (err) {
>   		pr_err("sdei_event_register(%u) failed: %d\n",

Looks good to me.

Reviewed-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>.

