Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EF5D606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 13:51:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IIHI2EcB;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Fw9x0LCq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gVXVjIoZTsikjzYbtgGubn9EVYrFZ8rrGBvFpYwL9fA=; b=IIHI2EcBicqEao
	iWThHG3SOZpUUVuwAJPzqMK8NXNreDW7ezkCCDo6yxQaPO1+YKqxWsiWGZkck57Eu6Iw962nQLyBP
	samS0PO2uVgdd2WO0IBP+S7rpmTFkr3P/0RmXieGnmSFuMzN4sPKEpLwSZxvtVlpDFqGsmg05/bPJ
	6O3V3kWUmduz4GnJ3W4h1Hw1P+Gs8X3B3hAB9iFfx+dVbsTmAwpNxiHsDMhYoRdmOUIaep912UXdJ
	b63PE+vaP2cO9CQfSu7yD0yFRpmWhHuz65ERDU3QG60ETkSVjZS0TtLWKHvIb5A/8KDLnYfp9RDp4
	QFEx7+5RsJY6sYvV+Lqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6Sd-00000007k5E-2HxU;
	Mon, 14 Dec 2026 13:51:27 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6Sa-00000007k4J-0nzd
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 13:51:25 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 332AB143D;
	Mon, 14 Dec 2026 05:51:18 -0800 (PST)
Received: from [10.57.34.193] (unknown [10.57.34.193])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 608563F632;
	Mon, 14 Dec 2026 05:51:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797256280; bh=kXu6UuvrpTCnO5jR5gkjxe+5ghvj4HBn2Wtkknqvzpw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Fw9x0LCqLRe6/J7jGvWZO1/uH9PI8waXpnIdTItS/jieml1ZrlG2zFJvgC0GNDkRi
	 ENy1MsZfcM2nizg7uh0R1QxiofsIzdoWUnv+rg7zOQGmX1gsi/7tKqKnD5eMidJn8z
	 C7chBue1wmwAj3HMEJAIs9PuZacBHR7dWjSWoRgc=
Message-ID: <381ee90f-1589-46aa-acc2-a7f09a719240@arm.com>
Date: Mon, 14 Dec 2026 13:51:14 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 06/11] KVM: arm64: CCA: Destroy RTTs
To: Suzuki K Poulose <suzuki.poulose@arm.com>,
 Kohei Enju <enju.kohei@fujitsu.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev,
 Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>,
 Will Deacon <will@kernel.org>, James Morse <james.morse@arm.com>,
 Oliver Upton <oliver.upton@linux.dev>, Zenghui Yu <yuzenghui@huawei.com>,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 Joey Gouly <joey.gouly@arm.com>, Alexandru Elisei
 <alexandru.elisei@arm.com>, Christoffer Dall <christoffer.dall@arm.com>,
 Fuad Tabba <tabba@google.com>, linux-coco@lists.linux.dev,
 Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>,
 Gavin Shan <gshan@redhat.com>, Shanker Donthineni <sdonthineni@nvidia.com>,
 Alper Gun <alpergun@google.com>, "Aneesh Kumar K . V"
 <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>,
 Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com,
 Lorenzo Pieralisi <lpieralisi@kernel.org>
References: <20261210110722.31693-1-steven.price@arm.com>
 <20261210110722.31693-7-steven.price@arm.com>
 <ax9J7bMhlX_y8Mn8@FCCLS0092175.localdomain>
 <cb07883e-3c8e-440c-b27d-3223b730bb01@arm.com>
From: Steven Price <steven.price@arm.com>
Content-Language: en-GB
In-Reply-To: <cb07883e-3c8e-440c-b27d-3223b730bb01@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_055124_746429_6BE4499A 
X-CRM114-Status: GOOD (  24.92  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 14/12/2026 09:26, Suzuki K Poulose wrote:
> On 14/12/2026 03:19, Kohei Enju wrote:
>> Hi Steve,
>>
>> I have some questions on realm_destroy_rtt_level(). I'm still getting
>> familiar with this series, so apologies if I've misunderstood anything.
>>
>> On 12/10 11:07, Steven Price wrote:
>>> [...]
>>> +static int realm_destroy_rtt_level(struct realm *realm, int level,
>>> +                   unsigned long start, unsigned long end)
>>> +{
>>> +    ssize_t map_size;
>>> +    unsigned long next_addr;
>>> +
>>> +    if (WARN_ON(level > KVM_PGTABLE_LAST_LEVEL))
>>> +        return -EINVAL;
>>> +
>>> +    map_size = kvm_granule_size(level - 1);
>>> +    if (WARN_ON(!IS_ALIGNED(start, map_size)))
>>> +        return -EINVAL;
>>> +
>>> +    for (unsigned long addr = start; addr < end; addr = next_addr) {
>>> +        phys_addr_t rtt_granule;
>>> +        long ret;
>>> +        unsigned long align_addr = ALIGN(addr, map_size);
>>> +
>>> +        next_addr = ALIGN(addr + 1, map_size);
>>> +
>>> +        if (next_addr > end || align_addr != addr) {
>>
>> Can either of these conditions ever be true?
>>
>> The initial call covers the entire IPA space, and both start and end are
>> aligned to kvm_granule_size(realm->start_level). Recursive calls also
>> cover an entire parent entry, and the top address returned by
>> RMI_RTT_DESTROY should preserve the required alignment.
>>
>> Could we check that end is aligned as well as start on entry and drop
>> this partial-range handling?
> 
> That is a good suggestion. I believe this was originally written
> for "unmapping" the shared mappings by destroying the RTTs ;-) and
> thus the checks.

As Suzuki says this was originally a much more generic function. Given
it's now exclusively for tearing down the whole address space we don't
need these checks and can simplify things. Thanks for the suggestion.

>>
>>> +            /*
>>> +             * The target range is smaller than what this level
>>> +             * covers, recurse deeper.
>>> +             */
>>> +            ret = realm_destroy_rtt_level(realm, level + 1, addr,
>>> +                              min(next_addr, end));
>>> +            if (ret)
>>> +                return ret;
>>> +            if (next_addr >= end)
>>> +                break;
>>> +            continue;
>>> +        }
>>> +
>>> +        ret = realm_rtt_destroy(realm, addr, level,
>>> +                    &rtt_granule, &next_addr);
>>> +        if (ret < 0)
>>> +            return ret;
>>> +
>>> +        switch (RMI_RESULT_STATUS(ret)) {
>>> +        case RMI_SUCCESS:
>>> +            free_rtt(rtt_granule);
>>> +            break;
>>> +        case RMI_ERROR_RTT:
>>> +            if (next_addr > addr) {
>>> +                /* Missing RTT, skip */
>>> +                break;
>>> +            }
>>> +            /*
>>> +             * We destroy the RTT range for the full IPA space,
>>> +             * after everything is unmapped. Also we descend down
>>> +             * only if we cannot destroy a top level RTT. Thus RMM
>>> +             * must be able to walk to the requested level. e.g., a
>>> +             * block mapping exists at L1 or L2.
>>> +             */
>>> +            if (WARN_ON(RMI_RESULT_DATA_LEVEL(ret) != level))
>>> +                return -EBUSY;
>>
>> Can a shared block mapping still be present here?
>> kvm_realm_unmap_stage2_all() only unmaps private mappings.
>>
>> Consider an L2 RTT with an RTTE_MAPPED_NS block entry followed by an
>> RTTE_TABLE pointing to an L3 RTT. The table entry keeps the L2 RTT live,
>> so we recurse to level 3. When we call RMI_RTT_DESTROY at the IPA of the
>> block, the walk finds a block rather than a table at L2.
>>
>> As I read A5.6.8, RTTE_MAPPED_NS is a live RTTE even though it does
>> not keep the containing RTT live. I would therefore expect RMI_ERROR_RTT
>> with level 2 and top == addr, causing the WARN_ON() above.
>>
>> Does it make sense to skip such shared block mappings here and continue
>> looking for child RTTs?
> 
> Good point. That is a valid scenario. But I think, ideally we should
> relax this in the RMM spec for RMI_RTT_DESTROY for "unprotected IPA"
> space, as there is no RTT to be destroyed *and* a MAPPED_NS RTTE doesn't
> contribute to the parent RTT liveness.
> 
> YPSLW in RMM-v2.0-beta4:
> 
> "An RTT is live if, for any of its entries, the RTTE state is any of the
> following:
> • RTTE_DATA
> • RTTE_NARCH_DEV
> • RTTE_TABLE
> • VSMMU
> "
> 
> That said, we should skip such entries, only for the "unprotected IPA"
> for now and retain the WARN_ON() for protected entries.

I'll update the code to skip shared blocks.

Thanks,
Steve


