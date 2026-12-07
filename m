Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E815606A692
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 20:49:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ryp7NYJ5;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=lAoW3ZIa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/8JWrte19tuuSN1XgA+ohrdE7n24Y9GkNaa/ZG/W5a8=; b=Ryp7NYJ5DCvf88
	ZsLUQQKhYkr+SOU8bfj0UMU1fU+Ggd1LH5uoQMi4NEbjWzi+6QRlH89Gu1Gud4XBydddcvM8QbihY
	4xayE+GRTplHlmPSAOrBdpF8fwZEHXsoyr8YWhosLi1J2BIJCgxiOJOwKs+Uqqik7+s8yRuZAnRD5
	ABctErkA93kKeD5iJ6OLdtTwE7POB6CFoNqdpDxIiS407GYVKCrp7R7KLZuOorHhUgISzwHfRGGOu
	4CqMnlFWz3te+7tgkiEyYFqTUKX2J3ZrEwGjt2Tk4cdlEWIbSZVgqS5V99wHaT3GQpDaxEBly8EaU
	XdzuKX19LTZfuhcPbg/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafeD-00000007HWi-17ZB;
	Mon, 07 Dec 2026 20:49:21 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafeA-00000007HWC-0b4Q
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 20:49:20 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 97A361476;
	Mon,  7 Dec 2026 12:49:12 -0800 (PST)
Received: from [10.211.55.3] (unknown [10.57.80.42])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 570CC3F86F;
	Mon,  7 Dec 2026 12:49:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796676555; bh=bET/pUPuO3tgbvBxUHbWPVaI1egCIOHqHE97z5krleU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=lAoW3ZIaBW2Z8BVkNbkDFUrWZd5HHHxcfC2bFgNXCet+0t5IvdDABtgPiQk6TK/Dc
	 233L1fjJmy6FD/UQcZxgmkF0Z2ai34K5jE2EbucpneXwUC6b7WHOpXrQeePkUXI+pL
	 L87ItO9RZ/QWYerEmVlewYgUGUHPusuuI/e52zFk=
Message-ID: <256df57e-2cdf-48de-9a9f-91514a65aaf4@arm.com>
Date: Mon, 7 Dec 2026 20:49:08 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Thunderbird Daily
Subject: Re: [PATCH] arm_mpam: resctrl: reset a CPU's default PARTID/PMG when
 it comes online
To: Fenghua Yu <fenghuay@nvidia.com>, James Morse <james.morse@arm.com>,
 Reinette Chatre <reinette.chatre@intel.com>, Will Deacon <will@kernel.org>,
 Dave Martin <Dave.Martin@arm.com>, Catalin Marinas
 <catalin.marinas@arm.com>, Kevin Huang <kevinhuan@nvidia.com>,
 Shaopeng Tan <tan.shaopeng@fujitsu.com>, Richard Cheng <icheng@nvidia.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20261207155635.28851-1-fenghuay@nvidia.com>
 <fb92024c-ec80-45ec-b6dc-742cfa1abd64@arm.com>
 <f4591c49-fc81-444f-bfb0-0a0fb157a60b@nvidia.com>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <f4591c49-fc81-444f-bfb0-0a0fb157a60b@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_124918_559301_71DFEF1B 
X-CRM114-Status: GOOD (  20.52  )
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

Hi Fenghua,

On 07/12/2026 19:58, Fenghua Yu wrote:
> Hi, Ben,
> 
> On 12/7/26 09:06, Ben Horgan wrote:
>> Hi Fenghua,
>>
>> On 07/12/2026 15:56, Fenghua Yu wrote:
>>> The per-CPU default PARTID/PMG survives CPU offline, and
>>> mpam_thread_switch() installs it for a default-group task. resctrl puts
>>> an onlined CPU in the default group, but mpam_resctrl_online_cpu() never
>>> resets the per-CPU value, so a CPU offlined from a group with a bandwidth
>>> limit comes back in the default group still applying the old group's
>>> PARTID. A default-group task on it stays throttled until the CPU is
>>> explicitly reassigned.
>>
>> Oops
>>
>>>
>>> Reset the CPU to the default group's closid/rmid from the arch online
>>> hook before resctrl_online_cpu(), as x86 does with clear_closid_rmid()
>>> in resctrl_arch_online_cpu().
>>>
>>> Signed-off-by: Fenghua Yu <fenghuay@nvidia.com>
>>> ---
>>>   drivers/resctrl/mpam_resctrl.c | 10 ++++++++++
>>>   1 file changed, 10 insertions(+)
>>>
>>> diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
>>> index 5468367776e2..63d3846b4e3a 100644
>>> --- a/drivers/resctrl/mpam_resctrl.c
>>> +++ b/drivers/resctrl/mpam_resctrl.c
>>> @@ -1803,6 +1803,16 @@ int mpam_resctrl_online_cpu(unsigned int cpu)
>>>           }
>>>       }
>>>   +    /*
>>> +     * The per-CPU default PARTID/PMG outlives CPU offline and is what
>>> +     * mpam_thread_switch() installs for a default-group task. resctrl
>>> +     * puts an onlined CPU in the default group, so give the CPU the
>>> +     * default group's values too. Otherwise it keeps the policy of the
>>> +     * group it was in when it went offline.
>>> +     */
>>> +    resctrl_arch_set_cpu_default_closid_rmid(cpu, RESCTRL_RESERVED_CLOSID,
>>> +                         RESCTRL_RESERVED_RMID);
>>
>> Why did you choose to fix this in the architecture code? To me it seems that, whilst this is an MPAM
>> specific bug, the policy of a CPU coming back online in the default group is a cross-architectural
>> concern that should be managed from resctrl. How about calling
>> resctrl_arch_set_cpu_default_closid_rmid() from resctrl_online_cpu() and dropping the arch specific
>> handling in x86?
>>
> My previous patch is like what you are suggesting. Only concern was this way will change both x86 and generic resctrl.
> The current patch is much smaller.
> 
> I will change to the previous patch based on your suggestion.
> 
> Another thing is: do we need to add Fixes tag and back port this patch to stable? 
If yes, is this the fixed commit in 7.1?> 9d2e1a99fae58ce992f147bdf83b5d9089f70b27    arm_mpam: resctrl: Add plumbing
against arm64 task and cpu hooks

I'm never quite sure of the fixes tag policy. The commit you suggest is just adding arch hooks whose implementation is
not being changed here.
Perhaps we just want when you can start MPAM with resctrl?

fb481ec08699 arm_mpam: resctrl: Call resctrl_init() on platforms that can support resctrl

Or perhaps the commit introducing the hotplug handler. That's less relevant if you fix it in the resctrl code though.

09e61daf8e96 arm_mpam: resctrl: Add boilerplate cpuhp and domain allocation

Thanks,

Ben


> 
> Thanks.
> 
> -Fenghua


