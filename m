Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85178606A329
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 15:19:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DSgGmPsR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gtpHtejQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Mz3GZTSaNfhJWLHkzc+wwpALKY4gJqnuNx74ImT9iQc=; b=DSgGmPsR+t9w7b
	2kAIC8VlHcofwQB6nMRn6cYOAaw8cqEUy2MtEsbA5JT4thbwymABZEDTd+iMzfT0rE3MrDmkhF+ek
	1pGcPA5HpNt90pFnQffHuXc7qyslD46OEH9NvB9ayQzLjUjH+dLfmiEPv95r5mGDW93qIZwaEHJ/c
	zZrBdin/W1iih3qfPfMOvnNxy2dn5RAboNuyJZGRezAbMNOvX39v3hi/4M1aZhie5vkx96yuf7KcE
	iz0CDt35UDqo1/U1QXLBVtdhzSi2LEO7JjdKtr3BLtc1tMopBzo6lNjrESNtbzs2TdsWKRj3Bz+RD
	wdXoHRHbeZZk11d5Ylgw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7px-000000081vC-1jiG;
	Mon, 14 Dec 2026 15:19:37 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7oY-000000081Ff-2aWZ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 15:18:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5C2C940AA6;
	Mon, 14 Dec 2026 15:18:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E02EA1F01563;
	Mon, 14 Dec 2026 15:18:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261490;
	bh=Mz3GZTSaNfhJWLHkzc+wwpALKY4gJqnuNx74ImT9iQc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gtpHtejQSmc0tLOaY6jkAHiAKFU0hANxIMC91s6zvCtmwP30S485yxo23fSgyrBo7
	 B67I9Jd03828JGsajny5UQ7nBA/Os9+5wj1/hRR1BOL8y7IU9+rDoxiaSpPKCkHjJF
	 tbUmEtyJFLsNdbeG6boF4AEvtwjMexmXzi6M6sgweo8SxhPxUQdrHgTbvzwe3hej0H
	 VhywsGt372aTIFASB0D/3AwI4QT1JXsIzWTZhW3LYZNh/TWvpLMv20cQTDOgUXvPbO
	 KYAsypFzYvp24l9QP1MOscKt5/nLlIyaFekbGiWIOpUpdVWG6Ve+Pyww49Wyt7R559
	 J+1v72LpYnCQw==
From: Will Deacon <will@kernel.org>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Demeter Barna <me@fromdisposition.org>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	iommu@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v2] iommu/arm-smmu-qcom: Add SM8350 MDSS compatible
Date: Mon, 14 Dec 2026 15:17:00 +0000
Message-ID: <179725225990.350945.13494980907103989657.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261127-arm-smmu-qcom-sm8350-mdss-v2-1-dad015f87aa2@fromdisposition.org>
References: <20261127-arm-smmu-qcom-sm8350-mdss-v2-1-dad015f87aa2@fromdisposition.org>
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

On Fri, 27 Nov 2026 15:09:10 +0000, Demeter Barna wrote:
> SM8150, SM8250 and SM8450 MDSS are in the list of identity clients;
> SM8350 looks to have been missed.
> 
> Without it, the framebuffer left by the bootloader takes unhandled
> context faults (SID 0xc20) as soon as arm-smmu probes, and the panel
> shows no picture.
> 
> [...]

Applied to iommu (arm/smmu/updates), thanks!

[1/1] iommu/arm-smmu-qcom: Add SM8350 MDSS compatible
      https://git.kernel.org/iommu/c/4c31120885eb

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

