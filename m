Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2DDB606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 10:26:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EaXOx/S6;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=y1kTBbV+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Y2XTj+uLgeF2yM2K6G2Plnytt3xuLLfVqaqNh2eHcvE=; b=EaXOx/S6+SRhnA
	dxTU2kHtgp2gfOifBFOhcxVjeETTe/qHEX0XwwhyTrQ6zDgHkiSk1rpLHT2yEG2/Qh+5SRp+/ti1v
	85Tx+I/OQ+5jYdvn1qLpLf7p0+REzy9g8g9F1O1YBgN9GY020ldbuD3GEIa2cMZOulHYjYzwkZcr2
	X9H94ccUyPtYJb0H24fq+MnkvVO+yT8KSgGPZTeEg+BQ1ViA0H7dBpBP+w3nlpraHu1h5/8ubIYVq
	nocBWxQcxb04Hc3E7pXA8RhDbdLpa0yRmWWTz2dD3PEpIcsTHs0RNriokqTqHc9Tef/98QXRegHDg
	LgbxLUbLDRATyMcdu5nA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmDc-0000000DNF2-2obs;
	Wed, 16 Dec 2026 10:26:44 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmDZ-0000000DNDc-4AQn
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 10:26:43 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so5490185e9.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 02:26:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797416800; x=1798021600; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y2XTj+uLgeF2yM2K6G2Plnytt3xuLLfVqaqNh2eHcvE=;
        b=y1kTBbV+dbxd4XcnZTf0DX7H5lK1HeLEx9Ao79hbXly6BULYiMNUu2z3ojxoIRQF3g
         mvejNAVDZK93dy7PL/iIhdmSHfc4Lag6h33iG7/L/rdn0/a4pmz+hVNtcEDK63/KNQI4
         ac78LIc8TACy4FzsCErbBo66uTxSzpjN3EkDkfbugH0yabDHMHJrH4Kj5Fky+N7Xjm8d
         cWnCh0xifD1qBR5zTI1NdcFwK8AiQJBj+DJ1uWpMjIO3zz3C+3QecXVIQVpkV+o4eFql
         e5XOVfrzTCMUu4jD8oFY5aQ5Oxa/cetykRDeEk8DSWZDXHD0JqCwBNb8X/uUIQaeA7bM
         Pkfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416800; x=1798021600;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y2XTj+uLgeF2yM2K6G2Plnytt3xuLLfVqaqNh2eHcvE=;
        b=hdmwHpth/rZkRU1+5MjkHy/9D6XcNBlmvQPkH4yQ/6vqGQfndMT5zwNsMpuvA/mbt2
         U/xJhc+RyrRE4tsZReIrz56Dzn+avYtOGI+DHBHqjKSROGb7iu1fheXbipU14twppODW
         eoruzGCfXO80hTY0NJwpWOAW4RwGyTSkiNuK9V2NSyYU/GLkNXB8DTPp2KWAknlcJ9ko
         KZXhuJJMZguIBmLspMrW6xDQJkb/ASuY1fZ18dFi7X7+HW+rHGxwI5WbjHG2Nmj/VQ4r
         CJU5p+MFdl1u5Gh43AdE8LXqIH0UHCU9Qby6p9SBFTR3cKXrr56UWZ1dRSd5GktKw5Bv
         X1lg==
X-Forwarded-Encrypted: i=1; AL+hErG55cx0cO1PMTnwNDUyfqT7QbQqS7kWfPTvBNPGMit2sFG6s4PaO07mQb0NYfcYqCAH1pYAVRJ8jS5SK+Axz7tW@lists.infradead.org
X-Gm-Message-State: AB4q+uEzRbIA7+UNB7S1QKmrw3C4+OmD0DzO4JdOAP9CpDttN1Vgr6yQ
	JF+XWKzoE1aBU9khAZcNYd794oNwgNK5NMpyllPHnstpc/QOiEe58Tz6NAvXaQrnkLY=
X-Gm-Gg: AZFdTZfplOOGKjmgQLjPWCOueGKSmIEuARpvcEcoLYHIWiMIbrXHOdjxdh5jmmuMVzg
	91TWtkZHXhk1XLCzXGRX/OZNwJ7+hQSQlSj/pT28iCbf1YeAyal57oHlAwjSfx25r23qjjT6ibD
	QTx40kqibIwc6H44RXl/cvyGQ7RI4Ppc2EghPIjPNfDlMjDfj4Kg/Z6NYm3qnp6ywJdF//aWyKR
	zxSbE555RplcpkXzARx22yDKMcxQ9xsntLKrjUEWl8HDWo+IgL/j1LeYgFJ1vmiODqgPRLY5yow
	bwrHwwGMG/7uknWnBYo5XK6pAJV0ECDrLonqGfWDPE8y/u7Mx+TsmTpMBiNrHyRRYGKgz2cr1HQ
	2A/VjJhZg4X+abnc8cjaekYFlLMtKc7DYqS+lQf+fPYUfcHcJuuM/XTdzm3eOFgK0/sCvU8ZqYo
	4uqbwrNTNSIo4Xcd0Ook3e14OZY7BxSG2NIFGcCFQPyhv5oP0GH3ueSUKnYNYUfiIumcXRDSExM
	bYheRNPARA1QviGjQ/J0dlEe7y3HnqxfpMk8ZqMRUQ/4Oi2F0XQoz73Q05sSfYpXy3SO7owfYHb
	b1/EzmwTS/cLEFXzN4z+CIhRBZYOJwpR0Js4ww8+OVIqzt7dTaGwaL35
X-Received: by 2002:a05:600c:198a:b0:4bd:812a:56e with SMTP id 5b1f17b1804b1-4bd92c72be7mr43284735e9.4.1797416800000;
        Wed, 16 Dec 2026 02:26:40 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c8d4sm180299075e9.4.2026.12.16.02.26.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:26:39 -0800 (PST)
Message-ID: <22c51e28-9ed4-4465-9afb-09f1918148e7@linaro.org>
Date: Wed, 16 Dec 2026 10:26:38 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] perf: arm_brbe: Freeze on PMU overflow only when kernel
 branches are recorded
To: Leo Yan <leo.yan@arm.com>, Puranjay Mohan <puranjay12@gmail.com>
Cc: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Rob Herring <robh@kernel.org>, Anshuman Khandual
 <anshuman.khandual@arm.com>, Kunal Pathak <kupathak@meta.com>,
 Andrii Nakryiko <andrii@kernel.org>, linux-arm-kernel@lists.infradead.org,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261214143216.238361-1-puranjay@kernel.org>
 <20261215160228.GI7232@e132581.arm.com>
 <d1dcd1d6-bb27-411b-b451-724f545d5cde@linaro.org>
 <CANk7y0jf4LsnJuiUMDD8A8P_vyen+Dr4TUq8xZp0PahMHqHh0Q@mail.gmail.com>
 <20261215184917.GJ7232@e132581.arm.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261215184917.GJ7232@e132581.arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_022642_199291_5A04AFFB 
X-CRM114-Status: GOOD (  22.89  )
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 15/12/2026 18:49, Leo Yan wrote:
> On Tue, Dec 15, 2026 at 04:33:53PM +0000, Puranjay Mohan wrote:
> 
>>> I'm not sure if we can remove this unconditionally. It also makes the
>>> results inconsistent because sometimes its set if someone else is
>>> running a kernel event, and sometimes not, but with no transparency
>>> about which version you are getting.
>>>
>>> Should we not have some kind of opt in option, which then causes other
>>> incompatible events to be rejected?
>>
>> That makes sense. Intel has something similar: it clears
>> FREEZE_LBRS_ON_PMI in call-stack mode (to avoid LBR_TOS corruption
>> rather than for consistency), and events with different LBR filters
>> can't be scheduled together.
>>
>> For v2 I can add an opt-in format bit that leaves FZP clear. Asking for
>> it together with kernel branches would fail at event init, since the
>> handler's own branches would then be recorded. An event with the bit
>> would not be scheduled together with branch events without it, the same
>> way as differing LBR filters on Intel, and a group mixing the two
>> would be rejected at open. Without the bit nothing changes. Does that
>> sound right?
> 
> My take is this patch effectively reduces the rejected samples for user

Only for this specific use case though.

> only recording. When both user and kernel branches are recorded on the
> same CPU, this patch keeps FZP set as it is today. Would it be a
> reasonable trade-off to avoid adding a new ABI?
> 
> Another reason is that CPUs with FEAT_EBEP could mitigate skid on CPUs
> that support it, potentially reducing the mismatch cases.
> 

It's hard to tell. I'm 50/50 whether it makes sense to make this change 
or add a new flag.

>>>>> With FZP clear, BRBE is no longer
>>>>> already paused when the interrupt handler calls brbe_disable(), but the
>>>>> ISB in the PMCR write that follows it still orders the pause before the
>>>>> records are read, so only the comment needs updating.
>>>>>
>>>>> On a Neoverse V3AE system, with system-wide perf record -e br_retired:u
>>>>> -j any,u --call-graph fp, llvm-profgen rejects 76% of the samples as
>>>>> bogus traces with the freeze, and none without it.
>>>>
>>>> A side topic, could llvm-profgen also check the callers if the leaf
>>>> doesn't match? This might help with kernel profiling, where FZP
>>>> stays set.
>>
>> I think walking the callers would recover the samples where the program
>> made calls after the overflow, but not the ones where it returned from
>> the function the branch stack ends in. Kunal can say more about the
>> llvm-profgen side.
> 
> Yeah, walking the callers can't recover a frame that has already been
> popped. Just curious if it is still recoverable for most cases.
> 
> Thanks,
> Leo


