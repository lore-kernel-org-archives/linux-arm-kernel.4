Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEFBD606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 09:32:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oh2InusX;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=NUZq/TuG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=s7a/C7Pk0B3O39EDtSx6hjS0IhidtPOGtfyU1uz38WU=; b=oh2InusX5lFelb
	TTsIL9tVFk39Pbw37ato18BeFpWv2I6feyOfcNdslSIkM+jSuhW1omskmkQv641x0TnZUTnQnHC/p
	Gi3yBWDRnnhljLDCPR8RoO5qBfVcI76Nqv2uxeaf6Kc9xjVOAfM0xqdfYVu9r7K4IkNbTd6LFD73G
	a0WIlL6nGZBvQkty5AEQU7CJlBr9NHwaD2dEQ4Zx1xH6PoB0JC18wDf3EMGMfi3uPEFa9KUJGvONd
	evYV41fFXGjWXEAEnrG/hUHufc3LJFAx7FJwFx+thdSbQldtmzgFI/R+x/3C2RRbgqNzxdZsw4373
	jPNap7pi7g2UriZNd2Pg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUKS-00000001qMG-238d;
	Fri, 18 Dec 2026 09:32:44 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUKB-00000001q76-3EfP
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 09:32:43 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E2ED0143D;
	Fri, 18 Dec 2026 01:32:23 -0800 (PST)
Received: from [10.211.55.3] (unknown [10.57.81.85])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 57EE73F632;
	Fri, 18 Dec 2026 01:32:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797586346; bh=5jwZLzJFHO4LE7dWyR0dXaGbiJfiYubcJr80baH+Z8g=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=NUZq/TuGbV9OWRXW2aiyZSc7Hj0XEbJhKE7o8bgC0QI1WGA69O3gJx7vXfXgYuO6v
	 257P9BmMrJxmMfHQPwnuyRXu1YL50Wz+K1PuT6sskfcrNs9L8Z/QVNgGZamm6nMp0G
	 QaThzVignyHRWUmr8kehZNamTduBNPMQEKDtYmKY=
Message-ID: <5ca8aff3-81ca-4868-a591-6c3913e92cd0@arm.com>
Date: Fri, 18 Dec 2026 09:32:15 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Thunderbird Daily
Subject: Re: [RFC PATCH] arm_mpam: Share error IRQ actions among MSCs
To: Jinjie Ruan <ruanjinjie@huawei.com>, clarke.li@hj-micro.com,
 james.morse@arm.com, andre.przywara@arm.com
Cc: reinette.chatre@intel.com, fenghuay@nvidia.com,
 srivathsa.rao@oss.qualcomm.com, jonathan.cameron@oss.qualcomm.com,
 gshan@redhat.com, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261126020029.686144-1-clarke.li@hj-micro.com>
 <00a2eba7-0630-4e4c-8d76-1eeba57dff57@huawei.com>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <00a2eba7-0630-4e4c-8d76-1eeba57dff57@huawei.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_013228_232524_665E7082 
X-CRM114-Status: GOOD (  16.80  )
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

Hi Jinjie,

On 18/12/2026 03:22, Jinjie Ruan wrote:
> Hi Hongnan, could the following patch solve your problem?
> 
> diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
> index 27abf60f4d67..ba8386d4c06a 100644
> --- a/drivers/resctrl/mpam_devices.c
> +++ b/drivers/resctrl/mpam_devices.c
> @@ -2959,30 +2959,19 @@ static irqreturn_t mpam_ppi_handler(int irq,
> void *dev_id)
>  	return __mpam_irq_handler(irq, msc);
>  }
> 
> -/*
> - * MMIO based MSC accesses must run in non-preemptible context, as they
> - * might have affinity requirements to check.
> - * MPAM-Fb based MSC accesses must NOT run in hard-IRQ context, as they
> - * can sleep.
> - * So split the IRQ handling up, depending on the MSC access type.
> - */
> -static irqreturn_t mpam_shared_hard_irq(int irq, void *dev_id)
> +/* MMIO based MSC accesses must run in non-preemptible context. */
> +static irqreturn_t mpam_mmio_irq_handler(int irq, void *dev_id)
>  {
>  	struct mpam_msc *msc = dev_id;
> 
> -	if (msc->iface == MPAM_IFACE_MMIO)
> -		return __mpam_irq_handler(irq, msc);
> -
> -	return IRQ_WAKE_THREAD;
> +	return __mpam_irq_handler(irq, msc);
>  }
> 
> -static irqreturn_t mpam_shared_thread_irq(int irq, void *dev_id)
> +/* MPAM-Fb based MSC accesses can sleep, so run them in a thread. */
> +static irqreturn_t mpam_fb_thread_irq(int irq, void *dev_id)
>  {
>  	struct mpam_msc *msc = dev_id;
> 
> -	if (msc->iface == MPAM_IFACE_MMIO)
> -		return IRQ_HANDLED;
> -
>  	return __mpam_irq_handler(irq, msc);
>  }
> 
> @@ -3018,10 +3007,17 @@ static int mpam_register_irqs(void)
>  			smp_call_function_many(&msc->accessibility,
>  					       &_enable_percpu_irq, &irq,
>  					       true);
> +		} else if (msc->iface == MPAM_IFACE_MMIO) {
> +			err = devm_request_irq(&msc->pdev->dev, irq,
> +					       &mpam_mmio_irq_handler,
> +					       IRQF_SHARED,
> +					       "mpam:msc:error", msc);
> +			if (err)
> +				return err;
>  		} else {
>  			err = devm_request_threaded_irq(&msc->pdev->dev, irq,
> -							&mpam_shared_hard_irq,
> -							&mpam_shared_thread_irq,
> +							NULL,
> +							&mpam_fb_thread_irq,
>  							IRQF_SHARED | IRQF_ONESHOT,
>  							"mpam:msc:error", msc);

Doesn't this forbid sharing of interrupts between MMIO MSC and MPAM-Fb MSC?

Thanks,

Ben

>  			if (err)


