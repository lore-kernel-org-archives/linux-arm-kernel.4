Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 286AD606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 08:37:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ifQYDzsH;
	dkim=pass (2048-bit key) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=bTfqIDm5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=t/Y4T5YBUwNpbFJyPWBCLAHzlVsDNoHKkCF3kkj7xQ0=; b=ifQYDzsHRjdSLGhN9Ca8qLVAwi
	hrflbY41v7mOQnpABHEz5cfxTj3LQqkXO/Hiy32uc6sLP//7CdlRfYoilmqElf98nK86NKJggW7Ph
	cbzxwfFCZwBF7DgaD0DKPKBhmNlCT3gcgdBzdCfno6sYjsBsqwDqea9Vko/OsPJz+Au0fhdIhIVpM
	+R9JC3PuBqQc087oddaly2CGBk4SLN7G6Q6pJadRPizeYPVuZGDYsCVHypBj6F6DhoSiMjoik/gDq
	gil6y9bg/T7qsoWb4eRwwxBm7BinZjonwv5+oB3Dk5uVCQ+VQ82y0QOibpjeSkOGiPa/HMW5CMWsw
	YphlSiOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUEA-00000004wOb-1Fq5;
	Mon, 07 Dec 2026 08:37:42 +0000
Received: from esa3.hc1455-7.c3s2.iphmx.com ([207.54.90.49])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUE7-00000004wNs-1pX9
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 08:37:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1796632660; x=1828168660;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=BLJHLYGNxwp+S5P4gNONcClfhpRGuy7s1o7YTgjnvHg=;
  b=bTfqIDm5mfwp7uYZAR8p3N+2nPf3ZzVaqDYLkEEpkbEdczr9dFNFgk3h
   RDLOWBVEHJXDvRN5qKz8nTaBzeBJw/zHsoBWC1JW2y1LFAnx0sO56tmXZ
   9Soz7f8GmP452Lwbma5PFBpcDIuC7QHNH6pa6h3h45HQqlJiwROVS+vgj
   5h3m/m+gM1Nf4yH/i8nC+iKCCnbgN/sakgDeJoD8XEUahSVZd799hvmv+
   FNvi7JXV4UEv+3AkvPB4E85cfa1PhW3MlI1rp2Y1zjSs9liWgt9JPJfyN
   x1PwJnlyUJlNBaPKrXN4ZwRCoiZrCZluqg3Wphe1I6nx0dv9Yfh+aeQLX
   Q==;
X-CSE-ConnectionGUID: l4kJddJySfyLvfU4sdosNw==
X-CSE-MsgGUID: Wf4obllwRJ685TnW48ZBZg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="264413848"
X-IronPort-AV: E=Sophos;i="6.29,83,1794841200"; 
   d="scan'208";a="264413848"
Received: from gmgwnl01.global.fujitsu.com ([52.143.17.124])
  by esa3.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 17:37:36 +0900
Received: from az2nlsmgm2.o.css.fujitsu.com (unknown [10.150.26.202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gmgwnl01.global.fujitsu.com (Postfix) with ESMTPS id C1F0E1000366
	for <linux-arm-kernel@lists.infradead.org>; Mon,  7 Dec 2026 08:37:35 +0000 (UTC)
Received: from az2nlsmom1.o.css.fujitsu.com (unknown [10.150.26.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2nlsmgm2.o.css.fujitsu.com (Postfix) with ESMTPS id 78C251C002D2
	for <linux-arm-kernel@lists.infradead.org>; Mon,  7 Dec 2026 08:37:35 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.9.119.68])
	by az2nlsmom1.o.css.fujitsu.com (Postfix) with SMTP id 1A4E282B553;
	Mon,  7 Dec 2026 08:37:26 +0000 (UTC)
Date: Mon, 7 Dec 2026 17:37:24 +0900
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
Subject: Re: [PATCH v6 10/11] KVM: arm64: CCA: Support runtime faulting of
 memory
Message-ID: <axZqlVJi7peWdzhs@FCCLS0092175.localdomain>
References: <20261204115725.45272-1-steven.price@arm.com>
 <20261204115725.45272-11-steven.price@arm.com>
 <axLa231LNq3xPN1Z@FCCLS0092175.localdomain>
 <43120ed4-55de-459d-b860-7e57ac0c3fd5@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <43120ed4-55de-459d-b860-7e57ac0c3fd5@arm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_003739_987433_542C26B3 
X-CRM114-Status: GOOD (  34.35  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/04 16:27, Steven Price wrote:
> [...]
> >> Realm faults may need to create RTTs, including when updating a
> >> mapping after a permission fault. Take the write side of mmu_lock
> >> and top up the MMU cache for these faults. Do not pre-fault Realm
> >> memory.
> > 
> > Hello Steve,
> > 
> > Not a review comment, but just a question for clarification.
> > 
> > My understanding is that this series and the following ones aim to
> > provide basic CCA/KVM functionality, leaving out optional features for
> > the initial upstream support.
> > 
> > I've been looking into supporting pre-faulting for CCA/KVM in the
> > future, and I'm not aware of any architectural blockers.
> > 
> > Are you aware of any potential blockers or limitations that might
> > prevent us from supporting pre-faulting in the future, or is it simply
> > being left out for now as an *optional* feature, as I assume?
> 
> (I assume you mean stage-2 pre-faulting - i.e. populating the guest's
> IPA-to-PA translations with KVM_PRE_FAULT_MEMORY, pre-faulting the
> guest_memfd itself isn't specific to CCA.)

Yes, exactly. Sorry for the ambiguity.

> 
> There's nothing architectural preventing pre-faulting. The host is free
> to proactively map the protected memory into the guest before the first
> fault.

Thanks for the clarification.

> 
> My reasons for leaving it out now are:
> 
>  * It's obviously an "optional" feature - and I'm trying to focus on
> getting enough support to boot a guest before looking at more features.
> 
>  * As a feature it could hide bugs - faulting is the more complex path,
> so I've wanted to focus testing on that path rather than the pre-fault
> path which is naturally less racy.
> 
>  * It's a performance feature and I'm currently doing most of my testing
> on a model. So I've no way of meaningfully telling whether it's actually
> useful in reality. Although my suspicion is that it could turn out to be
> important.

I agree with all the reasons above.

> 
> Note that KVM_PRE_FAULT_MEMORY is a VCPU ioctl, but the RMI API executes
> it on the realm descriptor - so I'm not sure how much benefit there
> would be to running multiple in parallel.

Yes, pre-faulting itself might not provide much benefit. However, I
think we could batch realm_map_ipa() calls for contiguous IPA ranges
when implementing pre-faulting, which could improve performance. (Of
course I understand that this is obviously an *optional* feature.)

> 
> My assumption is that KVM_PRE_FAULT_MEMORY would be treated as a "first
> VCPU run" and would trigger the realm setup (kvm_activate_realm()), but
> that's certainly an area of uAPI that needs nailing down.

Yes, that's exactly my concern. Currently, Realm activation and the
first vCPU run are tightly coupled, leaving no opportunity to pre-fault
memory after activation but before the first vCPU run. I think we may
need to decouple them to support pre-faulting.

One possible approach would be to provide an explicit Realm activation
uAPI, allowing VMMs to perform pre-faulting before the first vCPU run.
This might offer more flexibility.

> 
> Let me know if you do come up with an implementation - hopefully it
> won't be too long before we move on past the basic functionality.

Sure, I'd like to continue exploring this feature.

Thanks for the clarification and detailed explanation!

Thanks,
Kohei

