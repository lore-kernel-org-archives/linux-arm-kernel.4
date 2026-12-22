Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B47CA606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 10:54:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CY18kt2W;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=M3C6Kudb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=q1yuqYZlbX2UIvTgK1jkajDn/Kl4jUVfdRQi+PueoaI=; b=CY18kt2Wwv85iY
	WidJcbjG00Chgqd9amlGL89mWa5GpUqZNT9Sk8r2ObeWdT+BUodV907FqBpx4F++4a5iTUjGMzEnZ
	yxoHNeTf5FR61otxZ1jEbCN0iOXxWNoo0Nc5+QWhnFXTX7j6Qo+8JdDZN2AS+nG9JDZh81G32kdU5
	Cgg67LrLolLp64Qk1Ot0NhDOgXncKzUDre30QILlSk67ofYCAbNJcedF5t0T7Cg730wKG3bzLWWra
	WhQRrd94ISQZTjwo1UE6JV27yzxjRLVRza1SsasYdqMahne/wSIVFjIB+PWjHdHFkAz8G/728cZ2q
	uoN4MVn0+PD6uT84q4CA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxVK-0000000ARky-0eS4;
	Tue, 22 Dec 2026 10:54:02 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxVH-0000000ARkY-14ku
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 10:54:00 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 80AF7152B;
	Tue, 22 Dec 2026 02:53:53 -0800 (PST)
Received: from [10.57.33.133] (unknown [10.57.33.133])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 507793F628;
	Tue, 22 Dec 2026 02:53:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797936836; bh=PvYkfdWrOFWuoR32FL7+01YNFQirySokW7dFtBJoCw8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=M3C6KudbN7AFjs+1qHhA7QP3B9xRJ/xNptCZeh9pzdnOF1965pgUlw06ucHGc4amP
	 FLHrWpItrFqoddCAi2KWjc8c1VyuSc95Uc0ilbbwP5P8uvCMcRRQAKM0OJT0vrbDyQ
	 8aqeTzMMjwvOCh2S1GuCkdoW274zjOn8FUhou0sk=
Message-ID: <921fd4ef-4241-4fb3-965f-0ef70bac35e5@arm.com>
Date: Tue, 22 Dec 2026 10:53:48 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v12 09/37] x86/mm: Clear memory after successful
 decryption transitions
Content-Language: en-GB
To: "Reshetova, Elena" <elena.reshetova@intel.com>,
 Jason Gunthorpe <jgg@nvidia.com>, Alexey Kardashevskiy <aik@amd.com>
Cc: "Hansen, Dave" <dave.hansen@intel.com>, Borislav Petkov <bp@alien8.de>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 Catalin Marinas <catalin.marinas@arm.com>,
 "linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Joerg Roedel <joro@8bytes.org>, Marc Zyngier <maz@kernel.org>,
 Marek Szyprowski <m.szyprowski@samsung.com>,
 Robin Murphy <robin.murphy@arm.com>, Steven Price <steven.price@arm.com>,
 Sumit Semwal <sumit.semwal@linaro.org>, Will Deacon <will@kernel.org>,
 "T.J. Mercier" <tjmercier@google.com>,
 Madhavan Srinivasan <maddy@linux.ibm.com>, Heiko Carstens
 <hca@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, Kiryl Shutsemau <kas@kernel.org>,
 "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Haiyang Zhang <haiyangz@microsoft.com>,
 Wei Liu <wei.liu@kernel.org>, "Cui, Dexuan" <decui@microsoft.com>,
 Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 Vasily Gorbik <gor@linux.ibm.com>, "x86@kernel.org" <x86@kernel.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "iommu@lists.linux.dev" <iommu@lists.linux.dev>,
 "linaro-mm-sig@lists.linaro.org" <linaro-mm-sig@lists.linaro.org>,
 "linux-arm-kernel@lists.infradead.org"
 <linux-arm-kernel@lists.infradead.org>,
 "linux-media@vger.kernel.org" <linux-media@vger.kernel.org>,
 "linux-mm@kvack.org" <linux-mm@kvack.org>,
 "kvmarm@lists.linux.dev" <kvmarm@lists.linux.dev>,
 "patches@lists.linux.dev" <patches@lists.linux.dev>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-10-aneesh.kumar@kernel.org>
 <20261216071955.GBayI7m4XXa4-E-SsL@fat_crate.local>
 <yq5aecbhk4hk.fsf@kernel.org>
 <20261217024238.GDayNMHjH8Um-igPVF@fat_crate.local>
 <785450e3-7cd0-4ed2-99d6-85abb82d4b9f@intel.com>
 <bb45d726-52d9-47c9-ac91-9083bd88bdfe@amd.com>
 <20261221151744.GD130723@nvidia.com>
 <IA0PR11MB83027546D22CB22D699D4710E758A@IA0PR11MB8302.namprd11.prod.outlook.com>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <IA0PR11MB83027546D22CB22D699D4710E758A@IA0PR11MB8302.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_025359_380206_F1134A7D 
X-CRM114-Status: GOOD (  16.59  )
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
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 22/12/2026 06:15, Reshetova, Elena wrote:
>   
>> On Mon, Dec 21, 2026 at 05:27:28PM +1100, Alexey Kardashevskiy wrote:
>>> I'd add that there are two distinct cases for zeroing 1) hiding
>>> secrets or 2) getting guaranteed zeroed memory. And 2) did not
>>> really work but everyone knows to not trust __GFP_ZERO so we have
>>> memset(0) right after conversions all over the place.
>>
>> What? That's not true at all. GFP_ZERO works in the kernel.
>>
>> When we have an proper allocator API For shared memory places will use
>> it with GFP_ZERO and it better return 0'd memory back. We can hide any
>> arch optimizations here about how many zeroings are required inside
>> the allocation. For now we should zero during allocation and zero
>> after set_memory_decrypted in common code. Does TDX require zeroing
>> after set_memory_encrypted too? Or is it safe to read from that kind
>> of memory?
> 
> On conversions from shared to private, TDX Module will zero the memory
> during TDH.MEM.PAGE.AUG so that guest always gets a zero page when
> it accepts it. So zeroying it not needed in this case.

For reference, on CCA, when a page is converted back from Shared to
Private, it is not guaranteed that the contents are zero. RMM spec
calls it "UNKNOWN". It is certainly scrubbed, but not necessarily
zero. So, a guest would need to do memset()

Suzuki


> 
> Best Regards,
> Elena.
> 


