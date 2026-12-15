Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3334606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 18:32:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Osmm4J7X;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xvdMVBIU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FLgHk1ldtlfzjK0J23PDk8y1uh47IQQP9utn6CqFBQk=; b=Osmm4J7Xm+6Q8B
	jo+9TLZ8jjnvzoHfklf8HdsiYHo+XPxe4j8ERbGTaJ+lUzYbfroiD5eJ/M0Op5PqbkM4zbN2BgPAz
	filGyoRlu+U/NWWlH67YAVVvqYbzX/SpDsguXW58o67SGGkT/YZ2gMdbqDOrzCYMtwr7cfb9jgkE+
	kBeWg7cadT0yqV2VvfjjOSBTuOaphKlA0Bb5/YSojx7Lwx3nsR6ynWY41j++Mos9MsiONJ5SKvfyi
	Ouj13n0oeGLvYIjZv9TS9I+cX7p/P4H0vCAn/PORI9/EmsEzAwPk+UXma6LHsICrq2B5OB20w+K0v
	K4SlO3+LiN96XuVU3wZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXJp-0000000BNbf-11a2;
	Tue, 15 Dec 2026 18:32:09 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXJm-0000000BNax-3BhS
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 18:32:08 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so905885f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 10:32:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797359525; x=1797964325; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FLgHk1ldtlfzjK0J23PDk8y1uh47IQQP9utn6CqFBQk=;
        b=xvdMVBIUd7QiU5fuZFKbfykhHjyw3wuqrUMgaBiX0W2VDWaOmOenMVJ8tRGxAzgt6N
         9g7puX2mllOkydLjMKMa04rufCpVTjFDvRUq1N3nhYS7YmjWa2hIyjcabiuHmrhJwlHU
         pshfYWnOB3M5reOGCiK5cl58k6iLjie949rMftqBnWnExYcPUeIacEn4qZAm65HbWfy5
         Uno0E8g0lFWX0iEMBN1YD42Jrl148QuPkZNpNk96+Buwn6uARvKpB//TgSJHAskncWX8
         OQSvv6Kbl4x+6s6Llhr6HC+gDDKgtci1GT48pNRVvS2udkfIArY0Z50I6snLjZ5LcjcI
         wCDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797359525; x=1797964325;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FLgHk1ldtlfzjK0J23PDk8y1uh47IQQP9utn6CqFBQk=;
        b=qcEpWyVelCEKkfvfry3t5TYk4zUqyyMvuL5vwObhufjKo3n+PVwlYqdD2bII4rA/K1
         1p5F+tZTNpQbcHpiOazxozhInvlm5b0hHuqoZHtk/rXx90lRlPAnd9esMTx/LhZQpV6h
         MG14YJugWVKxBvaYH0TyXs4fHaokcZFxxfdFSaFcEn726hDpKI7p/t9U7rnFLzs+9XcA
         ZhvjBAPYWHy5D/XA1/Oykmtqoa2RNb7VVomRY9xAkT4yszwLhHELuHsV9o55Av8LFJQV
         MdUapzGeR6mSRK+4p/p6q9v3OssJi+LVXRbqBwNd7QE1oJwRmT2Xuk3wnx/HYG3LOFTa
         fE4w==
X-Forwarded-Encrypted: i=1; AL+hErE8zHMr4xWUmCuNAfpd9AEYu11+zjs7tdDfLCt6C7dxoRzxpAJ4wytOMqHLZ6TW87xAuCITUP9GZK4Fjnr14ehh@lists.infradead.org
X-Gm-Message-State: AB4q+uHbtWdnVQa28FZla0vRvb7PO5o5afmc1x/VRixt9vIzQ+5vapyV
	08MDICRrpziB+s+s9gquZWHK5uJoLAcawjnGAD1cDaYPQ/EgIdutWeFwaAPjCfOXa6g=
X-Gm-Gg: AZFdTZfpJxizM7pNBdEqpBNkE9kAlPBatKzQiHbDYRz0J7awB2TGZ7yHEQeKZeb8q0D
	MncqEbuFQfohlNPt6VVWB/Bt6zE6O1fnevEfYJl+7ThijaZRmce0lgEuzDnMNsWET3yI4xDVJqC
	ekDXjuLSO4oHilz3RfMww8uDGX8JMR2queIxIsDTjbZAGHF+EQbr5qvbJ+8utiBV4O6NAAZEh6M
	aRTpb7rQnfIG3D6QTZ4vaKK914xWe940OLYr1DdODi+EfRj+DV8xWR/rSWgoHRFgmSqnJJRWIl7
	GAZPQds1S19zAbHOV+EyjzascNXg6QThb//sFmxdvSNqPCng2PMXP5XeV0JFFTSdXjyVhzhNYiA
	czOf7vV/ajKUICddXPx3nsZGaDkyIV0HJTUGWIPEC5JW92YWXz48Z4IpKnySDge6rdxIkZGxo1Z
	ELniDVHvoFdS+DEBYdYBi+xV2fpk1L7p6A9yJmGcXK2OKhGE7cWa7X/BXzemBfAC2G9BhHb02F2
	0RpHWLrXY8caGcuD1N2QzwSBvTGE8ze7O78KDwEpLpoqS7A0Xmyc1yfMYTPOIjC8volp4JDGLKa
	mXDDrnHJweDqTWnJdqv+maETZDgUY3e6HIvkUIcBcaNGTOMwhxnS5HBC
X-Received: by 2002:a05:6000:240f:b0:4e9:94b2:7bf2 with SMTP id ffacd0b85a97d-4ea5d84795cmr134980f8f.35.1797359524819;
        Tue, 15 Dec 2026 10:32:04 -0800 (PST)
Received: from [192.168.1.183] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f25a5sm139938f8f.45.2026.12.15.10.32.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 10:32:04 -0800 (PST)
Message-ID: <eef5d48c-c7f8-4c3a-8982-10d8ec854e3d@linaro.org>
Date: Tue, 15 Dec 2026 18:32:03 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] perf: arm_brbe: Freeze on PMU overflow only when kernel
 branches are recorded
To: Puranjay Mohan <puranjay12@gmail.com>
Cc: Leo Yan <leo.yan@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>, Rob Herring <robh@kernel.org>,
 Anshuman Khandual <anshuman.khandual@arm.com>,
 Kunal Pathak <kupathak@meta.com>, Andrii Nakryiko <andrii@kernel.org>,
 linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261214143216.238361-1-puranjay@kernel.org>
 <20261215160228.GI7232@e132581.arm.com>
 <d1dcd1d6-bb27-411b-b451-724f545d5cde@linaro.org>
 <CANk7y0jf4LsnJuiUMDD8A8P_vyen+Dr4TUq8xZp0PahMHqHh0Q@mail.gmail.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <CANk7y0jf4LsnJuiUMDD8A8P_vyen+Dr4TUq8xZp0PahMHqHh0Q@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_103206_852650_D8522C73 
X-CRM114-Status: GOOD (  34.18  )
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 15/12/2026 16:33, Puranjay Mohan wrote:
> On Tue, Dec 15, 2026 at 4:13 PM James Clark <james.clark@linaro.org> wrote:
>>
>>
>>
>> On 15/12/2026 16:02, Leo Yan wrote:
>>> On Mon, Dec 14, 2026 at 06:32:14AM -0800, Puranjay Mohan wrote:
>>>> BRBCR_ELx.FZP is set for every branch stack event, so the branch records
>>>> stop at the counter overflow, while the sampled IP and callchain are
>>>> taken when the interrupt is taken. Branches in between make the newest
>>>> branch record disagree with the callchain leaf.
>>>
>>>> The freeze keeps the overflow handler's branches out of the records,
>>>> which only matters when EL1/EL2 branches are recorded. With only EL0
>>>> recording enabled, neither the handler's branches nor the exception into
>>>> it and the return from it are recorded, since exception and exception
>>>> return records are only enabled together with kernel branches.
>>>>
>>>> Set FZP only when the merged BRBCR value, which is shared by all events
>>>> on the CPU, enables EL1/EL2 recording.
>>>
>>> I agree this improves user-only profiling. The kernel is a prohibited
>>> region for BRBE, and the PMUv3 driver already leaves PMCR_EL0.FZO clear,
>>> so counting can continue after overflow. Leaving FZP clear as well lets
>>> BRBE record branches up to IRQ entry from EL0, consistent with the
>>> sampled IP and the FP callchain.
>>>
>>
>> Aren't there use cases where you do want it to stop exactly when the
>> overflow happens though? I thought the whole point of FZP was that there
>> was less skid, unlike taking the IP from the interrupt handler.
> 
> Right, with FZP the branch records stop at the overflow, so the branch
> stack has less skid than the IP. But the IP and the callchain are still
> taken at the interrupt, so the sample describes two different points,
> which is what llvm-profgen rejects.
> 
>>
>> I'm not sure if we can remove this unconditionally. It also makes the
>> results inconsistent because sometimes its set if someone else is
>> running a kernel event, and sometimes not, but with no transparency
>> about which version you are getting.
>>
>> Should we not have some kind of opt in option, which then causes other
>> incompatible events to be rejected?
>>
> 
> That makes sense. Intel has something similar: it clears
> FREEZE_LBRS_ON_PMI in call-stack mode (to avoid LBR_TOS corruption
> rather than for consistency), and events with different LBR filters
> can't be scheduled together.
> 
> For v2 I can add an opt-in format bit that leaves FZP clear. Asking for
> it together with kernel branches would fail at event init, since the
> handler's own branches would then be recorded. An event with the bit
> would not be scheduled together with branch events without it, the same
> way as differing LBR filters on Intel, and a group mixing the two
> would be rejected at open. Without the bit nothing changes. Does that
> sound right?
> 

I think that sounds ok. The only question then is deciding which way 
should be default. You could argue that FZP unset is a better default, 
because it fixes issues like you are having. But you could also say that 
it would be a breaking change to be default because existing users would 
expect it to be set.

>>>> With FZP clear, BRBE is no longer
>>>> already paused when the interrupt handler calls brbe_disable(), but the
>>>> ISB in the PMCR write that follows it still orders the pause before the
>>>> records are read, so only the comment needs updating.
>>>>
>>>> On a Neoverse V3AE system, with system-wide perf record -e br_retired:u
>>>> -j any,u --call-graph fp, llvm-profgen rejects 76% of the samples as
>>>> bogus traces with the freeze, and none without it.
>>>
>>> A side topic, could llvm-profgen also check the callers if the leaf
>>> doesn't match? This might help with kernel profiling, where FZP
>>> stays set.
> 
> I think walking the callers would recover the samples where the program
> made calls after the overflow, but not the ones where it returned from
> the function the branch stack ends in. Kunal can say more about the
> llvm-profgen side.
> 
>>>
>>>> Suggested-by: Kunal Pathak <kupathak@meta.com>
>>>> Signed-off-by: Puranjay Mohan <puranjay@kernel.org>
>>>
>>> Seems it is good to add a Fixed tag, as Sashiko suggested.
>>>
>>>> @@ -511,6 +511,10 @@ void brbe_enable(const struct arm_pmu *arm_pmu)
>>>>               }
>>>>       }
>>>>
>>>> +    /* Freeze only if the overflow handler's branches can be recorded */
>>>> +    if (brbcr & BRBCR_ELx_ExBRE)
>>>> +            brbcr |= BRBCR_ELx_FZP;
>>>
>>> Could we spell out why leave FZP clear for EL0-only recording?
>>>
>>>           /*
>>>            * Set FZP when recording kernel branches to keep the overflow
>>>            * handler's branches out of the buffer.
>>>            *
>>>            * For userspace only recording, leave FZP clear. The kernel is
>>>            * a prohibited region for BRBE, so recording stops on IRQ entry
>>>            * from EL0. This keeps the branch history consistent with the
>>>            * sampled IP.
>>
>> I think this doesn't get to the end conclusion:
>>
>> "... consistent with the sampled IP, which is taken later when the
>> interrupt is handled, not when the overflow happened".
>>
> 
> Will do in v2. The comment will tie FZP being clear to the new bit and
> include the point that the IP is taken later, when the interrupt is
> handled.


