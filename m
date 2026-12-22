Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44C0E606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 22:51:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QABMr/Km;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LqyaU49g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:References:Cc:To:From:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3kfcteQOoZy+M4KTxYeXpp0yXHgUmo0y4ptfCE6KEpE=; b=QABMr/Km0BGhXF
	uXaDyzgfML70Q4DpsDv7MOWmmOsHJG0IlUojXNez+ZGMBHULPJ06qrpGSNmJTOuSoALwV2/D/pwLa
	hBcOGZlj1i7NNmz6+5PVWzyPhrW3x/y5YGo6NgNjtXh2Ckl07CUen2qMLqwcNeaOKX6P7LER0Z4Fk
	pdyw8NRIrT6HIgu1AGrZhxvJJtltGuBAH+sRiwZYI/VOmKItOmW1UgTrde9EoJm0y7N4UsoosPwov
	WKPxy25ux5eVBWWYRWxmkhVY7vhFZn3wKZlbTvdcIWwep7SmKf2xaz61CSmF+iAKLdDkXVcrq45b8
	/tObMdmkcSefp9Dpd9wA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg8hV-0000000Bktc-2Vzv;
	Tue, 22 Dec 2026 22:51:21 +0000
Received: from out-2.mta1.migadu.com ([2001:41d0:203:375::2] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg8hS-0000000Bkss-01zC
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 22:51:20 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=MO3gDJhKvqKwCu+ScrjfCIrf0a/H9t48bXMwW4G/buY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797979876; v=1; x=1798584676;
 b=LqyaU49g2OugSS4GDmp5v7UJOtKCpjMvkfH0u0K/8/7+/Ss+oPEBbAqMQUJfoZOk6hfBGdJI
 /gtGguL8zr/nZdlEUfn/DLSEd0vfPUj51WrRDyOOkxLrUeyn6wS0AwVjqsltSGSR7DgZ4RFalRi
 lgOHUsZQVlLqRPxNEQN3fuYs=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 2cc069afb8447558;
	Tue, 22 Dec 2026 22:51:15 +0000
X-Mizu-Trace-ID: 2cc069afb8447558
X-Migadu-Flow: FLOW_OUT
Message-ID: <1e73b6d3-6eeb-4de7-a47f-6bd1838b9152@linux.dev>
Date: Tue, 22 Dec 2026 14:51:07 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [External] [PATCH 0/7] drivers/perf: riscv: Fix various issues
 reported by sashiko in counter delegation
From: Atish Patra <atish.patra@linux.dev>
To: yunhui cui <cuiyunhui@bytedance.com>, Paul Walmsley <pjw@kernel.org>
Cc: Anup Patel <anup@brainfault.org>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Charlie Jenkins <thecharlesjenkins@gmail.com>,
 linux-riscv@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
 Atish Patra <atishp@meta.com>, Sashiko <sashiko-bot@kernel.org>
References: <20261222-riscv-pmu-cdeleg-fixes-v1-0-180055bed085@meta.com>
 <CAEEQ3wnfO97pc5tTCjrw0H7aWEw9uCgEtvV2WhneHCC0nSE8EQ@mail.gmail.com>
 <821fcc22-5390-4dd1-a03a-46c18d257f04@linux.dev>
Content-Language: en-US
In-Reply-To: <821fcc22-5390-4dd1-a03a-46c18d257f04@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_145118_208817_48C01EDD 
X-CRM114-Status: GOOD (  22.31  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/22/26 11:47 AM, Atish Patra wrote:
> 
> On 12/22/26 2:38 AM, yunhui cui wrote:
>> Hi Atish,
>>
>> On Tue, Dec 22, 2026 at 5:33 PM Atish Patra <atish.patra@linux.dev> 
>> wrote:
>>> Address the issues reported by Sashiko's AI review [2-5] against the v10
>>> counter delegation series [1] currently in riscv/for-next, as noted in
>>> [6]. Most of the issues do not affect any regular functionality but 
>>> are needed
>>> for correctness and to avoid unintended side effects of 
>>> misconfiguration.
>>>
>> The seven Fixes tags point to v10 commits in riscv/for-next.
>> If v10 is reworked, those commit IDs could change. Is the idea
>> for the maintainer to fold the fixes into the corresponding v10
>> commits, or to send them upstream as separate commits alongside
>> v10? My understanding is the former.
> 
> I am fine with either way. The fixes tag are temporary because
> I was not sure when Paul is going to send the the PR to Linus.
> 
> If this series misses the merge window, then the fixes go in RC
> window and fixes tag will be updated as per the shas present in 7.5-rc1
> 
>>
>> Since v10 can still be updated, could you send a v11 directly,
>> with these seven fixes and the earlier patch
>> "drivers/perf: riscv: Restore SBI PMU fixes lost in a rebase"
>> folded into the corresponding v10 patches? That would give the
>> maintainer a complete series to pick up and let us review and
>> test the version intended for upstream.
> 
> That's what I said below and sending v11 soon.
> 

The 7.5-rc1 PR is already merged in last hour. So I will squash the
"drivers/perf: riscv: Restore SBI PMU fixes lost in a rebase"

and send v2 so that it can be sent for rc fixes.

> 
>> Thanks,
>> Yunhui
>>
>>> This series applies on top of riscv/for-next independently of [7].
>>> Pre-existing SBI PMU bugs (such as the unprivileged exclude_kernel
>>> bypass via config1) are left out intentionally and will be a part of
>>> a follow up series.
>>>
>>> The patches end up in a bit larger cleanup that I expected so I will
>>> squash these to v10 and send a v11 in case Paul prefer that approach
>>> as well.
>>>
>>> Tested in QEMU with OpenSBI across SBI and counter delegation modes
>>> (non-retentive idle, kdump, KVM with/without SBI PMU, and SBI v2.0).
>>> RV32 changes are compile-tested only.
>>>
>>> [1] https://lore.kernel.org/r/20261211-counter_delegation-v10-0- 
>>> f1cf3eba83ab@meta.com
>>> [2] https://lore.kernel.org/r/sashiko-outbox-263201@kernel.org
>>> [3] https://lore.kernel.org/r/sashiko-outbox-263247@kernel.org
>>> [4] https://lore.kernel.org/r/sashiko-outbox-263282@kernel.org
>>> [5] https://lore.kernel.org/r/sashiko-outbox-263325@kernel.org
>>> [6] https://lore.kernel.org/r/4ea46c9f-8b54-4d53-925a- 
>>> ca541548366d@linux.dev
>>> [7] https://lore.kernel.org/r/20261215-riscv-pmu-restore-sbi-fixes- 
>>> v1-1-c4fb790358e7@meta.com
>>>
>>> ---
>>> Atish Patra (7):
>>>        drivers/perf: riscv: Fix cyclecfg and instretcfg writes for 
>>> counter delegation
>>>        drivers/perf: riscv: Fix legacy user access with counter 
>>> delegation
>>>        drivers/perf: riscv: Reject raw event codes wider than hpmevent
>>>        drivers/perf: riscv: Fix counter state inherited across kexec/ 
>>> kdump
>>>        drivers/perf: riscv: Reprogram delegated counters after suspend
>>>        drivers/perf: riscv: Handle missing or pre-v3.0 SBI PMU with 
>>> delegation
>>>        drivers/perf: riscv: Unify counter mask lookup and fixed- 
>>> counter selection
>>>
>>>   drivers/perf/riscv_pmu_sbi.c | 279 +++++++++++++++++++++ 
>>> +---------------------
>>>   1 file changed, 144 insertions(+), 135 deletions(-)
>>> ---
>>> base-commit: 5789f030ad976beaa78f5231fca6a6c0409853ea
>>> change-id: 20261216-riscv-pmu-cdeleg-fixes-52a4d8d03a32
>>>
>>> Best regards,
>>> -- 
>>> Atish Patra <atishp@meta.com>
>>>
>>>
> 
> _______________________________________________
> linux-riscv mailing list
> linux-riscv@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-riscv


