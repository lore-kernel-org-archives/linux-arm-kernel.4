Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71EDE606A339
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 15:17:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HNQj2TGK;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JBnSDsOZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GAg/E/bzME7aqN8KbcwKuepKaesnQ7CB1EYBod+KB7o=; b=HNQj2TGK3hLN+r
	xPofOj7CZBICidWFM/7qtZ27yP/s5j6oEDKPjqS0CeHpc2qulRdX0DlqrHkD7zZuOQTAkFq6iZX5a
	IFOwW4WFYpusvUwNpNUOLqquQOnZRR1aTUQz5CYKLi5i5fWvR9T0tQxHjHJwAizaidI/2hBt4w4yK
	kL5qXycJSF242o4M46+gzh0FVMmvP1Rz+TAcyhmoJ6HOk6WhrRHG+rztc+OFWatlWX0PBW9XvvJC6
	OFJ3Tw3zn8tzg9eHyprJYnCyLAHnn42z8z4cH1N8Q2GMYrFwaiRZ1k7JalYY9I3SIAgM53l7WhgSr
	5xYo4YEOxyBGXijaYQrA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7o0-000000080nJ-1a0V;
	Mon, 14 Dec 2026 15:17:36 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7nu-000000080jM-1NXs
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 15:17:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 12A5C43985;
	Mon, 14 Dec 2026 15:17:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BB7B1F00936;
	Mon, 14 Dec 2026 15:17:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261450;
	bh=GAg/E/bzME7aqN8KbcwKuepKaesnQ7CB1EYBod+KB7o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JBnSDsOZj5B5+5RJm2B9ANEkWQogM/aQSDZr/dVAPFQFXLlKPo+yDQNCX1Yw5eXuQ
	 qNi3FNNowi2I50KMxNc5+NKYHzIgG6zelz22j4zZY+//coW8b7R8zMnMwL0RmBxKW3
	 wKNOsJBOTt+I+ieoLhFsmyDDPY7vl0GxNDzhkhngyBFaPgqeOo35oqsYRWHj9NGGIh
	 eC/WJ9M8fN2fzZvx+IET7ds7zDxm9pZhqGgrDyIqszGKHdTuRCCjyZmFj1GW3BwC/+
	 COewJkXzqnSx7fDgdyroAhmU3Yl28eEcWgHOuiigQLOZSx6HQeDVlmNYTUwTOLlxdT
	 XC1KmSNddc5vA==
From: Will Deacon <will@kernel.org>
To: Amita Mishra <amitamishra@google.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Joerg Roedel <joro@8bytes.org>,
	Mostafa Saleh <smostafa@google.com>,
	linux-arm-kernel@lists.infradead.org,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Jean-Philippe Brucker <jpb@kernel.org>
Subject: Re: [PATCH] iommu/arm-smmu-v3: Support IOPF for masters with multiple StreamIDs
Date: Mon, 14 Dec 2026 15:16:50 +0000
Message-ID: <179725501382.436849.4177771923262854253.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261123130859.3487100-1-amitamishra@google.com>
References: <20261123130859.3487100-1-amitamishra@google.com>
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

On Mon, 23 Nov 2026 13:08:59 +0000, Amita Mishra wrote:
> Currently arm_smmu_enable_iopf() rejects stall-capable master devices
> with more than one StreamID because arm_smmu_page_response() hardcodes
> master->streams[0].id when issuing CMDQ_OP_RESUME instead of tracking
> which stream originated the fault.
> 
> Save the faulting StreamID in fault_evt.fault.prm.private_data[0] in
> arm_smmu_handle_event(), use it in arm_smmu_page_response() to target
> CMDQ_OP_RESUME at the stalled stream, and drop the single-stream check
> in arm_smmu_enable_iopf().
> 
> [...]

Applied to iommu (arm/smmu/updates), thanks!

[1/1] iommu/arm-smmu-v3: Support IOPF for masters with multiple StreamIDs
      https://git.kernel.org/iommu/c/8c622927a43c

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

