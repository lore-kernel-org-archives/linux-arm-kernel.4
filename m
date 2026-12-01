Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43057606A32A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 03:15:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pDm6lLgk;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pn/IdAei
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hJ6nEhLrNfJKTHcm7mRk0fizV0CdFlNbnpstq9jsqok=; b=pDm6lLgknA6W2X
	bTNuoyJX/SXKnbgE6IIEf0wVbPdM9VdKx16P6X58gJhORI/zkCHoMeUNgIOE/iUbQ9LvKbAHbcD9p
	yHTedI5bCOTJoDjAO/hbreSaqssnHY1JC9drjpbFg3rr5A7nfPw/zAiHO6GG/bT2zWo7xKpzybjQh
	6Gl3o1QE38PsGWvxikUAoYpzhCHW+Ol1iLvJIAK2Cr80izrX+ETNzovmhJGe+5h9T3+XgObAy8ZiW
	c/w/OZbguWqH12gYQguPTSAUHJ//dEZrmUPKo9CxtP7kv6PJokcBdk8/+fL+YEEFtsjZ/OOdV2m+T
	URSUEzVFrk97G+fQb2ZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYELE-00000006QcQ-2OJm;
	Tue, 01 Dec 2026 03:15:40 +0000
Received: from mail-pj2-x07.google.com ([2607:f8b0:4864:39::7])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYELB-00000006QbI-0J2l
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 03:15:39 +0000
Received: by mail-pj2-x07.google.com with SMTP id 98e67ed59e1d1-3b40283c001so2528719a91.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 19:15:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796094936; x=1796699736; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hJ6nEhLrNfJKTHcm7mRk0fizV0CdFlNbnpstq9jsqok=;
        b=Pn/IdAeiTfboULDQs6WlQ+wADe2JO1I1KLMfXvFaFK2igRImnq26ZUPnt2HCDmjADV
         eFVaDSdk2xosnyr3JRkpX53wiDMoy2LqkgC16giYbT1ZlNT7/VRZ48CzHg3vxVi7xqRS
         QBDRlRWkczPCHESZRQKnpjFstCGnDXbMpkKsYGJjyASO+jKuekRLLnJJ8qchFAK0iZV/
         PY1Gl4I/iPgeeSIFfbIbl1Z7U+2WynABInGlwO/cmTlRp8rlAVQraOaQ5rzLBdWL4obd
         kEv3ahKC+lsDpwORfT3zE1oczRYqdbYbHGC3AhqJmLG4q2RN/5f9aaoadz9kRCApcm8K
         Cqxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796094936; x=1796699736;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hJ6nEhLrNfJKTHcm7mRk0fizV0CdFlNbnpstq9jsqok=;
        b=tc0p9pky5MVj1smB7TahJZ15OGP4QHMhOEkJJx+0WFimsEVx5utJ7WPymz7gOZUJ+l
         FGANm5VTVYimRcWE+kTjaGYlT6NV56x9wB/T1aE1iM/+gnht6AXGRON7hLUNMm1Tu0Kc
         /tdYqpLgHljMEIpIEPTHkYpjzabYtQtU6efDtzV/14h5Uo93Pad4YzRntySmQ2swS4pP
         PpUz8QAtL0M1qBfn6EK3t45hExaSRMMYLswmohj2p6EhC1bmx71ssahpo6kTWzZfahd4
         6yo1SBsSMc+t3cmDsAoL4KymSCbd3JsnZgbx8TQZlS5lSy1EUhVbDCbclexUl6IYvCOT
         HdAQ==
X-Forwarded-Encrypted: i=1; AL+hErFr3rWxJuAhWVI9S9XRei+9KwhZYOieWPuhGGyNLzoi/+g755ZWvq2bpYyKFW5hLjceLIM9rEXjZRVxmxONFuik@lists.infradead.org
X-Gm-Message-State: APuU4Z+2jD9yVGVzfAYYqQykHVf5DE2JIlolZaWzj303uXIy90fIsRP4
	1HHLfs/p18oBthk/7bDpFOV5T+8VGJ+N77zXwWm/sxYxnnbBDFuht/RD
X-Gm-Gg: AZFdTZcRT3fefeTuwRlBB4KbAY6TSXZBeSsC9apWmUIKatH3p/FLy67Rf6l/4j8T+c+
	deQo4Dy4NkCGsCbhbtmixPGU0/AOuLC3MWoBIJUnXx8dOZB9KNBTgWRfj4M7GeTzJl/MBIJQqvC
	du84KvU557qk25NcML3WzlHWAZndMnXNvojkPY7H9EP/eTDWie7wR5yojSuxapTYGfaJmp2uMXy
	oI2VXT5Gebzxcm98qEmJ33vEixQBfHaGsw94Af49h1ymNRFtm63dMKjrQBlAf6OzEBA/Adzud3x
	BBisu/fu5RtOWnKe1Ou8n2OG+PSN3hJdV+tNuiOMUmf306tn7c5wEmGJOCdyyAwhH8aXNX/Vyy+
	M6fsNYrqgvBXDkPdyL+Jk7Jbgg0M1Vo0z+jqDAeV28+5ijkrnsDyf34HZh/24rDM34xPcm8NK8P
	PPmnzO2qC/exbBOGYHFEfmUTyJuF/igb66OP2IEa4qPgYPP5IfowANFmDyXmAelxHxFxhbo2sln
	MIy8iEjEe8CygSSVFs7dBEl2gnI37JAg4rz+BcLeeydljnaUEyfy+ry9X8pT/BQUiHVXgqF4142
	VCQwE61U2zIMZ/GXZJagxIeTL1D6bwRg9McNIr5VHZ2uNnRJreLYsdw8
X-Received: by 2002:a17:90b:2688:b0:3b3:b71e:b2e7 with SMTP id 98e67ed59e1d1-3b41c92a209mr33874208a91.36.1796094935870;
        Mon, 30 Nov 2026 19:15:35 -0800 (PST)
Received: from [10.125.112.22] ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4b3c71192sm39559765a91.5.2026.11.30.19.15.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 19:15:34 -0800 (PST)
Message-ID: <982984d2-11ab-44a1-a91c-09bed3ac2b83@gmail.com>
Date: Tue, 1 Dec 2026 11:15:20 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 3/8] crash_core: serialize crash header preparation
 against hotplug
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com,
 chenhuacai@kernel.org, kernel@xen0n.name, tglx@kernel.org, mingo@redhat.com,
 bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com,
 saravanak@kernel.org, akpm@linux-foundation.org, pasha.tatashin@soleen.com,
 pratyush@kernel.org, ruirui.yang@linux.dev, robin.murphy@arm.com,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 loongarch@lists.linux.dev, linux-riscv@lists.infradead.org,
 devicetree@vger.kernel.org, kexec@lists.infradead.org, linux-mm@kvack.org,
 iommu@lists.linux.dev, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, robh@kernel.org, baoquan.he@linux.dev,
 rppt@kernel.org, m.szyprowski@samsung.com
References: <20261127090723.741253-1-chenwandun1@gmail.com>
 <20261127090723.741253-4-chenwandun1@gmail.com>
 <6448a512-9c1a-441b-a8b8-7bf654e8b2a5@huawei.com>
Content-Language: en-US
From: Wandun <chenwandun1@gmail.com>
In-Reply-To: <6448a512-9c1a-441b-a8b8-7bf654e8b2a5@huawei.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_191537_174329_F6792531 
X-CRM114-Status: GOOD (  19.36  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/28/26 10:03, Jinjie Ruan wrote:
> 
> 
> 在 2026/11/27 17:07, Wandun Chen 写道:
>> From: Wandun Chen <chenwandun@lixiang.com>
>>
>> crash_prepare_headers() counts memory ranges before populating the
>> allocated crash_mem array. The weak implementation used by ARM64,
>> RISC-V and LoongArch walks memblock.memory, while x86 performs the
>> same two-pass operation over system RAM resources. Concurrent memory
>> hotplug can change range source between the two walks and make the
>> populate pass overflow cmem->ranges.
>>
>> Take device_hotplug_lock when preparing crash headers during
>> kexec_file_load(). The x86/riscv memory hotplug path already takes
>> device_hotplug_lock, so call __crash_prepare_headers() directly
>> to avoid recursive locking.
>>
>> Sashiko reported this issue in [1].
>>
>> Fixes: 3751e728cef2 ("arm64: kexec_file: add crash dump support")
>> Fixes: 1bcca8620a91 ("LoongArch: Add crash dump support for kexec_file")
>> Fixes: 8acea455fafa ("RISC-V: Support for kexec_file on panic")
>> Fixes: dd5f726076cc ("kexec: support for kexec on panic using new system call")
>> Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
>> Link: https://sashiko.dev/#/message/20260806101002.1F84E1F000E9@smtp.kernel.org [1]
>> Acked-by: Baoquan He <baoquan.he@linux.dev>
>> ---
>>  arch/riscv/kernel/crash.c  |  2 +-
>>  arch/x86/kernel/crash.c    |  2 +-
>>  include/linux/crash_core.h |  2 ++
>>  kernel/crash_core.c        | 17 +++++++++++++++--
>>  4 files changed, 19 insertions(+), 4 deletions(-)
>>
>> diff --git a/arch/riscv/kernel/crash.c b/arch/riscv/kernel/crash.c
>> index fe5a4b306aae..ac8df2edf2a7 100644
>> --- a/arch/riscv/kernel/crash.c
>> +++ b/arch/riscv/kernel/crash.c
>> @@ -70,7 +70,7 @@ void arch_crash_handle_hotplug_event(struct kimage *image, void *arg)
>>  	 * Create the new elfcorehdr reflecting the changes to CPU and/or
>>  	 * memory resources.
>>  	 */
>> -	if (crash_prepare_headers(true, &elfbuf, &elfsz, NULL)) {
>> +	if (__crash_prepare_headers(true, &elfbuf, &elfsz, NULL)) {
>>  		pr_err("unable to create new elfcorehdr");
>>  		goto out;
>>  	}
>> diff --git a/arch/x86/kernel/crash.c b/arch/x86/kernel/crash.c
>> index e6f23933a6df..bef008a0cb22 100644
>> --- a/arch/x86/kernel/crash.c
>> +++ b/arch/x86/kernel/crash.c
>> @@ -465,7 +465,7 @@ void arch_crash_handle_hotplug_event(struct kimage *image, void *arg)
>>  	 * Create the new elfcorehdr reflecting the changes to CPU and/or
>>  	 * memory resources.
>>  	 */
>> -	if (crash_prepare_headers(IS_ENABLED(CONFIG_X86_64), &elfbuf, &elfsz, NULL)) {
>> +	if (__crash_prepare_headers(IS_ENABLED(CONFIG_X86_64), &elfbuf, &elfsz, NULL)) {
>>  		pr_err("unable to create new elfcorehdr");
>>  		goto out;
>>  	}
>> diff --git a/include/linux/crash_core.h b/include/linux/crash_core.h
>> index bc087124cd78..28e7a81cf263 100644
>> --- a/include/linux/crash_core.h
>> +++ b/include/linux/crash_core.h
>> @@ -61,6 +61,8 @@ extern int crash_prepare_elf64_headers(struct crash_mem *mem, int need_kernel_ma
>>  				       void **addr, unsigned long *sz);
>>  extern int crash_prepare_headers(int need_kernel_map, void **addr,
>>  				 unsigned long *sz, unsigned long *nr_mem_ranges);
>> +int __crash_prepare_headers(int need_kernel_map, void **addr, unsigned long *sz,
>> +			    unsigned long *nr_mem_ranges);
>>  extern int crash_exclude_core_ranges(struct crash_mem **cmem);
>>  
>>  struct kimage;
>> diff --git a/kernel/crash_core.c b/kernel/crash_core.c
>> index faa0f22dbb41..8a861a946e26 100644
>> --- a/kernel/crash_core.c
>> +++ b/kernel/crash_core.c
>> @@ -16,6 +16,7 @@
>>  #include <linux/mm.h>
>>  #include <linux/cpuhotplug.h>
>>  #include <linux/memblock.h>
>> +#include <linux/device.h>
>>  #include <linux/kmemleak.h>
>>  #include <linux/crash_core.h>
>>  #include <linux/reboot.h>
> 
> The order of the header files is completely messed up now.

The include block was already unordered before this patch. To keep the
fix focused, in v11 I will only place the new <linux/device.h> include
in a proper position.

Thanks,
Wandun

> 
>> @@ -344,8 +345,8 @@ int crash_exclude_core_ranges(struct crash_mem **cmem)
>>  	return 0;
>>  }
>>  
>> -int crash_prepare_headers(int need_kernel_map, void **addr, unsigned long *sz,
>> -			  unsigned long *nr_mem_ranges)
>> +int __crash_prepare_headers(int need_kernel_map, void **addr, unsigned long *sz,
>> +			    unsigned long *nr_mem_ranges)
>>  {
>>  	unsigned int max_nr_ranges;
>>  	struct crash_mem *cmem;
>> @@ -382,6 +383,18 @@ int crash_prepare_headers(int need_kernel_map, void **addr, unsigned long *sz,
>>  	return ret;
>>  }
>>  
>> +int crash_prepare_headers(int need_kernel_map, void **addr, unsigned long *sz,
>> +			  unsigned long *nr_mem_ranges)
>> +{
>> +	int ret;
>> +
>> +	lock_device_hotplug();
>> +	ret = __crash_prepare_headers(need_kernel_map, addr, sz, nr_mem_ranges);
>> +	unlock_device_hotplug();
>> +
>> +	return ret;
> 
> otherwise, LGTM
> Reviewed-by: Jinjie Ruan <ruanjinjie@huawei.com>
> 
>> +}
>> +
>>  /**
>>   * crash_exclude_mem_range - exclude a mem range for existing ranges
>>   * @mem: mem->range contains an array of ranges sorted in ascending order
> 


