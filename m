Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09CD3606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 28 Nov 2026 17:06:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Get05yrP;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=RLqWNvtL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IL+abS4drh2AObDh33qBlAYz3+fsSFXOg4eQrW6BQ48=; b=Get05yrPsZcmS0
	AenObc2lAvSV60ovzerxih8S8myiVGmi/XfYVKfIedw6CRuxkW0R7Ysr8pcpEyxz013R5+Z+HAsxm
	TZSDw7EAZ0WrND6BmeTn3cnSEC3d1ecienUJQmwJKRFNuJub8jpJ2zUzF4BjqPm6tIYjReiZN+zsU
	vpRytgiXSM8ipXpn0+p+HRKKpsWhi8w0tdLG1DSn002YfhH+4Xz3ST8hGnq5xokuyR8eCSmhRENyV
	jfnB0yTiSxdYA1wPX+mo5cjkD2nWt84REhB+VOmungEeyZD/ZH9FUOx/74DaXVhrmhmQ8nJ1meM7G
	Ug7N3GofEngBTbHA+ZCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXLss-000000010E4-0IDf;
	Sat, 28 Nov 2026 17:06:46 +0000
Received: from linux.microsoft.com ([13.77.154.182])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXLsL-000000010BN-2C0o
	for linux-arm-kernel@lists.infradead.org;
	Sat, 28 Nov 2026 17:06:17 +0000
Received: from [192.168.1.10] (unknown [52.172.102.219])
	by linux.microsoft.com (Postfix) with ESMTPSA id 9764120B7166;
	Sat, 28 Nov 2026 09:06:03 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 9764120B7166
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1795885566;
	bh=IL+abS4drh2AObDh33qBlAYz3+fsSFXOg4eQrW6BQ48=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=RLqWNvtLz6mS1BX6YDSCfNAV5whm+Ov7yv0NAWVmfzLA24y/hx/+V8RhbW/huLLM6
	 OyYvqinv5K0glIcodmDC3nFkV76M1fDVnoM5GdxD0Sm9FOfubA2a0WvtztqKQxi1MV
	 DfAcMj+n4w8JIJOjXF9ieNnxL5a4rGEiZwP2LYaI=
Message-ID: <3a44999e-655b-409a-8806-cd434722ff45@linux.microsoft.com>
Date: Sat, 28 Nov 2026 22:36:08 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] mailbox: zynqmp-ipi: Fix CPU hotplug state cleanup
To: "Srivatsa S. Bhat" <srivatsa@csail.mit.edu>,
 "Pandey, Radhey Shyam" <radheys@amd.com>
Cc: jassisinghbrar@gmail.com, michal.simek@amd.com, tanmay.shah@amd.com,
 saeed.nowshadi@amd.com, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, ssengar@linux.microsoft.com,
 tgopinath@linux.microsoft.com, tglx@linutronix.de
References: <20261103062051.676519-1-ptsm@linux.microsoft.com>
 <15903ed0-d3bd-4cf9-a051-ec663411ae38@amd.com>
 <av1DetqUhUGqdyu3@csail.mit.edu>
Content-Language: en-US
From: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
In-Reply-To: <av1DetqUhUGqdyu3@csail.mit.edu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_090616_080998_D9C41F26 
X-CRM114-Status: GOOD (  16.40  )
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



On 18-11-2026 11:49, Srivatsa S. Bhat wrote:
> On Wed, Nov 04, 2026 at 11:23:33AM +0530, Pandey, Radhey Shyam wrote:
>> On 11/3/2026 11:50 AM, Prasanna Kumar T S M wrote:
>>> On driver removal, the CPUHP_AP_ONLINE_DYN CPU hotplug state is removed
>>> instead of the its actual state. This can leave the mailbox driver
>>> callbacks dangling. Use the actual CPU hotplug state during driver
>>> removal.
>>>
>>> Hotplug registration failures are also ignored, allowing probe to
>>> succeed without the callbacks needed to enable interrupts on CPUs
>>> brought online later.
>>>
>>> Fixes: 6ffb1635341be ("mailbox: zynqmp: handle SGI for shared IPI")
>>
> [...]
>>
>>> +			  xlnx_mbox_cpuhp_down);
>>> +	if (pdata->hp_state < 0) {
>>> +		irq_clear_status_flags(pdata->virq_sgi, IRQ_PER_CPU);
>>> +		free_percpu_irq(pdata->virq_sgi, &per_cpu_pdata);
>>> +		irq_dispose_mapping(pdata->virq_sgi);
>>> +		return pdata->hp_state;
>>
>>   1. The new error path double-frees and then hits BUG().
>> Please reconfirm.
>>
>> zynqmp_ipi_probe() sets pdata->irq_type before calling xlnx_mbox_init_sgi(),
>> and its only error label runs
>>    zynqmp_ipi_free_mboxes() → xlnx_mbox_cleanup_sgi() whenever irq_type ==
>> IPI_IRQ_TYPE_SGI. So the new unwind runs, then the caller's unwind repeats
>>    irq_clear_status_flags(), free_percpu_irq() and irq_dispose_mapping().
> 
> Good catch!
> 
>> Before any of that, cleanup calls cpuhp_remove_state(pdata->hp_state) with
>> the negative errno still in the field, and _cpuhp_remove_state_cpuslocked()
>> opens with BUG_ON(cpuhp_cb_check(state)), which rejects anything <=
>> CPUHP_OFFLINE. A failed hotplug registration now panics instead of failing
>> probe.
>>
> 
> So, xlnx_mbox_init_sgi() should simply return an error upon CPU
> hotplug registration failure and let the caller handle the cleanup;
> and in xlnx_mbox_cleanup_sgi(), a check for pdata->hp_state > 0 should
> be added like this:
> 
> if (pdata->hp_state > 0)
> 	cpuhp_remove_state(pdata->hp_state);
> 
> I think that ought to fix both the issues pointed out above.

Sure, I will incorporate these in v2.

> 
>>
>>> +	}
>>>    	return ret;
>>>    }
>>>    static void xlnx_mbox_cleanup_sgi(struct zynqmp_ipi_pdata *pdata)
>>>    {
>>> -	cpuhp_remove_state(CPUHP_AP_ONLINE_DYN);
>>> +	cpuhp_remove_state(pdata->hp_state);
>>>    	on_each_cpu(xlnx_disable_percpu_irq, NULL, 1);
>>
> 
> Regards,
> Srivatsa


