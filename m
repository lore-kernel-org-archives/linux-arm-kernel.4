Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DA45606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 15:34:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XD1ahjH1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=DQDFux78;
	dkim=pass (2048-bit key) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=j8AMaC7U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2aSgOy7W8TbMb0StW7pQbeCT7Aruuh3sx7aNg6Dmq3k=; b=XD1ahjH1GICNipgdN2GaaKqtCt
	8LHW+l8SkrTf+TO6A9Tz53YAHwMbeuoowuBe4C53Gn1LWNLgCNh98Lr6KEf4SOqV9Qj/PxfwGvsmm
	8G6sj4bq6xhLVybUM66hxoz9WuvZtNSXp5P9babgjlaDBV+vihyAVJ0V5CQaBTbJUUw9UmJ1L88ov
	37IGSudVWSc52s7C/eTRX9pvKi9ZXVfEYblHnbIyKT96xMTozoIM7zoBCmZyS4+O2ZupTnHXbOzvQ
	3B0wP9qzhvWbFnoJT8D5gNgpxK/bJHQcBkm4pveooHJEoAoFecCsoXKIL/7x13PWi0TyAshRy3F2c
	O6WOhfFA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVIL-00000000lya-479P;
	Fri, 04 Dec 2026 15:33:57 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVHG-00000000ldm-1M3E
	for linux-arm-kernel@bombadil.infradead.org;
	Fri, 04 Dec 2026 15:33:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=2aSgOy7W8TbMb0StW7pQbeCT7Aruuh3sx7aNg6Dmq3k=; b=DQDFux78GfJH46ebQLR2QDPeuG
	hHrDUI7A7fWbN97jes4m1tk36IRMQAJVAML/tVOC2kRBKrjN/3c2vdn0WB4xTc+s8063g7GjBGf8d
	wGPoNojwJOqTcQyXyO+PtagUr9gWoqaJxsfgW/eLC+E1TeC/5ZCwLwye+ZSIcNyq6+0rBwhI1js+U
	BWz7i6zf10FC8Uy077eW1dVI7v/VZCQ8WG3I/rJYu3AKO13nJyDEAcyIKP/VAehcboMH70x7iCgbr
	drkYhd5bJgQmp41sp3N/80XhJQfEFkvUXrZWuEFedctnjJzuVgxOB2OtMCDXiJnrzPHQk7v5plmXE
	4MoANMwg==;
Received: from esa8.hc1455-7.c3s2.iphmx.com ([139.138.61.253])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVHC-0000000EX4g-1E4T
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 15:32:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1796398374; x=1827934374;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=JWgXC7v1jE897XlWF5dq9+lXq+Td95C82Qc8j8esiDQ=;
  b=j8AMaC7ULkq5Se/DgQSbh83Jhf82xqPwQPwbM+ji0RPjV7EGubrS3W/z
   /DNPi3uVB4/iej4y8pusizo4TqBzT3dAcRb+j3UuEcQotHqifEw2GzX50
   gmzAFCpAYmbPccJekIZ9H5n5NgVv8l9NQsVC82jp+tx0dlm8Aok5inRx8
   c4g0EqrNLD3D11R0QB/s3M7y0JbvYc7ZX4tCU8hwW/77XwLwBKA3TKA8q
   IRremBAe1Ir2IfMaAndcC22rNFDPbvleu2p1gH2y8hYHjDQf5pd2pcadc
   Ldq39l0IR/USTroP2+FX0aLMLMDKV1cd3rCtNaXu0L2TKORGbrar01Ex8
   Q==;
X-CSE-ConnectionGUID: 5EwI5iJ5R9eUUGoiei/+ug==
X-CSE-MsgGUID: ZyAmSeo3S1GGgQteVLl4Yg==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="252239220"
X-IronPort-AV: E=Sophos;i="6.29,78,1794841200"; 
   d="scan'208";a="252239220"
Received: from gmgwnl01.global.fujitsu.com (HELO mgmgwnl01.global.fujitsu.com) ([52.143.17.124])
  by esa8.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 00:32:49 +0900
Received: from az2nlsmgm4.fujitsu.com (unknown [10.150.26.204])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mgmgwnl01.global.fujitsu.com (Postfix) with ESMTPS id D016B5539
	for <linux-arm-kernel@lists.infradead.org>; Fri,  4 Dec 2026 15:32:40 +0000 (UTC)
Received: from az2nlsmom4.fujitsu.com (unknown [10.150.26.201])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2nlsmgm4.fujitsu.com (Postfix) with ESMTPS id 84786100597D
	for <linux-arm-kernel@lists.infradead.org>; Fri,  4 Dec 2026 15:32:40 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.9.23.61])
	by az2nlsmom4.fujitsu.com (Postfix) with SMTP id 9866C201F3AC;
	Fri,  4 Dec 2026 15:32:31 +0000 (UTC)
Date: Sat, 5 Dec 2026 00:32:23 +0900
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
Message-ID: <axLa231LNq3xPN1Z@FCCLS0092175.localdomain>
References: <20261204115725.45272-1-steven.price@arm.com>
 <20261204115725.45272-11-steven.price@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261204115725.45272-11-steven.price@arm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_153246_689618_BC5394B9 
X-CRM114-Status: GOOD (  20.66  )
X-Spam-Score: -2.5 (--)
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
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/04 11:57, Steven Price wrote:
> At runtime, if the realm guest accesses an IPA without a stage-2
> mapping, then KVM fixes up the stage-2 mapping for the backing memory.
> 
> For memory in the lower (protected) region of IPA, verify that the
> corresponding guest_memfd page is private before delegating to the RMM.
> The RMM then maps the delegated page into the Realm.
> 
> For memory in the upper (shared) IPA region, map the backing page as
> non-secure memory. Check that a guest_memfd page is shared when the
> fault uses guest_memfd; ordinary userspace-backed memslots can only be
> mapped at unprotected IPAs and follow the normal user memory fault path.
> 
> If the fault IPA and guest_memfd attributes disagree then exit to
> userspace with KVM_EXIT_MEMORY_FAULT so the VMM can perform the required
> conversion. If a shared IPA has no memslot, KVM follows the existing
> MMIO or abort-injection path. The latter can result in injecting a SEA
> to the guest.
> 
> Realm faults may need to create RTTs, including when updating a
> mapping after a permission fault. Take the write side of mmu_lock
> and top up the MMU cache for these faults. Do not pre-fault Realm
> memory.

Hello Steve,

Not a review comment, but just a question for clarification.

My understanding is that this series and the following ones aim to
provide basic CCA/KVM functionality, leaving out optional features for
the initial upstream support.

I've been looking into supporting pre-faulting for CCA/KVM in the
future, and I'm not aware of any architectural blockers.

Are you aware of any potential blockers or limitations that might
prevent us from supporting pre-faulting in the future, or is it simply
being left out for now as an *optional* feature, as I assume?

Thanks,
Kohei

