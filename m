Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 107BD606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 06:41:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=M6l3cs9g;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j0G/ol7B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Y8ItjsHL4DMShyA8sHD6lby4wBnXWFz+K03I2fan3aU=; b=M6l3cs9gtD5X7l
	XPBukFFIVg7CskSgSTUrGdhiITPYD8jj5QNogBUUd/YnByToCBou+OcVh9qHT4muhTDe1GmV69bKS
	R4hDffrf9fPJq9WJvxjj9RM/a9Lkb68T9ciTmieL5pSUQ6Dm9C1LWnPWsXkG8G1JbMPlwdffSPsp0
	FPYM+oG8y6IriFOVo7jch4APKeR4fn9einoqtH05EM+0b8B9MzwDWTOqnxh+92FpiES2KAhWEvGpI
	f7/7dWvsDtOkH8wlIautUf7HBadmvz+s0c9yqjHJnMBJL8KVxGiRb2I0/5y6IDj7Kz5Pz53urUO63
	pDgyHZI3olCK01AhI6ew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaosd-00000008J6t-2rBI;
	Tue, 08 Dec 2026 06:40:51 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaosc-00000008J6j-1LdT;
	Tue, 08 Dec 2026 06:40:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9AE0A4161F;
	Tue,  8 Dec 2026 06:40:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CF621F0092B;
	Tue,  8 Dec 2026 06:40:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796712049;
	bh=Y8ItjsHL4DMShyA8sHD6lby4wBnXWFz+K03I2fan3aU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=j0G/ol7BPobwclH3/Lz5Z5KNI4bh7LyS1p6j/Js4vTFbNnbkFh9lG8ZwLdnRiB52x
	 mlC8c11fO8SkNZip+O8AT+WJn/n+xaEq0lglHFM3grn+V3SZ2VxZ06RWKZDZNqWt0F
	 slSoDkZE1kPY5NQONp3qMsQjTv2fziTmCnWSQDdBuDhT80KnekD8Sf5YqseznwEpVj
	 Zr4LDjrv0hvzFzODgzFFjbzvS1uQe0BRBj0IrKpWJ40Qa+mZQj1eY7KMyiAPoTt+ZE
	 /3V6esQlOgXBKH4b4BLDeumk7VbSGgix34xkLpUqzuZI10ESdpCKa2wtOSzZ8Kmjyh
	 I7pB8kchjKdKQ==
Message-ID: <eefbe298-44f4-4be9-a866-8ca61df206df@kernel.org>
Date: Tue, 8 Dec 2026 07:40:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC v2 46/54] s390: remove set_memory_rwnx()
To: Mike Rapoport <rppt@kernel.org>
Cc: Heiko Carstens <hca@linux.ibm.com>, linux-mm@kvack.org,
 =?UTF-8?Q?Adrian_Barna=C5=9B?= <abarnas@google.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Andrew Morton <akpm@linux-foundation.org>, Andy Lutomirski
 <luto@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
 Borislav Petkov <bp@alien8.de>, Brendan Jackman <brendan.jackman@linux.dev>,
 Catalin Marinas <catalin.marinas@arm.com>,
 Dave Hansen <dave.hansen@linux.intel.com>,
 David Hildenbrand <david@kernel.org>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 Huacai Chen <chenhuacai@kernel.org>, Ingo Molnar <mingo@kernel.org>,
 Kevin Brodsky <kevin.brodsky@arm.com>, "Liam R. Howlett"
 <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>, Michal Hocko <mhocko@suse.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>,
 Peter Zijlstra <peterz@infradead.org>, Russell King <linux@armlinux.org.uk>,
 Suren Baghdasaryan <surenb@google.com>, Thomas Gleixner <tglx@kernel.org>,
 Vasily Gorbik <gor@linux.ibm.com>, Vlastimil Babka <vbabka@kernel.org>,
 Will Deacon <will@kernel.org>, linux-arch@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
 linuxppc-dev@lists.ozlabs.org, loongarch@lists.linux.dev, x86@kernel.org
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
 <20261126-generic-set-memory-v0-1-v2-46-723f1e33c3d8@kernel.org>
 <20261203104925.77590A0b-hca@linux.ibm.com> <axF9BESVLl_aMnLm@kernel.org>
 <3c6ff1c3-817b-4417-acce-90a1b3231a89@kernel.org>
 <axasUJOknSdOWZfc@kernel.org>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <axasUJOknSdOWZfc@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Le 07/12/2026 à 13:53, Mike Rapoport a écrit :
> On Fri, Dec 04, 2026 at 10:40:58AM +0100, Christophe Leroy (CS GROUP) wrote:
>>
>>
>> Le 03/12/2026 à 15:30, Mike Rapoport a écrit :
>>> On Thu, Dec 03, 2026 at 11:49:25AM +0100, Heiko Carstens wrote:
>>>> On Thu, Nov 26, 2026 at 01:14:59PM +0200, Mike Rapoport (Microsoft) wrote:
>>>>> set_memory_rwnx() has no users since commit 33bd8d153c33 ("s390: Keep
>>>>> inittext section writable").
>>>>>
>>>>> Remove it.
>>>>>
>>>>> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
>>>>> ---
>>>>>    arch/s390/include/asm/set_memory.h | 1 -
>>>>>    1 file changed, 1 deletion(-)
>>>>
>>>> I'd rather keep it, since it would be useful for execmem_force_rw(), which
>>>> is doing set_memory_nx() + set_memory_rw(), which could be replaced with
>>>> set_memory_rwnx().
>>>>
>>>> set_memory*() calls are quite expensive on s390 (I guess that's true for all
>>>> architectures). Collapsing calls doesn't seem to be the worst idea.
>>>
>>> I agree that it makes sense. riscv also has set_memory_rwnx() and it can be
>>> added on x86 and maybe others as well.
>>>
>>> Since the rework is going to be slow, I can take it from here and post
>>> a more general patch that updates other architectures too.
>>
>> RISCV names it set_memory_rw_nx() not set_memory_rwnx().
> 
> True, but the essence is the same :)
> And I like RISCV name better.
>   
>>>> Something like the below maybe?
>>
>> Yes would be nice to just do like for set_memory_rox(), with a fallback in
>> include/linux/set_memory.h
> 
> I'm rather thinking that all architectures that support set_memory should
> have one-step set_memory_rox() and set_memory_rw_nx() and the stub in
> include/linux/set_memory.h will be empty.

For powerpc I'm fine adding set_memory_rw_nx() , it already has 
set_memory_rox() anyway. Make failure handling easier, avoiding partial 
changes.

Christophe


