Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BBEA606A325
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 19:28:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QIUvT54K;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Pe4VLbgG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cRTOA67JXfXqZ817EZAccqNjPIZ2sSSB/mzfTvYUA9o=; b=QIUvT54KjxqV6g
	kkeVpjxsDklKleBKWpwyno5nZVPXXnoaNcp7rVUbLclmqe2dhite9Z8rhzTiy+qBd9qtmvxFGtKaJ
	xa/VVk7WZ6VlRIUhIW5Gd6PXdiebHpWFADMMH5DhuRGT4xJyf+Cd2pL6dijflhPBwvpZywqjp/lqq
	ECEQ3HHwGNrj8I4wmt6DDkW5z8wNGxnU2pW9K+OveTmjyppEWCVUcpqPWk96A0wFXixrej/9d2ycM
	z47pHHEWUlS4mdfTQqlIqcj7U9dVfS+FAkBUAeCZSYIVGXP/KaSRBnqhhyABJF24tt7/iVyxiA8UA
	pawitVBq97xAYy/J11CQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc6Hh-00000001oAj-0eiC;
	Fri, 11 Dec 2026 19:28:01 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc6He-00000001oAG-0k6r
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 19:28:00 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 3111D15A1;
	Fri, 11 Dec 2026 11:27:54 -0800 (PST)
Received: from [10.2.212.23] (e121345-lin.cambridge.arm.com [10.2.212.23])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 196B13F9AB;
	Fri, 11 Dec 2026 11:27:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797017276; bh=dBDbWGySWxVnFvMDsfnlDkOMR6hJ+RCe5DsEVJDs0VY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Pe4VLbgGGbKHuntro1K4qWtZPvNdxwz2iNBXmz2HHnoZ81rn9Y1W+ed8jm2kgkCQR
	 EnxmJIU5pwN0EjzR3NgfJdA1whnxFUXWfvQzONwwtdOKABEpPxp6tgcqm4ENO5N58m
	 7ZuruC2i1byFTfPAFKhvedMRXBwhjd8Ycoi9vICw=
Message-ID: <d7f271af-be7b-4925-8249-304aa9497637@arm.com>
Date: Fri, 11 Dec 2026 19:27:51 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/3] iommu: sva: allow SVA without PASID
To: Arnd Bergmann <arnd@arndb.de>, Sven Schnelle <svens@linux.ibm.com>,
 Marc Zyngier <maz@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
 Sudeep Holla <sudeep.holla@kernel.org>, Ard Biesheuvel <ardb@kernel.org>,
 linux-kernel@vger.kernel.org, iommu@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Hendrik Brueckner <brueckner@linux.ibm.com>,
 Ulrich Weigand <Ulrich.Weigand@de.ibm.com>, linux-s390@vger.kernel.org
References: <20261210144240.351272-1-svens@linux.ibm.com>
 <20261210144240.351272-2-svens@linux.ibm.com>
 <ee186ca5-4523-40cd-ae9c-a3e414e7562e@arm.com>
 <b4bbf75a-15d4-461f-a1f5-e78717d85b29@app.fastmail.com>
 <a875f435-ceed-47de-bfde-499e890e829f@arm.com>
 <a794f755-c7cf-4da6-868a-b1bf13a36449@app.fastmail.com>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <a794f755-c7cf-4da6-868a-b1bf13a36449@app.fastmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_112758_306396_2F6A6B19 
X-CRM114-Status: GOOD (  46.33  )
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/12/2026 1:53 pm, Arnd Bergmann wrote:
> On Thu, Dec 10, 2026, at 18:24, Robin Murphy wrote:
>> On 2026-12-10 4:02 pm, Arnd Bergmann wrote:
>>> On Thu, Dec 10, 2026, at 16:21, Robin Murphy wrote:
>>>>> Create a new iommu_sva_bind_device_no_iommu() interface that lets device
>>>>> drivers install an iommu_mm object in an mm for such devices.
>>>>
>>>> Why? The first paragraph has just gone to pains to explain that whatever
>>>> this is neither needs nor can even use a PASID, so why on Earth do we
>>>> now need to do all this hackery to set up fake SVA just to allocate a
>>>> fake PASID to then not use?
>>>
>>> The idea is that st64bv0 can only safely be enabled in a process that
>>> has a valid PASID, because the same process can in theory use another
>>> device over PCIe that does use the SMMU PASID feature.
>>
>> But why? Sure SVA (currently) depends on PASIDs, and it is logical that
>> using ST64BV0 in conjunction with real SVA devices wants ACCDATA_EL1 to
>> hold the one true PASID for the process, but what exactly is "unsafe"
>> about using ST64BV0 in a process with _no_ SVA attachment, with
>> ACCDATA_EL1 just set to 0, or maybe the regular ASID or whatever?
> 
> It's not necessarily unsafe, but it requires the architecture code to
> know about it when enabling st64bv0 for a process.
> 
> There is a risk in enabling st64bv0 without a valid PASID if a
> combination of things happen:
> 
>   - One driver provides user access to an MMIO area for use with
>     st64bv0 without a PASID
>   - A second driver provides access to another MMIO area on st64bv0/DMWr
>     capable hardware that requires a PASID but the driver does not
>     allocate a PASID or enable SVA.
>   - A malicious userspace process manages to get access to both devices
>   - The contents of the ACCDATA_EL1 are interpreted by the IOMMU
>     as valid and allow the device to access physical memory somewhere
> 
> You can argue that this would be a bug in the device driver, in the
> device, or in the iommu implementation.
> 
> The way I implemented it should at least avoid that specific attack
> vector even when those bugs exist, by ensuring that any device that
> accepts st64bv0 transactions can only go back to the address space
> of the process it was called from.

Which is why I suggested defaulting ACCDATA to 0 would be a pretty good 
first choice (to be fair I probably shouldn't have brought the ASID 
thing up at all). PASID 0 is conveniently already considered invalid by 
the SVA layer and never used (due to common architecture limitations 
that are unlikely to disappear). The way we configure any real Arm SMMU, 
if a device sends a transaction with PASID 0 it would always be aborted 
without ever getting anywhere near a translation process.

But in general it's also pretty hard to reconcile "driver does not 
allocate a PASID" with "[PASID is] interpreted by the IOMMU as valid" - 
you would need an extra step where the driver which exposes a 
(completely unusable) PASID-dependent command interface for which it has 
neither allocated a PASID nor arranged appropriate configuration of 
ACCDATA, has _also_ actually allocated and enabled a valid PASID on the 
same device for yet another non-SVA (or at least more-privileged 
process) context B, whose value is lucky enough to match the ACCDATA of 
process A. That's more than a "bug" in my eyes - it would seem to need 
conscious effort to design a driver usage model so implausibly bad to 
even have scope for such security weaknesses.

Also beware that non-global PASIDs for non-SVA (or even just 
non-ENQCMD/ST64BV0, e.g. [1]) usage are another thing of interest, so 
whatever might be mitigated by reserving global PASIDs today might not 
last long anyway.

>>>> The code appears to imply quite the opposite of that, since it
>>>> apparently allocates the fake PASID from a range many orders of
>>>> magnitude larger than the largest real PASID could be (in PCIe at
>>>> least), and that's before we even consider that devices may not even
>>>> support that much. Thus if anything it appears to have the maximum
>>>> possible likelihood of _not_ being usable by "any other device".
>>>>
>>>> Yes I'm being pedantic, but things this non-obvious really warrant being
>>>> explained properly.
>>>
>>> The allocation should normally get a small number that would work
>>> for any type of IOMMU (or none). Unless I intentionally pick
>>> the IOMMU_NO_PASID case, any limit would be artificial, though
>>> maybe limiting it to a 20 bit number would make sense since that
>>> is the largest that any PCI device can do.
>>
>> Sure, but "should normally" is still a long way from an unequivocal
>> "can" - all it takes is for someone to tweak the IDA internals if it's
>> found that some other kind of allocation pattern works even better ;)
> 
> This is a problem we already have if there are multiple PASID capable
> devices that can be mapped into the same process but support a different
> number of PASIDs. If the first one gets a PASID that is out of range
> of the second one, iommu_sva_bind_device() fails with -EOVERFLOW.
> 
> I also realized that a malicious user may be able to deplete
> the available PASIDs by creating a lot of processes and have
> each one go through iommu_sva_bind_device().

Sure, I'm not suggesting SVA doesn't already have issues, just pointing 
out that the implication that this fake-SVA scheme could somehow be 
immune to them clearly cannot be true.

>> I'll also point out that "SVA without PASID" is an actual use-case of
>> interest for IOMMUs (i.e. just attaching an SVA domain as the whole
>> device's regular iommu_domain), so in general we don't really want to
>> conflate that with a different "not-SVA without IOMMU" notion either.
> 
> Makes sense, though "SVA without PASID" is also barely "SVA" depending
> on your definition if that is independent of CONFIG_IOMMU_SVA.

It would still very much be CONFIG_IOMMU_SVA, with all of the same fault 
handling machinery etc., the only difference is that at the IOMMU driver 
level we'd be installing the process pagetable directly as the IOMMU 
context for that device, rather than via a PASID table, which at the API 
level looks like regular iommu_attach_device(sva_domain), as opposed to 
iommu_attach_device_pasid() which is all that iommu_sva_bind_device() 
can do right now.

> Any suggestions for what you would call a device that uses st64bv0
> to access a process address space without an IOMMU and needs the
> instruction to be enabled? I can try to come up with a different
> interface for enabling that, but it seems that the naming is the
> hardest part here.

Yeah, I'm rarely great at naming either, especially at this time on a 
Friday... but it seems fairly clear that if we have known interest in 
SVA-without-ENQCMD/ST64BV0, and now also ENQCMD/ST64BV0-without-SVA (or 
indeed actual PASIDs), then the first step is probably making those two 
things a bit more orthogonal. And I guess a catchy name for "the ability 
for userspace to use the ENQCMD/ST64BV0 instruction at all as a 60-byte 
store", as distinct from "the need for programming 
IA32_PASID/ACCDATA_EL1 to virtualise a real PASID".

Cheers,
Robin.

[1] 
https://lore.kernel.org/all/20260520150743.727106-1-joonwonkang@google.com/ 
- I'm sure the topic has come up a couple of times before that as well, 
but I don't feel like digging through archives.


