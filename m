Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F199606A327
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 19:22:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=azE4mTQx;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ih4VrA3a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=unKpcsKN9VeBImK5nVIemuoZCHDkWmLFmuJDK50BYag=; b=azE4mTQxxy0RCq
	ZKEaJ8JuN2oK4b3Hv1GWMLliABoc+Vse0Wqsh6qXaoLJ95pjQzN6Zo9QA1Q2RVpbbiaR38Tls+KpI
	f1Dyvdh2AzFoTDFXIDSLxMRKOou59DTdjEDEdSqku+6hxxa+bgSq9py2Ikmz4Qfcw0HX4qq4MBO6/
	BsOeiJI/AFVfMI3Qh1gB02y1e9e6id+qCF0R+VTdZpN2bM7oAXeGQRfoZuCREzbsbyIfz/GrZWOX7
	WgmKYVHwc5lYBY+NbjDj2gVbNesu7rjmqYZAKt+vYTy8uMYEifwLRCXW1y08ongMVrd3+Jhe1mGyk
	lisbh1JFNOgmF/2v1n3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTQv-00000009CIH-2G2T;
	Tue, 01 Dec 2026 19:22:34 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTQs-00000009CH3-1x5k
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 19:22:32 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 9F0A9152B;
	Tue,  1 Dec 2026 11:22:25 -0800 (PST)
Received: from [10.57.72.26] (unknown [10.57.72.26])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 903033F632;
	Tue,  1 Dec 2026 11:22:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796152948; bh=B4nLUA46Ef6hCzpezfyLmR6CmE2Ye1NFKEcy3OPb7Z8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=ih4VrA3aybswWYboqZyAtRRvjv0SbVAeXfIQBF+TB8HQW2tJV7fRrcb9c8G6cx7Bn
	 AKGs/PEOE9/Z+Nc7MbMRpMS7PgzfKBx61w2f6hXDHEhnIE/RXEhtQcIrAQd8yFbsTX
	 iwlCOXV44YhEur63BDqbMIq49wHQq5DE2/BdM7uI=
Message-ID: <93bb1c7b-d7ee-473b-b258-963e7514d8f6@arm.com>
Date: Tue, 1 Dec 2026 19:22:17 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] arm64: csum: Fix carry loss in ip_fast_csum()
To: Catalin Marinas <catalin.marinas@arm.com>, jai.menon@datadoghq.com
Cc: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 linux-arm-kernel@lists.infradead.org
References: <20261130-arm64-ip-fast-csum-carry-v1-1-009f6a39adad@datadoghq.com>
 <aw7voDqXAXD-PMpA@arm.com>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <aw7voDqXAXD-PMpA@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_112230_679692_61668A6E 
X-CRM114-Status: GOOD (  29.49  )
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-01 4:02 pm, Catalin Marinas wrote:
> On Mon, Nov 30, 2026 at 03:32:57PM +0000, Jai Menon via B4 Relay wrote:
>> From: Jai Menon <jai.menon@datadoghq.com>
>>
>> ip_fast_csum() accumulates the trailing 32-bit header words without
>> end-around carry. Overflow of the 64-bit accumulator produces
>> incorrect IPv4 header checksums on TX and false checksum failures on RX.
> 
> Thanks for this. The bug is real and we should fix it, but it's probably
> not urgent for -rc.

I mean, it's been like this for over 10 years now...

Also: good grief, how the heck has it been _over 10 years_ since I wrote
this!? :O

> I think it's really hard to hit in practice based on
> my analysis with an LLM: it needs the high 32 bits of the first 16-byte
> sum to be all ones, which for an unfragmented header means e.g. a source
> address ending in .191.255 (DF) or .255.255 (no DF), together with one
> specific IP ID. Linux recently started sending DF packets with ID 0,
> which never triggers it for a unicast source.
> 
> When it does hit, it's a packet drop, not some permanent communication
> failure.
> 
>> All five arm64 checksum KUnit tests passed with GCC 15.2 and Clang 22.
>> Reference checks covered all valid IPv4 header lengths, all byte
>> alignments modulo 16, and both byte orders.
> 
> Could we have (as a separate patch) a KUnit test that exercises this
> carry loss? Just to show its status before and after this patch.

Agreed - we have tests, so if this does realistically matter, the tests
should be testing for it.
  
>> diff --git a/arch/arm64/include/asm/checksum.h b/arch/arm64/include/asm/checksum.h
>> index dc52b7336..d32969b16 100644
>> --- a/arch/arm64/include/asm/checksum.h
>> +++ b/arch/arm64/include/asm/checksum.h
>> @@ -23,18 +23,25 @@ static inline __sum16 csum_fold(__wsum csum)
>>   static inline __sum16 ip_fast_csum(const void *iph, unsigned int ihl)
>>   {
>>   	__uint128_t tmp;
>> -	u64 sum;
>> +	u64 sum, tail;
>>   	int n = ihl; /* we want it signed */
>>   
>>   	tmp = *(const __uint128_t *)iph;
>> -	iph += 16;
>> +	tail = *(const u32 *)(iph + 16);
>> +	iph += 20;
>>   	n -= 4;
>> -	tmp += ((tmp >> 64) | (tmp << 64));
>> -	sum = tmp >> 64;
>> -	do {
>> -		sum += *(const u32 *)iph;
>> +	while (--n > 0) {
>> +		tail += *(const u32 *)iph;
>>   		iph += 4;
>> -	} while (--n > 0);
>> +	}
>> +
>> +	/* Feed the pair's carry into the tail addition, then fold its carry. */
>> +	asm("adds\t%0, %1, %2\n\t"
>> +	    "adcs\t%0, %0, %3\n\t"
>> +	    "adc\t%0, %0, xzr"
>> +	    : "=&r" (sum)
>> +	    : "r" ((u64)tmp), "r" ((u64)(tmp >> 64)), "r" (tail)
>> +	    : "cc");
>>   
>>   	sum += ((sum >> 32) | (sum << 32));
>>   	return csum_fold((__force __wsum)(sum >> 32));
> 
> I'm not keen on inline asm if we can avoid it. I think we can use
> __builtin_add_overflow() or something like accumulate() in
> arch/arm64/lib/csum.c.

Yeah, once we get into the loop we can only ever overflow by a single
bit, so it seems easy enough to accumulate as we go:

diff --git a/arch/arm64/include/asm/checksum.h b/arch/arm64/include/asm/checksum.h
index dc52b733675d..9698baadaf3e 100644
--- a/arch/arm64/include/asm/checksum.h
+++ b/arch/arm64/include/asm/checksum.h
@@ -32,7 +32,8 @@ static inline __sum16 ip_fast_csum(const void *iph, unsigned int ihl)
  	tmp += ((tmp >> 64) | (tmp << 64));
  	sum = tmp >> 64;
  	do {
-		sum += *(const u32 *)iph;
+		tmp = sum + *(const u32 *)iph;
+		sum = tmp + (tmp < sum);
  		iph += 4;
  	} while (--n > 0);
  

Trying to convince compilers to pipeline the carry flag _through_ the
loop seems like a lost cause (I don't think GCC even knows ADCS), but
this just turns the ADD into ADDS/CINC which seems painless enough.
__builtin_add_overflow() also works with the same result, but this one
was easier to write, so I'd argue it must be easier to read too :)

Thanks,
Robin.

