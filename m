Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D23B606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 13:52:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CbNQq7B5;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=PqhyHvD3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QX72XCMlz3KIUvdaiCAy3PUsTAc64Ze3lOtEA9XNxfk=; b=CbNQq7B5y8anIp
	d+FrkMRsmodMGnwq3Raaj9Kj9NhoZWOkBmaM4ZnIIvKPxf0/SDxdOPeQi9OKM0tY3tKpb0CEirntd
	qJ2wwpvD4s6g/ilCFk3lQrjK8XczIwR+hc1Zyybltzp0uC3dmknK1wrJTrqAAEEkuAxJgC4YYCi8o
	oszG/rC+nOfvyY6FGwfJDtwniVAYMlbqWg2AR88QLLQeV1+wpeRoRxTlfKU0bIw/lHvPrDZH2zA3i
	l6fTtS8CArvVvsj0x1o97hOBiD3m73Hu4jgYt0l9YIFD5KUPJJU/4g4syKYSlbcxTdIimqR6He93l
	9bqXEnAUBwMsVcAFCx7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6TV-00000007kKS-2SBG;
	Mon, 14 Dec 2026 13:52:21 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6TS-00000007kIh-2C3B
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 13:52:19 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E3A441476;
	Mon, 14 Dec 2026 05:52:14 -0800 (PST)
Received: from [10.57.34.193] (unknown [10.57.34.193])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 5D7183F632;
	Mon, 14 Dec 2026 05:52:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797256337; bh=mJZvhNr15kNj17cBYCTw0UL1SS08Pa7Ac321lZ2Ht/E=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=PqhyHvD3vcmiJ8DaXdCjtj+yJd8oPmCyBw1Fyqw84PVHoRoYP1uD6dj0pBEOY27fZ
	 CXNwY9v6t9MGyldzfdkZgvch9d2DmwKHcq7XhG1kApTS7VaFSqeF0cLh+KfepiOji0
	 WZt+A5ceAy06sYZRP09NybYL9Fb0wJn2tLwUrNFI=
Message-ID: <021eb1ea-12cd-4f55-8706-dad231bd58a0@arm.com>
Date: Mon, 14 Dec 2026 13:52:07 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 11/11] KVM: arm64: CCA: Add Realm stage-2 MMU
 operations
To: Fuad Tabba <fuad.tabba@linux.dev>,
 Suzuki K Poulose <suzuki.poulose@arm.com>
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
 <20261210110722.31693-12-steven.price@arm.com>
 <20261214085807.3421539-1-fuad.tabba@linux.dev>
From: Steven Price <steven.price@arm.com>
Content-Language: en-GB
In-Reply-To: <20261214085807.3421539-1-fuad.tabba@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_055218_610773_CCB1AF60 
X-CRM114-Status: UNSURE (   9.15  )
X-CRM114-Notice: Please train this message.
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

On 14/12/2026 08:58, Fuad Tabba wrote:
> Hi Steven, Suzuki,
> 
> On Thu, 10 Dec 2026 11:07:21 +0000, Steven Price <steven.price@arm.com> wrote:
> [...]
>> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> [...]
>> @@ -2753,6 +2786,10 @@ int kvm_handle_guest_abort(struct kvm_vcpu *vcpu)
>>  	VM_BUG_ON(ipa >= kvm_phys_size(mmu));
>>
>>  	if (esr_fsc_is_access_flag_fault(esr)) {
>> +		if (WARN_ON_ONCE(kvm_vm_is_realm(kvm))) {
>> +			ret = -EINVAL;
>> +			goto out_unlock;
>> +		}
>>  		handle_access_fault(vcpu, fault_ipa);
>>  		ret = 1;
>>  		goto out_unlock;
> 
> Could you check kvm_vm_is_protected(kvm) here instead? Protected guests
> in pKVM don't take stage-2 access-flag faults either, and
> pkvm_pgtable_stage2_mkyoung() only warns while kvm_handle_guest_abort()
> still returns 1.

Ack. I wasn't entirely sure whether pKVM could in theory handle
access-flag faults. But I'm happy to change it.

Thanks,
Steve


