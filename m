Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90667606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 15:28:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XraSVeEI;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=AR5teQ5I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yeT5DmrRBHnHzcMUirJzyfnMFSqTb+CUNh9SMK18a/4=; b=XraSVeEIwsjGgr
	i6hUt3X92lVG+6mZLE9Jp4A1g/aRtyM32toa6bCZuojCAAn3hEjD30aL5QCH+MHAF8p1UNVikoBCF
	tDtE17MQ2XqvNvEJDSDoXy6bOloEDxZW1/iQEATOpOcxMqkirM4wdqRz4DHWensI65rmdP0ccVFhU
	Mc48EpXWRA0Nmi1B1RiFJ+TLwDZJ6Y/c3jme0hRLWC5ThUptRQtvtX1T3PmgSCFIjYsnRhtXF4kWJ
	1bN6eSVbczqpuQE3pmrU5pOY4aTnImPrJRhrKaqnU2+Z5q4gaRqnL3B3vEoKtwb0phOhIL9z/jUFo
	g4H8hU3WMGjgWDiTtasw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJaM-0000000CR84-0JJ3;
	Wed, 09 Dec 2026 15:28:02 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJaJ-0000000CR7E-1N7G
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 15:28:00 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 02DE2143D;
	Wed,  9 Dec 2026 07:27:55 -0800 (PST)
Received: from [10.57.33.5] (unknown [10.57.33.5])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 064AB3F632;
	Wed,  9 Dec 2026 07:27:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796830077; bh=ZpZ7sqt1tQRzdr5FkzL2p0fJKkA+sju1xZIaL+JGSjA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=AR5teQ5IoMfGpj0XuuXobqFcDhOhFiPOMZI7tTlWD38a7wBBiRDxs8KQzz+ydK8j3
	 P6ULzUfi18IbVxyAuBGEqHEr3f2zA5k+Qpu2C9U1C8Nm6Pnh6yssnYjI9s/hvTnhyc
	 /xh7DOQn9ZGWUXKGKkTZH9gl9Ct1CyBTROIf9fU0=
Message-ID: <bcec7c73-cd16-460a-96ec-240c3165f3af@arm.com>
Date: Wed, 9 Dec 2026 15:27:50 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 06/11] KVM: arm64: CCA: Destroy RTTs
To: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev,
 Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>,
 Will Deacon <will@kernel.org>, James Morse <james.morse@arm.com>,
 Oliver Upton <oliver.upton@linux.dev>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu
 <yuzenghui@huawei.com>, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, Joey Gouly <joey.gouly@arm.com>,
 Alexandru Elisei <alexandru.elisei@arm.com>,
 Christoffer Dall <christoffer.dall@arm.com>, Fuad Tabba <tabba@google.com>,
 linux-coco@lists.linux.dev,
 Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>,
 Gavin Shan <gshan@redhat.com>, Shanker Donthineni <sdonthineni@nvidia.com>,
 Alper Gun <alpergun@google.com>, "Aneesh Kumar K . V"
 <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>,
 Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Kohei Enju <enju.kohei@fujitsu.com>
References: <20261204115725.45272-1-steven.price@arm.com>
 <20261204115725.45272-7-steven.price@arm.com>
 <20261207110358.00003dbf@oss.qualcomm.com>
From: Steven Price <steven.price@arm.com>
Content-Language: en-GB
In-Reply-To: <20261207110358.00003dbf@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_072759_556176_0B35F9B2 
X-CRM114-Status: GOOD (  33.17  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 07/12/2026 19:03, Jonathan Cameron wrote:
> On Fri,  4 Dec 2026 11:57:13 +0000
> Steven Price <steven.price@arm.com> wrote:
> 
>> The RMM owns the stage 2 page tables for a realm, and KVM must request
>> that the RMM creates/destroys entries as necessary. The physical pages
>> to store the page tables are delegated to the realm as required, and can
>> be undelegated when no longer used.
>>
>> Creating new RTTs is the easy part, destroying them is a little more
>> tricky. The result of realm_rtt_destroy() can be used to effectively
>> walk the tree and destroy the entries (undelegating pages that were
>> given to the realm).
>>
>> REALM_DESTROY requires no RECs, live mappings, or non-root RTTs. Unmap
>> the protected IPA half, then use REALM_TERMINATE to move the Realm to
>> ZOMBIE. Destroy non-root RTTs before destroying the RD. Unprotected
>> entries are not live and need no explicit unmap. Undelegate the root
>> RTTs only after the RD has gone away.
>>
>> Signed-off-by: Steven Price <steven.price@arm.com>
>>
> 
> One of the corner cases below took more reasoning out than I think
> it needs to.  Maybe for that unaligned last chunk an early exit
> would be better than iterating off the end and relying on the final
> call being a noop.
> 
> More than possible I'm missing something though!
> 
>> diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
>> index ee16f5364b9a..f176ea9184d7 100644
>> --- a/arch/arm64/kvm/rmi.c
>> +++ b/arch/arm64/kvm/rmi.c
> 
>> +
>>  static int realm_create_rtt_levels(struct realm *realm,
>>  				   unsigned long ipa,
>>  				   int level,
>> @@ -143,6 +167,125 @@ static int realm_create_rtt_levels(struct realm *realm,
>>  	return ret;
>>  }
>>  
>> +static int realm_destroy_rtt_level(struct realm *realm, int level,
>> +				   unsigned long start, unsigned long end)
>> +{
>> +	ssize_t map_size;
>> +	unsigned long addr, next_addr;
>> +
>> +	if (WARN_ON(level > KVM_PGTABLE_LAST_LEVEL))
>> +		return -EINVAL;
>> +
>> +	map_size = kvm_granule_size(level - 1);
>> +	if (WARN_ON(!IS_ALIGNED(start, map_size)))
>> +		return -EINVAL;
>> +
>> +	for (addr = start; addr < end; addr = next_addr) {
> 
> As previous up to you but you could do
> 
> 	for (unsigned long addr = start;

Ack.

>> +		phys_addr_t rtt_granule;
>> +		long ret;
>> +		unsigned long align_addr = ALIGN(addr, map_size);
>> +
>> +		next_addr = ALIGN(addr + 1, map_size);
>> +
>> +		if (next_addr > end || align_addr != addr) {
>> +			/*
>> +			 * The target range is smaller than what this level
>> +			 * covers, recurse deeper.
>> +			 */
>> +			ret = realm_destroy_rtt_level(realm,
>> +						      level + 1,
>> +						      addr,
>> +						      min(next_addr, end));
>> +			if (ret)
>> +				return ret;
>> +			continue;
> 
> I'm a little confused by this path. If next_addr > end is the reason we entered
> here we destroy the next level, then when we continue here we set
> addr = next_addr and there for come here again but this time addr is past end
> as well which seems odd. Maybe if this is that end (rather than the start of
> the loop where align_addr != addr applies) a break is appropriate?
> 
> I assume is functionally fine as is because that extra realm_destroy_rtt_level()
> call will just be a noop.

If next_addr > end then "continue" will process the 'for' iteration
expression (addr = next_addr) and then test (addr < end) which will be
false, so 'continue' is effectively the same as 'break'.

So there's no extra realm_destroy_rtt_level() call. But this is perhaps
not especially obvious - so I can put in an explicit:

	if (next_addr >= end)
		break;

>> +		}
>> +
>> +		ret = realm_rtt_destroy(realm, addr, level,
>> +					&rtt_granule, &next_addr);
>> +		if (ret < 0)
>> +			return ret;
>> +
>> +		switch (RMI_RESULT_STATUS(ret)) {
>> +		case RMI_SUCCESS:
>> +			free_rtt(rtt_granule);
>> +			break;
>> +		case RMI_ERROR_RTT:
>> +			if (next_addr > addr) {
>> +				/* Missing RTT, skip */
>> +				break;
>> +			}
>> +			/*
>> +			 * We destroy the RTT range for the full IPA
> 
> wrap to 80 chars.

Ack

>> +			 * space, after everything is unmapped. Also we
>> +			 * descend down only if we cannot destroy a
>> +			 * top level RTT. Thus RMM must be able to walk
>> +			 * to the requested level. e.g., a block mapping
>> +			 * exists at L1 or L2.
>> +			 */
>> +			if (WARN_ON(RMI_RESULT_DATA_LEVEL(ret) != level))
>> +				return -EBUSY;
>> +			if (WARN_ON(level == KVM_PGTABLE_LAST_LEVEL))
>> +				return -EBUSY;
>> +
>> +			/*
>> +			 * The table has active entries in it, recurse deeper
>> +			 * and destroy the RTTs.
>> +			 */
>> +			next_addr = ALIGN(addr + 1, map_size);
>> +			ret = realm_destroy_rtt_level(realm,
>> +						      level + 1,
>> +						      addr,
>> +						      next_addr);
> 
> wrap to 80 chars.

Ack

>> +			if (ret)
>> +				return ret;
>> +			/*
>> +			 * Now that the child RTTs are destroyed,
>> +			 * retry at this level.
>> +			 */
>> +			next_addr = addr;
>> +			break;
>> +		default:
>> +			WARN_ON(1);
>> +			return -ENXIO;
>> +		}
>> +	}
>> +
>> +	return 0;
>> +}
>> +
>> +static int realm_destroy_rtts(struct kvm *kvm)
>> +{
>> +	struct realm *realm = &kvm->arch.realm;
>> +	unsigned int ia_bits = realm->ia_bits;
>> +
>> +	lockdep_assert_held(&kvm->arch.config_lock);
>> +	if (WARN_ON_ONCE(!realm->stage2_unmapped))
>> +		return -EINVAL;
>> +
>> +	/* Root RTTs remain until after the RD has been destroyed. */
>> +	return realm_destroy_rtt_level(realm, realm->start_level + 1,
>> +				       0, 1UL << ia_bits);
> 
> You've used BIT() for this elsewhere. Why a bare shift for this one?

I think I must have missed it when switching over to BIT() a few
revisions ago - thanks for spotting.

Thanks,
Steve



