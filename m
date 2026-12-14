Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D0E8606A329
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 15:18:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LBYKqhf+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kz4Uku58
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZiXM/PPeXuPfoHGr1VF5+L7yWVgXVdFw9+VyhC6g70g=; b=LBYKqhf+lurvSV
	LVTt1LytlJBZqkd3BRrFPCO4HOarcUkeZJcA4jzcol26r2oijUmJJ88foUc17wlB/dZkxFsgsPOLt
	LiYOhw4n3QVzbVPXAl10u9nD/V4UTN6u0zlMccJl4BR3/K6ch7gbxk5L/yGz6W8aKWMRCN8JXV1Uf
	ZZTA4z/0t+PiyV5FrZY7NqCGkelCYggwa+Zm5exePoQE32pOs0kaEm2g1oZayYqVsSSpmBVT64Uxb
	K4AgF4XHbREZA+45RgdC4MLuiLMcWs1VtiuWd6CS2/31vT42o4bWezloMkG2pioK1ZYc521FEDFpZ
	UWJ0qboEqMTwRlkK+2bA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7oP-0000000814P-2p0K;
	Mon, 14 Dec 2026 15:18:01 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7oD-000000080yB-3odP
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 15:17:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A6F5E454A7;
	Mon, 14 Dec 2026 15:17:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85B831F00936;
	Mon, 14 Dec 2026 15:17:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261469;
	bh=ZiXM/PPeXuPfoHGr1VF5+L7yWVgXVdFw9+VyhC6g70g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Kz4Uku58UIjDOlcdiC5vW6V3pdZuto3Wua3jViCZUaCGNuM6ux4ElPTDonANAlX6d
	 Uhyz2WJctYLtiHPB4n/B3IiMbQQVe2N+SBRdURXEQTE4cjkr8DXqrbX/R/xC38uJCy
	 oLggt9AyndlZ8dxft0Ya7Uw/Y4XbCnVt4GTXuwH4fWByWYG9q8cTtGvfmhaGx78bo4
	 m1NA7ElE1K/WsIRw2xNI6gk2si+SF7DWips0n+UE5T2oQw7hwQoO1NGM2/Ziet5dWs
	 dhFIFRMAN2cjGpxKf3sc6hpM/MsbSJ9M+ECos3dft73eZbVgcwqJrrXzhqrqBo+KKA
	 ZlvDw/svCAu+A==
From: Will Deacon <will@kernel.org>
To: Thierry Reding <thierry.reding@kernel.org>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Elkin Cruz <elkin@google.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	Krishna Reddy <vdumpa@nvidia.com>,
	Robin Murphy <robin.murphy@arm.com>,
	linux-tegra@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	llvm@lists.linux.dev,
	irogers@google.com,
	stable@vger.kernel.org
Subject: Re: [PATCH] iommu/arm-smmu: Fix use-after-free in nvidia_smmu_impl_init()
Date: Mon, 14 Dec 2026 15:16:55 +0000
Message-ID: <179725297705.409056.6526943561746484205.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261125222433.1442338-1-elkin@google.com>
References: <20261125222433.1442338-1-elkin@google.com>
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

On Wed, 25 Nov 2026 22:24:33 +0000, Elkin Cruz wrote:
> In nvidia_smmu_impl_init(), smmu is reallocated with devm_krealloc() to
> embed it within struct nvidia_smmu. When devm_krealloc() moves the
> allocation, the old smmu pointer is freed, leaving nvidia_smmu->bases[0]
> dereferencing the invalid pointer.
> 
> Read base from nvidia_smmu->smmu.base instead of the stale smmu pointer.
> 
> [...]

Applied to iommu (arm/smmu/updates), thanks!

[1/1] iommu/arm-smmu: Fix use-after-free in nvidia_smmu_impl_init()
      https://git.kernel.org/iommu/c/ec3b07fdc601

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

