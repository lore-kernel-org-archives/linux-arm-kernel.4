Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90A2E606A33A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 15:18:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=urRV5YCF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f2V77VN4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pol1XvnxR0y1d7cSexZMwot37Vl+hGAXRfiCcmafMnk=; b=urRV5YCFTXpBDL
	zUQrfGAq5ysZP5zfiecfZC79R1qUXVqi8WjR0kEpE69g7tKd/6DWaX1b8TTnollwvgm1MFqV8ixE9
	wBgcySleU17UyrihKh93NrRSJAEIZtXELDQxJfpBIYTPrrRSVJk3QvUCC/ehGdAQBgEQ8xx+UE6Bp
	c3XhZbXz3ASlQyZg9mt4qhvvD6jfcSYV4D83+3ZhFfu+w8Ja89FA6Ncn0HkoWkyChnCVVcjvTE+Yc
	JuYj5bttJR/a7x4rv3v7ruvY7oKd4/bqpGvPyLncFE8rC6oR5KUV53AUNei6/7krkmkW7vc9Wulv3
	AgNJrtzgxu3NPo3hhmiw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7oP-00000008141-21fh;
	Mon, 14 Dec 2026 15:18:01 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7oA-000000080wK-1ChS
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 15:17:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0EE044542C;
	Mon, 14 Dec 2026 15:17:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95C411F00936;
	Mon, 14 Dec 2026 15:17:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261466;
	bh=pol1XvnxR0y1d7cSexZMwot37Vl+hGAXRfiCcmafMnk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=f2V77VN4uG32F+j6wNUGDliTRt2AjwZRuiGPiIO4hJGRB9UNcLMbV/gxXzTlzAO+O
	 hli6/JgC23+r1OLOy2khBRkfWIhYPCHh4deXo4OgWvYLD4BbgGfBQjrdcu1ry+7ZEP
	 B0618CEEisTs+Gg3G2QgXb6mbJLjSsehWN+5vzqdKCv2vA/ZIp0b2hdEEm0OAVsZ3N
	 LojPfXGa2Q0wfIxQ3u0aAibRcXE6SxEKTMPL0N6F9aYlx9qp3uu1Hs5GpSzfsroQK7
	 sYK5IHuMSWSPYgrILZMMuatFrt9NwsrdM7WNmm7acVKbGocXSNJTzwLAQtXyfOlXa9
	 +O7Eqm4Gqup7Q==
From: Will Deacon <will@kernel.org>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	iommu@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/3] iommu: qcom: Fix the MSM GPU and display with DMA-address based mappings
Date: Mon, 14 Dec 2026 15:16:54 +0000
Message-ID: <179724840402.261879.14394043062782514439.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261031-msm-smmu-identity-v1-0-a2a70580eebd@oss.qualcomm.com>
References: <20261031-msm-smmu-identity-v1-0-a2a70580eebd@oss.qualcomm.com>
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

On Sat, 31 Oct 2026 00:04:56 +0200, Dmitry Baryshkov wrote:
> Rob's drm/msm series [1] writes the addresses dma_map_sgtable() returns
> for the DRM device into the GPU and display page tables, so they have to
> be physical addresses, i.e. the device must not use iommu-dma. On DPU
> platforms that holds, the DRM device has no iommus of its own. On MDP5
> platforms it is the MDP5 device, which ends up with iommu-dma: the GPU
> then fails to start on db410c and sda660 and resets db820c. The last
> two patches give it an identity default domain in qcom_iommu and
> arm-smmu-qcom.
> 
> [...]

Applied to iommu (arm/smmu/updates), thanks!

[1/3] iommu/qcom: Invalidate the TLB in flush_iotlb_all
      https://git.kernel.org/iommu/c/2732dbb43a0c
[2/3] iommu/qcom: Use identity default domains for the MSM GPU and display
      https://git.kernel.org/iommu/c/05a933e6883f
[3/3] iommu/arm-smmu-qcom: Use identity default domains for MDP5
      https://git.kernel.org/iommu/c/cfeb187b4dd5

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

