Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7317F606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 09:04:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WGqlsgOz;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ebyLDuVZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nZFSKX9FgFTiqDdUkE6K4n/hp4vtYRmLJVzrUPuo07w=; b=WGqlsgOzV997PD/9V978FiHf8N
	eNS8HAzZF+lKqTVlEIn8swFHIxDXJD6WmLeexkR2Mzt7+wOllAToZm5INvaYRsFRZsapfEJWUTlsP
	+0nZEw2KR9EjPLD8nlh3LVYu6qmmiG/CDzn2y/TByz88bzttPAHmz0YKhGFQwtvdrbuKxsMbSy8Tb
	CUuoNPRoEeaWOaFYJTuFY7K6UyObsEV97N/dfxzMPW4AWQ3AWHm0QRIWkHdyUHHgQTAnJSDheySuT
	fQd+d/duMOcFsrH4ZqM6cpcW6MWMPKomvooSXOooy9/tsORq9u8jszZFgoPr5yjPtUxNI+JHfYefQ
	rHhHCzoQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUdg-000000052Ro-0RMg;
	Mon, 07 Dec 2026 09:04:04 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUdd-000000052Qy-2EZH
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 09:04:02 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so2063846f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 01:04:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796634239; x=1797239039; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nZFSKX9FgFTiqDdUkE6K4n/hp4vtYRmLJVzrUPuo07w=;
        b=ebyLDuVZOg5ZFVr8YpMCvSbxOvd1TS6ekJ8nFKQOiFxBwZImXa4F9TU4oJ5qVI3lIN
         eYEH/JEmVwVxrck0bXAxZZxqzhc7VpM6NDXX99EigsXC1XiGPmSth6c5THVgKYEZ0Hh5
         dAZD6W8tfbeFzhEhApaVQ8B0pleXuj9pOZDWkpB3wFvCG9Ei72UyekkAYX4YEhPaKXJS
         EgxWt8AYgX+LVSXgvS619XS55atF6B8J9xMUtrHCjZz9OSam+8mwi3aBIiLCJdDKZIE7
         ub0WQBwYr8OKkloa9cnyvHlqcwtRTbY+/G30Lu+6zkZjH+C8gQSP2cQDkOl4vfiTrBiJ
         pJGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634239; x=1797239039;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nZFSKX9FgFTiqDdUkE6K4n/hp4vtYRmLJVzrUPuo07w=;
        b=lR/DQK+d3aRHBVFpbQULeUu6v3Vj6SGTNPIby48tP6dEPd0JZ+Qfd4uk7yHMO6LjGq
         vFrjXTboZ1W9aHcsa3y1YXKVkVHHCttHWhGNl8UQQxwDLaWq5lhU8h5wSSv9VFFtXSg/
         YjFKhTLGiQG7UvVunSCqxLxBKOag5R9yQZJPnxez2WWc5iQBktiiBgu192a00+0KUqFy
         hN8JbJKSEtOSG0/Msc1dfBFGhurS/AlGCaz8GkO319y3hDPAL9ZZCGZOFjDCwWMv0MDw
         T2Ry/tY+6Ggfv2fVYQa87bFjJk7YFrnxhAH5YNhqTC1Q1B7tG+gCpLXd5X/m6lBwuu5g
         kSPg==
X-Forwarded-Encrypted: i=1; AL+hErGupIC7Jw9qz1LNcgtYajyONeeBTUQ/f3MlTNB8FGWo6H7L/Lgy3c/wqbypHJednA1P3OHskkKCB5TM2yZpX3xo@lists.infradead.org
X-Gm-Message-State: AB4q+uHFNyEpgsMe3y0nIkQWK0fRdiDIWUWOKRw3M9dLbMGblkm4Kqip
	8t/fyRE+T2tTXWu20XEBVGg85VXDi611lzaKdRfrEahLwDrHmjgXk+u8WcrfJBchbA==
X-Gm-Gg: AZFdTZe2X922ZN6BhkjBoQixJzEBcab5h5qENLP5yCBdEEZZf1UAq4uIRpfNCiPOJjv
	NWhi5yXrh4xqImMWxh9veatp5I0BqCsvpAdqGMmVYlclEpu2zfa1RstAZgkuPTs1WX2ERmxnlQE
	iQnxs4dkUAWqgZjNCmzkiX47/Kx4+4TRdmPx79RgQL8lCg5YcWVnXVvWL4QoQRCBNSFNGLgXy6E
	oQf0Lm2nxooEkg1mi3HZia1O6lE5eJvtywa1TG+itRVSp8RXe2jYWHCBD+sdVC/G7o+rF8kczeW
	9DLSUQbsMD9Ofi+TNvPcC+NyoT2Dh0l5Y0AvQQjEiCmS60abRZ3UG2WaKQSwMzO+O1LzCXAJnC4
	CkDmnZr8Ry25fljDzAdvmpSZIscxACbOtZPyf2ZYGgtk/xZzd78JgAAfVQ+GVd3LuFQQmVFyeZt
	5ESCJYIw1P952ZLBHnQZSjg3YuJzOUYIigBjepKVs1DrA9HbnUFcL2/zjbxiUt5h3JkfLUnwoW2
	MDyHrPS79knwylSGOiqRSEtmkmhwtT1XVnclXrIrGDI4hFoeZ+z8r1wpncUiofiw8Ak/95vuuDE
	CctTM+ojpM0gJ5yH3M+fSuWDZFnXRIpT/ZiAcPwP1xQ8zSLwDOd72PJc7SsI3op6eexF0vZXzsD
	EP4OntjRhLawafCgnaDT4
X-Received: by 2002:a05:6000:2c13:b0:4a6:4687:233e with SMTP id ffacd0b85a97d-4d1e2b0796emr19665542f8f.7.1796634238232;
        Mon, 07 Dec 2026 01:03:58 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb63sm23663585f8f.37.2026.12.07.01.03.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:03:57 -0800 (PST)
Date: Mon, 7 Dec 2026 09:03:54 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Quentin Perret <qperret@google.com>,
	Martijn Bogaard <martijnbogaard@google.com>,
	Steffen Eiden <seiden@linux.ibm.com>, Fuad Tabba <tabba@google.com>,
	kvmarm@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/3] KVM: arm64: Remove map_donated_memory_noclear()
Message-ID: <axZ2enDs2RK0VXVy@google.com>
References: <20261207085456.3756860-1-fuad.tabba@linux.dev>
 <20261207085456.3756860-3-fuad.tabba@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207085456.3756860-3-fuad.tabba@linux.dev>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_010401_594993_067C6D1C 
X-CRM114-Status: GOOD (  19.09  )
X-Spam-Score: -14.3 (--------------)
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
X-Spam-Status: No, score=-21.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FSL_HELO_FAKE,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 08:54:55AM +0000, Fuad Tabba wrote:
> map_donated_memory_noclear() translates and donates the PGD for
> __pkvm_init_vm(), its only caller. Its page-alignment test is covered
> by the PGD alignment check that runs before it.
> 
> Remove it. Translate pgd_hva first, so that the alignment check tests
> the translated pointer rather than cast a __kern one, and donate the
> PGD from __pkvm_init_vm() itself. A failed donation now returns the
> error from __pkvm_host_donate_hyp() rather than -ENOMEM.
> 
> Suggested-by: Vincent Donnefort <vdonnefort@google.com>
> Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
> ---
>  arch/arm64/kvm/hyp/nvhe/pkvm.c | 25 +++++--------------------
>  1 file changed, 5 insertions(+), 20 deletions(-)
> 
> diff --git a/arch/arm64/kvm/hyp/nvhe/pkvm.c b/arch/arm64/kvm/hyp/nvhe/pkvm.c
> index 03e530e15b4a2..4d2b9b4c678a4 100644
> --- a/arch/arm64/kvm/hyp/nvhe/pkvm.c
> +++ b/arch/arm64/kvm/hyp/nvhe/pkvm.c
> @@ -748,20 +748,6 @@ static size_t pkvm_get_hyp_vm_size(unsigned int nr_vcpus)
>  		size_mul(sizeof(struct pkvm_hyp_vcpu *), nr_vcpus));
>  }
>  
> -static void *map_donated_memory_noclear(void __kern *host_va, size_t size)
> -{
> -	void *va = kern_hyp_va_host(host_va);
> -
> -	if (!PAGE_ALIGNED(va))
> -		return NULL;
> -
> -	if (__pkvm_host_donate_hyp(hyp_virt_to_pfn(va),
> -				   PAGE_ALIGN(size) >> PAGE_SHIFT))
> -		return NULL;
> -
> -	return va;
> -}
> -
>  static void __unmap_donated_memory(void *va, size_t size)
>  {
>  	kvm_flush_dcache_to_poc(va, size);
> @@ -903,7 +889,7 @@ int __pkvm_init_vm(struct kvm *host_kvm, void __kern *pgd_hva)
>  	size_t vm_size, pgd_size;
>  	unsigned int nr_vcpus;
>  	pkvm_handle_t handle;
> -	void *pgd = NULL;
> +	void *pgd;
>  	int ret;
>  
>  	ret = hyp_pin_shared_mem(host_kvm, host_kvm + 1);
> @@ -924,7 +910,8 @@ int __pkvm_init_vm(struct kvm *host_kvm, void __kern *pgd_hva)
>  
>  	vm_size = pkvm_get_hyp_vm_size(nr_vcpus);
>  	pgd_size = kvm_pgtable_stage2_pgd_size(host_mmu.arch.mmu.vtcr);
> -	if (!IS_ALIGNED((unsigned long)pgd_hva, pgd_size)) {
> +	pgd = kern_hyp_va_host(pgd_hva);
> +	if (!IS_ALIGNED((unsigned long)pgd, pgd_size)) {
>  		ret = -EINVAL;
>  		goto err_unpin_kvm;
>  	}
> @@ -935,10 +922,8 @@ int __pkvm_init_vm(struct kvm *host_kvm, void __kern *pgd_hva)
>  		goto err_unpin_kvm;
>  	}
>  
> -	ret = -ENOMEM;
> -
> -	pgd = map_donated_memory_noclear(pgd_hva, pgd_size);
> -	if (!pgd)
> +	ret = __pkvm_host_donate_hyp(hyp_virt_to_pfn(pgd), pgd_size >> PAGE_SHIFT);
> +	if (ret)
>  		goto err_free_hyp_vm;
>  
>  	init_pkvm_hyp_vm(host_kvm, hyp_vm, nr_vcpus, handle);
> -- 
> 2.47.3
> 

Reviewed-by: Vincent Donnefort <vdonnefort@google.com>

-- 
Vincent

