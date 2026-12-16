Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B9DD606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 18:56:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u2EJmVmF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eKi08qzB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tjGOo7uCkP9+Uuxk0RNfLoV20Uwy+wcwWoUQgiEDtQM=; b=u2EJmVmFLAztcp
	BoyOtYSsREg/Iz/S6IX/kz/1nsfV47vGAkZPCVQnJzNpwvOM1IST/qhZyWlhxqAV7qZHC3Kc7KC3g
	HscvtiWvKH9Uggp+dopDPiOEs38jMNyEGxjXSsP+CtqvVVlTj1We2TCysfXBXkJlgJ2BJcz9n+2r0
	HqkrCdL1c0P+jyokl/pVRxcW6kYIKsLGtog0MJT2ytUbc2Q4FKKsCud+8YzAYaWOmlvPgHlhxLLm2
	7NNz87C71Ds4GBvcyPI21oul+AGBL2m7CWmJuwtowbFCDjaNihUM5zbBhJVWnveAIQi09elo5aXxM
	GWGncSKSjaHLtBFy6NSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduBJ-0000000EpPz-21Yf;
	Wed, 16 Dec 2026 18:56:53 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduAE-0000000EozK-1OGj
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 18:55:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 07C4C46A8E;
	Wed, 16 Dec 2026 18:55:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A53761F01562;
	Wed, 16 Dec 2026 18:55:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797447345;
	bh=tjGOo7uCkP9+Uuxk0RNfLoV20Uwy+wcwWoUQgiEDtQM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eKi08qzBcwKuedfxMtSoIBWSMnGYoKMVd5TIY9qYFiVohcYwmcGZobjv6J4mPJmGA
	 wh6bbh48tYJYOBDQYR/NRpoYeghdeMr+r9fy4upRIdp9F5vYdKmxHKFIqQsq29bffe
	 +auP0tbrNMkowko6iOI6OqhkS/7zp5Ih/YRa79e3NskwTFUE1joV7/pp+uPzJnfS3Z
	 at2Vz9/+U/T2Ohszr8eG1U4oeEtwDlssT/IA9K62H99cJUllDDwuhL+r+U/z85ybVX
	 o+tR63a4pSsmB4xUaKVfaFxjv231xiUbjw5opWeGialAoFbf1AACkta/E5osPOdDCJ
	 UiMofJKJ+Dmbg==
From: Oliver Upton <oupton@kernel.org>
To: Marc Zyngier <maz@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>
Cc: Oliver Upton <oupton@kernel.org>,
	James Morse <james.morse@arm.com>,
	Ben Horgan <ben.horgan@arm.com>,
	Xi Ruoyao <xry111@xry111.site>,
	Mark Rutland <mark.rutland@arm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Gavin Shan <gshan@redhat.com>,
	Yuan Yao <yaoyuan@linux.alibaba.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5] KVM: arm64: Trap guest MPAM accesses whenever MPAM is implemented
Date: Wed, 16 Dec 2026 10:55:35 -0800
Message-ID: <179744729916.1095271.7633461861020011758.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261102095656.2948964-1-fuad.tabba@linux.dev>
References: <20261102095656.2948964-1-fuad.tabba@linux.dev>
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 02 Nov 2026 09:56:56 +0000, Fuad Tabba wrote:
> finalise_el2_state() clears the EL2 MPAM traps on every CPU whose ID
> registers advertise MPAM once the arm64.nompam override is applied.
> KVM sets them again on guest entry only when ARM64_MPAM is set, a
> capability that also requires MPAM1_EL1.MPAMEN. Without EL3, only
> MPAM2_EL2.MPAMEN is writable, and the kernel never sets it, so
> ARM64_MPAM stays clear and so do the traps. A guest can then access
> MPAM0_EL1, MPAM1_EL1, MPAMSM_EL1 and MPAMIDR_EL1 while its
> ID_AA64PFR0_EL1.MPAM reads 0.
> 
> [...]

Applied to next, thanks!

[1/1] KVM: arm64: Trap guest MPAM accesses whenever MPAM is implemented
      https://git.kernel.org/kvmarm/kvmarm/c/ffaa603e82b2

--
Best,
Oliver

