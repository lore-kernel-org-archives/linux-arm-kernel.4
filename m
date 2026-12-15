Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D8F9606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 16:13:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wo0sKj45;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mw4ZbMZI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gbe3/y6c8LFFHnZrQWXdQEuYXPrSq0FpIysmBoK4vy4=; b=wo0sKj45B4WlRZ
	bfu6qlpGj8K1qget/JqWoAa+L4isx2Us3FDO6hwnd+kJ/lN7K7bDEJAgJa4DcEpYo6cY2tgvWhj5B
	5wG4X0afDqpNiAvpeNlIQ9c1EBROTBKi7Z1AjEJ6ZI/4XPlGWcdATYtJzDeL/j5ukxYAfQ3ThpTC9
	q/ejDVNbvu2fjyqp9fgi4uONL0QTO0Vss1n2SlxQJ5fQuLRY7bKtqFkhu9VaF9pBmN3Veh5vN30gO
	Nvh/fFeQPE4N9RozjUyvhe4xgMtN7Xq6jdopbos86hOO9ugrOw1dHBGQHT7aZZ3JQRTiQ4EWmAudg
	BqRoJS/QtXyYcWxprZpg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdV9E-0000000B8pQ-1kaY;
	Tue, 15 Dec 2026 16:13:04 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdV9B-0000000B8oZ-401m
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 16:13:03 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso8793955e9.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 08:13:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797351180; x=1797955980; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gbe3/y6c8LFFHnZrQWXdQEuYXPrSq0FpIysmBoK4vy4=;
        b=mw4ZbMZIpd2zL091y3EbysDAAuC9VOhgLSP02R5ICYExwZOiqHemvZWC1EwZAWUK7Z
         Zt0E+PA8zlz4nzB6s2M5GtfVfqDK++L3aOG5MwXxqlsBJxJAXzcbwjhlsHXp0I73lhH3
         Ly0HsJhEefHkzaPdPOReWjS7ogZynM5YLlR3wNlJekVuR6ETQqhgzt/HnE5jkX4iJ96H
         C2zO8ZIisqd1rEJGdGvkZvQ3TZwcF7BFrZZrUn5Nujc67PZmG4LY4fiOVhmyB8TTkdvv
         xYhImM3n+9fFahC8UKGcB/uZuNCuoHNWVpHawSrEny2MXmWBIbOWqaPiGl2JLginklm5
         uFXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797351180; x=1797955980;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gbe3/y6c8LFFHnZrQWXdQEuYXPrSq0FpIysmBoK4vy4=;
        b=qFQlxbKRLaDEN0ZZkfTx7JeIhdl6wcg7X46TKpkNIyVCR7w485MmQJEfKsN3NC7p5D
         QPU6OaK7ij01qa3yGvLGWgGD0aYDzUmad48BXBtVBzTmnTK4lRRyyPAelcWZcO4l/UFb
         A4o6ld6J1yDjiLlycKswPgp6NeFmzngqHw372W8LT/nI6Zr7JUaZIEXHzKmhdWoNCdT8
         s8KDBJAmSyRzWU5ELpIGPcX6Qrcbb2QkBO/e9MGpacd4Vc8TKjz0VeesSeqOUQkBbL+0
         EQTxE4NDLSZmoTAhve4f0p9TmO6Y88058SwxdtevsB7WrS1gFkt3SV69BkR8s5W+q3iA
         d/4w==
X-Forwarded-Encrypted: i=1; AL+hErGqVYIBJwP5jIuzr7GEYCCEgnF6srhiV3T6/vnL+fiX4Dt8bIQSr2aO8GZG7iHa7zMo3UNqgvkdAbUjzvyEB5zX@lists.infradead.org
X-Gm-Message-State: AB4q+uEiGOLLzZJE/SiO0F1fheoP2t+CKRyp/WHidhmsgWUWrc20tEnC
	HniO0ef4nxFAO6+5+vphIhuFZYAYgWYooWpGi75HqFUAHntn8so0EkDChWPz/HsKKL4=
X-Gm-Gg: AZFdTZf7pXBJiiodiDK4Ia5eFRPNxgfJYe6eRUUgdiSUf+J8CCABnFOetEHaUnqb7L8
	DZI/ogP1R4MUIu7aAvtQuHWcI8wuxeFjTkPGHAryEXzkcDeZrKSL+TjyRq4Pcv2razAUl7DYj/G
	8tW8aVuQ7FvTRsJWn1rWWDAdVsSTUUlkPGn6fjSO7SHMzPMuVfQesfw4xNlnOcPPgrpK7jls0Ay
	kdez2MI+1YeNj0mPfR24fInYuMfWIaNBfyMf7xznT9zCAd+Bp7JSuB5qW+N4Az95PofSapr8CXF
	uXVG3yyfaRw8NEtqBDPStg4PwekgVwj/IaYQ7+i7GsYKFALQ8xd7pS6qkJzxsKlWb4yWoLJ6Juz
	4KAjT0r21byz6wAfLGCi02K3CjYEa3S9s/EZI9E3mIYU0dW8Tua8Iko7I9xn57azfrZVgwWMJsR
	w5n9tFiyiblULt9FDKkqn4aXA4SFQM9X222z2hL/FPpTp1HU07Kagosqr/RJGuBRm1VSjGU506W
	wHfgWoY9dnRFVKt1gdvYW4eDCUuVoX92vInEwY8CDH8YCc7vIXCHIb7LRvj7ncy2ZhsZ/OIEl4V
	cq9xJMoeo8hb0UcESHcVMDt1Ei79mv4LUAM=
X-Received: by 2002:a05:600c:83c3:b0:4bd:811d:582a with SMTP id 5b1f17b1804b1-4bd811d5c36mr134279655e9.25.1797351179593;
        Tue, 15 Dec 2026 08:12:59 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e9f09adc8esm1720830f8f.21.2026.12.15.08.12.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 08:12:59 -0800 (PST)
Message-ID: <d1dcd1d6-bb27-411b-b451-724f545d5cde@linaro.org>
Date: Tue, 15 Dec 2026 16:12:58 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] perf: arm_brbe: Freeze on PMU overflow only when kernel
 branches are recorded
To: Leo Yan <leo.yan@arm.com>, Puranjay Mohan <puranjay@kernel.org>
Cc: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Rob Herring <robh@kernel.org>, Anshuman Khandual
 <anshuman.khandual@arm.com>, Kunal Pathak <kupathak@meta.com>,
 Andrii Nakryiko <andrii@kernel.org>, linux-arm-kernel@lists.infradead.org,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261214143216.238361-1-puranjay@kernel.org>
 <20261215160228.GI7232@e132581.arm.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261215160228.GI7232@e132581.arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_081302_031213_264FD8B2 
X-CRM114-Status: GOOD (  27.58  )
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



On 15/12/2026 16:02, Leo Yan wrote:
> On Mon, Dec 14, 2026 at 06:32:14AM -0800, Puranjay Mohan wrote:
>> BRBCR_ELx.FZP is set for every branch stack event, so the branch records
>> stop at the counter overflow, while the sampled IP and callchain are
>> taken when the interrupt is taken. Branches in between make the newest
>> branch record disagree with the callchain leaf.
> 
>> The freeze keeps the overflow handler's branches out of the records,
>> which only matters when EL1/EL2 branches are recorded. With only EL0
>> recording enabled, neither the handler's branches nor the exception into
>> it and the return from it are recorded, since exception and exception
>> return records are only enabled together with kernel branches.
>>
>> Set FZP only when the merged BRBCR value, which is shared by all events
>> on the CPU, enables EL1/EL2 recording.
> 
> I agree this improves user-only profiling. The kernel is a prohibited
> region for BRBE, and the PMUv3 driver already leaves PMCR_EL0.FZO clear,
> so counting can continue after overflow. Leaving FZP clear as well lets
> BRBE record branches up to IRQ entry from EL0, consistent with the
> sampled IP and the FP callchain.
> 

Aren't there use cases where you do want it to stop exactly when the 
overflow happens though? I thought the whole point of FZP was that there 
was less skid, unlike taking the IP from the interrupt handler.

I'm not sure if we can remove this unconditionally. It also makes the 
results inconsistent because sometimes its set if someone else is 
running a kernel event, and sometimes not, but with no transparency 
about which version you are getting.

Should we not have some kind of opt in option, which then causes other 
incompatible events to be rejected?

>> With FZP clear, BRBE is no longer
>> already paused when the interrupt handler calls brbe_disable(), but the
>> ISB in the PMCR write that follows it still orders the pause before the
>> records are read, so only the comment needs updating.
>>
>> On a Neoverse V3AE system, with system-wide perf record -e br_retired:u
>> -j any,u --call-graph fp, llvm-profgen rejects 76% of the samples as
>> bogus traces with the freeze, and none without it.
> 
> A side topic, could llvm-profgen also check the callers if the leaf
> doesn't match? This might help with kernel profiling, where FZP
> stays set.
> 
>> Suggested-by: Kunal Pathak <kupathak@meta.com>
>> Signed-off-by: Puranjay Mohan <puranjay@kernel.org>
> 
> Seems it is good to add a Fixed tag, as Sashiko suggested.
> 
>> @@ -511,6 +511,10 @@ void brbe_enable(const struct arm_pmu *arm_pmu)
>>   		}
>>   	}
>>   
>> +	/* Freeze only if the overflow handler's branches can be recorded */
>> +	if (brbcr & BRBCR_ELx_ExBRE)
>> +		brbcr |= BRBCR_ELx_FZP;
> 
> Could we spell out why leave FZP clear for EL0-only recording?
> 
>          /*
>           * Set FZP when recording kernel branches to keep the overflow
>           * handler's branches out of the buffer.
>           *
>           * For userspace only recording, leave FZP clear. The kernel is
>           * a prohibited region for BRBE, so recording stops on IRQ entry
>           * from EL0. This keeps the branch history consistent with the
>           * sampled IP.

I think this doesn't get to the end conclusion:

"... consistent with the sampled IP, which is taken later when the 
interrupt is handled, not when the overflow happened".

>           */
> 
> Thanks,
> Leo


