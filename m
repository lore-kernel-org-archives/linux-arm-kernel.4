Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F387606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 12:26:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IcK6EacD;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j9kuePAx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5ESeKNAuoSjhL5A1/CDuNsQolU7JShoEBEnPZIGcT+8=; b=IcK6EacDjYvrkZ
	DuZau4FuSkYUZZ0ANfXsOXkBuZyYnzoMlxRh8e9UhtFOD5OKtkJykEqt0aGiLaKe9GSK+TcBaQdi4
	k5HldaB2hHEk3j5tkhBmqO9Mot04HhUPOiLRXUpxbPgsyE45pMrSBYyFpA4GZC3CgeLPvq8i4Rvdl
	T993Uh5+vOG/UVQTIl+19dIlex7Q6p1JyEc39cMn916uo/vcue8zYFTHSMrKqXUVf6PHnO77m+OR7
	VNAV/abnckEOZTRbX7IYg+xVOTWCjp+BlKZ6Q4k+l8ta6Om0C8cqCdJPfbZEAsITO/21CyzxQzzk1
	2ZlQfZ/6ZQ8yeVhz6eYA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaBJk-00000003ZAn-0iOH;
	Sun, 06 Dec 2026 12:26:12 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaBJj-00000003ZAR-0Lhi
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 12:26:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3A2FE60D90;
	Sun,  6 Dec 2026 12:26:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E01761F0092B;
	Sun,  6 Dec 2026 12:26:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796559969;
	bh=5ESeKNAuoSjhL5A1/CDuNsQolU7JShoEBEnPZIGcT+8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j9kuePAxMGILiaBkm+EMTXG3X4ed5AuSOSgaxNyT0Z1wWcgbjhERV4DjCKOHZ6eO1
	 M+W+um6X8OjAGsRw/PZSasRNVa2pFsaY15Jkd4tOepPO5P+8xmwOKT0aVFUFVRcvIT
	 cmfeaN62sR5QsioYxIjGIN13OKTXSlXIAcYgV46p33q7z2ehaqjlocTRTQfzPS+3DY
	 HOsUPwyXrE+s+GL+LKGgJ06MyZgpUJo/oSjQG+bC4Nf+KttPAVOLoy6BdxYae7/tKp
	 lDEPtYgf18nnWI9rMt4Zn2XM+fNKXpW5aX7FWTSDIls7lHzbD1gPDs/rDyL71AWOB3
	 K/CoOMDObbB0Q==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xaBJf-00000007kYW-1XCz;
	Sun, 06 Dec 2026 12:26:07 +0000
From: Marc Zyngier <maz@kernel.org>
To: Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>
Cc: kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	James Clark <james.clark@linaro.org>
Subject: Re: [PATCH 0/2] KVM: arm64: Fix PMU counter overflows for non-protected guests in pKVM
Date: Sun,  6 Dec 2026 12:26:02 +0000
Message-ID: <179655995031.1548505.13534884686843688816.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261204104911.2797512-1-fuad.tabba@linux.dev>
References: <20261204104911.2797512-1-fuad.tabba@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-SA-Exim-Connect-IP: 185.219.108.64
X-SA-Exim-Rcpt-To: oupton@kernel.org, fuad.tabba@linux.dev, kvmarm@lists.linux.dev, linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, linux-kselftest@vger.kernel.org, joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, vdonnefort@google.com, pbonzini@redhat.com, seanjc@google.com, shuah@kernel.org, james.clark@linaro.org
X-SA-Exim-Mail-From: maz@kernel.org
X-SA-Exim-Scanned: No (on disco-boy.misterjones.org); SAEximRunCond expanded to false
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
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 04 Dec 2026 10:49:09 +0000, Fuad Tabba wrote:
> A non-protected guest in pKVM loses PMU counter overflows. When a
> counter overflows, the host sets the counter's bit in its copy of
> PMOVSSET_EL0, and the next lazy state sync overwrites that copy with the
> hyp vCPU's stale one. The guest then takes no overflow interrupt, or
> takes it with the overflow bit clear. Patch 1 leaves the PMU registers
> out of the sync.
> 
> [...]

Applied to fixes, thanks!

[1/2] KVM: arm64: Don't copy the PMU registers between the host and hyp vCPU
      commit: 97224791c1605187493b7957f3629d68b4e7d62a
[2/2] KVM: arm64: selftests: Test PMU counter overflow in vpmu_counter_access
      commit: 3c1ee63f6276423a7efb94a931faf080a6ded7df

Cheers,

	M.
-- 
Without deviation from the norm, progress is not possible.



