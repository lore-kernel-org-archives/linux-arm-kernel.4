Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22CBC606A334
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 15:19:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lwqsSaCJ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lL/4lvIg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=a5nrsJe8TpSqYZPD9+CV3Ewqjar69UCsvGIgSz1whFo=; b=lwqsSaCJD2UJEK
	CjMkdABGCRnyTe3A0t2BG6sTq15Z/yRcHTFad/GPaXMYmI+XBJGeYRvYOxRWVgsYjXE/k+Ot2rZKH
	UU7AkffCXPGS2hUEFExxDP8ZhtppYKqprOnL4x9FbZKgUIItVugktJTSz7GpS+YcdirGbHEZogIDn
	KpmRWks1AaL2Mbe3eLlf1KpRSRTr7QLLs6EdbAePAy8MGIt2bgCecA8/7kLDHppy8GGKogg2s2Do6
	81ubVnj0niUWlGbu/b8iLDoPOlJDdWTroHiBYDSJrJDjC8ZBK5S3wU/+3fSZkzG8/ILPhd5/xb2Fy
	sHjQOMhqeZxeZyUyZ0Zw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7py-000000081vb-08Sw;
	Mon, 14 Dec 2026 15:19:38 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7p2-000000081en-35Cb
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 15:18:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2EC586224C;
	Mon, 14 Dec 2026 15:18:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB57F1F01564;
	Mon, 14 Dec 2026 15:18:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261519;
	bh=a5nrsJe8TpSqYZPD9+CV3Ewqjar69UCsvGIgSz1whFo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lL/4lvIgkRHGKDNzBGTVV5JO3uCN9PP0syvorQAY4/NsAyIprogMht1bVyGTbNKyq
	 Cr4WlJk1cGXFPn16WoSeLRHSa99tN3ca6AD8orCetRzsayGsyTeYLLTyhcckuv1MQp
	 9tKef0fF1gc2Sajq80PF2W6W8clza3Y2FXfN3Nkrd2f5RRXriTNUCFI2bWhX/Ib4N8
	 N1GBHCVJzmpdh7m4aULTUFyu6ajyTtDT7df/IeLtCBHITbvY48Wd2XW1LObRfZhXcm
	 TUMy3JipLuCn5feOHpHc01VzQxmuqxqzMc1ulSaHBwk/NHQEW1vFLObVRg9YYJdleY
	 L/BvO6eQdskUQ==
From: Will Deacon <will@kernel.org>
To: robin.clark@oss.qualcomm.com,
	robin.murphy@arm.com,
	Sibi Sankar <sibi.sankar@oss.qualcomm.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	joro@8bytes.org,
	kees+treewide@kernel.org,
	gregkh@linuxfoundation.org,
	dakr@kernel.org,
	panchuang@vivo.com,
	prakash.gupta@oss.qualcomm.com,
	akaieurus@gmail.com,
	iommu@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iommu/arm-smmu: Work around Qualcomm SMMU-500 TLBIVAL granule issue
Date: Mon, 14 Dec 2026 15:17:07 +0000
Message-ID: <179724951483.321470.16389469291491490575.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261109222214.3988154-1-sibi.sankar@oss.qualcomm.com>
References: <20261109222214.3988154-1-sibi.sankar@oss.qualcomm.com>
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

On Tue, 10 Nov 2026 03:52:14 +0530, Sibi Sankar wrote:
> Qualcomm SMMU-500 has an issue with TLBIVA/TLBIVAL where only the
> base-page-size entry at the base IOVA is invalidated, leaving stale
> TLB entries for the rest of the range.
> 
> This causes use-after-free: after dma_free_coherent() unmaps a large
> buffer, the device can still access freed physical memory through stale
> TLB entries. On FastRPC workloads this manifests as ADSP crashes when
> the ELF loader writes to a freed PA that has been reallocated.
> 
> [...]

Applied to iommu (arm/smmu/updates), thanks!

[1/1] iommu/arm-smmu: Work around Qualcomm SMMU-500 TLBIVAL granule issue
      https://git.kernel.org/iommu/c/e1fc47d7e665

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

