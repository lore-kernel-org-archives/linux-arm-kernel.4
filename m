Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BB39606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 15:17:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AcvCD9CZ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZQaZFGfO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gTA34eHlG+DbOtlGZi/FcWKkNU1Y2Og6bTe2OBYwHpg=; b=AcvCD9CZD3QCLN
	aqmVfqfCtvdps2lryU11/PvHBSc2CFsEG2hkZFWAv++miUdwDDvIqnkY0aLZDC6D/tt7WVP9yCAfd
	h3Avybw7/Iaxe99cHMikrGQF4QouBvW3q9jW9ewtNXyLtrgtErkTjmNJqgdH7vcuZqiP0HGVGkeXv
	S8nVLKm9/dgRSPxnW9KkU79R+XrbUKAWR1Vy8Ou5SS2piQSX1G801vwxpmU6d8j+YHvnhNlbRhAeV
	K7ecGnAdOFRtE8827WAdGF3Hb8z71j1FS8evVTGxspztiAowHd2dJst8P8E7kmuv8vBKumA/FZTsS
	pLbXwr/5MFfbxeLzdmdg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7no-000000080fu-283w;
	Mon, 14 Dec 2026 15:17:24 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7nm-000000080fI-44cZ;
	Mon, 14 Dec 2026 15:17:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 53DE242E18;
	Mon, 14 Dec 2026 15:17:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E7601F00936;
	Mon, 14 Dec 2026 15:17:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261442;
	bh=gTA34eHlG+DbOtlGZi/FcWKkNU1Y2Og6bTe2OBYwHpg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZQaZFGfOqjdg8gItzB91asJjJCwog5+6mLzEwd1tq6mBPvwb6Rmmn/jCGvop+mOe7
	 g0vXG7HwiBaf0m6/VGWKCec9mWMpDXqTMBf7XHLfo/Fa8R75EIf4m2yKT7OcQtAoy3
	 BUPiH1YB5w7Wt03SqTggAw9pHCkGxVBsHCnuSUrFyjf4b7Wm3RmpyF5EtD7ie6xnE/
	 BwRnQ42Mj+A1a+Z/Ga4RhekiJnuz5sIRw7rpHyJ1P4xmw+k1f+EE0U4EtlKXfPXXgw
	 adXCCkDWFuWI103I1VDK3jMJl8JJNQNXiR3SjQne+yUiedr5BOBqXVW4VAVmN5bdhq
	 UM2tQeKC/Lqow==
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
Date: Mon, 14 Dec 2026 15:16:48 +0000
Message-ID: <179725330311.413545.4305146269202991082.b4-ty@kernel.org>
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

Applied bindings change to iommu (arm/smmu/bindings), thanks!

[1/3] dt-bindings: iommu: arm,smmu-v3: Allow a clock and a reset
      https://git.kernel.org/iommu/c/e0060b7dbb9b

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

