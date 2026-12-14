Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7630606A68B
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 15:18:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2Wl4DYzl;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jKygDNo1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mJvCfF5UaKEyk32lcv69VTY+4A9cCMi+43QNkx75Tjc=; b=2Wl4DYzlWKm4lC
	LUVuIfz0lPCtXq41ZQHynz9edRJDTOTzT8DTyj3oyjX/0wCMYZ01+dL2D7uEqUeaTl2+gfFgbgymr
	p4p24YqWWXeu6SGd8Qg4OGzBR7ABsXbX5Y21KtKKLER08wgoPEWfKO4Wu82lf7epYw2X4k8h26buT
	ppyYMVvgPRInBbYFHaHMVnl6AK0iJxgqH9oM/O1HRCIr4htIkQ8s3MC5NKqBIo2+0o5Mlly52Dh0D
	Ef3lx5IZbSjYUyFlxW6JyPdGsfCo6pG6/ExjMOu1mrEq5jdr3S0k0F2LUGdTWRI9Uwnl8scNvfzCy
	1NOjGFOLoj7MTGfD9fiA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7oQ-0000000815O-0kPM;
	Mon, 14 Dec 2026 15:18:02 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7oL-0000000812Y-24b3
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 15:17:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 42B744220A;
	Mon, 14 Dec 2026 15:17:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BC8B1F01563;
	Mon, 14 Dec 2026 15:17:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261477;
	bh=mJvCfF5UaKEyk32lcv69VTY+4A9cCMi+43QNkx75Tjc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jKygDNo1lMffxveoattVQpOORKlwqsdIy2WZU0G3pLNK4YXUk7cvuHbgmdptmEu4p
	 7psZ63gI+b0jG6c8z1d03YGdnYPjjcW28LOJ5aHVEXUH4xkchOK4zuisJ95nk7Fcoh
	 3f/NCSLlpKM+gunmzKnL1ticth8XaGQUX8WWcFyPB+UTJNgmKPkQ2yaWR06pBgVsrB
	 JnuEVy3ZnOKQLhKUVLPCGaCQya6vppsV+ALx7RHYiOjzfNhkOgizvB4pjpk8AcjFyz
	 aL3gkqBvZvACgq9n+FpQMqXlztvtn6a1e0yQKS4BGq+V4c2QziYkE2LPN5syQMtnW0
	 gaHP/j5Qu0drA==
From: Will Deacon <will@kernel.org>
To: thierry.reding@kernel.org,
	joro@8bytes.org,
	robin.clark@oss.qualcomm.com,
	konrad.dybcio@oss.qualcomm.com,
	dmitry.baryshkov@oss.qualcomm.com,
	Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	vdumpa@nvidia.com,
	robin.murphy@arm.com,
	m.szyprowski@samsung.com,
	sibi.sankar@oss.qualcomm.com,
	linux-tegra@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH] iommu/arm-smmu: Zero the extended implementation structure
Date: Mon, 14 Dec 2026 15:16:57 +0000
Message-ID: <179725309456.411353.15349110314611652514.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209111824.3059787-1-gopikrishna.garmidi@oss.qualcomm.com>
References: <20261209111824.3059787-1-gopikrishna.garmidi@oss.qualcomm.com>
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

On Wed, 09 Dec 2026 03:18:24 -0800, Gopikrishna Garmidi wrote:
> arm_smmu_impl_init() implementations grow the arm_smmu_device that the
> core driver allocated with devm_kzalloc() into a larger private
> structure with devm_krealloc(dev, smmu, sizeof(*priv), GFP_KERNEL).
> krealloc() semantics only preserve the old contents, the added bytes
> are not cleared unless __GFP_ZERO is passed.
> 
> For the Qualcomm implementation this leaves bypass_quirk, bypass_cbndx
> and stall_enabled uninitialised. bypass_quirk is only ever set, never
> cleared, so stale slab contents can enable the S2CR bypass quirk on a
> SoC that doesn't need it and rewrite every bypass/fault S2CR entry.
> Garbage in stall_enabled can set CFCFG on arbitrary context banks.
> Whether it triggers depends on the slab contents and size class slack,
> and init_on_alloc=1 hides it.
> 
> [...]

Applied to iommu (arm/smmu/updates), thanks!

[1/1] iommu/arm-smmu: Zero the extended implementation structure
      https://git.kernel.org/iommu/c/47c509ac9b81

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

