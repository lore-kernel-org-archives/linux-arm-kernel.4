Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCA40606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 09:41:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bb628ZYu;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=GsE8DJw3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=z8hnaG9oguuacFaZmnGE0h3bOBUIg6HaIRVtIgx7lGg=; b=bb628ZYunBdCOj
	YYvnXqVd6oDlyyFGixCOsMkArsPMVslqPvT5yHO10laDRk//1mIGF/OdU9KYl/7l+19IZUq7JEBzK
	6TekHyWxiYMRbagh64lY8ymO7mHcwe2ramQ0FvKdyLTK8W7gfoPAFa6zVNTdS+1mpW7HA/mSnAPdp
	KlUMJ/wO1C8nCO0Aq6aLiNldgUdlsxmVnZ9F6JbOcHAkJnsvce6or5pnSkoEKDx+z/rrXtNR4VpIT
	vinTeN4F6Dcy7jATINOt0Sd9jdW5iNYDg3vwmwcJvscEBFfiJUhE9edth8I9eJy4UL3cSLrTZBhfk
	9x1LIBjPOLxp834u4yuw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2Yn-00000006zv2-2pFW;
	Mon, 14 Dec 2026 09:41:33 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2Yk-00000006zrt-0cyn
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 09:41:32 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 40EB1143D;
	Mon, 14 Dec 2026 01:41:26 -0800 (PST)
Received: from [10.57.35.112] (unknown [10.57.35.112])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 3A9433F632;
	Mon, 14 Dec 2026 01:41:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797241288; bh=JHW/qelRhMLQV0UI2HKl9lYFexmhqg7bulaxH2XsN/0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=GsE8DJw39tjbEZolPjJUBzlTpZZzw+Q28Cg/uB7ucer0eMYq/Bh3te36DPuEkwB/m
	 DaodedM/k5I0Yd/K1PQUsloKskNXqSFi0FIlfHS0Yl6EOeMsMmNH4poSl9C7eVTByo
	 YIcWmj+DE2lD5wQEdbZhfQ3CmLch3Lkl7G47LWbk=
Message-ID: <e3d3b053-9136-43e6-b89b-eb6b4a27af2d@arm.com>
Date: Mon, 14 Dec 2026 09:41:23 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 10/11] KVM: arm64: CCA: Support runtime faulting of
 memory
Content-Language: en-GB
To: Fuad Tabba <fuad.tabba@linux.dev>, Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-coco@lists.linux.dev, Catalin Marinas <catalin.marinas@arm.com>,
 Marc Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>,
 Oliver Upton <oliver.upton@linux.dev>, James Morse <james.morse@arm.com>,
 Zenghui Yu <yuzenghui@huawei.com>, Joey Gouly <joey.gouly@arm.com>,
 Alexandru Elisei <alexandru.elisei@arm.com>,
 Christoffer Dall <christoffer.dall@arm.com>, Fuad Tabba <tabba@google.com>,
 Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>,
 Gavin Shan <gshan@redhat.com>, Shanker Donthineni <sdonthineni@nvidia.com>,
 Alper Gun <alpergun@google.com>, "Aneesh Kumar K . V"
 <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>,
 Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Kohei Enju <enju.kohei@fujitsu.com>,
 Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
References: <20261210110722.31693-1-steven.price@arm.com>
 <20261210110722.31693-11-steven.price@arm.com>
 <20261214083757.3352502-1-fuad.tabba@linux.dev>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <20261214083757.3352502-1-fuad.tabba@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_014130_319625_1A9F71F9 
X-CRM114-Status: GOOD (  10.68  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Fuad

On 14/12/2026 08:37, Fuad Tabba wrote:
> Hi Steven,
> 
> On Thu, 10 Dec 2026 11:07:20 +0000, Steven Price <steven.price@arm.com> wrote:
> [...]
>> diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
> [...]
>> +static int realm_map_unprotected(struct kvm *kvm,
>> +				 unsigned long ipa,
>> +				 kvm_pfn_t pfn,
>> +				 unsigned long size,
>> +				 enum kvm_pgtable_prot prot,
>> +				 struct kvm_mmu_memory_cache *memcache,
>> +				 phys_addr_t *mapped_top)
> [...]
>> +	if (prot & KVM_PGTABLE_PROT_R)
>> +		flags |= FIELD_PREP(RMI_RTT_UNPROT_MAP_FLAGS_S2AP_MASK, RMI_S2AP_DIRECT_READ);
>> +	if (prot & KVM_PGTABLE_PROT_W)
>> +		flags |= FIELD_PREP(RMI_RTT_UNPROT_MAP_FLAGS_S2AP_MASK, RMI_S2AP_DIRECT_WRITE);
> 
> RMI_S2AP_DIRECT_READ is BIT(1) and RMI_S2AP_DIRECT_WRITE is BIT(0) in
> include/linux/arm-smccc-rmi.h, while in S2AP direct encoding 0b01 is
> read-only and 0b10 is write-only. When prot has KVM_PGTABLE_PROT_R
> without KVM_PGTABLE_PROT_W (for example on empty_zero_page or a
> PROT_READ VMA in a writable memslot), realm_map_unprotected() would map
> that memory write-only. Swap those definitions in arm-smccc-rmi.h.

The flags is an input parameter for the RMM. The RMM builds the 
attributes for the S2 PTE from the flags KVM passes. i.e., flags
is not directly embedded in the PTE.

FWIW: This is how tf-RMM deals with it in build_unprot_map_attrs() in
runtime/rmi/rtt_map.c:


                 /* Upper s2ap bits in the flags field are SBZ. */
                 if ((s2ap & ~defined) != 0UL) {
                         return RMI_ERROR_INPUT;
                 }
                 if ((s2ap & MASK(RMI_S2AP_DIRECT_READ)) != 0UL) {
                         attrs |= INPLACE(S2TTE_PERM_R, 1UL);
                 }
                 if ((s2ap & MASK(RMI_S2AP_DIRECT_WRITE)) != 0UL) {
                         attrs |= INPLACE(S2TTE_PERM_W, 1UL);
                 }

Cheers
Suzuki


> 
> Cheers,
> /fuad
> 


