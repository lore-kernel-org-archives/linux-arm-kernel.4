Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33419606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 16:24:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OcHQuF9M;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=sMzPK7/E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=k2BIlwG9FLueBZYJggCLoGtQcW5Npq7lIrqZW/5khfM=; b=OcHQuF9MnO8tdF
	KQtNxKePOX8sZsgCE5FMrC6HgRmrxRN3TXjh68lUVz9LjadUPX+BQyaNoGw23MiEFb9WcA8Q+skrZ
	G0rjAAkhCw+dvhT+u994cOjfVu9xoBEPp8nHEwAF6hoKU2UzNKHwKfFcWL26ly8TdxZqnwY+RzmRt
	YT2KsA3PC0XTrfqBRE/DFEYwzItIiFwqCBIk2WZjlH6bTifQkm5DmsSZ0EBRTXryEvGaWSs8FadKF
	q0gA3cUlpPHdy9XdMT5ni7dObbrTVOkOu/u7l6hThWILZfRMjczXqj+kHP1DSX+AVxI3E2p9fS3pX
	cFBaNaFmvVuV1hoH/fLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY4An-00000005Fob-2p7D;
	Mon, 30 Nov 2026 16:24:13 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY4Ak-00000005Fo4-0i4f
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 16:24:12 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4a3e706b5dfso6818957f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 08:24:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796055848; x=1796660648; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k2BIlwG9FLueBZYJggCLoGtQcW5Npq7lIrqZW/5khfM=;
        b=sMzPK7/Ez0jqAG8xd+tMDVSs7bBI4ZIDgIahtFhMONlaTYenbgRc4s9mUwXJ34uOK4
         KJu5dupIsg+NxJqprGBy2WuNwj3am1VO2SHbMMqbSP7zogcLMdERM/LEt1Ln7Ryav7qx
         yV38ubK4t/TKC16O0TehTxSdqpWaItTjAum9/fTzHfe2AdzR7D2aRmcDj8FJWkPJiuwu
         aUtaYV41pCfV+X/m0RI5uzEpHO7MS1ruauw/X4a/I1Hdf8hxegXgnGvX3azuvGczSpWq
         k32naDdlBHvxD2/zTAUW4uVLf3gDUVaLM82zGTqqXebUNmbY0Kkbh7+oacZU58L/kVEp
         6Alg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055848; x=1796660648;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k2BIlwG9FLueBZYJggCLoGtQcW5Npq7lIrqZW/5khfM=;
        b=jbLcpifbihPgd/8E16LdOl8oBIZqZemLHCXVdE3f6qQdlNkkDtvCzrnGyBGS0R2QFa
         wK/egfjoH1V0vEQSvU2M4c29fcUnxWQC1GLkGAD7dAI2TBwdPhtg9kRU0hFPfTynoO67
         FonIoh2dHrsHT7LBCz3ijhV+0f1GY53CIVQQuQ4oEV2oB6w42ppV0HaFiOpVdgivKyJI
         Sxm3of+vqOtB28ymDi1P3qCxyCrKaOf5LshfEvcTlLp6p4JQECKPMnt2zoZWjVWMLPIe
         adQB9qJZy3TXRUGwFYzrICaIBRLxUKwCE82GgBwEBY7PonnXMzg/08jf2gmzAS6AqMFl
         FkPw==
X-Forwarded-Encrypted: i=1; AL+hErFwv1vPXZqhV2fEsgDV6KZwQDNo90nnSROBRWKQfRdwcPwUpEzNUWJ+ZxiQtV4gTPfhGPSK71I44S6HRv3kx5iq@lists.infradead.org
X-Gm-Message-State: APuU4Z/qKgzUaFGgOKThExLcDY1p/Qj49fQjTCUiGjjG+WWPM+VPf5tw
	SXBav1u8yH3/EdPk3vdkl2KgRLVePyiZ7bYaDNytHNlGlHTvYcKycBK5cFA8M7630BQ=
X-Gm-Gg: AZFdTZf26YdJ1sY7KhxDNNbGkVER+yt6dhDL3so/p1Mhh5MV187xyg3AZ+aZTkptHpW
	ztdXAvPgA/4dNc8wiaZKkxsXoUBJHSm2PMaHXjC2JY4VVwQAreLUQJhNOQqPnFCLqMgKLEPyF1y
	ZegE6WgGJSNd1qcKUvQOQ7/J7eHKIDxIOVNRxtgh4h4gLlm9sLID9L7V7GsPZjKOgcrI0cYbXh/
	76iHXyadiPunzNkjy722MBEeF4tlcDOQRX7Fg5h7TygoOoZQS3qwuc4MinY257KlCyhWPbHfNf9
	DPQvvYR5EPWUgELF71UMMbMbM+d64hHhqCT+vbBmmihJAwvtwlbQnozh9MJT7oQ/7N4Ctisejr7
	RjwmNUxn2OXhfCu0Di0zwpr4rBrr+pakI/i0GBqP91tUo8mBv+pH7Y2vH7Z9y43ymkdgFc6etyQ
	rNpx6Jt5ncjO5sS9/7sUeNzZjggeOwh/wEQkGdK5A0QbXEj4ycT3z1tGaxvM6BT3x9Tdcu1J1dV
	VTAcLG2o5bkBhj6fTV25Ygsy5Ua5I7HCHjKBpIb+7ub7tCcof6usVax//P/gskOwdwxOgl50FdY
	qi/SI7WlslIGDQFGjfUIarAo335RLusC4w==
X-Received: by 2002:a05:6000:470c:b0:4a7:593a:f421 with SMTP id ffacd0b85a97d-4abb73b557amr63192196f8f.47.1796055848201;
        Mon, 30 Nov 2026 08:24:08 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a68048esm68733787f8f.29.2026.11.30.08.24.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 08:24:07 -0800 (PST)
Message-ID: <328bd3ef-4fc7-43f8-9a6a-8c68b9055bc8@linaro.org>
Date: Mon, 30 Nov 2026 16:24:06 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] perf: arm_spe: Factor HW discard mode out of
 arm_spe_perf_aux_output_begin()
To: Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, Leo Yan <leo.yan@arm.com>,
 Suzuki Poulose <Suzuki.Poulose@arm.com>, Al Grant <Al.Grant@arm.com>,
 linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20260805-james-spe-software-discard-v1-0-0ff0e44c4c92@linaro.org>
 <20260805-james-spe-software-discard-v1-2-0ff0e44c4c92@linaro.org>
 <asNfh-qywjOPxajj@willie-the-truck>
 <9c5e1aa7-4e0f-4576-b322-b4594cdea5b0@linaro.org>
 <awnPBIbrS6rvrq9S@willie-the-truck>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <awnPBIbrS6rvrq9S@willie-the-truck>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_082411_427424_467E0220 
X-CRM114-Status: GOOD (  24.02  )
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 27/11/2026 18:42, Will Deacon wrote:
> On Mon, Oct 05, 2026 at 10:31:48AM +0100, James Clark wrote:
>>
>>
>> On 05/10/2026 09:27, Will Deacon wrote:
>>> On Wed, Aug 05, 2026 at 04:01:52PM +0100, James Clark wrote:
>>>> Discard mode doesn't call perf_aux_output_begin() or emit aux records,
>>>> and enabling it never fails. We'll add a second discard mode in the
>>>> next commit so it will be cleaner if there is a separate begin function
>>>> just for discard mode.
>>>>
>>>> No functional changes intended.
>>>
>>> [...]
>>>
>>>> +static void arm_spe_pmu_begin_discard(struct perf_output_handle *handle,
>>>> +				      struct perf_event *event)
>>>> +{
>>>> +	u64 limit;
>>>> +
>>>> +	limit = FIELD_PREP(PMBLIMITR_EL1_FM, PMBLIMITR_EL1_FM_DISCARD);
>>>> +	limit |= PMBLIMITR_EL1_E;
>>>> +
>>>> +	write_sysreg_s(limit, SYS_PMBLIMITR_EL1);
>>>> +}
>>>> +
>>>>    static int arm_spe_perf_aux_output_begin(struct perf_output_handle *handle,
>>>>    					 struct perf_event *event)
>>>>    {
>>>>    	u64 base, limit;
>>>>    	struct arm_spe_pmu_buf *buf;
>>>
>>> Is it worth checking that we have a discard event in begin_discard() and
>>> similarly that we don't have a discard event in output_begin()? It looks
>>> like quite an error-prone interface for the caller, otherwise.
>>>
>>
>> Makes sense, I can add that.
>>
>>>> @@ -775,6 +785,12 @@ static irqreturn_t arm_spe_pmu_irq_handler(int irq, void *dev)
>>>>    		arm_spe_pmu_disable_and_drain_local();
>>>>    		break;
>>>>    	case SPE_PMU_BUF_FAULT_ACT_OK:
>>>> +		if (arm_spe_discard_mode(event)) {
>>>> +			arm_spe_pmu_begin_discard(handle, event);
>>>> +			isb();
>>>> +			break;
>>>> +		}
>>>
>>> This looks like new behaviour?
>>>
>>> Will
>>
>> I just extracted the discard part of arm_spe_perf_aux_output_begin() into
>> here and arm_spe_pmu_begin_discard(). The PMBLIMITR_EL1 write and isb()
>> should be the same.
>>
>> Do you mean that now it does arm_spe_pmu_begin_discard() unconditionally
>> before checking PERF_AUX_FLAG_TRUNCATED? Truncated would never be set in HW
>> discard mode, so it should be equivalent. And the IRQ would never fire
>> anyway so we don't get here until SW discard is added, and even if it did,
>> handle->event is NULL so the handler would exit on the first line anyway.
> 
> I'm just highlighing that this goes beyond what I would normally expect
> when a commit messages says "No functional changes intended." since
> you're adding unconditional register writes to the interrupt handler that
> weren't there before. If it "should be equivalent" because the truncation
> flag isn't set, then put this inside the existing conditional. In fact,
> that would make the whole thing more readable anyway.
> 
> Will

Yeah that's a bit cleaner, I sent a V2. They share the same isb() now as 
well.

I did have to initialise handle->aux_flags manually which 
perf_aux_output_begin() normally does, otherwise that condition can read 
a stale value. But it's next to the manual initialisation of 
handle->event, so I think it's ok.

