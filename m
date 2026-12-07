Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7A58606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 09:03:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B8SbWmiP;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Lge7tB9F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2311ASTInq8bEFohzeDBad6zT5bjG93DKTVxygnHsyM=; b=B8SbWmiPAd+C33RCbt2VHwfLZa
	Pm6Mn/RPyLfP1eV4qeSPL9C4P2lHz5v2zA7JftFITRtkRpJ8SKBzrs/L/IykaZyC92sjNb+sQnAZ7
	SdOLWyBxMz5WXf09L6r5A4fdu5xX2Lgpb/MI1PxZMfkE4wt6a3BAVZsACPM4wlvgz1oPic49LVQ4Q
	+lSIggjQEbI7A+Sr1QqDGB6M4EO9dPxoeSPQ7tU6VIzrzV1oM4NN1v88H6G3yhUQF7Z57k8F9fzAX
	qgkMrx06OoMw30tWW4jjNXSb78RgEdk+Vwsp4EybIhpyb9FFkesFb6Vw5JJ7vhw4rwD2QDiHefwLW
	5XTbES4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUcr-000000052Hq-0ZQl;
	Mon, 07 Dec 2026 09:03:15 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUco-000000052Gr-0BFz
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 09:03:11 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so25273255e9.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 01:03:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796634187; x=1797238987; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2311ASTInq8bEFohzeDBad6zT5bjG93DKTVxygnHsyM=;
        b=Lge7tB9F+zRptIjl33t5whXFbpylaUqL+PXEMtUtBn09eFtQv9npqs1Ww/wSt73DwD
         QwUF/ORwkRfzUGCh0w2PToCbvpA8sZ7Vw8N5scuWsqzrVSmOGCxuU76HQzWFfjqK+VHe
         gBlesAHm7kcSpn+/+h5JDp7nPcsTL8VLfYkZ8UyqTTlaMgGUiLrUGoWzsWjrDQXWtsU1
         PSAjKp9lF8yuWZCfp7a0hwGMnWOhRz46mrKr/ISobN3dWlTjUhtVBU5dhMKGBt/KD08a
         1HDR7+uSgtua/OZh65U17B+Aabgsw3DoHRXFDuod0qRleOLow8y3fStD9qUx34/jldHI
         MPRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634187; x=1797238987;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2311ASTInq8bEFohzeDBad6zT5bjG93DKTVxygnHsyM=;
        b=R+yRlFP5mlwiDx+ZZkcD+W5F2XBdMl8wPPSPO+Hq/LofrOr+xpnByUZCTxCdtzcSJY
         +jds0Amj5TcPYC2bNYuUpThYrLoy8MFCGNe1WMpwUR4BbVNz8Jr9AkDMUrCRIebdb0U8
         YMbQePWXfUAGSBC2EN6HDInakmUkUtV0CF+0JkV3jnR/RBrvasawIsqV7XtdZ8baDT6b
         tQ29+igM/E7y22hBJ7w2pAUaEQxDx/pDi5qa6VOP+JOr1klb+mmHBSWUvXaC2AZ/qhgm
         bhUxx+R9N8qm0O93XDrlCzpIOY3GzgRFMdj1mDE44gN6Li9UOxzPRxqhh+n0Cmoqv1qx
         YCrg==
X-Forwarded-Encrypted: i=1; AL+hErFu89kcYarydhoc4RSwrlrlAZF1g38o3iFG0MijqHYrp2FObB/U9wSmGnoj9WvMaK+Lr6T8Xrc2oXqP8uhJKE9g@lists.infradead.org
X-Gm-Message-State: APuU4Z+lAfvKvwOsKro6Keikep9oKxv1ot0c+gGMpQCb1oj5Cmhalbbu
	45WNN+eE0PmFVRAe7PuvDAXe79BomwZ8LABpOG+jnhs9uqTbGHU/mJo7XgbijCTgdQ==
X-Gm-Gg: AZFdTZdpuO5TqTLqDMQdj/CQ8a//o7bKCMC38fzlJrjmaPA/Nf0fc1Y5NJO0YCKLc6Z
	O+4QD+bkAvVSpmAfaiFGc6u2oaPmDZbtnjdd9wIPFVrxf64Oid6mZl2vpr3lyKwJp8EC+fgW9uB
	ePjJ33mBZ2JcCOSvFQ3cg7bnT8MFSGePtuAI7U95/B0LQCnsUBxgXci0+PTSsdXX0a/WCcQdf9y
	d8NY8POLpU6xlmAqidKttKeCvo8CDmMuRS6Hgq0Q6L+Z7aJar4YU5WrFJYH/+8Q1bD7cj6Ud93q
	O7CSYNjx5P1k0/YJNXHlBAWKfw4zXDV2xuXslmTR0i0bdrK2Ww/Ne3BddzdL5YY4H5LZ08yzBTM
	SqQFb9+GZojAJARURhEUgiU6gpr6db8v7XmIGoqoLg9e0nKba/l7yPh0txEaHq9w+VM/KlJEhuk
	9vuT/q5nb8VimmfFTM+x9y9+TJP7AxoKxJGUxNA2p7b5fVL8lwGiAbPODZbRU9l5sBp26H//MvX
	snx++6VIaU4CwbEusVtz6ToAEUT/L1P1/PxnWqnNK8fgv0G78fyfaxIQMkE8mbo5d/pRRP9l9Xo
	xGLEaXo2XNZYWCCZKFp8fmuFt4GhkOg8A3PjZOGrLoono61JSb5vh4vGBbCAXgkGM6n5HoaOoqm
	3MLHKS3/tWjg3xZz0vc1W
X-Received: by 2002:a05:600c:8b48:b0:4a2:a3b:7aa8 with SMTP id 5b1f17b1804b1-4bbeb6eefb8mr215061195e9.3.1796634186690;
        Mon, 07 Dec 2026 01:03:06 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17cd773sm127982035e9.3.2026.12.07.01.03.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:03:05 -0800 (PST)
Date: Mon, 7 Dec 2026 09:03:01 +0000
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
Subject: Re: [PATCH v3 1/3] KVM: arm64: Check PGD alignment when creating a
 pVM
Message-ID: <axZ2Rf8pk9ghwNpM@google.com>
References: <20261207085456.3756860-1-fuad.tabba@linux.dev>
 <20261207085456.3756860-2-fuad.tabba@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207085456.3756860-2-fuad.tabba@linux.dev>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_010310_134764_6802EA2E 
X-CRM114-Status: GOOD (  24.61  )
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

On Mon, Dec 07, 2026 at 08:54:54AM +0000, Fuad Tabba wrote:
> From: Quentin Perret <qperret@google.com>
> 
> Martijn reported a hypervisor crash when providing pKVM with an
> undersized PGD allocation. Indeed, although the size of the PGD
> allocation at EL2 is not under host control, a smaller host-side
> allocation can lead to providing pKVM with a misaligned PGD, which will
> cause the guest stage-2 init to fail in a bad way. Specifically,
> guest_s2_zalloc_pages_exact() expects a successful allocation from
> hyp_alloc_pages(), which can only happen if the pool has been pre-filled
> with a physically aligned high-order page.
> 
> In order to guarantee allocation success in this path, check the
> host-provided PGD alignment early on.
> 
> Fixes: 60dfe093ec13 ("KVM: arm64: Instantiate guest stage-2 page-tables at EL2")
> Reported-by: Martijn Bogaard <martijnbogaard@google.com>
> Signed-off-by: Quentin Perret <qperret@google.com>
> [fuad: Returned -EINVAL, with the check ahead of hyp_alloc(). Cast
>  pgd_hva, updated the comment and the Fixes: target. Made
>  guest_s2_zalloc_pages_exact() return NULL on a failed allocation.]
> Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
> ---
>  arch/arm64/kvm/hyp/nvhe/mem_protect.c | 3 +++
>  arch/arm64/kvm/hyp/nvhe/pkvm.c        | 8 ++++++--
>  2 files changed, 9 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/arm64/kvm/hyp/nvhe/mem_protect.c b/arch/arm64/kvm/hyp/nvhe/mem_protect.c
> index d4c332a918035..bdcd0083b9d3c 100644
> --- a/arch/arm64/kvm/hyp/nvhe/mem_protect.c
> +++ b/arch/arm64/kvm/hyp/nvhe/mem_protect.c
> @@ -186,6 +186,9 @@ static void *guest_s2_zalloc_pages_exact(size_t size)
>  {
>  	void *addr = hyp_alloc_pages(&current_vm->pool, get_order(size));
>  
> +	if (!addr)
> +		return NULL;
> +
>  	WARN_ON(size != (PAGE_SIZE << get_order(size)));
>  	hyp_split_page(hyp_virt_to_page(addr));
>  
> diff --git a/arch/arm64/kvm/hyp/nvhe/pkvm.c b/arch/arm64/kvm/hyp/nvhe/pkvm.c
> index fc0475f0877d1..03e530e15b4a2 100644
> --- a/arch/arm64/kvm/hyp/nvhe/pkvm.c
> +++ b/arch/arm64/kvm/hyp/nvhe/pkvm.c
> @@ -892,8 +892,8 @@ void teardown_selftest_vm(void)
>   *
>   * host_kvm: A pointer to the host's struct kvm.
>   * pgd_hva: The host va of the area being donated for the stage-2 PGD for
> - *	    the VM. Must be page aligned. Its size is implied by the VM's
> - *	    VTCR.
> + *	    the VM. Must be aligned to its size, which is implied by the
> + *	    VM's VTCR.
>   *
>   * Return 0 success, negative error code on failure.
>   */
> @@ -924,6 +924,10 @@ int __pkvm_init_vm(struct kvm *host_kvm, void __kern *pgd_hva)
>  
>  	vm_size = pkvm_get_hyp_vm_size(nr_vcpus);
>  	pgd_size = kvm_pgtable_stage2_pgd_size(host_mmu.arch.mmu.vtcr);
> +	if (!IS_ALIGNED((unsigned long)pgd_hva, pgd_size)) {
> +		ret = -EINVAL;
> +		goto err_unpin_kvm;
> +	}
>  
>  	hyp_vm = hyp_alloc(vm_size);
>  	if (!hyp_vm) {
> -- 
> 2.47.3
> 

Reviewed-by: Vincent Donnefort <vdonnefort@google.com>

-- 
Vincent

