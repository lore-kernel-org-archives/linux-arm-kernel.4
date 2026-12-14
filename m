Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D437606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 15:18:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hf66ob4c;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lFJPB7tM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=iRSSgwjLge1mzvPg32+sgvt1Z+6LwTaFw3f3LNk/GSs=; b=hf66ob4cjSSR6W
	QozqdD0LEr/gRiAYyKaY7woxIfqfgYTC9Tf08WydJROfUDM7Z1z9M+PDS7KWah/4MXrHCUmj0OySP
	+N0T1pewuVksc4ViTvjT5s2GtEvetzptL7H50KLTf7pj/IssTulxjWrS7+rNxdNZF0hfza/UemfL0
	wpRLvcUmNYrPcMVxgSZcD6QXQrxHoiwAk4upWgT4sMFwtsJMfKkv/eXgYP6Sbb3ighG0xfI40CQhb
	gPySCPfoNcuQy+8ASMIrNLnzYdR02aaB8YeP4TDuPCUkJ9QWy8v0Dzsaq8goIORlNHxQCi81yS2mO
	YZJUSzDNpE59VLFUfl+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7oP-0000000813V-0fV9;
	Mon, 14 Dec 2026 15:18:01 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7o4-000000080s3-3h6c
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 15:17:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E5500621E3;
	Mon, 14 Dec 2026 15:17:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 680541F01564;
	Mon, 14 Dec 2026 15:17:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261459;
	bh=iRSSgwjLge1mzvPg32+sgvt1Z+6LwTaFw3f3LNk/GSs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lFJPB7tMz52Crk03n+BFyfQsiVA3uE0uO4An/VTDLJhTeE3ryRgHCswgUaFY6h56D
	 r7YTLabPtV4yE3a8+jQmMy90WlQnlBphBgDca5lHV2cYFVrUSaDJMM4k6cs1UiJEra
	 V8l5/iDGKbn6KWrSjfnMothuf1a9NnE3++mGJwTtdItUutg09ZiQEGN9wBRj0Q8jsv
	 qQar9gdOUsD9oQewMXj7k6vg1ZPDgM0krvPS/PRfCa9ULoTqWDxDEmHXP3ubfbON7N
	 5Ujn51emrzRRSeREtGgvm+lSE5EQ+9MEjLfp8U9fbaffiXwvAJV7LwGEw3U+gCUiMq
	 0DkFUSoZwpKjA==
From: Will Deacon <will@kernel.org>
To: Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	iommu@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Val Packett <val@packett.cool>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: Re: [PATCH v5 00/21] iommu/arm-smmu: Add interconnect bandwidth voting support
Date: Mon, 14 Dec 2026 15:16:52 +0000
Message-ID: <179725281219.398646.16974624088282117580.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
References: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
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

On Tue, 01 Dec 2026 21:01:30 +0530, Bibek Kumar Patro wrote:
> On Qualcomm platforms using the ARM MMU-500 as the adreno SMMU,
> the GPU TCU is a separate hardware block with its own AXI master
> port (alm_gpu_tcu) on GEM_NOC, independent of the GPU rendering
> data ports. Without an explicit interconnect bandwidth vote, the
> GEM_NOC path to DDR can be left unvoted during sleep/wakeup
> transitions while the TCU is still active, causing intermittent
> SMMU register access failures and SError aborts.
> 
> [...]

Applied driver change to iommu (arm/smmu/updates), thanks!

[02/21] iommu/arm-smmu: Add interconnect bandwidth voting support
        https://git.kernel.org/iommu/c/fc543b428340

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

