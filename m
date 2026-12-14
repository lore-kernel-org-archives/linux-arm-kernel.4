Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0352606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 15:19:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=klGAsOtH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lk+wqgx6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1dyjYHX5IlayPDVyCbcpXiwaTh9BuuR7ar+aC4p/mP0=; b=klGAsOtHiexGZ8
	wH1YEFjHvp3seeNWdoeUlTrCkhVc6NB/PiRHhsxRcM7jRH6M9WYQntNQaHyGNhihUcxrO7P1GVzA0
	/D6ieXN7nqQaHQC01c4sDPGxjsQ2r/EAokmVJWXcacGHyT9tT3/Ur3hrrPZAoqfsNSJk+8/mVGUPQ
	eWAt1U1H3rV0aEdXTHIcFxqi8QUEm9xjfLxnxUkP5moO06PVtEEBuQZfPeKCEd2A5sKGhQsG58rm5
	XqnieCNWQaj/HfcS8DUL7kN6ATQMtThUVuo1xA9EMSvX7sF/P54299ea3gulac2iEm6+Fu5paUFkD
	hdoFkva0UCJ4hixf0L9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7px-000000081vO-306w;
	Mon, 14 Dec 2026 15:19:37 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7os-000000081ZL-3J0M
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 15:18:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 36AE66224A;
	Mon, 14 Dec 2026 15:18:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE81F1F01568;
	Mon, 14 Dec 2026 15:18:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261509;
	bh=1dyjYHX5IlayPDVyCbcpXiwaTh9BuuR7ar+aC4p/mP0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Lk+wqgx6uuvkLu1zjXtO6b2Olyac1PNuhm6P1xXE5SEQGAdcBC5ubvEQqqq2q+Hp9
	 3Fyjrz0fzN4xeb758YDQI6Ox0H4pyNSqzawRUz4v3KyOsnaND1mywENq/YpGbcwDxV
	 zaT8oi50ax4qw3SS6gT7Lt2KwZIqk7HZklrHhUZmSQaJbKEz7yLtDJhNw/A3g9jw1x
	 qxOA1BDqtxddzoLlg2YF4MD7pDUANt4HsD40vBNd6hN9JHnT2C2m0/lgXiUOiA2zKE
	 g+W5DUNynYShjtlX5n2g6YaPAJ9F754m5sNr1yRhwS17pwt6sGGgp7iwXGvT/l28uQ
	 WABCRCdZBvUXQ==
From: Will Deacon <will@kernel.org>
To: Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Ishu Brar <patches@brar.si>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	iommu@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v2 0/2] iommu/arm-smmu-qcom: Add SM7250 support
Date: Mon, 14 Dec 2026 15:17:04 +0000
Message-ID: <179724807573.258661.12621669849174279780.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261023-smmu-sm7250-v2-0-8bb881ce19f5@brar.si>
References: <20261023-smmu-sm7250-v2-0-8bb881ce19f5@brar.si>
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

On Fri, 23 Oct 2026 13:24:30 +0530, Ishu Brar wrote:
> This documents SMMUs of Qualcomm SM7250 (Snapdragon
> 765/765G/768G) and skips Adreno SMMU PRR setup on it.
> 
> As on SM8250, firmware resets device when PRR registers are
> written, which happens as soon as GPU creates its first per-process
> pagetable. Patch 1 adds the compatible to binding (apps SMMU and GPU
> SMMU). Patch 2 excludes it from PRR callbacks.
> 
> [...]

Applied bindings and driver changes to iommu (arm/smmu/bindings and
arm/smmu/updates), thanks!

[1/2] dt-bindings: arm-smmu: Document SM7250 SMMU
      https://git.kernel.org/iommu/c/9ab39c4df55a
[2/2] iommu/arm-smmu-qcom: Skip PRR setup on SM7250 GPU SMMU
      https://git.kernel.org/iommu/c/0afbbd65ea85

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

