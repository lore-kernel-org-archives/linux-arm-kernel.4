Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBF56606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 21:51:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kHlfPykv;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Swri3H+q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:References:Cc:To:From:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FS0BSLhb2N130xIOhfvfEHM0ignEPGNLTweZnXDbMYc=; b=kHlfPykvY+zMgj
	ff+pNn6ZZgiJaAgFf/UMNgatnxxXtG2+H6oAHh7HHGUOuv01vbhKDWmI4+1IL0PiAkE8VYwvCmbPg
	72djYeDGJyJrJJlp47vnOHKp9pCLjsFDt9p8YoazTvLJYqWystHFypBE1/qBAnFbpa0gv7nr1NfRb
	/I2FPER7wzgivkhNIdt6l5KR4KdwgTDR+RPu+xaLTmIt2Hm8fLPKGxJmVJsFeYaLgZa06lRsy3S8C
	DJb/kQuye5FGw4b90GdyBv+rm2VLNlfCly09qfrNLja5Qafwfe61xaF39vi2xMcuP5wkpmoR2o55X
	ll+g3uG3lp/0i9NuXRBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagcD-00000007X7H-3qI3;
	Mon, 07 Dec 2026 21:51:21 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagc9-00000007X6t-0Znc
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 21:51:20 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 6597F1476;
	Mon,  7 Dec 2026 13:51:12 -0800 (PST)
Received: from [10.211.55.3] (unknown [10.57.80.42])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C4BC03F7B4;
	Mon,  7 Dec 2026 13:51:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796680275; bh=Kj4ekPyGLWgTS5iEhzRUt/kZ2furTvJ73qGy0rXCSx8=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To:From;
	b=Swri3H+qrlBlLHWMI/EgXf43Mk20p02yukYznDFWQMc4HuLtVqt/ePER12Dgz6MyR
	 8GGThTJH8uhuEIO3OoQwM0A3KeH8f9GBj0D1NujY8H/mBMq0hsrGmFg41dJLhD9vBQ
	 XW9O+yQhyXLtyWN1vSfd3kN/Gfx0ecX3ITPrgNWM=
Message-ID: <135c870a-813e-4d61-98b0-388988a6fa4c@arm.com>
Date: Mon, 7 Dec 2026 21:51:11 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Thunderbird Daily
Subject: Re: [PATCH v2] arm_mpam: Fix potential per-CPU memory leak on probe
 failure
From: Ben Horgan <ben.horgan@arm.com>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>,
 James Morse <james.morse@arm.com>,
 Reinette Chatre <reinette.chatre@intel.com>, Fenghua Yu <fenghuay@nvidia.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261124135843.2276437-1-liguangshuo@mail.sdu.edu.cn>
 <fb3fb17f-efc5-40db-8b03-99f57f2dcd16@arm.com>
Content-Language: en-US
In-Reply-To: <fb3fb17f-efc5-40db-8b03-99f57f2dcd16@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_135117_414041_8DE85BC6 
X-CRM114-Status: GOOD (  20.53  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Guangshuo,

On 03/12/2026 16:29, Ben Horgan wrote:
> Hi Guangshuo,
> 
> On 24/11/2026 13:58, Guangshuo Li wrote:
>> The PPI device IDs are allocated separately from the MSC. If subsequent
>> resource discovery fails, probe destroys the MSC without freeing its
>> per-CPU allocation.
> 
> The device id is also leaked if the MPAM driver is torn down e.g. due to an error interrupt or an MPAM-Fb transport
> failure. Your patch looks to also handle this case.

Actually it doesn't handle the mpam_disable() case where MPAM hits an error condition and is disabled until the next
boot. The devres release never happens on that path as the driver isn't remove but the memory should still be freed as
it will never be used again. I was expecting that we'd be able to use mpam_free_percpu() there but that's been removed. [1]

[1] https://lore.kernel.org/all/20251111144104.910241-2-andriy.shevchenko@linux.intel.com/

Thanks,

Ben

> 
>>
>> Use devm_alloc_percpu() so the device releases the allocation when probe
>> fails. Its cleanup remains valid even if the MSC is freed beforehand.
>>
>> This issue was found by our static analysis tool under development.
> 
> This can be below the --- rather than in the commit message.
> 
>>
>> Fixes: 49aa621c4dca ("arm_mpam: Register and enable IRQs")
>> Cc: stable@vger.kernel.org
> 
> This is just a small leak that happens when MPAM is already not usable so Cc stable isn't necessary.
> 
> Thanks,
> 
> Ben
> 
>> Reviewed-by: Fenghua Yu <fenghuay@nvidia.com>
>> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
>> ---
>> Changes in v2:
>>   - Use the arm_mpam subject prefix and describe a memory leak.
>>   - Add Fenghua Yu's Reviewed-by. No code changes from v1.
>>
>>  drivers/resctrl/mpam_devices.c | 2 +-
>>  1 file changed, 1 insertion(+), 1 deletion(-)
>>
>> diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
>> index 27abf60f4d67..ba341a6a59ce 100644
>> --- a/drivers/resctrl/mpam_devices.c
>> +++ b/drivers/resctrl/mpam_devices.c
>> @@ -2351,7 +2351,7 @@ static int __setup_ppi(struct mpam_msc *msc)
>>  {
>>  	int cpu;
>>  
>> -	msc->error_dev_id = alloc_percpu(struct mpam_msc *);
>> +	msc->error_dev_id = devm_alloc_percpu(&msc->pdev->dev, struct mpam_msc *);
>>  	if (!msc->error_dev_id)
>>  		return -ENOMEM;
>>  
>>
>> base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
> 


