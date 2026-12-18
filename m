Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA572606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 09:44:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xkvwfT9V;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=w+0C5pa2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:CC:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WtF5qzdt5k+awVl8kjcvHncCjC/W339bSSZvYt8XddU=; b=xkvwfT9VkICsK+
	Xh46xg/XnopsRKtUyqPT+jKTCHj9eTcpcHm3FhsDsiRLEu1zSrYBqlOFsLfJONEVvDwZ5qzbMHM5t
	BkNmLm80JRIBTZdBS/RTXhfRTR0nwITtSMjytSvyDLLi9ovTYlCKoUB7QwJuUe2lGEn3Z0yWpviY3
	AokysEYqsP3krkX1SM43RefCO8tZjrUSYkVQY+OOIRAwsDbYkuo/skFyQZtZ0Yue8Zd/cMWU1KRTd
	b5GQki+c0lm+ZMbCveKwNUXo3E32X+pToWX/g+MHyi9sz8Eco/hQYyqgORTVEKzYMySBrOqCUtaPW
	/Xql5VEEeCcg4t6Rl+ig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUVn-00000001sYU-2nTP;
	Fri, 18 Dec 2026 09:44:27 +0000
Received: from canpmsgout05.his.huawei.com ([113.46.200.220])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUVg-00000001sWe-3pNN
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 09:44:26 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=WtF5qzdt5k+awVl8kjcvHncCjC/W339bSSZvYt8XddU=;
	b=w+0C5pa2cfd1NB89+NOALvgrMT8sE4FJ35sXJIvb0hJMKWGquAm78LGTkpsDN9MY3V/g3UiqI
	jRqCIakHaacpkTDl3730DcWFnCvW5qCtG1mlsVsN/LWH2gfaIxkVncD3FqxpVtz9K6GsQTsFRmS
	cWCn64kWwKOfx8kbVU0qqJQ=
Received: from mail.maildlp.com (unknown [172.19.162.223])
	by canpmsgout05.his.huawei.com (SkyGuard) with ESMTPS id 4jrN3y1vSDz12LDl;
	Fri, 18 Dec 2026 17:42:38 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 98BD24057B;
	Fri, 18 Dec 2026 17:44:14 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 17:44:13 +0800
Message-ID: <1c1f6796-1560-41af-9ddb-c511e922db8c@huawei.com>
Date: Fri, 18 Dec 2026 17:44:13 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH] arm_mpam: Share error IRQ actions among MSCs
To: Ben Horgan <ben.horgan@arm.com>, <clarke.li@hj-micro.com>,
	<james.morse@arm.com>, <andre.przywara@arm.com>
CC: <reinette.chatre@intel.com>, <fenghuay@nvidia.com>,
	<srivathsa.rao@oss.qualcomm.com>, <jonathan.cameron@oss.qualcomm.com>,
	<gshan@redhat.com>, <linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>
References: <20261126020029.686144-1-clarke.li@hj-micro.com>
 <00a2eba7-0630-4e4c-8d76-1eeba57dff57@huawei.com>
 <5ca8aff3-81ca-4868-a591-6c3913e92cd0@arm.com>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <5ca8aff3-81ca-4868-a591-6c3913e92cd0@arm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_014423_855735_FD790385 
X-CRM114-Status: GOOD (  14.69  )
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
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



在 2026/12/18 17:32, Ben Horgan 写道:
> Hi Jinjie,

Hi Ben,

> 
> On 18/12/2026 03:22, Jinjie Ruan wrote:
>> Hi Hongnan, could the following patch solve your problem?
>>
>> diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
>> index 27abf60f4d67..ba8386d4c06a 100644
>> --- a/drivers/resctrl/mpam_devices.c
>> +++ b/drivers/resctrl/mpam_devices.c
>> @@ -2959,30 +2959,19 @@ static irqreturn_t mpam_ppi_handler(int irq,
>> void *dev_id)
>>  	return __mpam_irq_handler(irq, msc);
>>  }
>>
>> -/*
>> - * MMIO based MSC accesses must run in non-preemptible context, as they
>> - * might have affinity requirements to check.
>> - * MPAM-Fb based MSC accesses must NOT run in hard-IRQ context, as they
>> - * can sleep.
>> - * So split the IRQ handling up, depending on the MSC access type.
>> - */
>> -static irqreturn_t mpam_shared_hard_irq(int irq, void *dev_id)
>> +/* MMIO based MSC accesses must run in non-preemptible context. */
>> +static irqreturn_t mpam_mmio_irq_handler(int irq, void *dev_id)
>>  {
>>  	struct mpam_msc *msc = dev_id;
>>
>> -	if (msc->iface == MPAM_IFACE_MMIO)
>> -		return __mpam_irq_handler(irq, msc);
>> -
>> -	return IRQ_WAKE_THREAD;
>> +	return __mpam_irq_handler(irq, msc);
>>  }
>>
>> -static irqreturn_t mpam_shared_thread_irq(int irq, void *dev_id)
>> +/* MPAM-Fb based MSC accesses can sleep, so run them in a thread. */
>> +static irqreturn_t mpam_fb_thread_irq(int irq, void *dev_id)
>>  {
>>  	struct mpam_msc *msc = dev_id;
>>
>> -	if (msc->iface == MPAM_IFACE_MMIO)
>> -		return IRQ_HANDLED;
>> -
>>  	return __mpam_irq_handler(irq, msc);
>>  }
>>
>> @@ -3018,10 +3007,17 @@ static int mpam_register_irqs(void)
>>  			smp_call_function_many(&msc->accessibility,
>>  					       &_enable_percpu_irq, &irq,
>>  					       true);
>> +		} else if (msc->iface == MPAM_IFACE_MMIO) {
>> +			err = devm_request_irq(&msc->pdev->dev, irq,
>> +					       &mpam_mmio_irq_handler,
>> +					       IRQF_SHARED,
>> +					       "mpam:msc:error", msc);
>> +			if (err)
>> +				return err;
>>  		} else {
>>  			err = devm_request_threaded_irq(&msc->pdev->dev, irq,
>> -							&mpam_shared_hard_irq,
>> -							&mpam_shared_thread_irq,
>> +							NULL,
>> +							&mpam_fb_thread_irq,
>>  							IRQF_SHARED | IRQF_ONESHOT,
>>  							"mpam:msc:error", msc);
> 
> Doesn't this forbid sharing of interrupts between MMIO MSC and MPAM-Fb MSC?

You are right. If a platform supports both the MMIO MSC and MPAM-Fb  MSC
and the ACPI table configures them to the same SPI interrupt number.,
this solution has the problem you mentioned. If the platform supports
only the MMIO or MPAM-Fb, I understand that this solution can be used to
solve the problem simply.

The extended per-action oneshot mask solution seems more universal, but
it may be difficult to push for its merge.

Thanks,
Jinjie

> 
> Thanks,
> 
> Ben
> 
>>  			if (err)
> 


