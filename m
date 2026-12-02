Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB934606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 20:26:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VcxsTG7J;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=avS6RLjL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=A/28dTi8XFhp1lF0jJwUmA+ra+sNVFCaSWz6rq915nw=; b=VcxsTG7JCpyVjAhwKB3oMdXIFZ
	SPhGJBkiXFIRGTr+CVUbrq1exfWKuKUEcpFOAv5j2k5jOMk7y95te32qtRLPo6/4E547/CXMtLweU
	YB6jpEviTHrM9EwBtTl71eoHXI4YI4c7+AniX8kKkwVVmbvIUfZ81DMeDrQOsHFWC8LVI6hNN7SAW
	oYxstr7KDaI502WEDrm9HQRloGwT7bweYr+u8bTpM/d9Ypif9243/wiJZRH9S+c8+jEgf43UI+/Cz
	Khs4TmZJxda+/Lfqq6uKNtrP7T4/nmr8doPIftvUYZZOhc6IM6zXSXwLQ4/cUK21iBJQTaJArOGAp
	zfPzeZug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYquV-0000000CjGu-0PbU;
	Wed, 02 Dec 2026 20:26:39 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYquS-0000000CjFU-0CDC
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 20:26:38 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so10347495f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 12:26:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796243194; x=1796847994; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=A/28dTi8XFhp1lF0jJwUmA+ra+sNVFCaSWz6rq915nw=;
        b=avS6RLjLnVCR9oTwmv7RAKPSnhqOQGRfC4qx39F8DRPYRdFZNSAMvphPTV61ozR6kJ
         bymFz5gB0h0cULwCmzjlRsrwGh/ahZ42cqXfp2HIsel0PEn8sBpX6suwca5huBcU8sd5
         JVBNgTsp4a1iMKxhe7T8A3ka6WnfioXidjIQ/bUgibOdBD9pQtfeDVwaDO2RfYmxTe0F
         0m1m05uGZT1hfisijR7eqblA+YlUuF7yeNTYX2f2QyyhwXKe3rnfGBtmb6NFJl4oAEx+
         w+wHdTNN4o10oEfzWOEIT++XQApLDDLjnRUouFfe++Flci9Ws7omumkBkQ7Xr56eClfe
         18HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796243194; x=1796847994;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A/28dTi8XFhp1lF0jJwUmA+ra+sNVFCaSWz6rq915nw=;
        b=v026JNh8KiXz1ypkj1Fm+45M+OZSAFlGDuOhMlZPkvR77kdmFDgh14qdVUEjZOfmZ5
         J8KxVHg8Uv99MYv2JbsWsO2pyeZBSeCWeheYDQj2OPQCx5X026nhLvZyALI6dpTEivnZ
         MOYALtYrPmRrKLcSIbGB6LyYdc5I/EBrcpHAS0Sbpw/CC93tYBUevxQjeHCzpHdz/8AA
         SySl0Dfh//UPbMxM0YbOe7C+mfpJnGlJGMRqFiHwjss/1myHi/3gTPy5WnNie2ZcRz4/
         OtEyobBV29KWtcFvp6WLg1KfSkgZxL3a2wrTFkxVpzizGR94DAWV8jo1lLSHzKCFQHzB
         XEsg==
X-Forwarded-Encrypted: i=1; AL+hErEYHpsmdWaDYPeZcscVf6/xt4kKbRappuZf322e+CYc6nSou8BtZ4zg2kr8phr7W13G0SuFhdfDp0zPCt8zksv+@lists.infradead.org
X-Gm-Message-State: APuU4Z/P/N7NyZvaKNlJWLyg083f3q3n76jI27+OvmORsg7/+2WAnvGA
	+/7txoyzjlf1J5Otb8eCc+wzPy/EHB/9zyz4L7SRjx5E7mMpyLOgJWhmHwXMT4R2xw==
X-Gm-Gg: AZFdTZfjKCSHxzAVz7qjGJt0YvKMPf6FJc4ykLyTdhx8n5jOo16l0S9u6D9lVntcZmV
	cwDiRs9+WOcn7ozVxrau3bKfxyz8XwQhtBIIaB43+mD7e6yTHjZmiZ1RtJgm4yHyCDUch/1HWMF
	9k5zQfGe0XpNh7q7wZ9KRGu5OJye25SqF5g5ztTI9KgfBQ4bQLptiRAxzaQPDAKLQT1v6csWAbf
	5awuUl7tprMC4L8CzeY0W2WwsqgvqsLVrFCqqIPSxMUOZV35yRP2NwqYtoLHkHXl04z1St6w4BI
	7u9Y8cOS0Z8sjIHSWHnuwV776ixBvJ7BXJ0GVjN/CkFSd2vBzfkMKFTomn18ke5Zs+Mx2mkEZhK
	sTkrxnkYbaZxkj7tNC0fvx78YqiXFg8AjUA18Jp16HvThxg5nPbSbKQrV+hsido1yq8SG0xkFLu
	3rkDT4Q4nlbVd8QxiJRu8QSMJptb7Tzw2nzos4n/JeczhYKGH/OdMi7m/OykH3t5/aWg7VVNcjT
	LFLhZw87pLByAocdmEtNg/M5ODHwc1VC4RWGJZ7uLvo+ez78rpADFwKjKU/CldnjSwL1kALE0Pa
	3GIWrt56/7h+7vwOK4QQtE88QGsmCl1qDiGDk4VqzH1/8pmpqSSvbM1ipSpo2226s8JWtGaH0sI
	IaLx4+Nq9zpv1iS+O8bCF
X-Received: by 2002:a5d:5e8f:0:b0:48f:bf71:2ad9 with SMTP id ffacd0b85a97d-4abb400bcb1mr84155054f8f.41.1796243193533;
        Wed, 02 Dec 2026 12:26:33 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4cd29a369c1sm5256439f8f.57.2026.12.02.12.26.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 12:26:32 -0800 (PST)
Date: Wed, 2 Dec 2026 20:26:29 +0000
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
Subject: Re: [PATCH v2 2/3] KVM: arm64: Align the pKVM selftest VM's stage-2
 PGD
Message-ID: <axB-9fPGRG6W-XeZ@google.com>
References: <20261105075606.367005-1-fuad.tabba@linux.dev>
 <20261105075606.367005-3-fuad.tabba@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261105075606.367005-3-fuad.tabba@linux.dev>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_122636_140043_1AC5531E 
X-CRM114-Status: GOOD (  26.06  )
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-23.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 05, 2026 at 07:56:05AM +0000, Fuad Tabba wrote:
> With CONFIG_NVHE_EL2_DEBUG, pKVM init sets up a selftest VM whose PGD is
> the start of its 32-page block. That block is the first allocation out
> of the hyp reserve, which falls back to page alignment when its
> PMD-aligned allocation fails (512M on a 64K host).
> 
> A PGD of concatenated tables must be naturally aligned, or the VM's pool
> never coalesces it into a block hyp_alloc_pages() can return. So when
> the reserve isn't aligned to the PGD's size, the allocation in
> guest_s2_zalloc_pages_exact() fails and pKVM init panics. A 64K host
> with a 44-bit PA has a four-page PGD, and on a 1G QEMU VM the reserve
> landed at 0x7fae0000.
> 
> Take the aligned pages inside the block instead. The pages either side
> of it go to the memcache and the pool. The PGD is at most 16 pages, so
> it always fits.
> 
> Fixes: 48d5645072930 ("KVM: arm64: Extend pKVM selftest for np-guests")
> Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
> ---
>  arch/arm64/kvm/hyp/nvhe/pkvm.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/arm64/kvm/hyp/nvhe/pkvm.c b/arch/arm64/kvm/hyp/nvhe/pkvm.c
> index 03e530e15b4a2..820baf9ff74a2 100644
> --- a/arch/arm64/kvm/hyp/nvhe/pkvm.c
> +++ b/arch/arm64/kvm/hyp/nvhe/pkvm.c
> @@ -847,10 +847,14 @@ struct pkvm_hyp_vcpu *init_selftest_vm(void *virt)
>  {
>  	struct hyp_page *p = hyp_virt_to_page(virt);
>  	unsigned long min_pages, seeded = 0;
> +	void *pgd;
>  	int i;
>  
>  	selftest_vm.kvm.arch.mmu.vtcr = host_mmu.arch.mmu.vtcr;
> -	WARN_ON(kvm_guest_prepare_stage2(&selftest_vm, virt));
> +
> +	/* A concatenated PGD must be naturally aligned for the pool to coalesce it. */
> +	pgd = PTR_ALIGN(virt, kvm_pgtable_stage2_pgd_size(selftest_vm.kvm.arch.mmu.vtcr));
> +	WARN_ON(kvm_guest_prepare_stage2(&selftest_vm, pgd));
>  
>  	/*
>  	 * Mirror pkvm_refill_memcache() for the share/donate pre-checks;
> -- 
> 2.47.3
> 

I believe the patch from the THPs series where I make this selftest an HVC and
allocate that memory with __get_free_pages() [1] fixes this issue.

If this one doesn't get backported, perhaps this isn't necessary?

[1] https://lore.kernel.org/all/20261130155710.2371874-6-vdonnefort@google.com/

-- 
Vincent

