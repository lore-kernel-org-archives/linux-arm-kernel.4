Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96A69606A330
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 14:36:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sAoLQwQX;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=VofHS0bc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NEN/fm7N1U5LIwmfxhJVJhY8q/ErSfIPOcQVwl2SDOA=; b=sAoLQwQXl7Bj7u
	lz46wzK3rmpz5yiE7ZtAJZuTy5/dA/LaSRoW6Q8TVoShen8ZC7DclwO1SmGw8slGsXYMVdXMK5GH9
	u677pv9M9EQAjFx4vr4Exy5sSTJH28duJbUU6Iafrh/PiVVZ+VePs+OlMaRQvkGMiQ9+ZSa9Nd9M5
	JqpY6fmyqsxnsNpJilh5Ylp+eSsXFsUvdUk0pPcjQJqM7buY0w8AgnHVhEIxF+0dPcvWPcDN1Sxqd
	8XM1dStd967tfsK/M7qHgKLk8khz9gbWHM+KdV1iJ3DwNBLtkeKIZkIUqaAqd9++WggxNyYSZG0PE
	1S6Al4oK/yZbkk/jYgpA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7AX-00000007qg9-2D22;
	Mon, 14 Dec 2026 14:36:49 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7AU-00000007qec-3cao
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 14:36:48 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 48DDD1476;
	Mon, 14 Dec 2026 06:36:43 -0800 (PST)
Received: from [10.211.55.3] (unknown [10.57.92.49])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 216373F628;
	Mon, 14 Dec 2026 06:36:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797259006; bh=PgiE45B/XI51H6jReQSdZAvvaMqSDAyJvo37nIo+sY8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=VofHS0bckHBFv+PM6X335avQ3pEALAIOkd8g9ah2bWfeHHQgH+LxJanXAGg7VqNiH
	 UstgRUcOvAqBp9O810OT8XO4pJHBCupQhVGwdM9d9wg/8WWf7qKRZ9EBMnzMt2dgPb
	 /p2GB4wdHm1wMAZal/TC7/YeI8f0OxLFslC/47d0=
Message-ID: <334735e8-6023-4115-8f31-f9965485c378@arm.com>
Date: Mon, 14 Dec 2026 14:36:41 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Thunderbird Daily
Subject: Re: [PATCH] arm_mpam: make the mon_sel_lock guard return -EIO
To: Reinette Chatre <reinette.chatre@intel.com>,
 Ping Li <leeonion.muyu@gmail.com>, james.morse@arm.com
Cc: sashal@kernel.org, andre.przywara@arm.com, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, fenghuay@nvidia.com
References: <20261022062335.758832-1-leeonion.muyu@gmail.com>
 <2f70c83c-b009-4c55-a021-c0a31ef02057@arm.com>
 <d9f19728-ead1-4fb0-bfab-4c775c2c5409@intel.com>
 <1e8be796-6648-4e57-aab3-79f8bb680ad3@arm.com>
 <f9cb20db-41a2-400d-bd41-15a05eadc1e2@intel.com>
 <977141e0-02cb-4be6-a413-aff13e9995cd@arm.com>
 <206ab69f-a1a9-4be8-8d52-b4c5ef1613ff@intel.com>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <206ab69f-a1a9-4be8-8d52-b4c5ef1613ff@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_063647_009946_BD1B9FC5 
X-CRM114-Status: GOOD (  46.91  )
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Reinette,

On 09/12/2026 16:34, Reinette Chatre wrote:
> Hi Ben,
> 
> On 12/9/26 2:24 AM, Ben Horgan wrote:
>> On 08/12/2026 21:34, Reinette Chatre wrote:
>>> On 12/8/26 11:17 AM, Ben Horgan wrote:
>>>> On 08/12/2026 17:45, Reinette Chatre wrote:
>>>>> On 12/8/26 8:52 AM, Ben Horgan wrote:
>>>>>> On 22/10/2026 07:23, Ping Li wrote:
>>>>>>> The mon_sel_lock guard class reports -EBUSY when the lock cannot be
>>>>>>> taken, but every other failure path of mpam_mon_sel_lock() returns
>>>>>>> -EIO.
>>>>>>>
>>>>>>> Encode the error with ERR_PTR(-EIO) in the guard class, so that
>>>>>>> ACQUIRE_ERR() reports -EIO as well.
>>>>>>>
>>>>>>> Suggested-by: Ben Horgan <ben.horgan@arm.com>
>>>>>>> Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
>>>>>>
>>>>>> I've passed this patch on to the arm64 maintainers and asked them to pick it up. [1] I've reworded
>>>>>> the commit message to include a possible user visible effect where resctrl treats unknown errors as
>>>>>> success on monitor read.
>>>>>
>>>>> EBUSY sounds like a temporary failure. rdtgroup_mondata_show() translates EIO as
>>>>> "Error" that indicates a permanent failure while it translates EINVAL to "Unavailable"
>>>>> that indicates something that can recover. 
>>>>
>>>> The mon_sel_lock can only fail to be taken if the MPAM-Fb interface is being used and the call is in a non-preemptible
>>>> context. This should never happen in the existing code but the error is returned to be defensive against the callers
>>>> being changed or a new interface to MPAM being added. There was previously some consideration of using a perf interface
>>>> which would likely fail the check.
>>>>
>>>> Given this do you still think a error other than -EIO should be returned for mon_sel_lock failure? If this is thought of
>>>> as being called from an invalid context then -EINVAL makes sense but if its thought of as broken code maybe -EIO is ok.
>>>
>>> If I read it right this patch modifies the mon_sel_lock guard (ACQUIRE(mon_sel_lock, ...))
>>> but I do not see how it reaches rdtgroup_mondata_show(). From what I can tell the
>>> monitor reading code (mpam_msmon_read() -> _msmon_read() -> __ris_msmon_read())
>>> calls mpam_mon_sel_lock() directly and __ris_msmon_read() sets m->err = -EIO if 
>>> mpam_mon_sel_lock() fails.
>>
>> A human hallucination I'm afraid. The ACQUIRE() is only used in mpam_save_mbwu_state() and mpam_ris_hw_probe_csu_nrdy()
>> which don't return to resctrl.
> 
> Only until a series of MPAM consistency changes that switch mpam_mon_sel_lock() within
> __ris_msmon_read() to the ACQUIRE(). This patch indeed prevents the resctrl filesystem
> impact side effect that such MPAM change may trip over.
> 
> ...
> 
>>>> Is there a reason that resctrl treats unknown error codes on monitor reads the same way as success? Would you consider
>>>> letting unknown error codes just return 'Error'?
>>>>
>>> I am not aware of a specific reason, I suspect the handling is just focused on what
>>> x86 was known to support at the time this was implemented.
>>>
>>> Returning "Error" for an unknown error code sounds fair. That should not make the architecture's
>>> choice of error code matter less though. The text displayed to user space is the only indication
>>> of error encountered by the architecture while the syscall returns the resctrl filesystem error.
>>> The architecture should thus ideally continue to pick an error code that maps to documented 
>>> meaning that fits best, more can surely be added.
>>
>> Understood.
>>
>> One other thing is I noticed about errors is that the mon_event_count() discards errors when reading monitor for a
>> control group which is fine if it's for new counters that are effectively zero, as per the comment. However, if an MPAM
>> error interrupt or MPAM-Fb transport failure happens during mon_event_count() then the counters returning an error are
>> unlikely to be effectively zero and the value shown to the user may be lower than the previous value.
> 
> Stepping back just to ensure we are talking about the same thing ...
> 
> mon_event_count() returns the event count of one domain belonging to a resource group.
> For a MON group mon_event_count() returns the current value of the event for all tasks
> in the MON group. For a CTRL_MON group mon_event_count() returns the sum of the event
> values for all tasks in the CTRL_MON group _and_ all tasks of all MON groups associated
> with the CTRL_MON group.
> 
> When reading the event of a CTRL_MON group without any MON group then only the CTRL_MON's
> event is read and no error is discarded.
> 
> When reading the event of a CTRL_MON group with MON group(s) then resctrl returns
> success if _any_ of the groups return data. In such scenario only the successful reads
> contribute to the cumulative count though. Are you seeing different behavior?
> 
> I do not believe resctrl uses a count when resctrl_arch_rmid_read() returns an error.
> To handle errors resctrl uses the pattern found in __mon_event_count() and 
> __l3_mon_event_count():
> 
> 	rr->err = resctrl_arch_rmid_read(rr->r, rr->hdr, closid, rmid
> 					 rr->evt->evtid, rr->evt->arch_priv,
> 					 &tval, rr->arch_mon_ctx);
> 	if (rr->err)
> 		return rr->err;
> 
> 	rr->val += tval;
> 	
> Above should result in cumulative counts only using the results from successful reads.

This is all correct.

Let me try and rephrase and expand.

If resctrl_arch_rmid_read() fails then the user won't know and may be shown a misleading value.
Consider a CTRL_MON group with one child MON group. If the the CTRL_MON and the MON group have roughly the same
occupancy then reading llc_occupancy for the CTRL_MON group will succeed but show a value about half that of what is
expected with no indication that it is inaccurate. I would contend that in this case it would be better to return
"Error" to the user rather than a wrong value. For memory bandwidth counters the values could be seen to go backwards.

If there are cases where the architecture code returns an error on reading counters but the counters are know to be new
enough that they could be treated as 0 then the architecture code could be changed to just return 0. (I thought this was
what was going on with RMID_VAL_UNAVAIL but I'm not that sure.)

Essentially, my query is why does mon_event_count() discard errors when any read succeeds and should this be changed?

Thanks,

Ben

> 
>>
>> For x86 could resctrl_arch_rmid_read() return success and set val to 0 if it knows the counter is new and effectively
>> zero. This looks to be assumed when RMID_VAL_UNAVAIL is seen in __rmid_read_phys(). At that point mon_event_count()
>> could stop ignoring errors.
> Are you referring to new counters assigned via mbm_L3_assignments? I do not think
> MPAM supports this though. If it is related to new counters assigned when a resource
> group is created then resctrl sets a flag (rmid_read::first) that will result in
> resctrl_arch_reset_rmid()/resctrl_arch_reset_cntr() arch helper having opportunity
> to do needed reset.
> 
> I do not think I fully understand the issue you are describing though. Could you
> please elaborate where I missed the point?
> 
> Reinette
> 


