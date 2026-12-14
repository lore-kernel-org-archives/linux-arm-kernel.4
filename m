Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7EB4606A33A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 15:19:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eg31UfX6;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W9xqyPAW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=s14Bfn3KCQBNvgZW33IdksZxGDDV2XZeKMCsaO6OuUI=; b=eg31UfX6Gq/shh
	P4jSQ3piziq/LwynfQjfyTeqKiDBrU1w4hs2H/MVVPlWRfQnRI90xFMuk8Dj+FzyPINMI+3zi5yCY
	Fm2BU4vaMuQJq4lBMHzAFh5sVYV22mgpuK4wg/4Xq56AF7KNw2z/a7Q3VqnC32I7Ow9tebZTnz2JB
	TpOdpOJ73GRMG5ChK2pqmunrdTnxX+Usz9ZMWFjR+KHdCXuw1Grvoj7DIxHEhOUx+bDqUa3TFpS+P
	DYTBE3Z4X8EsD7OXSnfb6OcGirxVx+3use6yWzn+JXen/RO6032ctn7ZbO3trS0WicA5ak5mC6PMJ
	CQqquUEbWM0wNJR0bAmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7px-000000081vG-2AO0;
	Mon, 14 Dec 2026 15:19:37 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7ok-000000081SZ-3ODN
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 15:18:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 41C06621F4;
	Mon, 14 Dec 2026 15:18:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90DE51F00936;
	Mon, 14 Dec 2026 15:18:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261502;
	bh=s14Bfn3KCQBNvgZW33IdksZxGDDV2XZeKMCsaO6OuUI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W9xqyPAWM0/5BptIgjXhambo8ruPlyry6CSmGcKAoMZiJwSZK0SfnSWG119Dogq8F
	 zQxnAkVnERqyKLdX4zkFvMFTa+LxRVb4V/Ta7utmOs0lPgKFhVLVEcTJahPmRoZtbW
	 7tFYFlMlYAaSLAbRYKaeVsA+O2yhxJEN5NVeSx6+grfaEqS3mcmOvQkva+gsQ1nPFG
	 vS+OVvm/HcQZ/IK6l/o3J3c8GrifAjclbvWhaukhn9WDUaFmdFjm4HPA6QvKNbr1X9
	 CCKT6+o/WbJRZOyk9Wj8DTvN8vN5lXu6jDp6AmlXKBr7uP4/fOdtQMhJfVB8y3x0h7
	 xs05qEbax36jQ==
From: Will Deacon <will@kernel.org>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Nizat Mikayilli <nacht@dxdmail.cc>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	iommu@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iommu/arm-smmu-qcom: Add SM8550 MDSS compatible
Date: Mon, 14 Dec 2026 15:17:02 +0000
Message-ID: <179725196713.347098.4299749729548807089.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261107-b4-smmu-sm8550-v1-1-777d0a41170b@dxdmail.cc>
References: <20261107-b4-smmu-sm8550-v1-1-777d0a41170b@dxdmail.cc>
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

On Sat, 07 Nov 2026 21:00:50 +0100, Nizat Mikayilli wrote:
> Add the SM8550 MDSS compatible to the clients list, as it also needs an
> identity domain at boot. Otherwise the scanout of the bootloader's
> splash screen causes unhandled context faults and the screen goes
> black.
> 
> 

Applied to iommu (arm/smmu/updates), thanks!

[1/1] iommu/arm-smmu-qcom: Add SM8550 MDSS compatible
      https://git.kernel.org/iommu/c/aa7466a0f119

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

