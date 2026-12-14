Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59986606A329
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 15:17:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t4/Ww3MH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MCQzy1VO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tRVesMTqSTMDJR1U3JkSlgUMKi7QtBlGaUnLAXnTqUE=; b=t4/Ww3MHjD+CZf
	T2x3IwKelAeY3lwuxXZ4q4c3IqXweBnOFqmR5uXJPaaoKzAewSFYfRLDdQjtk/5Q3a3n67t8TOW2U
	BbJk6NF5uTXknv0uTs0w68GgAUprngjdEqFQF7bUb+/DtObBYTQb5nw5OKa2M/ZweX8opJpc3v4KP
	HVI5NTxK/0RsyWimHckvsVmyUoTiSh6ocKwnY02rqPGkC5dow6wYJPSVLQ7IgBF5z1hrv+HAl7jGL
	vjeZgmbAkJ0VQXNeCGXbz2rMUtxuzKoqLlYef6OrARnd4WuOLY4CXx+EtX+Pa7rcMacdiGxriCQhw
	iHQiFLRfwhXTKpXjelmA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7o0-000000080my-0XGz;
	Mon, 14 Dec 2026 15:17:36 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7nr-000000080hF-2LHX;
	Mon, 14 Dec 2026 15:17:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F1BDB45359;
	Mon, 14 Dec 2026 15:17:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEA511F00936;
	Mon, 14 Dec 2026 15:17:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261446;
	bh=tRVesMTqSTMDJR1U3JkSlgUMKi7QtBlGaUnLAXnTqUE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MCQzy1VOzx16stN5GFoFXqf6tzS1VAt/LiOg29pMadfPwB4GdC323r9XHyTAw48ex
	 t+76wo6B5WOLFlBu8A29/PGvlRfeOvgSNcS1n+05BWyI3bKEFlhcErQFCCAvtn1wzK
	 3Qh6T2ZjMvt0tCl7Ccfjfcxmk2c5XcBBNnPhNNW0MC+z00c/FsnY4iSAaTJbBuCZrh
	 TcH7NkxOSmetILjvdczUZxFPJTV+Nf0sP0dur1dXtMR2xCifxunAsLnmkqPSywOswa
	 z3NQaB3mMXPnzwfy1XB3MDKo2BsS9yDeh7/0x+TqSJAMNK7TnPxxHDoXTv2SUTM1Rr
	 PDfaG74EKwHQw==
From: Will Deacon <will@kernel.org>
To: Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Niklas Cassel <cassel@kernel.org>,
	Arun Iyengar <aiyengar1990@gmail.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	Pranjal Shrivastava <praan@google.com>,
	linux-arm-kernel@lists.infradead.org,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Finley Xiao <finley.xiao@rock-chips.com>
Subject: Re: [PATCH v5 0/3] iommu/arm-smmu-v3: Keep the clock of the RK3588 PCIe SMMU running
Date: Mon, 14 Dec 2026 15:16:49 +0000
Message-ID: <179725338036.414699.12424626884559808222.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210-smmu-v3-pcie-pd-v5-0-05caafd9401b@gmail.com>
References: <20261210-smmu-v3-pcie-pd-v5-0-05caafd9401b@gmail.com>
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

On Thu, 10 Dec 2026 20:14:32 +0000, Arun Iyengar wrote:
> On RK3588 boards without an enabled PCIe controller, ACLK_MMU_PCIE is
> gated as unused while arm-smmu-v3 is bound to the PCIe SMMU, and reboot
> hangs in arm_smmu_device_shutdown() until the watchdog fires.
> 
> Patches 1-2 are for the iommu tree, patch 3 for the Rockchip tree. The
> clock can move into the runtime PM callbacks of Pranjal Shrivastava's
> pending SMMUv3 sleep ops series once it lands.
> 
> [...]

Applied driver change to iommu (arm/smmu/updates), thanks!

[2/3] iommu/arm-smmu-v3: Enable an optional clock
      https://git.kernel.org/iommu/c/a5435849d1c2

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

