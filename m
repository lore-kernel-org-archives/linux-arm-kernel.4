Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87A8C606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 14:04:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w4PhUdZC;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Jq4fLAlx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NwS4vZPzOoYIx8AvoCluN8PL6V6Ncb+FZpwU1LCZP2c=; b=w4PhUdZCR+YMJO
	LcIlqqkRbjGX6rOdQ6r04nDNpcNrgXbead9eYguHzw5W6oszPTRqK+6VHq02Z5Gg7jOXcSfdt9l/0
	3yjUrLbScD/FqG4u30n8J2/33gJg+B2YldG+ZDGmHI1MfWkirvSonJtAWCOpC6+XGYTyLlkRgyK6K
	gqbuz4em37rHoTkhTyRm3Zom6TfcIzc8FfNcW88nZ2igGWJbYTHyw2x6QE0Qhg8zielLznce5UVe/
	eupt6Z7us9ubyjh34IIglbopa1gJAJotF/f12hCIah7rNvhoa14eBqb/QRNQWinBrpdBQDNLtScFB
	c0ZtW5Eh3UAg/Bm/5pPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6fB-00000007lnc-3s3j;
	Mon, 14 Dec 2026 14:04:26 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6fA-00000007lnE-1gC7
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 14:04:25 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 03B26143D;
	Mon, 14 Dec 2026 06:04:21 -0800 (PST)
Received: from [10.0.154.42] (e121487-lin.cambridge.arm.com [10.0.154.42])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 34B9E3F628;
	Mon, 14 Dec 2026 06:04:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797257063; bh=k72xPuupzlwwi7XE1Rtz6j+NmsuZ5g+WLdqPnOcvA10=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Jq4fLAlxx6gP+39RdGOKBysRgZ7ls3teW/Fm4x2vgskUny4oOJDllyfKimJqmm9Jv
	 CPRDDmACDCj7cvaqLJxCP9qgINFJwf9bgR+4EONvrdyg/iaDzhBMDvxRAyZG4RK8xy
	 TpnDBIouzyeIZBFOJPjfZ9biZxhrrV3HpIzMMe90=
Message-ID: <47108a8e-f5db-478a-bcaa-051485db7d3e@arm.com>
Date: Mon, 14 Dec 2026 14:04:19 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v1 1/2] genirq: Add migratable NMI registration mode
To: Thomas Gleixner <tglx@kernel.org>, Ashok Raj
 <ashok.raj@oss.qualcomm.com>,
 Linux ARM Kernel <linux-arm-kernel@lists.infradead.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Jinjie Ruan <ruanjinjie@huawei.com>, Liaochang <liaochang1@huawei.com>,
 Marc Zyngier <maz@kernel.org>, Radu Rendec <radu@rendec.net>,
 Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
 Sathvika Vasireddy <sathvika.vasireddy@oss.qualcomm.com>
References: <20261114234946.818072-1-ashok.raj@oss.qualcomm.com>
 <20261114234946.818072-2-ashok.raj@oss.qualcomm.com> <87fqw8kaq2.ffs@fw13>
Content-Language: en-GB
From: Vladimir Murzin <vladimir.murzin@arm.com>
In-Reply-To: <87fqw8kaq2.ffs@fw13>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_060424_525523_482ECCB4 
X-CRM114-Status: GOOD (  27.82  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thomas,

Few silly questions if you do not mind...

On 12/7/26 22:05, Thomas Gleixner wrote:
> On Sat, Nov 14 2026 at 15:49, Ashok Raj wrote:
>> diff --git a/include/linux/interrupt.h b/include/linux/interrupt.h
>> index ee2dd5349697..58c917ce7655 100644
>> --- a/include/linux/interrupt.h
>> +++ b/include/linux/interrupt.h
>> @@ -46,6 +46,7 @@
>>   * IRQF_TIMER - Flag to mark this interrupt as timer interrupt
>>   * IRQF_PERCPU - Interrupt is per cpu
>>   * IRQF_NOBALANCING - Flag to exclude this interrupt from irq balancing
>> + * IRQF_NMI_MIGRATABLE - NMI source can be migrated during CPU hotplug
> What has this to do with CPU hotplug. If affinity can be set for an NMI,
> then obviously hotplug can migrate it. So restricting this to hotplug
> migration makes no sense at all. All of this is a big misnomer.
> 
>>   * IRQF_IRQPOLL - Interrupt is used for polling (only the interrupt that is
>>   *                registered first in a shared interrupt is considered for
>>   *                performance reasons)
>> @@ -86,6 +87,7 @@
>>  #define IRQF_NO_AUTOEN		0x00080000
>>  #define IRQF_NO_DEBUG		0x00100000
>>  #define IRQF_COND_ONESHOT	0x00200000
>> +#define IRQF_NMI_MIGRATABLE	0x00400000
>>  
>>  #define IRQF_TIMER		(__IRQF_TIMER | IRQF_NO_SUSPEND | IRQF_NO_THREAD)
>>  
>> diff --git a/kernel/irq/irq_test.c b/kernel/irq/irq_test.c
> Please don't mix functional code changes and tests. They need to be seperate.
> 
>> +#ifdef CONFIG_SMP
>> +static bool irq_is_migratable_nmi(struct irq_desc *desc)
>> +{
>> +	return irq_is_nmi(desc) && desc->action &&
>> +	       (desc->action->flags & IRQF_NMI_MIGRATABLE) &&
>> +	       desc->irq_data.chip->irq_set_affinity;
>> +}
>> +#endif
> Just distinguishing this via the existance of the set_affinity() callback is
> as wrong as it gets. The underlying chip has to indicate that it can
> support affinity changes of NMIs. The chip can have the SUPPORTS_NMI
> flag set and provide a set_affinity() callback but relies on the core code
> to prevent invoking it. You cannot assume that this just works because
> it did not explode in your face right away.
> 

Do I understand correctly that an example would be an chip that
defers an NMI affinity change until the next delivery, but would
then need to run the migration code from NMI context?

>> @@ -2299,7 +2312,9 @@ int request_nmi(unsigned int irq, irq_handler_t handler,
>>  	if (irqflags & (IRQF_SHARED | IRQF_COND_SUSPEND | IRQF_IRQPOLL))
>>  		return -EINVAL;
>>  
>> -	if (!(irqflags & IRQF_PERCPU))
>> +	/* Exactly one NMI topology must be specified. */
>> +	if (!!(irqflags & IRQF_PERCPU) ==
>> +	    !!(irqflags & IRQF_NMI_MIGRATABLE))
>>  		return -EINVAL;
>>  	if (!handler)
>> @@ -2311,7 +2326,11 @@ int request_nmi(unsigned int irq, irq_handler_t handler,
>>  	    !(irqflags & IRQF_NO_AUTOEN)) ||
>>  	    !irq_settings_can_request(desc) ||
>>  	    WARN_ON(irq_settings_is_per_cpu_devid(desc)) ||
>> -	    !irq_supports_nmi(desc))
>> +	    !irq_supports_nmi(desc) ||
>> +	    ((irqflags & IRQF_NMI_MIGRATABLE) &&
>> +	     (irqd_is_per_cpu(&desc->irq_data) ||
>> +	      irq_settings_is_per_cpu(desc) ||
>> +	      !desc->irq_data.chip->irq_set_affinity)))
>>  		return -EINVAL;
> Bah. This really needs to be seperated so that it's entirely clear what
> this is about.
> 
> request_nmi() want's to be renamed to request_percpu_nmi() and then
> request_nmi() can be used for these magic mushroom NMIs.
> 

request_percpu_nmi() already exists for per-CPU NMIs. AFAICS the Arm
PMU driver appears to be the only request_nmi() caller that explicitly
pins the NMI to a specific CPU. The other callers appear to be
mushroom NMIs that pass IRQF_PERCPU to satisfy the request_nmi()
check.

> That also requires to have a dedicated flow handler function. Just
> because the GIC happens to work for you does not mean it's actually
> bullet proof given the amount of broken GIC implementations out
> there. Aside of that this just opens a door for other architectures to
> provide "NMI" support that way.
> 
> The flow handler must provide some basic re-entrancy protection which
> prevents that the thing is executed on two CPUs in parallel. If that's
> detected it needs to warn and ignore the NMI. That might result in the
> originating device becoming stale due to a non-handled NMI, but that's
> better than dying from silent data corruption in a non-debuggable way.
> 

Do I understand correctly that flow handler would bail out as early as
possible, without even issuing an (optional) EOI for that NMI?

Thanks
Vladimir

> Thanks,
> 
>         tglx
> 


