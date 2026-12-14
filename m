Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED6C8606A33A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 15:18:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MuDxyM5z;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L8mT+ket
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=l794tUeEsRU1XbU2mUfIO/1qEzF5RqG5NrhsLkEaa6Y=; b=MuDxyM5zhwlk33
	gGuWfTweyxDUDHdemCdcQmXLX+3e/AM8IPpHjWMEk1Dsad2K2VXPwD71y2DjmhWQ03qj6OhKOr9Rf
	R0Z72u3odChPf3ZLvwiunemlHz7ibqTiVuCJb3aIb2qJMddf6cNZvkm6Zd1nhpoSHCBmUDkUD9zN5
	pklKzoFxvN/W5LbwrH5E4Dawm3AAd43LItB1iIKhNlaimXeNipAwlAMDQ6WY+je0+Y/lFSQe4ufEI
	ezVGqUNRvxR70cmfhqxneKlVOE++ieFoUQO4/yRflRWsl9rrGaHxuGGDhYaAcJu3EhzP7UDcKzMxO
	8Y9OmSlpZBUqjBLxX4Ag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7oP-0000000814j-3bfp;
	Mon, 14 Dec 2026 15:18:01 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7oH-0000000810Q-1Y2B
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 15:17:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 222F740B7A;
	Mon, 14 Dec 2026 15:17:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2754D1F01564;
	Mon, 14 Dec 2026 15:17:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261473;
	bh=l794tUeEsRU1XbU2mUfIO/1qEzF5RqG5NrhsLkEaa6Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L8mT+kets6YotIq4tYcyIJjuAAMwBir6OJwapryt+vO+oAT/13XzsJpf/0ivyihWV
	 cOjMgrLIPRhLsIrJhPIuIitIihKeIXtwRaJEZGqze67uFTcvAZdw++Bls0zMvw/L2p
	 cARtRyd3W75Ne7LpSkmqgsSA5nIEwVK0rC7RbmaKQayy+mRXQ0iKMWMM1ifRrfjs1/
	 KHuYbpFPS2I5xTaqL2+PxLg+rwTL5aX0q101N7l+KeYHImuZilhbOOvwP2SkUyvzcj
	 60k8bJglPabcAoaVHD8GiRz1loHnLRK6w2wzwknSRkzn3UYjAiWoTVcjMFE0rdET48
	 jy14cv00AJ6CQ==
From: Will Deacon <will@kernel.org>
To: robin.clark@oss.qualcomm.com,
	konrad.dybcio@oss.qualcomm.com,
	dmitry.baryshkov@oss.qualcomm.com,
	Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	robin.murphy@arm.com,
	joro@8bytes.org,
	jroedel@suse.de,
	sibi.sankar@oss.qualcomm.com,
	iommu@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 2/5] iommu/qcom: Invalidate the same range on every context bank
Date: Mon, 14 Dec 2026 15:16:56 +0000
Message-ID: <179725258834.354827.672428306400202039.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130114810.770296-1-gopikrishna.garmidi@oss.qualcomm.com>
References: <20261130114810.770296-1-gopikrishna.garmidi@oss.qualcomm.com>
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

On Mon, 30 Nov 2026 03:48:10 -0800, Gopikrishna Garmidi wrote:
> qcom_iommu_tlb_inv_range_nosync() loops over the contexts of the
> domain's fwspec, but updates its iova argument inside the loop: it ORs
> the first context's ASID into it and advances it by the invalidated
> size. The next context then starts from the end of the range with the
> previous ASID masked off and re-ORed, so it invalidates
> [iova + size, iova + 2 * size) instead of [iova, iova + size).
> 
> [...]

Applied to iommu (arm/smmu/updates), thanks!

[2/5] iommu/qcom: Invalidate the same range on every context bank
      https://git.kernel.org/iommu/c/24cf32a594af

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

