Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9279A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 11:08:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=le5MG+FA;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PrPy5nid
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rEdraa+5r0SuVSPt35CK5AhLJ4xkpTpb4qwRVRaazd4=; b=le5MG+FAEhezDJinXn2Jxz8u+5
	P/tzDx6HuYCgCLND26kFYqv5J1twD7fprV9r4gx1JZ5PsRXvHfeIKCNdW0tPb68LmGYbA9mELGW8e
	9sI/6ydZEeFXdmPUN+IKe+V/WvLUD2XqhD5/LAIpqSTF8W1x2l1ZVUkOuvdTcxZm3sDIkVUpQuV63
	g0YOylixfuyrwJ2ZoVwRyVVARgcQI1XCm248ocbECsoqxZfOgqSoM+EIUXCZGWiWiiR/c76OezYch
	DYsSPA0L7YqIxnyLdmrAVFY7f0ScBm81WTu/QkJ1RchXwom13zSl0dCdvAR2SdeCHFOP5UbxJaqrv
	uV6uwmkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhaT-0000000BA67-2Ylv;
	Wed, 02 Dec 2026 10:29:21 +0000
Received: from mail-ed1-x534.google.com ([2a00:1450:4864:20::534])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhaQ-0000000BA53-0a3D
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:29:20 +0000
Received: by mail-ed1-x534.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so16287907a12.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 02:29:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796207356; x=1796812156; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rEdraa+5r0SuVSPt35CK5AhLJ4xkpTpb4qwRVRaazd4=;
        b=PrPy5nidwWFz53bCN0pRuAjWU1LtehnyhgZxEAzkGnkk+AM8vh+DuDgJtSAp/wAhDM
         OrRIJdvQYXFL6FT7wRUIAaN1uhvRT57wb/0vaZw5eNZjIUUtUIPek3hqvBIRgEuL3A3d
         pSQTOF/nH9PkWqCPB+zRW1bTot3gYm289a2XQGnHwqAZqRJSoGbwe/vC+S1FMuPzgura
         T1O1Js2i7BdfWkTjM8rW4iyc5BRcd5FrL7codN67zZtfE7OruoGj1k167Vd5jBYPmus/
         MnTWP+E59s7OUaUt7W3Jelq+PhpoZEHcVn/y2+x2iRMGDCMsKlIR6toPsLKZhWawa+Av
         LAMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207356; x=1796812156;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rEdraa+5r0SuVSPt35CK5AhLJ4xkpTpb4qwRVRaazd4=;
        b=AcCwBwxz89JOB4ZQjuDAwsODX+4XO/a6mu1HH5GNM0GbYh2+yPejhHWcq5rLcEgOe/
         wtsy/LMntsfzsjfmJILJT+K4M7cduRXXoE5iFE4p/bKN+NEzrCb8RA6wqlGM0/qbs72l
         pFAVCjR4KpP4Qo2PtWL31LygTvnH6D/ISu0XxpsLYJU7fxUAHp8eXy+zU6GG+cMgYedm
         ejuWzNxQDSZMgbd65BbG1vSJefJwY1RI0fzRjJS6VxIAIx698iRLbrTDRIFjYbdsRFB3
         nEOhZm3O0/zr/54ohBI0+CVnwmgLbR9QKHas+q0r9jTw74mGIlFh8fTHNqApfQRuDOEo
         LrHA==
X-Forwarded-Encrypted: i=1; AL+hErFxDgWn4pQi1w//8mbMe6DGKLW92l75a1NrCkHF8XKFGhByso8+8X4LdxemH6uQeuxvmfuDfGRS576u/DpunQJi@lists.infradead.org
X-Gm-Message-State: APuU4Z/uNznff0gAL++smdMNc2L0M1a9/fueLxaGRjz6ksl3dSMCDXYo
	xoMDBNvJ1OXEbMX+0Crr2rfbro/7oGS3+iUYyit09sZLR9zEXuhSmHlHFwJQr21x1Q==
X-Gm-Gg: AZFdTZfxoKeJTo5np60pzvf7igWMrH/I2Gp+VvbJwrG99hy/U0T+tnBDsspcGuCtl0o
	DtJEDOz1DwOOheM7+QIBIHtxYYWBV/rDsLzegBcvTQzwcgkKVL/wUC20WUMY5udwLsL0uMfuy29
	MGLe/tf0ytboWH1HCCM0mJCMOcE/7/MCIbLMwe4S6tn6MyosSOXGiMnUq7ylwMKz6QrprgtpT7i
	BwYUG/JMg7/AInrNvJqZtVFwufbVzlWa09mL24zB0kc9A3A2UG5B6y8FdW9X0dOUrtIjg33LKkm
	s0zmbbvBx5DjrIhDmPoz805c/ZISV5BNQ3Pq0CozPeOqjce7nhUyZdNmL9Xmaegc1A3jEfYGrHG
	72O9u4KxvUZ1H7wGDeutBEfzsiCE+7u6xi/ucl71HhJMUHpRafkw4lnKy1CnpizbeNMDm6jhcDK
	udUFkIjMnYEZda0MNxUX9biUyszBBC/wFEbPQXyDwW/JFo8zAks47c2BcOjekceNybcDgM4wmw3
	6iR5PQUCJZFLKwqYIbDv8QrqExFwefUBZKkWQRg8LGkN73cWnSWslumP/c5FyyYwFSjI4hekoj9
	XFKr6XmjBDZ3K/62pq6QBgWvA9I9Vzzz2Ux4xu5DcqzRYUNuJKFqGX89+/al++2T8sjB/nq9t8B
	67/t7aLOpJqApZPUK59lWYnllWnrt4sc6bko4Uf9vig==
X-Received: by 2002:a05:6402:617:b0:6bb:7b26:d01a with SMTP id 4fb4d7f45d1cf-6bb7b26d542mr10495679a12.11.1796207355620;
        Wed, 02 Dec 2026 02:29:15 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e362bdsm16598014a12.5.2026.12.02.02.29.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:29:15 -0800 (PST)
Date: Wed, 2 Dec 2026 10:29:11 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Oliver Upton <oupton@kernel.org>
Cc: maz@kernel.org, kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, joey.gouly@arm.com,
	seiden@linux.ibm.com, suzuki.poulose@arm.com, yuzenghui@huawei.com,
	catalin.marinas@arm.com, will@kernel.org, kernel-team@android.com,
	fuad.tabba@linux.dev, qperret@google.com, weilin.chang@arm.com,
	Keir Fraser <keirf@google.com>
Subject: Re: [PATCH v5 01/25] KVM: arm64: Prefault host stage-2 entries on
 block split
Message-ID: <aw_y908RvlnWvitt@google.com>
References: <20261130155710.2371874-1-vdonnefort@google.com>
 <20261130155710.2371874-2-vdonnefort@google.com>
 <aw54llFXNzDrtnTP@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw54llFXNzDrtnTP@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_022918_197207_6ED7AEF4 
X-CRM114-Status: GOOD (  23.88  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 11:34:46PM -0800, Oliver Upton wrote:
> Hi Vincent,
> 
> On Mon, Nov 30, 2026 at 03:56:45PM +0000, Vincent Donnefort wrote:
> > +	pa = ALIGN_DOWN(ctx->addr, kvm_granule_size(ctx->level));
> > +	for (i = 0; i < PTRS_PER_PTE; ++i, ++ptep, pa += kvm_granule_size(ctx->level + 1)) {
> > +		kvm_pte_t pte = kvm_init_valid_leaf_pte(pa, block_pte, ctx->level + 1);
> > +
> > +		/*
> > +		 * Skip ptes in the range being modified by the caller if we're
> > +		 * installing last level entries. Otherwise, we need to
> > +		 * temporarily put in a valid mapping to make sure the
> > +		 * prefaulting logic is triggered on the next
> > +		 * stage2_map_walk_leaf(). This adds an unnecessary TLBI as
> > +		 * we'll presumably re-break the freshly installed block, but
> > +		 * that should happen very infrequently.
> > +		 */
> > +		if ((ctx->level < (KVM_PGTABLE_LAST_LEVEL - 1)) ||
> > +		    (pa < ctx->addr) || (pa >= ctx->end)) {
> > +			*ptep = pte;
> > +			if (counted)
> > +				ctx->mm_ops->get_page(ptep);
> > +		}
> 
> So the aim of doing a custom split function rather than reusing
> kvm_pgtable_stage2_split() is eliding the temporary mappings? I'd
> rather we have a single implementation of "replace block with fully
> mapped table".
> 
> Thanks,
> Oliver

Alright, let me try something. I should be able to reuse most of
kvm_pgtable_stage2_split(). 

-- 
Vincent

> 
> > +	}
> > +}
> > +
> >  static int stage2_map_walk_leaf(const struct kvm_pgtable_visit_ctx *ctx,
> >  				struct stage2_map_data *data)
> >  {
> >  	struct kvm_pgtable_mm_ops *mm_ops = ctx->mm_ops;
> > +	struct kvm_pgtable *pgt = data->mmu->pgt;
> >  	kvm_pte_t *childp, new;
> >  	int ret;
> >  
> > @@ -1053,6 +1095,9 @@ static int stage2_map_walk_leaf(const struct kvm_pgtable_visit_ctx *ctx,
> >  	if (!childp)
> >  		return -ENOMEM;
> >  
> > +	if (pgt->flags & KVM_PGTABLE_S2_IDMAP)
> > +		stage2_map_prefault_idmap(ctx, childp);
> > +
> >  	if (!stage2_try_break_pte(ctx, data->mmu)) {
> >  		mm_ops->put_page(childp);
> >  		return -EAGAIN;
> > @@ -1151,6 +1196,7 @@ int kvm_pgtable_stage2_annotate(struct kvm_pgtable *pgt, u64 addr, u64 size,
> >  		return -EINVAL;
> >  
> >  	ret = kvm_pgtable_walk(pgt, addr, size, &walker);
> > +	dsb(ishst);
> >  	return ret;
> >  }
> >  
> > -- 
> > 2.56.1.839.g22a8290db9-goog
> > 
> > 

