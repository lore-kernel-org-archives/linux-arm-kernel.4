Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92E91606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 02:57:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=N+8Uv9y+;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yZDKvQwK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1cAtktuhZa+6L6ypEHOJxuJQRUmiEkGqS7fZbOX6rtE=; b=N+8Uv9y+Rt9Bpt
	f1ghdQNqIHMzWF5ODXFk35M+kdUBWLE+QBAF2dcYkys1q9afYCfcCpWZI8KDazmoa6v8tHsIyiFUs
	HdonhUHsMeuJbhV2MqR3Y9atFb8KDa0OPGfJl7QTvLeBtO9XwFWeqFRGkpwcNa0tU41q1eyhbiIAd
	ppMzPsMnc+zhjrojgG09VYUJ3AugkliRLoiZtX8eevRo84a1Hg87kPBLMieT/so5yN8BYQ7+htHkK
	7xPMxb24D4cTM9xvofUunMX7o3ofFwrB9E2lu78Iv+apJP/+CZJgR30CJN3j7+RSaC6xjG8zwB/4p
	xVBCJhwjgo26y+HY8EvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYE3b-00000006NdB-2f7H;
	Tue, 01 Dec 2026 02:57:27 +0000
Received: from mail-pi2-x07.google.com ([2607:f8b0:4864:3a::7])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYE3X-00000006Nav-3mYi
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 02:57:26 +0000
Received: by mail-pi2-x07.google.com with SMTP id 41be03b00d2f7-cd66d7e32baso2479124a12.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 18:57:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796093843; x=1796698643; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1cAtktuhZa+6L6ypEHOJxuJQRUmiEkGqS7fZbOX6rtE=;
        b=yZDKvQwK3zNCTG+8TlMJdEo8mz1zoM9leOgoGO29VIRkb9iBRwfKalpfvmsJL3Vook
         VHSZrG2T7av3D+GXtrUnY3E+LbzIYCvU/EDGMDdRCkpQWMNOATuTEziE/AecmmYG13lz
         X6Nmm/HR+pv/jzlEgBrkQbcVEvEfswQ2pzj68LSB862BayavBKN5SeQIZe2wRB8rx/pq
         vIC8SccvN89T+7VmoiJtsoGNYQ+aGmsz29NelnO9sA0rhcPnG3NS/lnR8f18Ryuq1Ecs
         CT2f2qMhwRIoFVct6lOrNlLKrgK9ucWd4nDWtwODDs4OESULdGfgs94ROU8+IfjKBUIM
         8XNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796093843; x=1796698643;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1cAtktuhZa+6L6ypEHOJxuJQRUmiEkGqS7fZbOX6rtE=;
        b=pWQNCLK3ZliOmgv1cRebe0gAhQhev7Mfki/sX9d7gH4ardrd5jLRnAJVieEHcoo905
         guINvP5cVMooDiZbMtr9lzDvQ8hG4JAmglubZNlBRA6dkohdcSntzZAih8srXe4qZuRF
         ACpSmy9OgKXv52T+jaQ0qgAcE1D5XfZrG+hTxf1ifr/Mk1I2+kok5lzJdbRyFjCioFMT
         jwUHI+pdazzGg0/FubOPhb7iP6GfYkAHQ0QnsfyTOpgqSIX8FPDnkU2lr9PM2GWLT7bE
         MApmZcLDSUh2JcrKRX2gSfVlXNh2VUjwLqlnLJ1/Ic0sO2YCRFpvuMsnsveFDrxwn3QB
         hihw==
X-Forwarded-Encrypted: i=1; AL+hErFl9OLtqzbKPBiJ6jihkga3jK8vdGdo6wGDQKOsuorGXyUwliIZhDjvfy2sK3LIAAt4+J5AAfE3+rt/mUdQ9PIV@lists.infradead.org
X-Gm-Message-State: APuU4Z9IlHlVVFzolpjuC8fLcy1tTbTtnGUQYM7IJm8sa92sbBbOdoyn
	BK7SuKfYVKf6lYdjadimrbELwsufgWDdsmawS4LXGMv5b+sLOboGThjT
X-Gm-Gg: AZFdTZcPTpUaYtzvbwp8gXAKDBkKRtQk6c4g6BcpjnReo1ehA6Eb85/km0FQCEisa4t
	OHcbSNrGUvF6nIuTLGZch9PBLSKr3lyhc3kZ2i8YfIqR3/AYBLzAs/04rjD8s7a+KbusMe/8Shj
	9t58It6Yy8/y8PoOkRTeRgwxxWZcwWxjBtJ82oBjugVGGq1nz7bfQcxdK3YTobfi/RUl/5rITd5
	J72QxZmRh4Z0/1N7nmGiGqXMPrJnx1Qsk0anzFu/BewlUuSzus06vdJU679UAg2338mmRjZ0XOF
	xjIkX1U8NZCIvd7F3HIwd2rBN30uLCyrdw+h8nXBP21PN931HZgwXiKxok0eR0eYuIELnJc8ZMx
	52vFfusyq3YlXfhgGk+wt3yYuzMdY+8bF9+gsSuf9He3JazY+G6ASbufCbkbCht/0dlnn5XCfQX
	L9mLbh1qeUU3YObqCWMV4ZdhBk+sTscan7IMfAZd3RRaRBt6A/EqmSbVaq1VNQhQ64nixZ5C57+
	1cBRo4qyuFnwHWAV4Qpk/ebj56jpphRPGPbcWABI+/Eo3kSLnVYvxU/2bV1C+A7WvNcaZwj1Ic+
	5hla2H+mx2Fnj4u3sPXMshHuxMJEAwRmJeg=
X-Received: by 2002:a05:6a20:ef1b:b0:3e1:482c:77ca with SMTP id adf61e73a8af0-4014a2765a6mr35016241637.5.1796093842785;
        Mon, 30 Nov 2026 18:57:22 -0800 (PST)
Received: from [10.125.112.22] ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfc613csm18819966a12.5.2026.11.30.18.57.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 18:57:22 -0800 (PST)
Message-ID: <a7eb5b67-1e32-4b34-852b-11bdbbade550@gmail.com>
Date: Tue, 1 Dec 2026 10:57:06 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 2/8] crash_core: fold duplicated memblock arch hooks
 into the weak default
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
 <20261127090723.741253-3-chenwandun1@gmail.com>
 <6339810b-1666-441c-a8b8-17bfb885fc8f@huawei.com>
Content-Language: en-US
From: Wandun <chenwandun1@gmail.com>
In-Reply-To: <6339810b-1666-441c-a8b8-17bfb885fc8f@huawei.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_185723_983811_A1D2572E 
X-CRM114-Status: GOOD (  21.83  )
X-Spam-Score: -1.7 (-)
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



On 11/28/26 10:19, Jinjie Ruan wrote:
> 
> 
> 在 2026/11/27 17:07, Wandun Chen 写道:
>> From: Wandun Chen <chenwandun@lixiang.com>
>>
>> arm64, loongarch and riscv open-code the same memblock walk in
>> arch_get_system_nr_ranges() and arch_crash_populate_cmem(). Move it into
>> the __weak defaults in kernel/crash_core.c and delete the arch copies.
> 
> The code looks good, but shouldn't the commit message also mention x86
> and loongarch? Loongarch does not implement crash CMA reservation, so
> crashk_cma_cnt is 0. x86 has its own arch hook implementation, so the
> __weak implementation will be overridden by the arch implementation.

Will update commit message in next version.

Thanks,
Wandun


> 
> otherwise, LGTM
> Reviewed-by: Jinjie Ruan <ruanjinjie@huawei.com>
> 
> Best regards,
> Jinjie
> 
>>
>> No functional change.
>>
>> Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
>> Tested-by: Meijing Zhao <zhaomeijing@lixiang.com>
>> Acked-by: Baoquan He <baoquan.he@linux.dev>
>> ---
>>  arch/arm64/kernel/machine_kexec_file.c     | 29 ----------------------
>>  arch/loongarch/kernel/machine_kexec_file.c | 27 --------------------
>>  arch/riscv/kernel/machine_kexec_file.c     | 26 -------------------
>>  kernel/crash_core.c                        | 27 ++++++++++++++++++++
>>  4 files changed, 27 insertions(+), 82 deletions(-)
>>
>> diff --git a/arch/arm64/kernel/machine_kexec_file.c b/arch/arm64/kernel/machine_kexec_file.c
>> index 14f453dd0946..18695f01043c 100644
>> --- a/arch/arm64/kernel/machine_kexec_file.c
>> +++ b/arch/arm64/kernel/machine_kexec_file.c
>> @@ -14,7 +14,6 @@
>>  #include <linux/kernel.h>
>>  #include <linux/kexec.h>
>>  #include <linux/libfdt.h>
>> -#include <linux/memblock.h>
>>  #include <linux/of.h>
>>  #include <linux/of_fdt.h>
>>  #include <linux/slab.h>
>> @@ -39,34 +38,6 @@ int arch_kimage_file_post_load_cleanup(struct kimage *image)
>>  	return kexec_image_post_load_cleanup_default(image);
>>  }
>>  
>> -#ifdef CONFIG_CRASH_DUMP
>> -unsigned int arch_get_system_nr_ranges(void)
>> -{
>> -	unsigned int nr_ranges = 2 + crashk_cma_cnt; /* for exclusion of crashkernel region */
>> -	phys_addr_t start, end;
>> -	u64 i;
>> -
>> -	for_each_mem_range(i, &start, &end)
>> -		nr_ranges++;
>> -
>> -	return nr_ranges;
>> -}
>> -
>> -int arch_crash_populate_cmem(struct crash_mem *cmem)
>> -{
>> -	phys_addr_t start, end;
>> -	u64 i;
>> -
>> -	for_each_mem_range(i, &start, &end) {
>> -		cmem->ranges[cmem->nr_ranges].start = start;
>> -		cmem->ranges[cmem->nr_ranges].end = end - 1;
>> -		cmem->nr_ranges++;
>> -	}
>> -
>> -	return 0;
>> -}
>> -#endif
>> -
>>  /*
>>   * Tries to add the initrd and DTB to the image. If it is not possible to find
>>   * valid locations, this function will undo changes to the image and return non
>> diff --git a/arch/loongarch/kernel/machine_kexec_file.c b/arch/loongarch/kernel/machine_kexec_file.c
>> index 0fe60907b97f..bef459287683 100644
>> --- a/arch/loongarch/kernel/machine_kexec_file.c
>> +++ b/arch/loongarch/kernel/machine_kexec_file.c
>> @@ -13,7 +13,6 @@
>>  #include <linux/ioport.h>
>>  #include <linux/kernel.h>
>>  #include <linux/kexec.h>
>> -#include <linux/memblock.h>
>>  #include <linux/slab.h>
>>  #include <linux/string.h>
>>  #include <linux/types.h>
>> @@ -56,32 +55,6 @@ static void cmdline_add_initrd(struct kimage *image, unsigned long *cmdline_tmpl
>>  }
>>  
>>  #ifdef CONFIG_CRASH_DUMP
>> -unsigned int arch_get_system_nr_ranges(void)
>> -{
>> -	int nr_ranges = 2; /* for exclusion of crashkernel region */
>> -	phys_addr_t start, end;
>> -	uint64_t i;
>> -
>> -	for_each_mem_range(i, &start, &end)
>> -		nr_ranges++;
>> -
>> -	return nr_ranges;
>> -}
>> -
>> -int arch_crash_populate_cmem(struct crash_mem *cmem)
>> -{
>> -	phys_addr_t start, end;
>> -	uint64_t i;
>> -
>> -	for_each_mem_range(i, &start, &end) {
>> -		cmem->ranges[cmem->nr_ranges].start = start;
>> -		cmem->ranges[cmem->nr_ranges].end = end - 1;
>> -		cmem->nr_ranges++;
>> -	}
>> -
>> -	return 0;
>> -}
>> -
>>  /*
>>   * Add the "mem=size@start" command line parameter to command line, indicating the
>>   * memory region the new kernel can use to boot into.
>> diff --git a/arch/riscv/kernel/machine_kexec_file.c b/arch/riscv/kernel/machine_kexec_file.c
>> index dad7f02365d3..fdc6695e8588 100644
>> --- a/arch/riscv/kernel/machine_kexec_file.c
>> +++ b/arch/riscv/kernel/machine_kexec_file.c
>> @@ -37,32 +37,6 @@ int arch_kimage_file_post_load_cleanup(struct kimage *image)
>>  }
>>  
>>  #ifdef CONFIG_CRASH_DUMP
>> -unsigned int arch_get_system_nr_ranges(void)
>> -{
>> -	unsigned int nr_ranges = 2 + crashk_cma_cnt; /* For exclusion of crashkernel region */
>> -	phys_addr_t start, end;
>> -	u64 i;
>> -
>> -	for_each_mem_range(i, &start, &end)
>> -		nr_ranges++;
>> -
>> -	return nr_ranges;
>> -}
>> -
>> -int arch_crash_populate_cmem(struct crash_mem *cmem)
>> -{
>> -	phys_addr_t start, end;
>> -	u64 i;
>> -
>> -	for_each_mem_range(i, &start, &end) {
>> -		cmem->ranges[cmem->nr_ranges].start = start;
>> -		cmem->ranges[cmem->nr_ranges].end = end - 1;
>> -		cmem->nr_ranges++;
>> -	}
>> -
>> -	return 0;
>> -}
>> -
>>  static char *setup_kdump_cmdline(struct kimage *image, char *cmdline,
>>  				 unsigned long cmdline_len)
>>  {
>> diff --git a/kernel/crash_core.c b/kernel/crash_core.c
>> index d0bd2d0cf899..faa0f22dbb41 100644
>> --- a/kernel/crash_core.c
>> +++ b/kernel/crash_core.c
>> @@ -281,8 +281,35 @@ static struct crash_mem *alloc_cmem(unsigned int nr_ranges)
>>  	return cmem;
>>  }
>>  
>> +#ifdef CONFIG_ARCH_KEEP_MEMBLOCK
>> +unsigned int __weak arch_get_system_nr_ranges(void)
>> +{
>> +	unsigned int nr_ranges = 2 + crashk_cma_cnt; /* crashk_res + crashk_low_res, +CMA splits */
>> +	phys_addr_t start, end;
>> +	u64 i;
>> +
>> +	for_each_mem_range(i, &start, &end)
>> +		nr_ranges++;
>> +	return nr_ranges;
>> +}
>> +
>> +int __weak arch_crash_populate_cmem(struct crash_mem *cmem)
>> +{
>> +	phys_addr_t start, end;
>> +	u64 i;
>> +
>> +	for_each_mem_range(i, &start, &end) {
>> +		cmem->ranges[cmem->nr_ranges].start = start;
>> +		cmem->ranges[cmem->nr_ranges].end = end - 1;
>> +		cmem->nr_ranges++;
>> +	}
>> +	return 0;
>> +}
>> +#else
>>  unsigned int __weak arch_get_system_nr_ranges(void) { return 0; }
>>  int __weak arch_crash_populate_cmem(struct crash_mem *cmem) { return -1; }
>> +#endif
>> +
>>  int __weak arch_crash_exclude_ranges(struct crash_mem *cmem) { return 0; }
>>  
>>  int __weak arch_crash_exclude_mem_range(struct crash_mem **mem,
> 


