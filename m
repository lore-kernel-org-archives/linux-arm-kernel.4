Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40B0E606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 01:12:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=M3AW6x4E;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=God/h2Z6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=whnLDRS3MwQaXuWq2FsvD+trM7OPsVc0LEw9OyXr0JE=; b=M3AW6x4E3vBnFT
	zXwjKJrv07Io/oCg+Rlj3DIx//V27/hweZ4S37HAdWFsH3ukL9pq03hBbs0pXssv+7Kovq43P4uH6
	CO8JH/Ns6DXTXRDynedJ3GN5UE91mH25XJdOjaTE9cps9fKN28Dh4z0wUREO9x/o1a2MP9uBgmBer
	8E9oeanmxGefEjxrFu/TtSS5N8tthk+xQK6ScaAnv2YR21Rt26s4XbOI6h2leyF9A1E0wtvqM3o10
	m2IX9wax81UFLpeXkQPO7DSmeYLh4BAf2Jubt6imhW6cb6vcD5tLB7S8eefZidYMXSpwnEdzjg2Ni
	tRxRYlwYCVsSDrtUBZmQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddYn-0000000C0uH-0zK3;
	Wed, 16 Dec 2026 01:12:01 +0000
Received: from linux.microsoft.com ([13.77.154.182])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddYk-0000000C0tq-2MwG
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 01:11:59 +0000
Received: from [192.168.0.88] (192-184-212-33.fiber.dynamic.sonic.net [192.184.212.33])
	by linux.microsoft.com (Postfix) with ESMTPSA id D11BF20B716D;
	Tue, 15 Dec 2026 17:11:56 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com D11BF20B716D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797383517;
	bh=whnLDRS3MwQaXuWq2FsvD+trM7OPsVc0LEw9OyXr0JE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=God/h2Z6nPKO1IJej/H2cDyQTVSNup2zPiUBhwAhSRshOcpFpAQoGlzgdmHTECYpR
	 VUa4sFuFtHZyuj37Xq7dZQuffasqLOhBUiwcZ2nqr6pX9k41nCRsa1aqvF548hm53Z
	 zuUB3Ku3p9JP300PcSHa8Uhzb2WHSVHg3RTtujjE=
Message-ID: <a4b9d0fe-7966-dc9b-6cdd-684c74fb3130@linux.microsoft.com>
Date: Tue, 15 Dec 2026 17:11:56 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.13.1
Subject: Re: [PATCH v2 2/2] arm64: hyperv: Handle hypercall timeouts in CCA
 Realms
Content-Language: en-US
To: Kameron Carr <kameroncarr@linux.microsoft.com>,
 Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>,
 Dexuan Cui <decui@microsoft.com>, Catalin Marinas <catalin.marinas@arm.com>,
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Michael Kelley <mhklinux@outlook.com>
Cc: linux-hyperv@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261214-hv-rsi-hypercall-timeout-v2-0-872d382a3fe4@linux.microsoft.com>
 <20261214-hv-rsi-hypercall-timeout-v2-2-872d382a3fe4@linux.microsoft.com>
From: Mukesh R <mrathor@linux.microsoft.com>
In-Reply-To: <20261214-hv-rsi-hypercall-timeout-v2-2-872d382a3fe4@linux.microsoft.com>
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
X-CRM114-CacheID: sfid-20261215_171158_659547_64CB7045 
X-CRM114-Status: GOOD (  22.62  )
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
> Typically when a hypercall runs for too long, Hyper-V returns to the
> guest without advancing the guest's program counter. The guest
> re-executes the hypercall after handling any pending interrupts, and the
> hypercall continues where it left off.
> 
> This is not possible in CoCo VMs, where Hyper-V cannot control the
> guest's program counter. Hyper-V instead returns HV_STATUS_TIMEOUT, and
> the guest must reissue the hypercall. Currently, hv_rsi_host_call()
> returns the timeout to its caller as an error which could result in a
> BUG_ON(), etc.
> 
> Make hv_rsi_host_call() implement the same timeout handling logic as TDX
> and SEV-SNP hypercalls. Interrupts must be disabled, because the caller
> is using the CPU's rsi_host_call structure.
> 
> Suggested-by: Michael Kelley <mhklinux@outlook.com>
> Suggested-by: Mukesh R <mrathor@linux.microsoft.com>
> Signed-off-by: Kameron Carr <kameroncarr@linux.microsoft.com>

Reviewed-by: Mukesh R <mrathor@linux.microsoft.com>

> ---
>   arch/arm64/hyperv/hv_core.c | 25 ++++++++++++++++++++++---
>   1 file changed, 22 insertions(+), 3 deletions(-)
> 
> diff --git a/arch/arm64/hyperv/hv_core.c b/arch/arm64/hyperv/hv_core.c
> index b8eff75..f041a2f 100644
> --- a/arch/arm64/hyperv/hv_core.c
> +++ b/arch/arm64/hyperv/hv_core.c
> @@ -29,16 +29,35 @@
>    * Must be called with interrupts disabled, so that @hostcall cannot be
>    * reused by an interrupt handler on this CPU.
>    *
> + * Hyper-V may return HV_STATUS_TIMEOUT, then the hypercall must be
> + * reissued.
> + *
>    * Return: the hypercall status
>    */
>   static u64 hv_rsi_host_call(struct rsi_host_call *hostcall)
>   {
> +	u64 control = hostcall->gprs[1];
> +	u64 status;
> +
>   	lockdep_assert_irqs_disabled();
>   
> -	if (rsi_host_call(virt_to_phys(hostcall)) != RSI_SUCCESS)
> -		return HV_STATUS_INVALID_HYPERCALL_INPUT;
> +	for (;;) {
> +		if (rsi_host_call(virt_to_phys(hostcall)) != RSI_SUCCESS)
> +			return HV_STATUS_INVALID_HYPERCALL_INPUT;
>   
> -	return hostcall->gprs[0];
> +		status = hostcall->gprs[0];
> +		if (!hv_result_timeout(status))
> +			return status;
> +
> +		if (hv_repcount(control)) {
> +			control &= ~HV_HYPERCALL_REP_START_MASK;
> +			control |= (u64)hv_repcomp(status) <<
> +				   HV_HYPERCALL_REP_START_OFFSET;
> +		}
> +
> +		hostcall->gprs[0] = HV_FUNC_ID;
> +		hostcall->gprs[1] = control;
> +	}
>   }
>   
>   /*
> 


