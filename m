Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE8E9606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 01:39:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AwrRjfXt;
	dkim=pass (2048-bit key) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=ospK9iIb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=W49o+96P19EiYet+f2PwtfIz9e/qLPXcNQUSZk49qxg=; b=AwrRjfXtqtVp87jkshRvcvRkPj
	pTeJ0TsrjW24Jj/BU2Kiyhx5GI1opCjTD900j4C/qBPBUF+ktX4l08PeMuB/pCuhloq8pjhiFSsWa
	KzFCMX6TCQxJz+2bnuFcESAZ27G/L+YnFZj1MOXsT/Nk9TB3qlbyLOofsC2zi7KLFM8NBv4eR06BU
	omxBzu0aZGELzmOOCgoS30Rx8LcwXxfiWL6xFlIVXQEUf8Tw2ccWzfJPyTeaBEImbe4MEG0uTczs+
	a/CaoMwiJOm6Qwq+9lkFz5GwJqyq2+4jFVi3zEOUAOIoTwXyeDzcv856py8SM+9zkt22K9YVCGGVR
	gJ8ligyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcv2a-00000005xps-3IfF;
	Mon, 14 Dec 2026 01:39:49 +0000
Received: from esa3.hc1455-7.c3s2.iphmx.com ([207.54.90.49])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcv2X-00000005xpE-2Tz8
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 01:39:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1797212386; x=1828748386;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=mE7xz5cqYltyIo2cCsD3jsXakRsSopNBkP/Di3sDGIU=;
  b=ospK9iIbLak/HbDDUb3E2/aofQev09uRJvSFtngGbjUhOB2jiYHG2Yn1
   w1wFSw/+Lyf6A+JgYsTAXcvOtj2MG3hKPSQrj4zMIZNDJC9bS8dUJzEn0
   ahgpFT/wkq+mneMakLdu6c5idwJPqGgHv8diqZNmHeogNKIjgIf7bT24t
   ZHxBnF+HfQAC8snrdpu/hThw7Mruwz6+GYT7zCRywRHQBJWpHOwFsGrsL
   TSy1zCpADrJq1Suwhgm1CDN/Uk77tykF1Kwp7m2D8iYdIgYieMkn0Ng/I
   4tIdq2svcDKgO5DjdaeQA9cjqJNvypnvAF0pRPCxz5bR2AQGHeqZ4J3Cr
   w==;
X-CSE-ConnectionGUID: ZCd+GMlETIadRGzuTwsWIQ==
X-CSE-MsgGUID: RPNkP8RhRDC8xJm7y8nmDw==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="265217661"
X-IronPort-AV: E=Sophos;i="6.29,98,1794841200"; 
   d="scan'208";a="265217661"
Received: from gmgwuk01.global.fujitsu.com ([172.187.114.235])
  by esa3.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 10:39:44 +0900
Received: from az2uksmgm2.o.css.fujitsu.com (unknown [10.151.22.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gmgwuk01.global.fujitsu.com (Postfix) with ESMTPS id 8A5EA1002B95
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 01:39:43 +0000 (UTC)
Received: from az2uksmom4.o.css.fujitsu.com (unknown [10.151.22.204])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2uksmgm2.o.css.fujitsu.com (Postfix) with ESMTPS id 477EB1800266
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 01:39:43 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.8.5.68])
	by az2uksmom4.o.css.fujitsu.com (Postfix) with SMTP id A8A174041F3;
	Mon, 14 Dec 2026 01:39:35 +0000 (UTC)
Date: Mon, 14 Dec 2026 10:39:36 +0900
From: Kohei Enju <enju.kohei@fujitsu.com>
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Marc Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>, James Morse <james.morse@arm.com>, 
	Oliver Upton <oliver.upton@linux.dev>, Zenghui Yu <yuzenghui@huawei.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, Joey Gouly <joey.gouly@arm.com>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Christoffer Dall <christoffer.dall@arm.com>, 
	Fuad Tabba <tabba@google.com>, linux-coco@lists.linux.dev, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, Gavin Shan <gshan@redhat.com>, 
	Shanker Donthineni <sdonthineni@nvidia.com>, Alper Gun <alpergun@google.com>, 
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>, 
	Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Subject: Re: [PATCH v7 11/11] KVM: arm64: CCA: Add Realm stage-2 MMU
 operations
Message-ID: <ax9GfB2FzFtkRe9h@FCCLS0092175.localdomain>
References: <20261210110722.31693-1-steven.price@arm.com>
 <20261210110722.31693-12-steven.price@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261210110722.31693-12-steven.price@arm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_173945_923265_24E39296 
X-CRM114-Status: GOOD (  17.64  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10 11:07, Steven Price wrote:
> From: Suzuki K Poulose <suzuki.poulose@arm.com>
> 
> Register the Realm stage-2 MMU operations now that the RMM mapping
> and unmapping helpers are available. Route unmapping through the
> RMM, and use the Realm-specific fault handler for Realm memory faults.
> 
> The RMM handles TLB invalidation when stage-2 mappings change, so
> the host has no separate TLB flush to perform. Realm stage-2 does
> not support access flags, including for shared IPAs.
> 
> Realm teardown destroys non-root RTTs through RMI, so the Realm
> stage-2 destruction callback frees only the root RTT pages.
> 
> Signed-off-by: Suzuki K Poulose <suzuki.poulose@arm.com>
> Signed-off-by: Steven Price <steven.price@arm.com>
> Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

I have a few questions and comments below, but this looks good to me either way.
Reviewed-by: Kohei Enju <enju.kohei@fujitsu.com>

> [...]
> @@ -2753,6 +2786,10 @@ int kvm_handle_guest_abort(struct kvm_vcpu *vcpu)
>  	VM_BUG_ON(ipa >= kvm_phys_size(mmu));
>  
>  	if (esr_fsc_is_access_flag_fault(esr)) {
> +		if (WARN_ON_ONCE(kvm_vm_is_realm(kvm))) {

How about adding a short comment above the WARN_ON_ONCE() explaining why
a stage-2 access flag fault is unexpected for Realms? That detail is
already in the commit message, so this might be considered redundant, but
it would be helpful for readers.

> +			ret = -EINVAL;

This is very minor, but is there any particular reason to return -EINVAL
here? If not, I think -EFAULT would be more consistent with the earlier
unsupported FSC handling.

> +			goto out_unlock;
> +		}
>  		handle_access_fault(vcpu, fault_ipa);
>  		ret = 1;
>  		goto out_unlock;

