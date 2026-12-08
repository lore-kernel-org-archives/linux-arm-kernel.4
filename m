Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2798606A686
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 19:53:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v1ePZK0f;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=YeIueVBC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:References:Cc:To:From:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=z/hE/AfJ4J39+CzbXAi9DPlPT1lyM0Qumd5PqQYpLwQ=; b=v1ePZK0fFXMB4i
	hsM67kfEt1mYGxBeEF2V+1tipHG4S6BY/xmqmzHW0/bY6Ui4ohcY7q/zIqm1fTSCQ/M07CVnmewsu
	VMGr87uKdMXl9sAr2oF6KYRW5/CCwM1M8EwQGKL8iyQErUWYO5i4KsizVuyt86Ag7tQEpTsJRYPyV
	1iiCcMdMqaLXSbZG28C9wmW/Y8zLFl6bu5G89IqeTI1RTBbvPGl/Qcl7zAonfyBlpBsIrKDhVYeiY
	+OAsX+xHVJWJdhrFu7J8FZ3ruqn8SkkJ8eCgujLSSGk2OGoQfzoeyyXmPO+BqzTMI0lMdO95Zpjnx
	2Eor6fx/gp9wZnW3a/Fw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb1Fb-0000000ACEY-27YH;
	Tue, 08 Dec 2026 19:53:23 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb1FX-0000000ACD5-2aFk
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 19:53:22 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1ED451476;
	Tue,  8 Dec 2026 11:53:16 -0800 (PST)
Received: from [10.211.55.3] (unknown [10.57.91.218])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 021303F632;
	Tue,  8 Dec 2026 11:53:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796759598; bh=kS56fCD00/jkqsX7OZK0qgIqnjoCX3AbeTzDcbrAtLs=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To:From;
	b=YeIueVBCtqKgg96jZGbYaKAg+GcM1RHisIh6KwG2Pk6R2VpRy3INqlPTBILJpz04U
	 9M6KO9zQXA+97DpQjuV43mT2rpJ2AVkLp4ZP9fMuX84DzZNzXukyEbrJArGwupqmpC
	 NOhlcAbVFwKh3bsy1U6GY5XB4H9ryIA9wbD9u+j8=
Message-ID: <a3f3175c-f8a4-4adf-a4ff-a6f6229112e5@arm.com>
Date: Tue, 8 Dec 2026 19:53:15 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Thunderbird Daily
Subject: Re: [PATCH] arm_mpam: make the mon_sel_lock guard return -EIO
From: Ben Horgan <ben.horgan@arm.com>
To: Reinette Chatre <reinette.chatre@intel.com>,
 Ping Li <leeonion.muyu@gmail.com>, james.morse@arm.com
Cc: sashal@kernel.org, andre.przywara@arm.com, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, fenghuay@nvidia.com
References: <20261022062335.758832-1-leeonion.muyu@gmail.com>
 <2f70c83c-b009-4c55-a021-c0a31ef02057@arm.com>
 <d9f19728-ead1-4fb0-bfab-4c775c2c5409@intel.com>
 <1e8be796-6648-4e57-aab3-79f8bb680ad3@arm.com>
Content-Language: en-US
In-Reply-To: <1e8be796-6648-4e57-aab3-79f8bb680ad3@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_115320_319229_57402F79 
X-CRM114-Status: GOOD (  24.94  )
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Reinette,

On 08/12/2026 19:17, Ben Horgan wrote:
> Hi Reinette,
> 
> Thanks for taking a look. Apologies for adding the extra resctrl context so late.
> 
> On 08/12/2026 17:45, Reinette Chatre wrote:
>> Hi Ben,
>>
>> On 12/8/26 8:52 AM, Ben Horgan wrote:
>>> Hi Ping,
>>>
>>> On 22/10/2026 07:23, Ping Li wrote:
>>>> The mon_sel_lock guard class reports -EBUSY when the lock cannot be
>>>> taken, but every other failure path of mpam_mon_sel_lock() returns
>>>> -EIO.
>>>>
>>>> Encode the error with ERR_PTR(-EIO) in the guard class, so that
>>>> ACQUIRE_ERR() reports -EIO as well.
>>>>
>>>> Suggested-by: Ben Horgan <ben.horgan@arm.com>
>>>> Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
>>>
>>> I've passed this patch on to the arm64 maintainers and asked them to pick it up. [1] I've reworded
>>> the commit message to include a possible user visible effect where resctrl treats unknown errors as
>>> success on monitor read.
>>
>> EBUSY sounds like a temporary failure. rdtgroup_mondata_show() translates EIO as
>> "Error" that indicates a permanent failure while it translates EINVAL to "Unavailable"
>> that indicates something that can recover. 
> 
> The mon_sel_lock can only fail to be taken if the MPAM-Fb interface is being used and the call is in a non-preemptible
> context. This should never happen in the existing code but the error is returned to be defensive against the callers
> being changed or a new interface to MPAM being added. There was previously some consideration of using a perf interface
> which would likely fail the check.
> 
> Given this do you still think a error other than -EIO should be returned for mon_sel_lock failure? If this is thought of
> as being called from an invalid context then -EINVAL makes sense but if its thought of as broken code maybe -EIO is ok.
> 
> What do you think? If you want to go with -EIO but if you want to go with another error code or think this needs more
> discussion then I'll ask Will to drop this patch for the moment.

I've asked Will to drop that patch. No need to rush this.

Thanks,

Ben

> 
> 
> If EBUSY indeed implies a recoverable, as in
>> "try again", scenario, then EINVAL may be a better match? Alternatively, rdtgroup_mondata_show()
>> could handle EBUSY just like it handles EINVAL today, by translating it to "Unavailable".
> 
> Is there a reason that resctrl treats unknown error codes on monitor reads the same way as success? Would you consider
> letting unknown error codes just return 'Error'?
> 
> Thanks,
> 
> Ben>
>>>
>>> [1] https://lore.kernel.org/linux-arm-kernel/20261208163130.1840164-1-ben.horgan@arm.com/
>>
>> Reinette
> 


