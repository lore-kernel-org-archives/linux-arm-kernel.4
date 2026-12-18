Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83EC1606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 13:53:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0Iq+r64p;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fZUYMYmb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YmeIExV5RCvDSjUZEON9jLBPfLTXlmzHE52AjXBZaGM=; b=0Iq+r64pJp6bCC
	Tgd9kLu62zcKqBQAw0MQXHNLHpHtIc6oY63jRqs/T16pPmcCDRrlHcsH5H8qJXaDlVkAD25Sz8vY/
	zdpEZcvXntiLMfD0bxCtWgCVijG9J0VQW8C4oDCxKf7lMehWkFMvRdCSZSKPgkGpexjXft0aIs5Xf
	RcWUY2G4Le/7l8k+QZ7qyr8bO5gcOylxXr1mOVfDHfyVX6OowFaEX5D9POIpidTte+MTy3pjmYxk0
	MMuyFccc/52n/AydJkhOO/sIvzkGMlrc1niKD0GItxSF6FYhUmTrz1n73dZ4h95zcDP3cu66vZwtq
	HN0J7ZNaC5RVVOBPAkvw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYP1-00000002gW1-1T7Y;
	Fri, 18 Dec 2026 13:53:43 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYOy-00000002gVf-2bjU
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 13:53:41 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so16342245e9.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 05:53:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797602018; x=1798206818; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YmeIExV5RCvDSjUZEON9jLBPfLTXlmzHE52AjXBZaGM=;
        b=fZUYMYmb+hqCZhbzEiJE042nrFi3qmtm06zjS1Impxoz3ThF/DfgFNOp3om7pYpHp0
         6bpJu8JIb1Y98sjhAI9nDLNnOX/C5ZNJ7BhfnCK9dhc5kHDeytiviyU5xAajHgKmoiDC
         nWehLOwHXQMOW0Iy9ziUwZE2PutypTaHzJ8ibQMlLtMqVQ8Je7RvKOWFBFtPFj/JHh+i
         /KsBtQpiBvevnqqjI4mCHrnQURijk/n4pAudhlnMEVx3NXCpYsNpAwIbi7IZ+ayxIzIv
         UxWnofjRdAwYlsCSlJyMTRfZS6vW+X7GocI98YHuwNOhzP4FMqSFxmH1zw9SOe2NAu3c
         HKnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602019; x=1798206819;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YmeIExV5RCvDSjUZEON9jLBPfLTXlmzHE52AjXBZaGM=;
        b=Q6egvTPsuXBJVWY66O45uw7QK7MO40r8OTjTBFQPBYU882NAbeKgBmp8mDcVY5dnWB
         KqG6dQvy5AxBCFKwdAVcM0gbXQ49epgmibqEAl7RAZrj2IfzZit8MrQ36aYwfUqAAep0
         NCJolEF4Nztyu/gLLoQBRlYuGJFmyTKczHz3b6vOX39UwPWImgp4x5htX3dS2829dMZb
         zpqbthmEaQpZMmXFQwEptHrCNJGNwAVXfkIWNLkNRUIOQwkqbBurRRyEAedvhKCyqfPC
         sMTsDpbSYKoqIOymPxyWqox/LBcdGiPqV4qck2kA8WS81leEv45OB9yxZRE25JlXoilv
         TkYQ==
X-Forwarded-Encrypted: i=1; AL+hErG/TI1r89vyDspbVM9AQ78bUweqSJe6Y5/MhqW1dOlxamApcCKxuA5gjoYTDTAiXNok+iefLWX4DY7vgmm/bFW8@lists.infradead.org
X-Gm-Message-State: AB4q+uEtzggwZW04wT7JNA8OcPKift9LWTHINqt3s+xDgxh5EiUlzo4l
	Ot2ZqSw12LqmNQf3eb9a0Sh9i1TfCqHOAdsAWRDwWC5Us4L9VBjQn07Yg7LHWyVUyEA=
X-Gm-Gg: AZFdTZd7V+dve7L+Sm70h2U9eJ659uylKML6Vw26lbQ1MB7UKQfCfOomNQ0gmiRimwX
	dqUnbM3prk/OkuhWpRvzqAK9Cn8OQ5C9Pd6MS7Ues8RygB/tDX8J2c3IbWSnAjSP8C54mzhS6Ud
	l2KY9OGnYYp032vnrWbRjpT2FgP54VA3F6TXcLW0j8W8zukkCpWRi9SOIi3fEvvGr4PpH9yz1Ql
	2/Vgxsr7F7LCbG5XZgqScJSDeljuObX2B/iU5BI5N8jy82ujClbUQL3/zFj9IuWY7vuY8sCaVGF
	njh3tB0btQVExntYs1RvsGWT2RmioWg2tahyTSy1Nkrsko7DEkZSvAB5zSBZSzyI+peXxZkjYVg
	zEXbVJCe6imLY5IByQme5Zh/dy8fWuEy5UXMJkekU/ZG7S53EECxE+UXkHl21Sh41wJDygNNZSl
	I3dfiyh55wPQprpf39EP3I3B3/wQthrqCdoosDFcwORA7RGHeuGh/qh/iflVIR1f8xcoXtYRBSb
	n92ofLFHzMKD9gsDudSuqLyESGFOvnkk7kCmr76WvCVd0Y+qa6NxT3PgNNE8iVrLKV/GuAmxmfV
	d9gstqKyY1ALapq9BeqK9UTi9OK6oEdta0XxruReshQ0F9/uwFnt2ns=
X-Received: by 2002:a05:600c:474a:b0:4bd:8c55:bca6 with SMTP id 5b1f17b1804b1-4bd9df4b05fmr96205005e9.3.1797602018559;
        Fri, 18 Dec 2026 05:53:38 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd92e49c51sm204713105e9.6.2026.12.18.05.53.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:53:38 -0800 (PST)
Message-ID: <0d194756-8d9c-4e1c-9f3c-34c505431ec5@linaro.org>
Date: Fri, 18 Dec 2026 13:53:37 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] perf: arm_brbe: Freeze on PMU overflow only when kernel
 branches are recorded
To: Leo Yan <leo.yan@arm.com>
Cc: Puranjay Mohan <puranjay12@gmail.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>, Rob Herring <robh@kernel.org>,
 Anshuman Khandual <anshuman.khandual@arm.com>,
 Kunal Pathak <kupathak@meta.com>, Andrii Nakryiko <andrii@kernel.org>,
 linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261214143216.238361-1-puranjay@kernel.org>
 <20261215160228.GI7232@e132581.arm.com>
 <d1dcd1d6-bb27-411b-b451-724f545d5cde@linaro.org>
 <CANk7y0jf4LsnJuiUMDD8A8P_vyen+Dr4TUq8xZp0PahMHqHh0Q@mail.gmail.com>
 <20261215184917.GJ7232@e132581.arm.com>
 <22c51e28-9ed4-4465-9afb-09f1918148e7@linaro.org>
 <20261218104648.GM7232@e132581.arm.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261218104648.GM7232@e132581.arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_055340_686667_5A814071 
X-CRM114-Status: GOOD (  19.43  )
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
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 18/12/2026 10:46, Leo Yan wrote:
> On Wed, Dec 16, 2026 at 10:26:38AM +0000, James Clark wrote:
> 
> [...]
> 
>>>> For v2 I can add an opt-in format bit that leaves FZP clear. Asking for
>>>> it together with kernel branches would fail at event init, since the
>>>> handler's own branches would then be recorded. An event with the bit
>>>> would not be scheduled together with branch events without it, the same
>>>> way as differing LBR filters on Intel, and a group mixing the two
>>>> would be rejected at open. Without the bit nothing changes. Does that
>>>> sound right?
>>>
>>> My take is this patch effectively reduces the rejected samples for user
>>
>> Only for this specific use case though.
>>
>>> only recording. When both user and kernel branches are recorded on the
>>> same CPU, this patch keeps FZP set as it is today. Would it be a
>>> reasonable trade-off to avoid adding a new ABI?
>>>
>>> Another reason is that CPUs with FEAT_EBEP could mitigate skid on CPUs
>>> that support it, potentially reducing the mismatch cases.
>>>
>>
>> It's hard to tell. I'm 50/50 whether it makes sense to make this change or
>> add a new flag.
> 
> The PMU driver leaves PMCR_EL0.FZO clear, so counting can continue

Yep clearing FZP makes BRBE consistent with the PMU counters, so I'm 
also leaning towards V1 of the patch now.

> after overflow. When BRBE records only userspace branches on a CPU,
> the kernel is a prohibited region for BRBE. With both FZO and FZP
> clear, user-only counting and branch recording can continue up to
> IRQ entry from EL0, consistent with the sampled IP and FP callchain.
> 
> I'd also consider whether llvm-profgen could safely recover rejected
> samples by checking callers. We'd need similar support for kernel
> profiling anyway, and it might help us avoid adding a new ABI.
> 
> I lean to this patch, but I'll leave the call to the maintainers.
> 
> Thanks,
> Leo


