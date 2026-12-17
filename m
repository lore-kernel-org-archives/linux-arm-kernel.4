Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86C12606A320
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 05:36:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HlnrsztY;
	dkim=pass (2048-bit key) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=kEbH13Nq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7b4oDNfhGnogR/JSM9B2VPOdjKrPLZ2mwMJOsyTRXhA=; b=HlnrsztYYataoH/mcxHCL6vlyX
	iage4Aqywu0GJjGxNflYqSUVpnOB6OAdjX7UdbbdDMUHiGT4bj/fwgS0DqRnTDMzDlVKgyPnzgdxa
	+eNQuUeyBFoB5JULAQO8PnlZvLjYLn35rkfowSQABeiS3fpAzZ0Jj51kvgYxh6wp1yFI0WIolfPwC
	OE9XNkLk/AhXsCWPIkkhVLC8zzHMFesKOy+xK5ETgKbZc5v3p7qCnU2jkZ7L2EGXtUF76H9NNx/rA
	JcRJp6fFR2yDoHIhDXiYHzfmN7+E2WGI5z3beba9rvjwEW7bkR+PM/2Dv3ghOi3M+BhEi6hvUXWiQ
	vcb8y1Uw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe4AI-0000000FlNZ-0kM3;
	Thu, 17 Dec 2026 05:36:30 +0000
Received: from esa4.hc1455-7.c3s2.iphmx.com ([68.232.139.117])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe4AF-0000000FlNC-09Fu
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 05:36:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1797485795; x=1829021795;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=1GXZw8pv1WMUzuHOD3Nr0ZifGIaFYGwq0PPIAKwwJOU=;
  b=kEbH13Nq6cOkSQvNNC8jUp1+CzWnrLeo76NNY7rBhiH27A9oWL0kgKqi
   1fNs2KQkAJR+orlXWt6dqBI9C1RikD9RfbsAVCMt8BGa6UVCb4jOSJvWx
   9pfT1qLnLDfCzpIyl8hLC9IJ7OWoIw+dw5iCyW1Ued2WFRM/f50sJf28P
   gbVImbNqtawjQNcpO0ttl90z/jBWruhBKJoMqa+ICF3yPt94fsxBuXU6H
   idT69AG9fu3V+v9uyM3Ov90h7dAjIy1Qjb7Lxs/cIwjs7JYck1TPjpCPS
   4M5ng/psv+YGG6s4SVIL9RStawv3X7qDE31okSiBm2Kt4Pxmr0Hvgzzk0
   A==;
X-CSE-ConnectionGUID: etFOUwkQQ6GKqXfx2Rf7tQ==
X-CSE-MsgGUID: R5iGy0FxRaawAXN3TAKY6w==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="265302491"
X-IronPort-AV: E=Sophos;i="6.29,107,1794841200"; 
   d="scan'208";a="265302491"
Received: from gmgwnl01.global.fujitsu.com ([52.143.17.124])
  by esa4.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 14:36:33 +0900
Received: from az2nlsmgm4.fujitsu.com (unknown [10.150.26.204])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gmgwnl01.global.fujitsu.com (Postfix) with ESMTPS id 65D7A1C000FF
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 05:36:24 +0000 (UTC)
Received: from az2nlsmom1.o.css.fujitsu.com (unknown [10.150.26.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2nlsmgm4.fujitsu.com (Postfix) with ESMTPS id 247CA100712B
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 05:36:24 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.8.239.116])
	by az2nlsmom1.o.css.fujitsu.com (Postfix) with SMTP id C6E92826C99;
	Thu, 17 Dec 2026 05:36:15 +0000 (UTC)
Date: Thu, 17 Dec 2026 14:36:10 +0900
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
Subject: Re: [PATCH v8 01/12] KVM: arm64: Reject stage-2 access flag faults
 for protected VMs
Message-ID: <ayN0tPPxHtYEQ9Zm@FCCLS0092175.localdomain>
References: <20261216161749.161009-1-steven.price@arm.com>
 <20261216161749.161009-2-steven.price@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261216161749.161009-2-steven.price@arm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_213627_371091_C80B3EBE 
X-CRM114-Status: GOOD (  15.66  )
X-Spam-Score: -2.8 (--)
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

On 12/16 16:17, Steven Price wrote:
> Protected VMs do not use stage-2 access flags. Reject an unexpected
> access flag fault before calling handle_access_fault(), which cannot
> make the mapping young for pKVM and would otherwise report the fault as
> handled.
> 
> This applies to both pKVM and CCA realms, so establish the common
> behavior before introducing realm stage-2 MMU operations.
> 
> Signed-off-by: Steven Price <steven.price@arm.com>

Reviewed-by: Kohei Enju <enju.kohei@fujitsu.com>

> ---
> New patch for v8
> ---
>  arch/arm64/kvm/mmu.c | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index 1db10d8d6db7..0607ee9dc5d2 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c
> @@ -2562,6 +2562,11 @@ int kvm_handle_guest_abort(struct kvm_vcpu *vcpu)
>  	VM_BUG_ON(ipa >= kvm_phys_size(mmu));
>  
>  	if (esr_fsc_is_access_flag_fault(esr)) {
> +		/* Protected VMs have no stage-2 access flags. */
> +		if (WARN_ON_ONCE(kvm_vm_is_protected(kvm))) {
> +			ret = -EFAULT;
> +			goto out_unlock;
> +		}
>  		handle_access_fault(vcpu, fault_ipa);
>  		ret = 1;
>  		goto out_unlock;
> -- 
> 2.43.0
> 

