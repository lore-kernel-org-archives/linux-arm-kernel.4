Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6E07606A6A8
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 10:31:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1bN4Fior;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XdhJWmV0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LrbLW0XP4prhXKf+YT9Bk36QMaWmZEv6tEIX7Vj9gFQ=; b=1bN4FiorZWEFVM1vNM+FmTaIn3
	ATwCSj2E9SuTBW5UXdnIGOoMoFw+28lbQbp4ibMHrbZq8hRlGjDp48ZrbzqdL6h3fP+UouknMb0mT
	jDk5ajTgtsD1n7yBCu8bNMKciFSdUPmMR6iZ0LafgvsrAyrAEMNgIt55Q8PPHxaMielcwDzRDxoX2
	LhZJkCC1cLfasm6KiX1yCS0U6Mg9BWnovd5I9A5EuW+9iel6zFfR/HcXUSA//u3zrKnqltVEbjllP
	qKJPJdxXBQH77HjIO5boIJBb2okMEJEfmAnsXq9s2YFDwc5mrdGsHLmew5O0GWxCqbx+p+rfcECI3
	2AFnVZ2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfx99-0000000APPB-3Sv5;
	Tue, 22 Dec 2026 10:31:07 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfx8s-0000000APKd-0ttY
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 10:30:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D8F964374B;
	Tue, 22 Dec 2026 10:30:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E8951F000DD;
	Tue, 22 Dec 2026 10:30:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797935449;
	bh=LrbLW0XP4prhXKf+YT9Bk36QMaWmZEv6tEIX7Vj9gFQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XdhJWmV0rXb43r3E+QNE76+u2W8DJTy3CvDDfzCAEmhV5p7N07TR7ct9vbesxu986
	 innkLerRrmtQwYxy+RTkdfNUX4H7o0LONvEmR3zmVaTeVry2CCUO7+0nCvqts69wdI
	 Rq9kSLYGsoevtkD2E1ThHN3+8T/U0X9EFDnDJlJ+RMJpe0Ar9tjG+moHBkFFdSvrvL
	 Lro6aqJXX2bIFXs13D+cTJq3smf4WWJW2K7d0Gg9P3JpPw50FRg+e4zH+4n9AUO0AJ
	 Mi6UnGKZDB4xGrPruK5iuDjvgGhSXvIjrMs4FGiTtqp08Ikf+DXdVMszqYtVjv2E5x
	 HjJSVd4TFZlgg==
Date: Tue, 22 Dec 2026 10:30:42 +0000
From: Will Deacon <will@kernel.org>
To: Fabricio Akio <fabricioakio@gmail.com>
Cc: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
	Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Val Packett <val@packett.cool>,
	linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v5 02/21] iommu/arm-smmu: Add interconnect bandwidth
 voting support
Message-ID: <aypRUlGOmcN63u9-@willie-the-truck>
References: <20261201-smmu_interconnect_addition-v5-2-4d22c4b85e30@oss.qualcomm.com>
 <20261222015853.1089366-1-fabricioakio@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222015853.1089366-1-fabricioakio@gmail.com>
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 10:58:42PM -0300, Fabricio Akio wrote:
> On Tue, Dec 01, 2026 at 09:01:32PM +0530, Bibek Kumar Patro wrote:
> > @@ -659,6 +699,8 @@ static const struct arm_smmu_impl qcom_adreno_smmu_500_impl = {
> >  	.alloc_context_bank = qcom_adreno_smmu_alloc_context_bank,
> >  	.write_sctlr = qcom_adreno_smmu_write_sctlr,
> >  	.tlb_sync = qcom_smmu_tlb_sync,
> > +	.runtime_resume = qcom_adreno_smmu_runtime_resume,
> > +	.runtime_suspend = qcom_adreno_smmu_runtime_suspend,
> >  	.context_fault_needs_threaded_irq = true,
> >  };
> 
> In fc543b428340 as applied, and in next-20261221, these two lines are in
> qcom_adreno_smmu_v2_impl, not in qcom_adreno_smmu_500_impl. The hunk's
> context is the same in both structs, and git apply of this mail on
> fc543b428340^ puts it in the first one (offset 27, the other hunks 33
> and 37).
> 
> So qcom_smmu_500_impl0_data gets the path in icc_init and
> qcom_adreno_smmu_500_impl never votes on it. I have no SMMU-500 board
> to test.

Thanks, this is probably due to a conflict with the identity domain stuff
which initially broke the build :(

I also can't test any of this stuff, so I'll have to rely on the Qualcomm
folks to send a fix for this if it's broken, as it's now in Linus' tree.
I'm also going to be away until the 4th.

Will

