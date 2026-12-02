Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F450606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 14:05:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZnpmJRHz;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=fUyKv/zO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MQkrajId8k+VQckAnq8x47uS720UNxFtsLfTFpxpNbA=; b=ZnpmJRHzP3lLP+
	jkwxsGei+qw23WuUl7Rpe3wKJGH4fF0HFKlw+CeDCBB/7wgwS2H1/sYzWJ/nr18JRiFHY8dX6xsAL
	fpokFYq418i8s6l8dldMxng0u80GkLSVudk2LhZAiW3+6PUWZ594asaEb/WUUYOvbkwg3dCld/9FF
	2lc2ofjHK237d8f9teijofHRD25/26qVMNTa0TD6tWZ6WYnIq5066/pCh/khbZcmWuv3XokAA7kBw
	FRC86rLJK/foskPH7+0jSASDQEqo0oo2AXDRmhPp29JuFax6wVzZ1o69zKsDtha7CsBQxXdtlfym2
	ioYKNMy1iyBtOFCtRIVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkxD-0000000Bfzt-3i6k;
	Wed, 02 Dec 2026 14:05:03 +0000
Received: from linux.microsoft.com ([13.77.154.182])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkxC-0000000BfzS-0YpL
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 14:05:03 +0000
Received: from [192.168.1.10] (unknown [52.172.102.187])
	by linux.microsoft.com (Postfix) with ESMTPSA id E02C820B7168;
	Wed,  2 Dec 2026 06:04:55 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com E02C820B7168
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796220298;
	bh=MQkrajId8k+VQckAnq8x47uS720UNxFtsLfTFpxpNbA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=fUyKv/zOKk9sUJCr7RptaGg/SoaGmPcs8VJdcfMeb78YUU2tAmjNAD479Vmqp92n4
	 j6JuUjPCTxjYCay78hpZH1S04tOyNSkt4ciJJqwuRbg+ync8TsjnU+OHEd18D76O4D
	 m/AWFK5GWcbRGE1GwHwRqHuGQPLQOvmvd5GqKwbU=
Message-ID: <be8fc52f-6a92-4748-b1d6-f162d1c21a7f@linux.microsoft.com>
Date: Wed, 2 Dec 2026 19:34:54 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] mailbox: zynqmp-ipi: Fix CPU hotplug state cleanup
To: "Srivatsa S. Bhat" <srivatsa@csail.mit.edu>
Cc: jassisinghbrar@gmail.com, michal.simek@amd.com, tanmay.shah@amd.com,
 saeed.nowshadi@amd.com, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, ssengar@linux.microsoft.com,
 tgopinath@linux.microsoft.com, tejas.patel@xilinx.com,
 rajan.vaja@xilinx.com, abhyuday.godhasara@xilinx.com,
 gregkh@linuxfoundation.org
References: <20261130094513.2454356-1-ptsm@linux.microsoft.com>
 <20261130094513.2454356-2-ptsm@linux.microsoft.com>
 <aw_12jdtVmgAGpqZ@csail.mit.edu>
Content-Language: en-US
From: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
In-Reply-To: <aw_12jdtVmgAGpqZ@csail.mit.edu>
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
X-CRM114-CacheID: sfid-20261202_060502_216762_05F568ED 
X-CRM114-Status: GOOD (  28.01  )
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



On 02-12-2026 16:11, Srivatsa S. Bhat wrote:
> Hi Prasanna,
> 
> On Mon, Nov 30, 2026 at 01:45:12AM -0800, Prasanna Kumar T S M wrote:
>> On driver removal, the CPUHP_AP_ONLINE_DYN CPU hotplug state is removed
>> instead of its actual state. This can leave the mailbox driver callbacks
>> dangling. Use the actual CPU hotplug state during driver removal.
>>
>> Hotplug registration failures are also ignored, allowing probe to
>> succeed without the callbacks needed to enable interrupts on CPUs
>> brought online later.
>>
>> This is found by code inspection.
> 
> Minor nit: This bit of detail doesn't feel necessary to capture in the commit
> message. On the other hand, if you had used a script or some automation tool
> (ex: coccinelle) to find such issues, its corresponding snippet would have been
> useful to include.

There was a ask to share the repro steps and the failure signature in 
v1. It is very difficult to reproduce in my setup so I have shared this 
info for clarity.

>>
>> Fixes: 6ffb1635341b ("mailbox: zynqmp: handle SGI for shared IPI")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
>> ---
>>   drivers/mailbox/zynqmp-ipi-mailbox.c | 29 ++++++++++++++++++++--------
>>   1 file changed, 21 insertions(+), 8 deletions(-)
>>
>> diff --git a/drivers/mailbox/zynqmp-ipi-mailbox.c b/drivers/mailbox/zynqmp-ipi-mailbox.c
>> index 42d2583e44ca..843b5ecc905a 100644
>> --- a/drivers/mailbox/zynqmp-ipi-mailbox.c
>> +++ b/drivers/mailbox/zynqmp-ipi-mailbox.c
>> @@ -126,6 +126,7 @@ struct zynqmp_ipi_mbox {
>>    * @method:               IPI SMC or HVC is going to be used
>>    * @local_id:             local IPI agent ID
>>    * @virq_sgi:             IRQ number mapped to SGI
>> + * @hp_state:             CPU hotplug state for SGI callbacks
>>    * @num_mboxes:           number of mailboxes of this IPI agent
>>    * @ipi_mboxes:           IPI mailboxes of this IPI agent
>>    */
> 
> The hp_state variable appears to be only added to the comment, and not the
> actual zynqmp_ipi_pdata struct. So, how did this even build?
> 
>> @@ -136,6 +137,7 @@ struct zynqmp_ipi_pdata {
>>   	unsigned int method;
>>   	u32 local_id;
>>   	int virq_sgi;
>> +	enum cpuhp_state hp_state;
>>   	int num_mboxes;
>>   	struct zynqmp_ipi_mbox ipi_mboxes[] __counted_by(num_mboxes);
>>   };
>> @@ -863,21 +865,32 @@ static int xlnx_mbox_init_sgi(struct platform_device *pdev,
>>   	irq_set_status_flags(pdata->virq_sgi, IRQ_PER_CPU);
>>   
>>   	/* Setup function for the CPU hot-plug cases */
>> -	cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "mailbox/sgi:starting",
>> -			  xlnx_mbox_cpuhp_start, xlnx_mbox_cpuhp_down);
>> +	pdata->hp_state = cpuhp_setup_state(CPUHP_AP_ONLINE_DYN,
>> +					    "mailbox/sgi:starting",
>> +					    xlnx_mbox_cpuhp_start,
>> +					    xlnx_mbox_cpuhp_down);
>> +	if (pdata->hp_state < 0) {
>> +		irq_clear_status_flags(pdata->virq_sgi, IRQ_PER_CPU);
>> +		free_percpu_irq(pdata->virq_sgi, &per_cpu_pdata);
>> +		irq_dispose_mapping(pdata->virq_sgi);
>> +		pdata->virq_sgi = 0;
>> +		return pdata->hp_state;
>> +	}
>>   
> 
> I thought we agreed on a simpler cleanup in the discussion on the v1 patch [1]
> but this v2 changes a lot more instead in both xlnx_mbox_init_sgi() and
> xlnx_mbox_cleanup_sgi(). Would you mind sharing your thoughts on why this
> approach is better than leaving the cleanup to the caller?

There is no advantage over the approach discussed previously. I missed 
it in v2. I will update and send v3.

>   
>>   	return ret;
>>   }
>>   
>>   static void xlnx_mbox_cleanup_sgi(struct zynqmp_ipi_pdata *pdata)
>>   {
>> -	cpuhp_remove_state(CPUHP_AP_ONLINE_DYN);
>> -
>> -	on_each_cpu(xlnx_disable_percpu_irq, NULL, 1);
>> +	if (pdata->hp_state >= CPUHP_AP_ONLINE_DYN)
>> +		cpuhp_remove_state(pdata->hp_state);
>>   
>> -	irq_clear_status_flags(pdata->virq_sgi, IRQ_PER_CPU);
>> -	free_percpu_irq(pdata->virq_sgi, &per_cpu_pdata);
>> -	irq_dispose_mapping(pdata->virq_sgi);
>> +	if (pdata->virq_sgi) {
>> +		on_each_cpu(xlnx_disable_percpu_irq, NULL, 1);
>> +		irq_clear_status_flags(pdata->virq_sgi, IRQ_PER_CPU);
>> +		free_percpu_irq(pdata->virq_sgi, &per_cpu_pdata);
>> +		irq_dispose_mapping(pdata->virq_sgi);
>> +	}
>>   }
>>   
>>
> 
> [1]. https://lore.kernel.org/all/3a44999e-655b-409a-8806-cd434722ff45@linux.microsoft.com/
> 
> Regards,
> Srivatsa


