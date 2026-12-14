Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42E00606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 15:18:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q5rtySKj;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GyrIAM3P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=17QjomY0ktfF5yq80CjdwvUHMSB6V44ZDlT7zva6McA=; b=Q5rtySKjcuQYQp
	S8qCARMWih7knI4y7Dre1EqtU3H8jzUx/JeM7LEAX5SX43TWJ6CyZntVAnQmH621QTYJLFCH4VBx1
	Bzm+lcbAVbFo2086JwAwINXizdF44bwp7fpqvVsP3KS53rn7o3lQ9d+MuydBE+QcYFgJpeppbP1JE
	557bhDUuWp6gjXPc/ox8vNt6TUycCasBdP4Qgj0tt7PvqEKQK1iKYpPuNkKUVVCh2n+RrSksuMdZl
	1CL9LHD0iqLkFztSS11zLl/eRk7a3p/ErK7Ya27L956ZlWg85LcV6ed7ip+Kyit+5B5deEmC2nPvg
	ImgHvPsvE8VVI5rvnuyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7oP-0000000813G-09WP;
	Mon, 14 Dec 2026 15:18:01 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7nz-000000080mf-3uc1
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 15:17:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 18A64621F4;
	Mon, 14 Dec 2026 15:17:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 907EF1F0156C;
	Mon, 14 Dec 2026 15:17:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261454;
	bh=17QjomY0ktfF5yq80CjdwvUHMSB6V44ZDlT7zva6McA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GyrIAM3PoPUj6FbNudyDaiYWvDaAQuScMZOcBt4M/QOh9eFKCd/UsTDrhcEObz3GX
	 zVrn7kjowmbwdNQd+CgXdLqhAlZxFqTJvL1s7bKHaaX9nhPW3wcz/N1Vrso0UwkICX
	 NKN31mFM1S+PkUGax+Xg2tiq+gFew4S7qccROR1WZ42Yr9boORWbMQW8kl2l2cD5Fh
	 8i2/Dd4M1FsuAVQIANWjFVpUdYadBnHxUeM55bzq7K1dFocH7kM0yd2JXt1LeZGfUb
	 FmKG+9uQNNNlxlMjNwwbnwPDTxO/2+IhCL2D5S3AH6vCDkuTx2bemDk0WSaj3pGm9v
	 p+5kUQWzxmdkw==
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
Date: Mon, 14 Dec 2026 15:16:51 +0000
Message-ID: <179725272032.362459.4844928477635994676.b4-ty@kernel.org>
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

Applied bindings change to iommu (arm/smmu/bindings), thanks!

[01/21] dt-bindings: iommu: arm,smmu: Document interconnects property
        https://git.kernel.org/iommu/c/99daee0406cf

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

