Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27222606A338
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 15:19:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jNz/jYxj;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VMy0KpB/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EjzCO97tosNlgWfng5nGn6aKeIlMpEMt2yh4Tf5m7JU=; b=jNz/jYxj6zig1Y
	taxnbFU53YGZjS7mCCXkg0eAWDagEe5OWr8lqSqxJad/NMih2SL/+lCFNplJM8kRY0BgR82PdEYDw
	cHZDXE9yv4oE4b8XOCRFaB+cD+hQwKseT0QVYV5sr+dqi5O+GAlaZQdcGwNTJewDbKq3XIlmu27Lp
	pln3QpqDzH0OSt/B7j+aNtrK9CfGNuPfGmWMvr1xuAB444PiZSIoqv7rp0y9n8hSe36j1Tw0luV/G
	nBUaT2FcfSj5dy9Sm2orH0sTG7cqE/J0T2eZ2XaLs47dG9GcRr0QQ/eYNr+4vXQM7YDg3gRhek112
	6EtEMAhZQ3uJnu3Uywag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7px-000000081vK-2ZPC;
	Mon, 14 Dec 2026 15:19:37 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7op-000000081VL-0spY
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 15:18:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9FE3D621BD;
	Mon, 14 Dec 2026 15:18:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83B441F01573;
	Mon, 14 Dec 2026 15:18:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261506;
	bh=EjzCO97tosNlgWfng5nGn6aKeIlMpEMt2yh4Tf5m7JU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VMy0KpB/c5kC2+tpIz3ihN18mZWKTLX83VFhDvVHq8yMgGh6ew/UErem+vuu4WnMk
	 Bsbsx5j7YqPuaAu0C7CQeehDNOiMK88gchIMu1Z08Iwd/pY8NTthC3ViXCseDRHqo/
	 TF7/cedklVjhWLLLzSXB5jwaqcu9WI1ZGIP4L5RrZ8OjLoWIKLRpirPuvlQwQanxh7
	 t4H2vJiL/q0yjD+Z3L0BUi3ms+19IKrnkHf4BM9OrMyCz5D9uDUTomknzvR4G2HPX7
	 LPWWHUiUZ88cWgEBPn12r9ytaKX4Rii7swUwQKH8cFFT53YWelp6jIeSuuEDppl/yL
	 0pl96jQTsVK4A==
From: Will Deacon <will@kernel.org>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Nicolin Chen <nicolinc@nvidia.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	robin.murphy@arm.com,
	joro@8bytes.org,
	praan@google.com,
	kevin.tian@intel.com,
	smostafa@google.com,
	linux-arm-kernel@lists.infradead.org,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	jamien@nvidia.com,
	kas@kernel.org,
	Cristian Prundeanu <cpru@amazon.com>,
	Breno Leitao <leitao@kernel.org>,
	xueshuai@linux.alibaba.com,
	john.garry@arm.com
Subject: Re: [PATCH v13 00/12] iommu/arm-smmu-v3: Adopt the crashed kernel's stream table for kdump
Date: Mon, 14 Dec 2026 15:17:03 +0000
Message-ID: <179725373162.418900.6691346780114098809.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1794942324.git.nicolinc@nvidia.com>
References: <cover.1794942324.git.nicolinc@nvidia.com>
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

On Tue, 17 Nov 2026 11:21:17 -0800, Nicolin Chen wrote:
> When transitioning to a kdump kernel, the primary kernel might have crashed
> while endpoint devices were actively bus-mastering DMA. Currently, the SMMU
> driver aggressively resets the hardware during probe by clearing CR0_SMMUEN
> and setting the Global Bypass Attribute (GBPA) to ABORT.
> 
> In a kdump scenario, this aggressive reset is highly destructive:
> a) If GBPA is set to ABORT, in-flight DMA will be aborted, generating fatal
>    PCIe AER or SErrors that may panic the kdump kernel
> b) If GBPA is set to BYPASS, in-flight DMA targeting some IOVAs will bypass
>    the SMMU and corrupt the physical memory at those 1:1 mapped IOVAs.
> 
> [...]

Applied to iommu (arm/smmu/updates), thanks!

[01/12] iommu: Pass in NULL old_domain when attaching a deferred device
        https://git.kernel.org/iommu/c/a9b73038eb67
[02/12] iommu/arm-smmu-v3: Init the vmid_map ida before the stream table setup
        https://git.kernel.org/iommu/c/b9ad69fab7dd
[03/12] iommu/arm-smmu-v3: Make the ASID space per SMMU instance
        https://git.kernel.org/iommu/c/a08e4bbf3c56
[04/12] iommu/arm-smmu-v3: Pack the MSI vectors of the used sources
        https://git.kernel.org/iommu/c/398b769b2b91
[05/12] iommu/arm-smmu-v3: Add ARM_SMMU_FEAT_EVTQ for the event queue
        https://git.kernel.org/iommu/c/c318565195f8
[06/12] iommu/arm-smmu-v3: Disable the EVTQ and the PRIQ in a kdump kernel
        https://git.kernel.org/iommu/c/222929e9aaae
[07/12] iommu/arm-smmu-v3: Add ARM_SMMU_OPT_KDUMP_ADOPT for kdump kernel
        https://git.kernel.org/iommu/c/f8acfa9335e5
[08/12] iommu/arm-smmu-v3-kexec: Reserve crashed kernel's ASIDs and VMIDs
        https://git.kernel.org/iommu/c/9621cf74f160
[09/12] iommu/arm-smmu-v3-kexec: Implement is_attach_deferred()
        https://git.kernel.org/iommu/c/8337164396a2
[10/12] iommu/arm-smmu-v3: Retain CR0_SMMUEN during kdump device reset
        https://git.kernel.org/iommu/c/b3a561ca8d27
[11/12] iommu/arm-smmu-v3: Skip RMR bypass for kdump adoption
        https://git.kernel.org/iommu/c/5347b8955ab9
[12/12] iommu/arm-smmu-v3: Detect ARM_SMMU_OPT_KDUMP_ADOPT in probe()
        https://git.kernel.org/iommu/c/b172e4224c90

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

