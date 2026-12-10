Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3A77606A325
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 09:30:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ird/vs8k;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vDZF0hYh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0EDLqsAf0f9DcLhnkCFR0hevHEt92If3IOg2++ZdCVo=; b=Ird/vs8kVvLURJ
	jX/waGXnN629I6lLyb/7KAHhh1h7yA3/Fm0ZY4JHMahw2vCpKVpqJZVNb95G508ofDspYJXHlxknU
	HfjJJ9KbXWhlDF1aDeE7vkODKKalDsb5QQZZ2tzpYTXGGJr8erD3whxPBQydBQuoAMWZXLxeppsgl
	sDYQcjNgugfPIp60dbzccwDoQAdNT3rZO9qKudE4iyAtkMX015eZl4mN8Jz82vqM1lKeTDE5R3bJo
	M6CUfa+vG3rlemMEcoqY9sjbWeQgoIDy9id13+FKf2ihHmk9YobvlPC4YUgWnniHcmDiHuH/Wk1J4
	E5srwPtb91phu6LDHBvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaTn-0000000EMb5-07xq;
	Thu, 10 Dec 2026 09:30:23 +0000
Received: from out-184.mta1.migadu.com ([2001:41d0:203:375::b8] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaTk-0000000EMaE-1Mr0
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 09:30:21 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=GQMQagUqwP3laZuw5/UgwKPrAguKjCUSj2cll6Ch+1Q=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796895018; v=1; x=1797499818;
 b=vDZF0hYhUuYgNWDqwCoFdNdjHNqtHQ+zRsNR3ZKuQVhNrUq+ERrsoON3/6eq7pDOpw1oQkZv
 zMKjTrRQ4TDYsIWLvueNSRtoMtDYiW5E+2ttJ01ie0an5crUV2Pq91X9jVzrdBqpuk4Burk8TFC
 Am6YpShTDOGTl5+7qRxrhlks=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 3c701d27d8796d15;
	Thu, 10 Dec 2026 09:30:15 +0000
X-Mizu-Trace-ID: 3c701d27d8796d15
X-Migadu-Flow: FLOW_OUT
Message-ID: <7e287e7a-2aac-4afe-8259-cd124c1e316a@linux.dev>
Date: Thu, 10 Dec 2026 01:30:08 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [External] Re: [PATCH v9 00/20] Add Counter delegation ISA
 extension support
To: yunhui cui <cuiyunhui@bytedance.com>, patchwork-bot+linux-riscv@kernel.org
Cc: linux-riscv@lists.infradead.org, will@kernel.org, acme@kernel.org,
 anup@brainfault.org, irogers@google.com, robh@kernel.org, pjw@kernel.org,
 mark.rutland@arm.com, jolsa@kernel.org, krzk+dt@kernel.org,
 james.clark@linaro.org, namhyung@kernel.org,
 linux-arm-kernel@lists.infradead.org, conor@kernel.org,
 linux-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
 devicetree@vger.kernel.org
References: <20260807-counter_delegation-v9-0-58658104e487@meta.com>
 <179680500590.1711737.8437743032289997375.git-patchwork-notify@kernel.org>
 <CAEEQ3wmS6Lg5HiEcPMYBpRigS5dMTUiAhDWBa72eV2XHSjkhYg@mail.gmail.com>
Content-Language: en-US
From: Atish Patra <atish.patra@linux.dev>
In-Reply-To: <CAEEQ3wmS6Lg5HiEcPMYBpRigS5dMTUiAhDWBa72eV2XHSjkhYg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_013020_516320_AB6BFA4B 
X-CRM114-Status: GOOD (  18.61  )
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/9/26 4:20 AM, yunhui cui wrote:
> Hi Paul,
>
> On Wed, Dec 9, 2026 at 4:30 PM <patchwork-bot+linux-riscv@kernel.org> wrote:
>> Hello:
>>
>> This series was applied to riscv/linux.git (for-next)
>> by Paul Walmsley <pjw@kernel.org>:
>>
>> On Fri, 07 Aug 2026 01:08:55 -0700 you wrote:
>>> This series adds the counter delegation extension support. It is based on
>>> very early PoC work done by Kevin Xue and mostly rewritten after that.
>>> The counter delegation ISA extension(Smcdeleg/Ssccfg) actually depends
>>> on multiple ISA extensions.
>>>
>>> 1. S[m|s]csrind : The indirect CSR extension[1] which defines additional
>>>     5 ([M|S|VS]IREG2-[M|S|VS]IREG6) register to address size limitation of
>>>     RISC-V CSR address space.
>>> 2. Smstateen: The stateen bit[60] controls the access to the registers
>>>     indirectly via the above indirect registers.
>>> 3. Smcdeleg/Ssccfg: The counter delegation extensions[2]
>>>
>>> [...]
>> Here is the summary with links:
>>    - [v9,01/20] RISC-V: perf: fix resource cleanup on driver probe failure
>>      (no matching commit)
>>    - [v9,02/20] RISC-V: Add Smcsrind and Sscsrind ISA extension CSR definitions
>>      (no matching commit)
>>    - [v9,03/20] RISC-V: Add Smcsrind and Sscsrind ISA extension definition and parsing
>>      (no matching commit)
>>    - [v9,04/20] dt-bindings: riscv: add Smcsrind and Sscsrind ISA extension descriptions
>>      (no matching commit)
>>    - [v9,05/20] RISC-V: Define indirect CSR access helpers
>>      (no matching commit)
>>    - [v9,06/20] RISC-V: Add Smcntrpmf extension parsing
>>      (no matching commit)
>>    - [v9,07/20] dt-bindings: riscv: add Smcntrpmf ISA extension description
>>      (no matching commit)
>>    - [v9,08/20] RISC-V: Add Ssccfg extension CSR definition
>>      (no matching commit)
>>    - [v9,09/20] RISC-V: Add Ssccfg/Smcdeleg ISA extension definition and parsing
>>      (no matching commit)
>>    - [v9,10/20] dt-bindings: riscv: add Counter delegation ISA extensions description
>>      (no matching commit)
>>    - [v9,11/20] RISC-V: perf: Restructure the SBI PMU code
>>      https://git.kernel.org/riscv/c/2d54bac9e935
>>    - [v9,12/20] RISC-V: perf: Modify the counter discovery mechanism
>>      https://git.kernel.org/riscv/c/d03059d2681d
>>    - [v9,13/20] RISC-V: perf: Add a mechanism to defined legacy event encoding
>>      https://git.kernel.org/riscv/c/e0cbd78868fe
>>    - [v9,14/20] RISC-V: perf: Implement supervisor counter delegation support
>>      https://git.kernel.org/riscv/c/14e7a76e9638
>>    - [v9,15/20] RISC-V: perf: Skip PMU SBI extension when not implemented
>>      https://git.kernel.org/riscv/c/0a44572cfe1f
>>    - [v9,16/20] RISC-V: perf: Use config2/vendor table for event to counter mapping
>>      https://git.kernel.org/riscv/c/9ef0496c5dfe
>>    - [v9,17/20] RISC-V: perf: Add legacy event encodings via sysfs
>>      https://git.kernel.org/riscv/c/b2fb86c9da47
>>    - [v9,18/20] RISC-V: perf: Add Qemu virt machine events
>>      https://git.kernel.org/riscv/c/8aed2e9fc76e
>>    - [v9,19/20] tools/perf: Support event code for arch standard events
>>      https://git.kernel.org/riscv/c/13c07cf38645
>>    - [v9,20/20] tools/perf: Add RISC-V CounterIDMask event field
>>      https://git.kernel.org/riscv/c/b06114f8e746
>>
>> You are awesome, thank you!
>> --
>> Deet-doot-dot, I am a bot.
>> https://korg.docs.kernel.org/patchwork/pwbot.html
> One issue in the applied 14/20 (14e7a76e9638): the firmware-counter
> branch from the v9 patch is missing.
>
>      } else if (pmu_sbi_is_fw_event(event)) {
>              ctr_mask = firmware_cmask;
>      }
>
> Without it, rvpmu_sbi_ctr_get_idx() only searches *rvpmu->cmask, so a
> firmware event can never match a counter. Together with the
> uninitialized cinfo in 12/20 (d03059d268), firmware perf events are
> unusable.

I think there are couple of minor ones missed based on my glance on next 
branch.
Let me send a v10 based on next branch for easier merging.

> Since the applied patches differ from the v9 posting, Sashiko only saw
> the v9 code. If the applied versions were posted, Sashiko could review
> what actually goes into v7.5.
>
> Sashiko still lists a number of findings on the v9 posting:
> https://sashiko.dev/#/patchset/20260807-counter_delegation-v9-0-58658104e487%40meta.com
>
Most of them are repetition of sashiko report on v8 which I replied. Let 
me check again if
I missed some.

> Thanks,
> Yunhui
>
>>
>>

