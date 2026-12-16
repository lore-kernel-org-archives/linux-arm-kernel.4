Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15DAA606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 01:06:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NT1s/v4O;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=IoNWQyEz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EDkxY0WS7FqMwhj0IqSKQ7tSblW72a5sNdFSNGi1KTU=; b=NT1s/v4O9y0Ze4
	uI5o3ifW2YIuH01hcadwSinb6wPTo848T/MBP5powcqjYB4K8Hx9ZW4k1eMDGs/BEalUswnlMeQgE
	/7IchvH0FheEziazMQ2eaCSNSY58lGyBcUjL8lcUOWmsbBM2v8y5AbDB8qPPmjkZxEYT4DnO7RyEA
	YRmKv1ZY4zktXH4t00AfjkZhWgcTkfUzRmTECgT5IHBwGA+x4mmCImDtVwpWQn7kAwick5jM76Nv2
	miD4kCb9U/dMNhpYzHTo+mCuon2gUdtHrd36V733HujKrkIZl6Kar0LygZEUIPUHjM3UYBiPyU56h
	+7Om9ZBrlsyqSVvsiNzg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddT0-0000000C0Mz-155w;
	Wed, 16 Dec 2026 01:06:02 +0000
Received: from linux.microsoft.com ([13.77.154.182])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddSx-0000000C0MZ-3ngD
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 01:06:01 +0000
Received: from [192.168.0.88] (192-184-212-33.fiber.dynamic.sonic.net [192.184.212.33])
	by linux.microsoft.com (Postfix) with ESMTPSA id B7F2F20B716D;
	Tue, 15 Dec 2026 17:05:57 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com B7F2F20B716D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797383158;
	bh=EDkxY0WS7FqMwhj0IqSKQ7tSblW72a5sNdFSNGi1KTU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=IoNWQyEz+2kMaaIRCVGITddF8Wj+zOvT0Mm2UkD8LYBYMq4mFvFQYbWGggFkMJItL
	 mhWvu1n7/1vve5BhZrBuUqDEFurs38eqgSbcPrIOSI/yI4/9AE2mvA8rgVqrJ8X60W
	 7Zl61/vxTzR5lw3sIdE5Jhb8yeoq9jDVoKwobvkM=
Message-ID: <b654daea-aa99-80a0-6ea4-5cb2d5d7a736@linux.microsoft.com>
Date: Tue, 15 Dec 2026 17:05:57 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.13.1
Subject: Re: [PATCH v2 1/2] arm64: hyperv: Use a single helper for all
 hypercalls in CCA Realms
Content-Language: en-US
To: Kameron Carr <kameroncarr@linux.microsoft.com>,
 Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>,
 Dexuan Cui <decui@microsoft.com>, Catalin Marinas <catalin.marinas@arm.com>,
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Michael Kelley <mhklinux@outlook.com>
Cc: linux-hyperv@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261214-hv-rsi-hypercall-timeout-v2-0-872d382a3fe4@linux.microsoft.com>
 <20261214-hv-rsi-hypercall-timeout-v2-1-872d382a3fe4@linux.microsoft.com>
From: Mukesh R <mrathor@linux.microsoft.com>
In-Reply-To: <20261214-hv-rsi-hypercall-timeout-v2-1-872d382a3fe4@linux.microsoft.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_170600_025714_1AE7A904 
X-CRM114-Status: GOOD (  22.16  )
X-Spam-Score: -5.4 (-----)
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

On 12/14/26 15:25, Kameron Carr wrote:
> Consolidate all Hyper-V RSI hypercalls through a single helper function.
> This will allow the next patch to add timeout handling logic in a single
> place.
> 
> No functional change intended.
> 
> Suggested-by: Mukesh R <mrathor@linux.microsoft.com>
> Signed-off-by: Kameron Carr <kameroncarr@linux.microsoft.com>

Reviewed-by: Mukesh R <mrathor@linux.microsoft.com>

> ---
>   arch/arm64/hyperv/hv_core.c | 42 +++++++++++++++++++++++++++---------------
>   1 file changed, 27 insertions(+), 15 deletions(-)
> 
> diff --git a/arch/arm64/hyperv/hv_core.c b/arch/arm64/hyperv/hv_core.c
> index 2f6fc14..b8eff75 100644
> --- a/arch/arm64/hyperv/hv_core.c
> +++ b/arch/arm64/hyperv/hv_core.c
> @@ -19,6 +19,28 @@
>   #include <hyperv/hvhdk.h>
>   #include <asm/mshyperv.h>
>   
> +/*
> + * hv_rsi_host_call - Invoke a hypercall from a Realm using
> + * RSI_HOST_CALL
> + *
> + * @hostcall: This CPU's entry in hv_hostcall_array, holding the
> + * hypercall registers. Updated with the registers returned by Hyper-V.
> + *
> + * Must be called with interrupts disabled, so that @hostcall cannot be
> + * reused by an interrupt handler on this CPU.
> + *
> + * Return: the hypercall status
> + */
> +static u64 hv_rsi_host_call(struct rsi_host_call *hostcall)
> +{
> +	lockdep_assert_irqs_disabled();
> +
> +	if (rsi_host_call(virt_to_phys(hostcall)) != RSI_SUCCESS)
> +		return HV_STATUS_INVALID_HYPERCALL_INPUT;
> +
> +	return hostcall->gprs[0];
> +}
> +
>   /*
>    * hv_do_rsi_hypercall - Helper function to invoke a hypercall from a
>    * Realm world using the RSI interface.
> @@ -40,10 +62,7 @@ static u64 hv_do_rsi_hypercall(u64 control, u64 input1, u64 input2)
>   	hostcall->gprs[2] = input1;
>   	hostcall->gprs[3] = input2;
>   
> -	if (rsi_host_call(virt_to_phys(hostcall)) == RSI_SUCCESS)
> -		ret = hostcall->gprs[0];
> -	else
> -		ret = HV_STATUS_INVALID_HYPERCALL_INPUT;
> +	ret = hv_rsi_host_call(hostcall);
>   
>   	local_irq_restore(flags);
>   	return ret;
> @@ -134,10 +153,7 @@ void hv_set_vpreg(u32 msr, u64 value)
>   		hostcall->gprs[4] = msr;
>   		hostcall->gprs[6] = value;
>   
> -		if (rsi_host_call(virt_to_phys(hostcall)) == RSI_SUCCESS)
> -			status = hostcall->gprs[0];
> -		else
> -			status = HV_STATUS_INVALID_HYPERCALL_INPUT;
> +		status = hv_rsi_host_call(hostcall);
>   		local_irq_restore(flags);
>   	} else {
>   		arm_smccc_1_1_hvc(HV_FUNC_ID,
> @@ -186,13 +202,9 @@ void hv_get_vpreg_128(u32 msr, struct hv_get_vp_registers_output *result)
>   		hostcall->gprs[3] = HV_VP_INDEX_SELF;
>   		hostcall->gprs[4] = msr;
>   
> -		if (rsi_host_call(virt_to_phys(hostcall)) == RSI_SUCCESS) {
> -			status = hostcall->gprs[0];
> -			result->as64.low = hostcall->gprs[6];
> -			result->as64.high = hostcall->gprs[7];
> -		} else {
> -			status = HV_STATUS_INVALID_HYPERCALL_INPUT;
> -		}
> +		status = hv_rsi_host_call(hostcall);
> +		result->as64.low = hostcall->gprs[6];
> +		result->as64.high = hostcall->gprs[7];
>   		local_irq_restore(flags);
>   	} else {
>   		args.a0 = HV_FUNC_ID;
> 


