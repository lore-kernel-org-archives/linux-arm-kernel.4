Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0658A606A320
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 18:55:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jeFCAaGk;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E9GjkBqJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IhgQ0RJD/sGk+kAyLhN5xqHe2qxQxAUu2K1VujY3oXk=; b=jeFCAaGk6blzpI
	UvSIzBgru2B5JTw3Q8SBPIAp9f6V5O6YzM8j2xZcQMvpzWtq7vQT56rR1XniTOyQLnT06qCNrMO15
	Sq5rqis+4GG6DAoY7cKvqCtnx2TMBDfxyeJkTSU+GPrFdJVJG1yPtzPH2qI+uCYV1rxiCtz5Q9mzq
	kwXoiV+CklngOOAyKUn7JlF+lWwMbWSKd3vtR25XTgf+JmDWv4gu38pKoQDkSanS/DfakJCdVYv5Z
	KKXoeeKNSC39324e43CRoT7DFtmCdqXqgL58XZcQc9ah6/kW42l9G2mOEXCKKGIrPJhkyg4mVmXht
	8vmGpfuWmizPhnjd4MoQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduAE-0000000Eozg-3Nbf;
	Wed, 16 Dec 2026 18:55:46 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduAD-0000000Eoyi-21Di
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 18:55:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 076DE4453B;
	Wed, 16 Dec 2026 18:55:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A516C1F01562;
	Wed, 16 Dec 2026 18:55:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797447344;
	bh=IhgQ0RJD/sGk+kAyLhN5xqHe2qxQxAUu2K1VujY3oXk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=E9GjkBqJSsQBJw5qrqDEMTTcw9GU8CbrFok5Jv66TDYROYXXb8SOVGPxj40J1veno
	 xktkgxItJutNyx5qDrTDfcJun+0UsuEYuGuemNI0iueY57baDbA5fPl5FZV8NpQJP4
	 EvOpozy4rUOrPCX2NprBQYBhgi2Tb53TXQajazjEzEZoziJJ7ECBeUpkm5JhTImhKo
	 VNImKMvk0b59onnuByfjojnStbl2OywunbjygfD7sUEZakWXlDibQDk6I508mkDkWA
	 LsScxfOORrQQru8/9ljbSGYQHLZ4BMJbR3wNpIe2otLh+YIVxVAsUzT6HKCu/tbacY
	 P1HTpH7EMatiQ==
From: Oliver Upton <oupton@kernel.org>
To: Marc Zyngier <maz@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Raghavendra Rao Ananta <rananta@google.com>,
	Atish Patra <atish.patra@linux.dev>
Cc: Oliver Upton <oupton@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	Atish Patra <atishp@meta.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] KVM: arm64: Skip deferred TLB invalidation for empty unmaps
Date: Wed, 16 Dec 2026 10:55:32 -0800
Message-ID: <179744729926.1095271.11925617373057608312.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210-kvm-arm64-s2-empty-unmap-tlbi-v2-1-ff10d6b582f3@meta.com>
References: <20261210-kvm-arm64-s2-empty-unmap-tlbi-v2-1-ff10d6b582f3@meta.com>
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

On Thu, 10 Dec 2026 13:45:29 -0800, Atish Patra wrote:
> Since commit 7657ea920c54 ("KVM: arm64: Use TLBI range-based instructions
> for unmap"), kvm_pgtable_stage2_unmap() on CPUs with FEAT_TLBIRANGE and
> stage-2 FWB defers the invalidation to one range TLBI after the walk.
> But it gets issued even if the walk did not find a valid PTE.
> Before that commit and CPUs without the above features doesn't issue
> a TLBI if PTE is not cleared.
> 
> [...]

Applied to next, thanks!

[1/1] KVM: arm64: Skip deferred TLB invalidation for empty unmaps
      https://git.kernel.org/kvmarm/kvmarm/c/33f28a6b28a7

--
Best,
Oliver

