Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DB27606A332
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 17:45:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0GXuIqz2;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EAhEqy0x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=otEAy6La5f9vg6k3Heh0ftTtC/3rXzyCLjX8KriRtOk=; b=0GXuIqz2p0S4bB
	K3dcgAKM1+BSKHWa1kG2lJyUfloQKR0q/ENKMAqSS+dedtTik/7pKxR/oLrLmXIdCPgQZHSFGJslE
	x0tcrHPDDfDOHzV0bwuWiRMTP1H7h4Ue3gnwrDNnvY9wa2hSIhW+/PvgCR0kRw48QBZy3dxPd0Iy3
	IHlHnHoGBe5LMfRG9LjOY14pxeRo8qlRmQGk+4bKfKxVsTHjms4K9U/mUy3WWi7wa3yMODasXeysP
	lQhMoEW8wD8WKeFbba6Jz34IhDyWQkrSP/q3BKLAu/rfbO6xHWMomezxwvovS53gaCTx6Hb/5maOW
	d74R7wJcE7DQFGweDapw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtol-00000002jyp-32UE;
	Sat, 05 Dec 2026 17:45:04 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtoh-00000002jth-04tw
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 17:44:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B9FA345236;
	Sat,  5 Dec 2026 17:44:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AF361F00A10;
	Sat,  5 Dec 2026 17:44:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796492698;
	bh=otEAy6La5f9vg6k3Heh0ftTtC/3rXzyCLjX8KriRtOk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EAhEqy0xoL7+P9CTX6mNctUfc5TKpPSWEZMr8CZcIEfEfuXLjRY6VFTnB6gNQFdua
	 mRgZIUgU4Xy06k4FXwW9UQGevpiApuwlIP5jugZaxY9mZI9ruHIsVQwQmqbLeBr2e3
	 XPPykhB1VrJlWNvzRc8+XpJ1ts/vZYRz2rUe60ddg1mGzDYuBAXnUPZUYUX4Qlz1IV
	 rue4BQcA8T97JVKVlpw1MBmr79jkbbYcnGSVCIQ8jOJVLRFrW8+IWCYqeePXfxe7Sk
	 u0FuFjj5njJ1QNt57wKFDyu9xPwXey1Ig/2E2L/w3Tt7nSls+/js7RMjhPSXGhMCb/
	 nGlKay0GUWaIQ==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xZtoe-00000007Zcx-3ASQ;
	Sat, 05 Dec 2026 17:44:56 +0000
From: Marc Zyngier <maz@kernel.org>
To: Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev,
	Fuad Tabba <fuad.tabba@linux.dev>
Cc: Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Gavin Shan <gshan@redhat.com>,
	Alexandru Elisei <alexandru.elisei@arm.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] KVM: arm64: Fix stage-2 THP mapping on hosts with 2-level page tables
Date: Sat,  5 Dec 2026 17:44:52 +0000
Message-ID: <179649268701.1448903.8735133838538519114.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261123103505.1006067-1-fuad.tabba@linux.dev>
References: <20261123103505.1006067-1-fuad.tabba@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-SA-Exim-Connect-IP: 185.219.108.64
X-SA-Exim-Rcpt-To: oupton@kernel.org, kvmarm@lists.linux.dev, fuad.tabba@linux.dev, joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, gshan@redhat.com, alexandru.elisei@arm.com, vdonnefort@google.com, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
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

On Mon, 23 Nov 2026 10:35:03 +0000, Fuad Tabba wrote:
> A fix for how KVM maps a THP at stage-2 on a host with 2-level page
> tables (64K pages with a 42-bit VA, or 16K pages with a 36-bit VA).
> There, KVM also maps the host memory that follows a THP into the guest
> if the guest's first access to the THP isn't to its first page.
> 
> transparent_hugepage_adjust() is meant to round the faulting pfn down to
> the start of the THP, but its mask is a no-op when the PMD level is
> folded, and has been since THP support was added. Before 6f745f1bb5bf2
> ("KVM: arm64: Convert user_mem_abort() to generic page-table API"), KVM
> mapped only the THP anyway, which is why the Fixes: tag is on that
> commit. Kernels before f583a53c2b8a ("KVM: arm64: Make fault_ipa
> immutable") round the IPA with PMD_MASK, so only the pfn line of the fix
> applies there.
> 
> [...]

Applied to fixes, thanks!

[1/2] KVM: arm64: Fix THP block mapping when the PMD level is folded
      commit: fb92b5981ae3c0c2ecea37c234c73d821cfff005
[2/2] KVM: arm64: selftests: Test a THP whose first fault is on a tail page
      commit: fd7b77b7fdebab211d7b624b41e2a8e0dcfac859

Cheers,

	M.
-- 
Without deviation from the norm, progress is not possible.



