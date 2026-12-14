Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A309606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 15:19:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F3t0LRj/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GXEpDTm8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/QP+8oK3Sxj8BxFYxyhX8rewZpuP1HdrzKGBQzwKoOk=; b=F3t0LRj/cZWOEV
	A6LWMHUesbaLQA29eWAqfvkiYgoRm56AE/X1kW1/zUSYDl6O5UD4+t1aMriAy4JHDLNHEiQXilV79
	yQqYWOoBlMZ7hwxW1pG/YFN7cLcgoW3YrPHCMypk6QHPgn+NSnT8ckGPLtQeg75YWk1T3+LUXGKbG
	i3EmXulTQUBGSgoHBbfXjQXOh6vDoDdAoq6HnHFNJ/n2T0CaxmJhX1H87KZ3ms2Kk9gtVloEcqNwF
	6it18KYQYKWgSx7Ks5rcF64W8W8cAgMjPPQI+1CMWjaRwDqOTpIHh0ehMpx6CZoMdzlfnOeDrTaxv
	piRD0AZoIuWCCLhL2/Jg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7px-000000081vX-3qgx;
	Mon, 14 Dec 2026 15:19:37 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7oy-000000081c7-1xMv
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 15:18:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3870843F1E;
	Mon, 14 Dec 2026 15:18:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B45171F01572;
	Mon, 14 Dec 2026 15:18:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261516;
	bh=/QP+8oK3Sxj8BxFYxyhX8rewZpuP1HdrzKGBQzwKoOk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GXEpDTm8rIA8Wcam+9FMdBRLDiRNgeMnHk5yRkl8NJ4TqFMHScbVwKbyOVeHH0dUV
	 8xpaJvuSMb9O9FpnAItKk+gNH1bsQMgCEnv3BIEyDbkIPbmtXSJRAFOIKYpZt19uVw
	 /+fRavv+BqyEiyZviGmMAL0yqg7xqgOi3iMoAFmo1h5gPXQSPBSESUva3ygyUWDo/k
	 rXUC8kXpLoUx1GuzEZ9av3j1LYgVNzDNz+EKm4hebQKrXNFMoEEOIDmB3tJWcHG2PO
	 sFryR8ev5W06lYLG2sJK95t8S9wIGN4z/q57zG2V87mm1uQvFfID6AuJltUgc22uTX
	 O98UcaOYdFIcA==
From: Will Deacon <will@kernel.org>
To: joro@8bytes.org,
	robin.clark@oss.qualcomm.com,
	Suyuan Wang <shyckless@gmail.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	iommu@lists.linux.dev,
	robin.murphy@arm.com,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] iommu/qcom: Disable clocks if restoring the secure config fails
Date: Mon, 14 Dec 2026 15:17:06 +0000
Message-ID: <179725200801.347532.18219431619359637869.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261122-qcom-iommu-v1-1-ecb20a28871f@gmail.com>
References: <20261122-qcom-iommu-v1-1-ecb20a28871f@gmail.com>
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

On Sun, 22 Nov 2026 10:11:52 +0000, Suyuan Wang wrote:
> qcom_iommu_resume() enables the clocks and then, for an IOMMU with a
> power domain, calls qcom_scm_restore_sec_cfg(). If that call fails, the
> error is returned but the clocks stay enabled. The PM core then treats
> the device as still suspended, so qcom_iommu_suspend() will not run to
> turn them off.
> 
> Disable the clocks again when qcom_scm_restore_sec_cfg() fails.
> 
> [...]

Applied to iommu (arm/smmu/updates), thanks!

[1/1] iommu/qcom: Disable clocks if restoring the secure config fails
      https://git.kernel.org/iommu/c/6204294be4d6

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

