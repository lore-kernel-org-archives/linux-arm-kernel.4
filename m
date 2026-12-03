Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0F91606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 09:49:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CZNTg/o2;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PsvZsIgx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Gbpo4qlEcBob5WP42bH6hbkmRCzWCvzfh8xeT3k8AFk=; b=CZNTg/o2Q1buwa
	FpNo4qM2vvpkgjeb7CkPZMSFQoVHi1y2HXRD3SDeBaog9AnX1eVnSZQq5e8zRXl9ycndb0MRNOWOj
	ugXK8SS8yok2a2+EAqZIIcFPcF1vdD5xNY3lg+QqVdPCAEY/OKBuRRLHlhdwE04SDuBNbkwlnSrVV
	u76c9IVn/51Df+l7FJ3XkaVt5D0Nffa3rkF1i1+0KNfbKVLWdfjGevjDCo7TEYmTwn0Y0BQexHYJh
	DYN2iMscq6cyi0RxNSow1pHtayKMkULLLiIYKrMeXsJCAw9jGV1X73GtbVS0MGVckLInqk25fumkw
	IffFIq0eoVh6Dc/HC1IA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ3RH-0000000E3UP-1zrT;
	Thu, 03 Dec 2026 09:49:19 +0000
Received: from out-51.mta1.migadu.com ([2001:41d0:203:375::33] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ3R9-0000000E3Pt-1Vph
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 09:49:14 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=vrYV5DQ7tsnw0vLtPcYxuHuhbGVkTJVRvuNwC6nVEG4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796291348; v=1; x=1796896148;
 b=PsvZsIgxF5iJKZwXessxqNJlAZMv+snZoTCIpf0Uk2N8xCjLTW6baJsGk3VY1K1jajK0sJC1
 DuA+0CoP6M5kN3BYjJM28GbbIRaJ/63G+POJk0f15n8WXDBx0QUPXwmIfVyRoIP8QOk/QKJQsOo
 tIj0UFotbCSU9ucIEWPNMMbo=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id fd58b580e0409e48;
	Thu, 03 Dec 2026 09:49:08 +0000
X-Mizu-Trace-ID: fd58b580e0409e48
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Vincent Donnefort <vdonnefort@google.com>
Cc: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Quentin Perret <qperret@google.com>,
	Martijn Bogaard <martijnbogaard@google.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Fuad Tabba <tabba@google.com>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/3] KVM: arm64: Check PGD alignment when creating a pVM
Date: Thu,  3 Dec 2026 09:49:05 +0000
Message-ID: <20261203094907.3727339-1-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <axB8ptdWt6bzPQ7t@google.com>
References: <20261105075606.367005-1-fuad.tabba@linux.dev> <20261105075606.367005-2-fuad.tabba@linux.dev> <axB8ptdWt6bzPQ7t@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_014912_783906_638251C5 
X-CRM114-Status: GOOD (  13.53  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Vincent,

On Wed, 02 Dec 2026 20:16:38 +0000, Vincent Donnefort <vdonnefort@google.com> wrote:
[...]
> > diff --git a/arch/arm64/kvm/hyp/nvhe/mem_protect.c b/arch/arm64/kvm/hyp/nvhe/mem_protect.c
[...]
> > @@ -186,7 +186,7 @@ static void *guest_s2_zalloc_pages_exact(size_t size)
> >  {
> >  	void *addr = hyp_alloc_pages(&current_vm->pool, get_order(size));
> >
> > -	WARN_ON(size != (PAGE_SIZE << get_order(size)));
> > +	WARN_ON(!addr || size != (PAGE_SIZE << get_order(size)));
>
> Instead of adding to the WARN_ON, perhaps we could
>
> if (!addr)
>     return NULL;

Will do.

[...]
> > diff --git a/arch/arm64/kvm/hyp/nvhe/pkvm.c b/arch/arm64/kvm/hyp/nvhe/pkvm.c
[...]
> > @@ -924,6 +924,10 @@ int __pkvm_init_vm(struct kvm *host_kvm, void __kern *pgd_hva)
> >
> >  	vm_size = pkvm_get_hyp_vm_size(nr_vcpus);
> >  	pgd_size = kvm_pgtable_stage2_pgd_size(host_mmu.arch.mmu.vtcr);
> > +	if (!IS_ALIGNED((unsigned long)pgd_hva, pgd_size)) {
> > +		ret = -EINVAL;
> > +		goto err_unpin_kvm;
> > +	}
>
> With this, map_donated_memory_noclear() is really just calling
> __pkvm_host_donate_hyp(). Could we remove it?
>
> Also, I wonder if it isn't better to first have
>
> pgd = kern_hyp_va(pgd_hva);
> if (!IS_ALIGNED(pgd....))
>
> to avoid casting a __kern annotated variable?

Sure, I'll add a patch after this one in v3 that removes the helper and
checks the translated pointer, to keep the fix small.

Cheers,
/fuad

