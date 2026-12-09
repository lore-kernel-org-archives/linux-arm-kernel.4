Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9BDA606A339
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 12:33:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hKXKZayB;
	dkim=pass (2048-bit key) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=kxOQacj+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nHBRtFkILyLJr7NqINz3XQ8qXd8mm2jmGYo5miTQkQA=; b=hKXKZayBLtH3MUdOksCp54esuL
	G+xl14WKAq29VmSGH/WUWOEoY4fNXa+IiyjcOqlQRXeUAed0AvT+xwXjLl/rlZ6cLLAHikaz2P/IP
	+Jqj2GSmCMgupeQLlyXvEyD8ZSYpF6kDUSMFb53/jvDqT0aBE0UX1d+tSxJPa2eyVM+AZZL/LMZ0C
	vrS5tzByJNcbv+qOMIrmwVT0kq47F7xdr9jPoiYfAUryQjoSSsem4Mgrc+7hral4AbuPjDN3/zl6y
	zsJsAq+4os7RVVjunglvV6PO+Ew2QOA65NZe+cfcIhfzLUqexpMFuUKNOvVPfFb1B8h2b8yEDhCXO
	icWte15A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGrC-0000000C0fU-2st1;
	Wed, 09 Dec 2026 12:33:14 +0000
Received: from esa8.hc1455-7.c3s2.iphmx.com ([139.138.61.253])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGr9-0000000C0f6-1VyH
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 12:33:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1796819591; x=1828355591;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=6MC+IprF6TLzjsqEG+R5Sq265S3FjfMQS9azYSdYvgs=;
  b=kxOQacj+RixYilgdpDYCUTqY5fhrZ17y/2nFd97oDdb3Y+GJG8AezbI0
   qrIXfaIfDFyjEPmR2HTN0mtgQl/YTQrGRwzdvdm6oBGBocQ/peybRb+7L
   ex9vRjmHdmtvGK3pR7rPA8dUMMxPpM64ywvasTRm20ODhDTuBCeSu7cAN
   ZPS2Gm9xZcTjATtwQBqflR7eSeiM/z7FTG+densjuDTOeG6VETqmJJMfz
   6d3LLROdQhQ4sCVNDaaMergWGYuKGB1yYaSugmrzeuRlNrfvj+MFT0o7n
   ZgXMj4/6RAMJZ6T4GatKSNL1fMRuz7QaZzW8Hjk1XlI2/hT0+OVqH0arw
   g==;
X-CSE-ConnectionGUID: eVEWKGlPSPmNemjs6CuENw==
X-CSE-MsgGUID: 8ByaJyWUQjCmnjYSwPGchQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="252773493"
X-IronPort-AV: E=Sophos;i="6.29,87,1794841200"; 
   d="scan'208";a="252773493"
Received: from gmgwnl01.global.fujitsu.com ([52.143.17.124])
  by esa8.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 21:33:07 +0900
Received: from az2nlsmgm4.fujitsu.com (unknown [10.150.26.204])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gmgwnl01.global.fujitsu.com (Postfix) with ESMTPS id 8776F407577
	for <linux-arm-kernel@lists.infradead.org>; Wed,  9 Dec 2026 12:33:07 +0000 (UTC)
Received: from az2nlsmom1.o.css.fujitsu.com (unknown [10.150.26.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2nlsmgm4.fujitsu.com (Postfix) with ESMTPS id 430881000461
	for <linux-arm-kernel@lists.infradead.org>; Wed,  9 Dec 2026 12:33:07 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.8.226.149])
	by az2nlsmom1.o.css.fujitsu.com (Postfix) with SMTP id 57A6A82309E;
	Wed,  9 Dec 2026 12:32:59 +0000 (UTC)
Date: Wed, 9 Dec 2026 21:32:51 +0900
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
Subject: Re: [PATCH v6 04/11] KVM: arm64: CCA: Add basic infrastructure for
 creating a realm
Message-ID: <axlJEd0B7noxTOX0@FCCLS0092175.localdomain>
References: <20261204115725.45272-1-steven.price@arm.com>
 <20261204115725.45272-5-steven.price@arm.com>
 <axd1ixjHudReH9Pm@FCCLS0092175.localdomain>
 <18b7e6a5-00c3-4ebc-a336-4005ca8a227f@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <18b7e6a5-00c3-4ebc-a336-4005ca8a227f@arm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_043311_694789_9C8F09D7 
X-CRM114-Status: GOOD (  24.21  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/09 12:21, Steven Price wrote:
> [...]
> >> +void kvm_destroy_realm(struct kvm *kvm)
> >> +{
> >> +	struct realm *realm = &kvm->arch.realm;
> >> +	size_t pgd_size = kvm_pgtable_stage2_pgd_size(kvm->arch.mmu.vtcr);
> >> +
> >> +	if (!kvm_realm_is_created(kvm))
> >> +		goto out_free_sro;
> >> +
> >> +	kvm_set_realm_state(kvm, REALM_STATE_DYING);
> >> +
> >> +	if (WARN_ON(rmi_realm_terminate(realm->rd_phys, realm->sro)))
> >> +		goto out_free_sro;
> >> +
> >> +	if (WARN_ON(rmi_realm_destroy(realm->rd_phys, realm->sro)))
> >> +		goto out_free_sro;
> >> +	rmi_free_delegated_page(realm->rd_phys);
> >> +
> >> +	if (WARN_ON(rmi_undelegate_range(kvm->arch.mmu.pgd_phys,
> >> +					 pgd_size)))
> >> +		goto out_free_sro;
> >> +
> >> +	kvm_set_realm_state(kvm, REALM_STATE_DEAD);
> >> +
> >> +out_free_sro:
> >> +	kfree(realm->sro);
> >> +	realm->sro = NULL;
> >> +}
> > 
> > Hi Steve,
> > 
> > Maybe it's not an issue, but I don't understand the meaning of
> > REALM_STATE_DEAD here.
> > 
> > What does it mean here?
> >  1. rmi_realm_destroy() succeeded
> >  2. Both the RD and root RTT pages were undelegated (and the RD was
> >     also freed)
> 
> So it's intended to mean that the Realm (RD) will not be used by KVM.
> The comment in the enum is misleading because it implies that the data
> has been freed which isn't necessarily the case. I'll update that.

Thanks for the clarification.

> 
> > From the previous patch, I understand it means "Realm has been
> > destroyed", but I'm not sure what exactly "Realm" refers to here.
> > 
> > An RD undelegation failure still allows the transition to DEAD, while a
> > root RTT undelegation failure leaves the state in DYING. Is that
> > distinction intentional?
> 
> Not specifically, although undelegation failure means that the teardown
> hasn't completed. There isn't much functional difference between the two
> states DEAD and DYING - mostly it provides an indication of incomplete
> teardown which can be handy for debugging, but has no functional effect.

Understood. The patch looks good to me, so:

Reviewed-by: Kohei Enju <enju.kohei@fujitsu.com>

Thanks,
Kohei

