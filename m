Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8D47606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 20:17:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AhYGVsVx;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=le+9tOMJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jq4ATbglaavLAwa8pTiRlNjT432jnXs52QDYcduWGrg=; b=AhYGVsVx77vL58
	05dMxLSTLy/iA2hp5AEGpKS6k5OdjmXYWuV3PXsOSLxc2i0cm3pfrkDdDeTvjOX2GeveLU0Dbb6vj
	y/l5hRyzXhOXhDtF6vn9ldpQlUWk/t2sorBMBzYiS4AtBTshVVwZ3p6n1apWRsxqJOvOHuTKOOaqz
	lpApdc1VNUeqkZNnn7eK3pPcCU73GDiOSPnfCFqYKPYv8fYxKeFuqVt4wDHM7nbU76wM9Xo4pS34T
	X4UQXQXT0rY+btREiwGwK5KsStBXnSF0rcPvRL+srErCQfYz8ISGs0IkINHs/N4C6p9J5Ed5cG3DR
	K513v5WYGH2aWH+V378w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcq0M-00000005eLl-17D2;
	Sun, 13 Dec 2026 20:17:10 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcpzk-00000005e30-0itd
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 20:16:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9665D60110;
	Sun, 13 Dec 2026 20:16:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6100E1F01562;
	Sun, 13 Dec 2026 20:16:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797192991;
	bh=jq4ATbglaavLAwa8pTiRlNjT432jnXs52QDYcduWGrg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=le+9tOMJLSuQHItg6QVYr3Dk5Zyk/RH6xMt0N/YDhaVJsA7PKLNYA4w/joL+E6teS
	 2YVXul8tN0fEkuRxCgPlxZamlWl4xsEiP9oD7BwgpJ+pUaGXUcpsRhlphqq/ayNF0b
	 H4OwSjrLb8EYPDpqRlzUMbjeOaRqI+1rubabUqzC7mkNIqMztsrVWFC8uSTBYsMPh4
	 VdlfbGLUutodU3oJ3XwoL/rSX7qQsIqc3TGpUV21bV+WB8CLm+cqwK0/uGn8R5mgWg
	 EnctsgqTDE8o3UjDdL7vl8bKsJSe7EcLXWK/ColGgbQpHQJRid5/15w+IaCY/l7EUC
	 McPWV369dSgfA==
From: Will Deacon <will@kernel.org>
To: Mark Rutland <mark.rutland@arm.com>,
	Besar Wicaksono <bwicaksono@nvidia.com>,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Cc: catalin.marinas@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] perf/arm_cspmu: nvidia: Fix TGT address-filter handling
Date: Sun, 13 Dec 2026 20:15:36 +0000
Message-ID: <179717492473.1237815.8444471694670419709.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261127071021.820833-1-jiangtianfeng@linux.alibaba.com>
References: <20261127071021.820833-1-jiangtianfeng@linux.alibaba.com>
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 27 Nov 2026 15:10:08 +0800, Jiangtian Feng wrote:
> The Tegra410 PCIE-TGT implementation has two independent issues in its
> address-filter handling.
> 
> First, an empty ACPI memory-resource list is accepted during probe,
> leaving addr_filter_reg as NULL and allowing a later filter event to
> perform an invalid MMIO access.
> 
> [...]

Applied to arm64 (for-next/perf), thanks!

[1/2] perf/arm_cspmu: nvidia: Reject missing TGT address-filter resource
      https://git.kernel.org/arm64/c/83702fd23016
[2/2] perf/arm_cspmu: nvidia: Fix TGT address-filter slot lifecycle
      https://git.kernel.org/arm64/c/b8731c759b89

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

