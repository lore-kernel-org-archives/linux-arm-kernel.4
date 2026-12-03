Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FD33606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 13:57:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=444RPUG8;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=S6Z8u8O5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UgjzntkTxfs7T8ntsqFcSAc1RfIQwCH1WtZ3nVezSQQ=; b=444RPUG86Icxyg
	cFErIcO/tN67m3IYHplvKvdt7yKnKK0DVxZ5vob8JFL5xbGWYO3+xs30nDQzPdXSzGuzCA+vAUde4
	enrekdY0mLqbwE/iwr+mCXzLh6m+C3CGvRosNS8hywj5aRt2w4JB8iPfYKpkUG4NzzjSjrDWab1my
	EzmzHuadE1ngWgu7vZ9mnEgd8axKGYJcU5B+kq+rx/q1i4lu8k62y+T7H/nke63Fkw3wZARoSg2k/
	oahkrY0Q6wFdh8m8NUztMcxR7BrXfFwGTviM95Guo5BbLquFe+K3L88ZVXeBLFtJcZiwfHnh4ZgBj
	rtl+/OAUoLi43WmRdZcg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7J5-0000000EpkC-0uzV;
	Thu, 03 Dec 2026 13:57:07 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7Iz-0000000Epgn-2hQf
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 13:57:06 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 10DF5497;
	Thu,  3 Dec 2026 05:56:58 -0800 (PST)
Received: from [10.0.154.42] (e121487-lin.cambridge.arm.com [10.0.154.42])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id F08353F7D8;
	Thu,  3 Dec 2026 05:56:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796306220; bh=eG0TcEPWpclF9mGf6GgzM00T4T/2Tp8n5GIcU6w2vig=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=S6Z8u8O5rT3TURb/tmA3za/6v+dv+n1jt4gk0i6Pil7BlIdp2YJx4mGPL8JXGlft/
	 eSzYK6wJIop6fTMRQPCbybv7anyN5ffFG9Q/gnc85k2Kc9ZT3grmF3jWYLr7iWHOUU
	 jJV6B86hTa1NfR3YotLyEtubj9Ra6WNDQxAyAyQE=
Message-ID: <d62b1534-9c06-4b8b-a08e-090a3a9ad155@arm.com>
Date: Thu, 3 Dec 2026 13:56:56 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 06/44] arm64: smp: Prefer hardware NMI over SDEI NMI
To: Jinjie Ruan <ruanjinjie@huawei.com>, linux-arm-kernel@lists.infradead.org
Cc: catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com,
 lpieralisi@kernel.org, liaochang1@huawei.com, ashok.raj@oss.qualcomm.com,
 maz@kernel.org, kas@kernel.org
References: <20261130155506.118408-1-vladimir.murzin@arm.com>
 <20261130155506.118408-7-vladimir.murzin@arm.com>
 <98742f45-9079-402d-8e22-51639b8af7ec@huawei.com>
Content-Language: en-GB
From: Vladimir Murzin <vladimir.murzin@arm.com>
In-Reply-To: <98742f45-9079-402d-8e22-51639b8af7ec@huawei.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_055701_766723_A1E06A7B 
X-CRM114-Status: GOOD (  15.43  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 06:11, Jinjie Ruan wrote:
> 
> 在 2026/11/30 23:54, Vladimir Murzin 写道:
>> SDEI NMI is expected to be used when hardware-based NMI is either
>> unavailable or disabled. However, when both are available,
>> arch_trigger_cpumask_backtrace() still prefers SDEI NMI.
>>
>> Historically, we could not guarantee that an IPI was backed by a
>> hardware NMI, as the interrupt controller could lack NMI support or
>> refuse to configure the IPI as an NMI.
>>
>> Now that we can check whether an IPI is backed by a hardware NMI,
>> prefer it over SDEI NMI in arch_trigger_cpumask_backtrace().
>>
>> Signed-off-by: Vladimir Murzin <vladimir.murzin@arm.com>
>> ---
>>  arch/arm64/kernel/smp.c | 19 +++++++++++++++++--
>>  1 file changed, 17 insertions(+), 2 deletions(-)
>>
>> diff --git a/arch/arm64/kernel/smp.c b/arch/arm64/kernel/smp.c
>> index 7d4a31ee9a4c..9e5b4bcc6316 100644
>> --- a/arch/arm64/kernel/smp.c
>> +++ b/arch/arm64/kernel/smp.c
>> @@ -955,14 +955,29 @@ static void arm64_backtrace_ipi(cpumask_t *mask)
>>  	arm64_send_ipi(mask, IPI_CPU_BACKTRACE);
>>  }
>>  
>> +static bool arm64_nmi_trigger_cpumask_backtrace(const cpumask_t *mask, int exclude_cpu)
>> +{
>> +	if (!ipi_is_nmi(raw_smp_processor_id(), IPI_CPU_BACKTRACE))
>> +		return false;
> If ipi_is_nmi is true, it can be either a FEAT_NMI or a pseudo NMI,
> does what you call hardware NMI include pseudo-NMI?

Yes. By "hardware NMI" I mean anything that can make request_nmi()
succeed, which includes both FEAT_NMI and pseudo-NMI.

IIUC, SDEI NMI is intended for systems where hardware NMI is
unavailable or disabled. If request_nmi() succeeds, for example
because pseudo-NMI is enabled, we prefer that path.

Cheers
Vladimir

> 
>> +
>> +	nmi_trigger_cpumask_backtrace(mask, exclude_cpu, arm64_backtrace_ipi);
>> +
>> +	return true;
>> +}
>> +
>>  void arch_trigger_cpumask_backtrace(const cpumask_t *mask, int exclude_cpu)
>>  {
>> +	/*
>> +	 * Backtrace IPI is NMI, use that.
>> +	 */
>> +	if (arm64_nmi_trigger_cpumask_backtrace(mask, exclude_cpu))
>> +		return;
>> +
>>  	/*
>>  	 * Prefer the SDEI cross-CPU NMI provider when active: firmware
>>  	 * dispatches the event out of EL3 and reaches CPUs that have
>>  	 * interrupts locally masked, without the per-IRQ-mask cost that
>> -	 * pseudo-NMI pays for the same reach. The plain IPI path below
>> -	 * can't reach such a CPU unless pseudo-NMI is enabled.
>> +	 * pseudo-NMI pays for the same reach.
>>  	 */
>>  	if (sdei_nmi_trigger_cpumask_backtrace(mask, exclude_cpu))
>>  		return;
> 


