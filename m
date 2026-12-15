Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FE68606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 07:16:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LHwzU7Mb;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=q7iKQ8EK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RDeu8u6l2J9hjVq50Z//zAc4UlyGeQG0J3evVvi5IsA=; b=LHwzU7Mb4WNwer
	lxcCr/PX8GJwC60mJH9ytc8pO3gN7+YdI4hHKIaD7mxK9hd3oqiq71lzkM7tzUwCL947skNOffEiH
	/QC9XylS28xO8JtAA/6jJcYqGm+7fl73RuQtK+NkObqGO9ezUVHZqnLjh+P95lqBCA6H5AO/DZomq
	kJqT3pRIbtJUzIjG+vUnF+JVI2sicCgxWzWn9Gk7T1uee7Z1qA20LUaHi/QvBWpjlh7aKeSOTQXVy
	/4XtYd4WXvzIjzQqDP2I5yrL+PBPOk1xIcR+jC+EOoeBdMhcYOCR4+/GmCdoQtS3RC9tqvOzk6EIb
	ssikvVEDwGWZJy86XDQQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdMlW-00000009mDG-42xx;
	Tue, 15 Dec 2026 07:16:02 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdMlT-00000009mCr-3KGK
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 07:16:01 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1D64D1477;
	Mon, 14 Dec 2026 23:15:56 -0800 (PST)
Received: from [10.164.19.72] (unknown [10.164.19.72])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id B6CDB3F632;
	Mon, 14 Dec 2026 23:15:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797318958; bh=f+AtORqQyWmbkw7fSNjcpj76KXbyIIcvKcxeZtBdseo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=q7iKQ8EKx+4CXuEwRfZanoYBAN5Zi1Pb8pCkkwx/uhBS9dWS+jh6aCI3HyZH4pP70
	 wkC02bB0st5vXp3dqM71Z/+RRtqBUFLrc0ryWCjkFBDkAbGu5p998HDTDlC7MljlM/
	 Mp5OtqUbm47P9e7AH3a2VV9NI8AvpA2ODePFCy8A=
Message-ID: <abe9f8c1-b0e5-4736-bbc3-b9af644cfa09@arm.com>
Date: Tue, 15 Dec 2026 12:45:51 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 02/14] mm/userfaultfd: flush pending reclaim batch
 before filling private shmem PTEs
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Ryan Roberts <ryan.roberts@arm.com>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Nick Piggin <npiggin@gmail.com>,
 Peter Zijlstra <peterz@infradead.org>, "Liam R. Howlett"
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Lorenzo Stoakes <ljs@kernel.org>, Linu Cherian <linu.cherian@arm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mm@kvack.org, stable@vger.kernel.org
References: <20261214164156.176202-1-ryan.roberts@arm.com>
 <20261214164156.176202-3-ryan.roberts@arm.com>
 <ec77db77-4f99-4565-9008-4ea7e1ad8a38@kernel.org>
 <64cfe338-9699-4900-9e12-99840fed2f5d@arm.com>
 <b1933fef-20ff-45da-bd64-469b4d8e8220@kernel.org>
From: Dev Jain <dev.jain@arm.com>
Content-Language: en-US
In-Reply-To: <b1933fef-20ff-45da-bd64-469b4d8e8220@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_231559_914618_54DE4C05 
X-CRM114-Status: GOOD (  19.82  )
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
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 15/12/26 1:21 am, David Hildenbrand (Arm) wrote:
> On 12/14/26 18:25, Ryan Roberts wrote:
>> On 14/12/2026 16:50, David Hildenbrand (Arm) wrote:
>>> On 12/14/26 17:41, Ryan Roberts wrote:
>>>> Reclaim can clear a read-only PTE mapping that maps a shmem folio and
>>>> release the PTL while the TLB flush is still pending. For a MAP_PRIVATE
>>>> mapping, UFFDIO_COPY can fill that empty PTE with an anonymous page
>>>> containing data supplied by userspace. UFFDIO_ZEROPAGE can install the
>>>> zero page. Neither operation needs the old shmem folio's lock, so either
>>>> can complete before reclaim flushes the old translation.
>>>>
>>>> On x86 and arm64, a thread can therefore read the old shmem data even
>>>> after the ioctl has returned and another thread sees the new contents.
>>>> On arm64, installing the replacement PTE before the old translation has
>>>> been invalidated can also violate break-before-make requirements.
>>>>
>>>> CPU 0 (reclaim)          CPU 1 (UFFD handler)     CPU 2 (reader)
>>>> =======================  =======================  ======================
>>>>                                                   Cache VA -> A (RO).
>>>> Clear the PTE for A.
>>>> Batch the TLB flush.
>>>> Drop the PTL.
>>>>                          UFFDIO_COPY takes PTL.
>>>>                          Find the PTE empty.
>>>>                          Install VA -> B.
>>>>                          Drop PTL and return.
>>>>                                                   Load VA through the
>>>>                                                   cached mapping to A.
>>>
>>> I think I argued somewhere already why we don't really care about it, and why i
>>> skipped this (and more similar things, like during UFFDIO_MOVE). In short:
>>> that's not how UFFD is used. UFFD users either zap or never fault in in the
>>> first place.
>>>
>>> Otherwise your UFFDIO_COPY / MOVE / ZEROPAGE will just fail unpredictably.
>>>
>>> So I don't think we have to worry about this in the context of this series.
>>
>> Hmm, I think you're saying that if user space does dumb stuff with the API, and
>> end up losing coherence, when we don't care? Dev has a reproducer that shows the
>> user definitely can do this.
>>
>> I guess on x86 the user is only hurting themself, but on arm64, this also
> 
> Ah, yes, that's what I meant. "nobody cares" but in fact "arm64 cares for
> different reasons" :)
> 
>> violates BBM requirement, so left unfixed, a rogue user could theoretically
>> force amalgamation in the TLB, which would be a security escape.
>>
>> I can look into fixing it only for arm64 if that's preferred?
> 
> I guess we can fix this here for all. I was just confused for a second why we
> should care ...
> 
> Would it really hurt if we just unconditionally flush_tlb_batched_pending() and
> get rid of mfill_sync_tlb?

It *should* hurt these uffd operations :) for other places using flush_tlb_batched_pending()
like madvise etc, they do it for one pgtable length. Currently the uffd paths operate
on only 1 PTE under the PTL, we should (irrespective of this series) batch this path up,
and then we can have similarity with other paths ...


> 


