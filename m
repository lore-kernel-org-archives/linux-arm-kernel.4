Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 902BD606A699
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 15:18:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1uASdxHc;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K8H6HP+F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=o8PicQq/AE/17jvaju5c/q0wwJ0o96aZjQAjJGUG83w=; b=1uASdxHcq18Hy4
	scMEx+O69zfJk1PNVpbzIBqAfNMxfwpb2xKr9aGjkvtn3XtP/MwoKo8WGLhk2abhdAcD5XdXr4l3/
	CIMDC6uCqarmRZBkSntkAqWknKenzEdDVbjWrYP+AfHKAFOpeMQ83FGiIueG7BELS+ISt4+PvAcZS
	2Kt+dZiAaXIJTO7gkSazW2ol2eKB0Z1MqaN255eimQN2t/cbSfNqXIPErOn7moKUBbAuFHg5noGvk
	KSNREu/zBltna0AAitg6zkvl4Yw7/x/Ntm30LtlrR+kWD1S1AXUF7snqgKgge9iHlBaKY1lgERc4j
	SSBRhzVRyZzUxl4smEqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7oP-0000000813n-1OyI;
	Mon, 14 Dec 2026 15:18:01 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7o7-000000080ud-1p2L
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 15:17:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 291E44170B;
	Mon, 14 Dec 2026 15:17:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32FD41F00936;
	Mon, 14 Dec 2026 15:17:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261463;
	bh=o8PicQq/AE/17jvaju5c/q0wwJ0o96aZjQAjJGUG83w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=K8H6HP+FniolhFoKWyv0NgBz6haREr55pfdzEDCgigKZn5FW5k4FTstzk79MYmSGR
	 vxBHtCYOeJKwxJb6+1OXsmly8XtLDK7QUvZ6M2F6LuhIW2RMx2E2A2rjXoz6vHKtB1
	 IG6QWljVcoUo3KB6cVr3XA0MizRjrpRIX9dcyhuta4wnIq04AmEVajQSOptB2xPQhw
	 PMkIGubDIre0Fmq5fdtG8GJ0pU4bzx+Xnb1BzLN8S4eFvSJTkPSvnLnbNY+zPHIVOV
	 T0uoI78mIbyfjYfJvqLf6Yx1uRVq1B4s/PsT9GtfIzThdQ5cPWyeB6qlIJpyt/r6p3
	 3Y/CWsyQBnhgg==
From: Will Deacon <will@kernel.org>
To: iommu@lists.linux.dev,
	Daniel Mentz <danielmentz@google.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	robin.murphy@arm.com,
	joro@8bytes.org,
	nicolinc@nvidia.com,
	smostafa@google.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	dawei.li@linux.dev,
	jgg@ziepe.ca,
	praan@google.com
Subject: Re: [PATCH v2] iommu/arm-smmu-v3: Align memory attributes for SMMU-originated accesses
Date: Mon, 14 Dec 2026 15:16:53 +0000
Message-ID: <179724940739.319347.9265247812413394495.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261004195027.227748-1-danielmentz@google.com>
References: <20261004195027.227748-1-danielmentz@google.com>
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

On Sun, 04 Oct 2026 19:50:27 +0000, Daniel Mentz wrote:
> The SMMU specification defines several types of SMMU-originated memory
> accesses, including Stage 1 and Stage 2 translation table walks, stream
> table accesses (L1STD and STE fetches), CD table accesses (L1CD and CD
> fetches), and queue accesses (CMDQ fetch, EVENTQ write, PRIQ write).
> 
> While the memory attributes used for Stage 1 and Stage 2 translation
> table walks are configured in io-pgtable-arm based on whether the SMMU
> is coherent (ARM_SMMU_FEAT_COHERENCY), the attributes for stream tables,
> CD tables, and queues are currently hardcoded to Inner Shareable,
> Write-Back.
> 
> [...]

Applied to iommu (arm/smmu/updates), thanks!

[1/1] iommu/arm-smmu-v3: Align memory attributes for SMMU-originated accesses
      https://git.kernel.org/iommu/c/753e6b43e69f

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

