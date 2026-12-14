Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C892E606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 03:19:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eyBaHvdp;
	dkim=pass (2048-bit key) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=jUmGSG3n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TvCqPkqJ0CNdjACTHpGpKmcuAqDOtaE8xk/EX4Hvzgo=; b=eyBaHvdp27izoDNhiQIFAAP+5K
	pbApiOFYJxc1H8fLE1GvD/bdhPGTbfZBt0CF9vFuSAfIlxzugufww2dXmp1JNlt6Tk+A/+zaZdkN/
	7ICZc0h9ORr6oeVBqkvUmzhOS03PVqHm95ocxRGZI1nySS/lJV7/QyiA2BHYaZ7xmEVqjIlaDNSAd
	V7bnPsJC0ODwnUmN1jYgvSCOVJa1jajFyHPyFvsAl1jPM0VLGvQA9zwbVr/jvmXT7vf2S9Xi+o5Rn
	cv6/jlYrNvKYaY8mMoQv1tOPCQpMAYBYEsEeIVv8c8/8kFHKdCtZH32RX7oive3QjefHNaBnaZYl9
	n1/hkz+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcwb4-000000066nl-1Xch;
	Mon, 14 Dec 2026 03:19:30 +0000
Received: from esa10.hc1455-7.c3s2.iphmx.com ([139.138.36.225])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcwb1-000000066n7-0duW
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 03:19:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1797218367; x=1828754367;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=EfjCI/n4ZgnR93k+V6Rpf9ThMhRLg4SAVazfnfqh1iE=;
  b=jUmGSG3nHCHL2F5syxPM4DdQOpJBDkqvi1llfTkiODrFvpZ0C1WN/fKK
   1WkFYbX4dpdO/jren7Q2ZHUgEUuy/WQUBbbwmuEyJMNkvs5KvDLuQT1wr
   1xFQkhN+Mj8/sgD/nY10v31xNrhedBmwx27pcYhzHSasL04xMfbCksu25
   B64HIt74jEhGKdqNGVKLVfjiR8KwuZHuNHjxOFINNmAz2cgUpTRW6yn2M
   b3KS0kT+qQJO+ekZcLBdirhZh4bC4JMSZPhqXlppgNLlqpCLbp+mmGj5C
   wHMfqxxUnCv/xm4eLj8wQYg+QsmB/JyywkyfpaqsZu/b2tIQ+6xbrspfg
   w==;
X-CSE-ConnectionGUID: C0yULx1NTCeG6B9VjPKhdQ==
X-CSE-MsgGUID: o7DD6s6kT9Ow7hNXL8F9ag==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="251501684"
X-IronPort-AV: E=Sophos;i="6.29,98,1794841200"; 
   d="scan'208";a="251501684"
Received: from gmgwuk01.global.fujitsu.com ([172.187.114.235])
  by esa10.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 12:19:24 +0900
Received: from az2uksmgm4.o.css.fujitsu.com (unknown [10.151.22.201])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gmgwuk01.global.fujitsu.com (Postfix) with ESMTPS id 554331C1C70F
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 03:19:24 +0000 (UTC)
Received: from az2uksmom4.o.css.fujitsu.com (unknown [10.151.22.204])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2uksmgm4.o.css.fujitsu.com (Postfix) with ESMTPS id 173411400390
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 03:19:24 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.8.5.68])
	by az2uksmom4.o.css.fujitsu.com (Postfix) with SMTP id A9A5C40433D;
	Mon, 14 Dec 2026 03:19:16 +0000 (UTC)
Date: Mon, 14 Dec 2026 12:19:17 +0900
From: Kohei Enju <enju.kohei@fujitsu.com>
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev, 
	Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>, 
	James Morse <james.morse@arm.com>, Oliver Upton <oliver.upton@linux.dev>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, Joey Gouly <joey.gouly@arm.com>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Christoffer Dall <christoffer.dall@arm.com>, 
	Fuad Tabba <tabba@google.com>, linux-coco@lists.linux.dev, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, Gavin Shan <gshan@redhat.com>, 
	Shanker Donthineni <sdonthineni@nvidia.com>, Alper Gun <alpergun@google.com>, 
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>, 
	Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com, Lorenzo Pieralisi <lpieralisi@kernel.org>
Subject: Re: [PATCH v7 06/11] KVM: arm64: CCA: Destroy RTTs
Message-ID: <ax9J7bMhlX_y8Mn8@FCCLS0092175.localdomain>
References: <20261210110722.31693-1-steven.price@arm.com>
 <20261210110722.31693-7-steven.price@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261210110722.31693-7-steven.price@arm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_191927_694194_D37F02E6 
X-CRM114-Status: GOOD (  22.24  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Steve,

I have some questions on realm_destroy_rtt_level(). I'm still getting
familiar with this series, so apologies if I've misunderstood anything.

On 12/10 11:07, Steven Price wrote:
> [...]
> +static int realm_destroy_rtt_level(struct realm *realm, int level,
> +				   unsigned long start, unsigned long end)
> +{
> +	ssize_t map_size;
> +	unsigned long next_addr;
> +
> +	if (WARN_ON(level > KVM_PGTABLE_LAST_LEVEL))
> +		return -EINVAL;
> +
> +	map_size = kvm_granule_size(level - 1);
> +	if (WARN_ON(!IS_ALIGNED(start, map_size)))
> +		return -EINVAL;
> +
> +	for (unsigned long addr = start; addr < end; addr = next_addr) {
> +		phys_addr_t rtt_granule;
> +		long ret;
> +		unsigned long align_addr = ALIGN(addr, map_size);
> +
> +		next_addr = ALIGN(addr + 1, map_size);
> +
> +		if (next_addr > end || align_addr != addr) {

Can either of these conditions ever be true?

The initial call covers the entire IPA space, and both start and end are
aligned to kvm_granule_size(realm->start_level). Recursive calls also
cover an entire parent entry, and the top address returned by
RMI_RTT_DESTROY should preserve the required alignment.

Could we check that end is aligned as well as start on entry and drop
this partial-range handling?

> +			/*
> +			 * The target range is smaller than what this level
> +			 * covers, recurse deeper.
> +			 */
> +			ret = realm_destroy_rtt_level(realm, level + 1, addr,
> +						      min(next_addr, end));
> +			if (ret)
> +				return ret;
> +			if (next_addr >= end)
> +				break;
> +			continue;
> +		}
> +
> +		ret = realm_rtt_destroy(realm, addr, level,
> +					&rtt_granule, &next_addr);
> +		if (ret < 0)
> +			return ret;
> +
> +		switch (RMI_RESULT_STATUS(ret)) {
> +		case RMI_SUCCESS:
> +			free_rtt(rtt_granule);
> +			break;
> +		case RMI_ERROR_RTT:
> +			if (next_addr > addr) {
> +				/* Missing RTT, skip */
> +				break;
> +			}
> +			/*
> +			 * We destroy the RTT range for the full IPA space,
> +			 * after everything is unmapped. Also we descend down
> +			 * only if we cannot destroy a top level RTT. Thus RMM
> +			 * must be able to walk to the requested level. e.g., a
> +			 * block mapping exists at L1 or L2.
> +			 */
> +			if (WARN_ON(RMI_RESULT_DATA_LEVEL(ret) != level))
> +				return -EBUSY;

Can a shared block mapping still be present here?
kvm_realm_unmap_stage2_all() only unmaps private mappings.

Consider an L2 RTT with an RTTE_MAPPED_NS block entry followed by an
RTTE_TABLE pointing to an L3 RTT. The table entry keeps the L2 RTT live,
so we recurse to level 3. When we call RMI_RTT_DESTROY at the IPA of the
block, the walk finds a block rather than a table at L2.

As I read A5.6.8, RTTE_MAPPED_NS is a live RTTE even though it does
not keep the containing RTT live. I would therefore expect RMI_ERROR_RTT
with level 2 and top == addr, causing the WARN_ON() above.

Does it make sense to skip such shared block mappings here and continue
looking for child RTTs?

Thanks,
Kohei

> +			if (WARN_ON(level == KVM_PGTABLE_LAST_LEVEL))
> +				return -EBUSY;
> +
> +			/*
> +			 * The table has active entries in it, recurse deeper
> +			 * and destroy the RTTs.
> +			 */
> +			next_addr = ALIGN(addr + 1, map_size);
> +			ret = realm_destroy_rtt_level(realm, level + 1, addr,
> +						      next_addr);
> +			if (ret)
> +				return ret;
> +			/*
> +			 * Now that the child RTTs are destroyed, retry at this
> +			 * level.
> +			 */
> +			next_addr = addr;
> +			break;
> +		default:
> +			WARN_ON(1);
> +			return -ENXIO;
> +		}
> +	}
> +
> +	return 0;
> +}

