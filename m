Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DB46606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 15:19:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TrQ/8cpv;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aGCg6iA6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UEMlglhpo9nalEpuemmtc6ivDMUVORcwMg46EoLOLK0=; b=TrQ/8cpvdu0ORk
	C6dg658XRpvTJccLcTBrVsGVLNta1PUKko0u+jRxM0maEQa8TfXIrWipkUgDCUpTBoISuQ4xmr7k0
	6D9coOy0pZLtpgsWEphPOAXMeJXnbaLHh7ZbFWrWLVAxv6kNOA5FkM2hBi43vFQZChfI/J+viCv6z
	nOIrtRa+UkEbg+e1jNzJFb7YqSZq82zYZeVVbzRma7vVrk7/ITcbKaU7/t5o75mZYZhMC8fgJr0tq
	R4YyQnm03c5yrLt3QnFbGAlocVfRMnymlCfnB+AO46TxEhqQhhMyaxhz76hyPkmrMWEg0aGtiPXuM
	uidO0rLbaut/CpbCHWpg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7px-000000081v4-0t9r;
	Mon, 14 Dec 2026 15:19:37 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7oP-0000000813p-3Vgg
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 15:18:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3D4E8621BD;
	Mon, 14 Dec 2026 15:18:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA6231F00936;
	Mon, 14 Dec 2026 15:17:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261480;
	bh=UEMlglhpo9nalEpuemmtc6ivDMUVORcwMg46EoLOLK0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aGCg6iA6Xb+w8GCTaD7Iyvk0zCDVmPBSLr9kWiA7juaxQTKqx51kapgTa31s4BV0b
	 ZXSf4jeJOkHQNLuQo45Vp0Gi20X+31CE8ZrwBvoCCJdEmsHQxBP1SxOdGvA42pxFCF
	 EgzFonDasLqC43Nplo1KCsiDV+NmvUQh74m96NvdH8cSGP+AJ0Wx7nW4ASZWsn4yZJ
	 WQwv4IQoumYA60vVqcuGf2m7vfUO1kZIranx+r57kr9WrckzOQEmG2G+nNAzsTKDoI
	 jfKu8RHkOrwC8hizizNZemz8vvXzeWCvXRz9/RDp4sbzcl1lUTfRziviXxh+pY3sB0
	 Vt6Qdt+T4yTkA==
From: Will Deacon <will@kernel.org>
To: iommu@lists.linux.dev,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Jean-Philippe Brucker <jpb@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Robin Murphy <robin.murphy@arm.com>,
	Jason Gunthorpe <jgg@ziepe.ca>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	David Matlack <dmatlack@google.com>,
	Nicolin Chen <nicolinc@nvidia.com>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	patches@lists.linux.dev,
	Pranjal Shrivastava <praan@google.com>,
	Samiullah Khawaja <skhawaja@google.com>,
	Mostafa Saleh <smostafa@google.com>
Subject: Re: [PATCH v9 0/2] Organize the SMMUv3 invalidation flow so iommupt can use it
Date: Mon, 14 Dec 2026 15:16:58 +0000
Message-ID: <179724879321.266379.16499102502586830541.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <0-v9-e1637b95096d+d83ffe-smmu_tlbi_jgg@nvidia.com>
References: <0-v9-e1637b95096d+d83ffe-smmu_tlbi_jgg@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 09 Oct 2026 17:14:16 -0300, Jason Gunthorpe wrote:
> This is the last two patches Will didn't pick up from this series
> 
> See the original cover letter at:
> 
>  https://patch.msgid.link/r/0-v8-1eaaed5e0433+3d3d2d-smmu_tlbi_jgg@nvidia.com
> 
> v9:
>  - Rename arm_smmu_compute_ttl() to arm_smmu_compute_range_ttl() for
>    clarity
>  - Fix the arm_smmu_tlb_inv_walk() to compute
>       tlbi.table_levels_bitmap = GENMASK(level, 1);
>    To be clear what the call contract is
>  - No functional change, rebase on latest smmu/updates
> v8: https://patch.msgid.link/r/0-v8-1eaaed5e0433+3d3d2d-smmu_tlbi_jgg@nvidia.com
>  - Revise some comments/commit messages
>  - Rebase onto smmu/updates and resolve a conflict
> v7: https://patch.msgid.link/r/0-v7-e84261bbe7cd+2ea80b-smmu_tlbi_jgg@nvidia.com
>  - Remove "RIL" in favor of "range inv" or "range invalidate"
>  - No functional change, only renames, reflows, etc.
> v6: https://patch.msgid.link/r/0-v6-9cd17417d355+281836-smmu_tlbi_jgg@nvidia.com
>  - Rebase to v7.3-rc3
>  - Add helpers arm_smmu_pt_level_to_lg2sz(), arm_smmu_pt_lg2sz_to_level(),
>    arm_smmu_range_inv_calc_scale(), arm_smmu_range_inv_calc_num()
>  - Remove unused leaf_only
>  - Combine has_range_inv and range_inv_scale_max
>  - Clarify comment on arm_smmu_iotlb_sync()
> v5: https://patch.msgid.link/r/0-v5-b810cf379bfc+13d738-smmu_tlbi_jgg@nvidia.com
>  - Rebase to v7.3-rc1
>  - Fix the SVA CONT errata interaction
>  - Remove over invalidation, instead use two overlapping range invalidations
>  - Reflow patches around the errata work around
>  - Fix a race when eliding INV_TYPE_S2_VMID_S1_CLEAR
> v4: https://patch.msgid.link/r/0-v4-1802653d8886+492-smmu_tlbi_jgg@nvidia.com
>  - Rebase on latest smmu branch (accomodate already merged IDR5_DS changes)
>  - Fix iopte_size typo in interior patches
>  - Tidy arm_smmu_ttl_addr_align() some more
> v3: https://patch.msgid.link/r/0-v3-4e7f64f4e094+85e-smmu_tlbi_jgg@nvidia.com
>  - Carry the base translation granule in the TLBI description and pass the
>    domain separately
>  - Invalidate the leaves when doing a table invalidation too, corrects a
>    missed invalidation but means we don't do anything about the duplicate
>    invalidations.
>  - Simplify the control flow in a few places
>  - Clarify the TTL derivation and accomodate DS
> v2: https://patch.msgid.link/r/0-v2-43074a57a53a+fb95-smmu_tlbi_jgg@nvidia.com
>  - Rebase to v7.2-rc1
> v1: https://lore.kernel.org/all/0-v1-5b1ac97a5403+6588f-smmu_tlbi_jgg@nvidia.com/
> 
> [...]

Applied to iommu (arm/smmu/updates), thanks!

[1/2] iommu/arm-smmu-v3: Change how the tlbi describes the invalidation
      https://git.kernel.org/iommu/c/7ee96fdb091f
[2/2] iommu/arm-smmu-v3: Support the DS expansion of range invalidation SCALE
      https://git.kernel.org/iommu/c/241a0b590308

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

