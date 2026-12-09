Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB0A3606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 16:13:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DMODnygA;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Yshy33ik
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Qp302++oaMPKvg4g4PiSHx20GDXy9EwM9kwWpxO07Vo=; b=DMODnygAEfXNDw
	ofVTUckpTMj8rGURX+YKVMnOaGCcVq3KaLQPSkEGgVLtSK1rBE/ZwuYV6YWmG42O6HKS21jWr5Ymc
	2lEzmw66L3IRytCKBgTjqSiWjdx7K54Icxv8g7bf2To/FfEYMuoos/BD2kM2yE+8Hs9ca6TsVxwcX
	vddoxvmAvjyXxNcV9bwNlkwnNkEOBNgSp7IHWCxvxw1f/IyGUwc0BoxehnkGPuRtFJ09zc8vQO/Xi
	hl3eDcLTq39gxO0O0pzyZNK9OZ+rjNAb+Uf8cE1xmNzA3V5ktlhC1g6J5SzEsinkKsaRx/zzZT62D
	5l05iLvzsNLtPXzcPa6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKHt-0000000Cb0V-4AZ5;
	Wed, 09 Dec 2026 16:13:01 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKHp-0000000CazP-0eKw
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 16:12:59 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B27D2143D;
	Wed,  9 Dec 2026 08:12:52 -0800 (PST)
Received: from [10.57.33.5] (unknown [10.57.33.5])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 102A43F7B4;
	Wed,  9 Dec 2026 08:12:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796832775; bh=TyvjfsTqpJn+qPLir/HZBiJ2mHRieY7QM7LMlmUVa7w=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Yshy33ikWnT7TZPab7brZKVpM0IJVtFVHQSsADPMjs1c43tDNiLpfFpdheLhnVgc9
	 mHHePo6uzbHlDZJP5qm+75v9yLC+4Yy0WnDYwURGBi41Z093NegjQC8f/tTM6e/PP/
	 H86sZ8LZxDq9pvNE6hfgAu7MAX7TArF1CKQpFvzY=
Message-ID: <190cfcf8-7f53-4e2f-96e7-0ab07d2e4d47@arm.com>
Date: Wed, 9 Dec 2026 16:12:47 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 11/11] KVM: arm64: CCA: Add Realm stage-2 MMU
 operations
To: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>, WeiLin.Chang@arm.com
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev,
 Suzuki K Poulose <suzuki.poulose@arm.com>,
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
 Vishal Annapurve <vannapurve@google.com>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Kohei Enju <enju.kohei@fujitsu.com>, abhishek.gupta@oss.qualcomm.com,
 Venkata Rao Kakani <venkata.kakani@oss.qualcomm.com>
References: <20261204115725.45272-1-steven.price@arm.com>
 <20261204115725.45272-12-steven.price@arm.com>
 <20261207115251.00007d88@oss.qualcomm.com>
From: Steven Price <steven.price@arm.com>
Content-Language: en-GB
In-Reply-To: <20261207115251.00007d88@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_081258_056563_65E5D81C 
X-CRM114-Status: GOOD (  16.34  )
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 07/12/2026 19:52, Jonathan Cameron wrote:
> On Fri,  4 Dec 2026 11:57:18 +0000
> Steven Price <steven.price@arm.com> wrote:
> 
>> From: Suzuki K Poulose <suzuki.poulose@arm.com>
>>
>> Register the Realm stage-2 MMU operations now that the RMM mapping
>> and unmapping helpers are available. Route unmapping through the
>> RMM, and use the Realm-specific fault handler for Realm memory faults.
>>
>> The RMM handles TLB invalidation when stage-2 mappings change, so
>> the host has no separate TLB flush to perform. Realm stage-2 does
>> not support access flags, including for shared IPAs.
>>
>> Realm teardown destroys non-root RTTs through RMI, so the Realm
>> stage-2 destruction callback frees only the root RTT pages.
>>
>> Signed-off-by: Suzuki K Poulose <suzuki.poulose@arm.com>
>> Signed-off-by: Steven Price <steven.price@arm.com>
>>
> Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
> 
> 
> Anyhow, I'd been meaning to find time to look at this set for a while
> but am glad to say it looks to be in a pretty good state.

Thanks for the review - you've made some good points in terms of style.

> Hopefully others agree and next cycle we can all move on to the next one
> patch set.
> 
> I checked with my colleagues earlier who confirmed we've been testing several
> versions of this series. Hopefully they should confirm with an appropriate
> tested-by tag. You can take this as an informal 'looks good' to us in
> the meantime!

Great - always good to know that the series is getting some testing.

Thanks,
Steve


