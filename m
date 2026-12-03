Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4368606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 13:44:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RHrQ0WzY;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=VmVi3aU9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=f9wqmGH5AVdbIj/q6kbdTE5ziKKuUsRfqu1474dMbh8=; b=RHrQ0WzYWWu6TZ
	E1SfHu7fjNURlvEagMKOFlPre8HwFxUhQKQgfmvPh65u8ETl2J3My6dVPGGNZ99zuS83P/eqGxt62
	YYO/ism9485esmdgb/hlqE04NKfoDC5DET+EZvs7RjhztwVIWmJ9mYSbkil3zTm35XLEWG/7jK+/6
	8r1i0xVugTAeQGc+d7GZO0yflpUEs42RFRybeHVNCtLdLC19YvDnRL+XLeShMC5Duo2rcrog1tyxr
	IL/49VunTdvh8rBVxcT1QyhBHfKl5r4418SVykTtdjj17i+MHIby52OxScK4/EjLXI3oGoRUflDkW
	Y5Q/f1eA8Xuuq3ciAnBg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ76y-0000000EnH6-3EbA;
	Thu, 03 Dec 2026 13:44:36 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ76v-0000000EnEv-00S4
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 13:44:35 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B13A4497;
	Thu,  3 Dec 2026 05:44:29 -0800 (PST)
Received: from [10.0.154.42] (e121487-lin.cambridge.arm.com [10.0.154.42])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 25D6A3F7D8;
	Thu,  3 Dec 2026 05:44:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796305472; bh=iZm6ibMpY/lU+YSAKboznXRWcJDFFv3yko4OutxMKWs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=VmVi3aU9FXK1Obt4Ym4xAr5TZZP2NdhCMbXLYe2jMqmcukWdykb4G56U8yZFkyzgQ
	 209W+HapSvmP5Tfa/r6/D+oR7rIaqLB7zYeG1Po6jYH50ZNfdId4rL3zPnv84TJPuq
	 t4KuoRMaQbcLRuZvE32Q0cL0a5jFAKcU2703fMOs=
Message-ID: <91d30f76-86bc-4099-b8eb-080826f09751@arm.com>
Date: Thu, 3 Dec 2026 13:44:28 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] irqchip/gic-v5: Rename gicv5_hwirq_init() to
 gicv5_hwirq_set_priority()
To: Lorenzo Pieralisi <lpieralisi@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 radu@rendec.net, tglx@kernel.org, maz@kernel.org
References: <20261203095338.111945-1-vladimir.murzin@arm.com>
 <axFP8AEhvXVs48WB@red-moon>
Content-Language: en-GB
From: Vladimir Murzin <vladimir.murzin@arm.com>
In-Reply-To: <axFP8AEhvXVs48WB@red-moon>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_054433_747027_F61948EC 
X-CRM114-Status: GOOD (  15.58  )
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

On 12/3/26 11:18, Lorenzo Pieralisi wrote:
> On Thu, Dec 03, 2026 at 09:53:38AM +0000, Vladimir Murzin wrote:
>> Since commit a1ee1a1ca75b ("irqchip/gic-v5: Defer default SPI and LPI
>> IAFFID programming"), gicv5_hwirq_init() only sets the interrupt
>> priority. Rename it to reflect its actual functionality.
>>
>> Signed-off-by: Vladimir Murzin <vladimir.murzin@arm.com>
>> ---
>>  drivers/irqchip/irq-gic-v5.c | 20 +++++++++++---------
>>  1 file changed, 11 insertions(+), 9 deletions(-)
>>
>> diff --git a/drivers/irqchip/irq-gic-v5.c b/drivers/irqchip/irq-gic-v5.c
>> index 8c0303af71e7..14ed0c384f72 100644
>> --- a/drivers/irqchip/irq-gic-v5.c
>> +++ b/drivers/irqchip/irq-gic-v5.c
>> @@ -85,16 +85,18 @@ static void gicv5_ppi_priority_init(void)
>>  	isb();
>>  }
>>  
>> -static void gicv5_hwirq_init(irq_hw_number_t hwirq, u8 priority, u8 hwirq_type)
>> +static void gicv5_hwirq_set_priority(irq_hw_number_t hwirq, u8 priority, u8 hwirq_type)
>>  {
>>  	u64 cdpri;
>>  
>> -	if (hwirq_type == GICV5_HWIRQ_TYPE_LPI || hwirq_type == GICV5_HWIRQ_TYPE_SPI) {
>> -		cdpri = FIELD_PREP(GICV5_GIC_CDPRI_PRIORITY_MASK, priority)	|
>> -			FIELD_PREP(GICV5_GIC_CDPRI_TYPE_MASK, hwirq_type)	|
>> -			FIELD_PREP(GICV5_GIC_CDPRI_ID_MASK, hwirq);
>> -		gic_insn(cdpri, CDPRI);
>> -	}
>> +	if (WARN_ON(hwirq_type != GICV5_HWIRQ_TYPE_LPI && hwirq_type != GICV5_HWIRQ_TYPE_SPI))
>> +		return;
> If we want to warn it does not make much sense to make it a runtime one given
> that we always pass in constant values.
> 
> Can we make this function always inline and turn this run-time check into
> a BUILD_BUG_ON() ?
> 

Absolutely! v2 is on its way!

Cheers
Vladimir

> Thanks,
> Lorenzo

