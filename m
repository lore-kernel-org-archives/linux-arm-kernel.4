Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3AE0606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 15:38:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ejyxMLO9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZI1hrR6F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wmbbOSbQM3Bl+Bb2b6b8vpXHZnZCLtjQB57T5sCTUYE=; b=ejyxMLO9EIsXT2
	WLYX5ox9z9v/ir9tOuwPPoJ5bWTtD6HsjBUjGVQ9huxe5wu1YFL2o/u4mh56V/NcsuoxLCBzOpZMN
	TRVPC4dPacNayF3eC0NI2NTMqAu62ZY3i+qg2QqDwgc5PPQB2cNqlJrpW2iJyjJpv0RLjUzB5Cx64
	GIa5ehkhk1PqHFOGfU7VICNmW5pUfybEedQ8CDyNKFI4rf80ViTpgHvQkrhLr/KKneOj6a60/JOg6
	baF07e2YF6d//Q5JgPdGvgEDLOuI2sjjK4TfS+kOuPLISCCqsG2u1PSJzf6sPmybK3btmcy/7Pp5b
	LECDqodiSKKtO6KIZEXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVLv-00000000n30-333x;
	Fri, 04 Dec 2026 15:37:39 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVKf-00000000mpc-0iPh
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 15:36:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 76C0744188;
	Fri,  4 Dec 2026 15:36:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56C671F000C2;
	Fri,  4 Dec 2026 15:36:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796398580;
	bh=wmbbOSbQM3Bl+Bb2b6b8vpXHZnZCLtjQB57T5sCTUYE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZI1hrR6F17lIn+rSDpN57MK/E5le/bmocS59LovQ2bks1JqiOQ8TkccXXT1wrsDv7
	 ieTD4sFksBK2UZiKQr+uHJQPvcznnSE2eMXdR7s+6o559Pn1vcsUudv9qJ9jFMbZ5x
	 U/zRF5BWdLPF1W/CrrL+zuNB7rld6aIcK9cpp7pl6/zRHH4xemKgC/4m8xEKmk9+BG
	 R/s34Mh79WBcRx7W+ro4k5P0QReMWvGfNl+cm4vWuy3paaEJ3PWC8kCMC6HvBYJ0Bl
	 FJEc4DqT8xn646lTIHSlHCFfe61Sf9ndRAjbBq3q6oR2a/6aaduiT3Vqm9aHxPNJru
	 MbDYRZKXhXbQA==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xZVKb-00000007BHq-469z;
	Fri, 04 Dec 2026 15:36:18 +0000
From: Marc Zyngier <maz@kernel.org>
To: Oliver Upton <oupton@kernel.org>,
	Aashish Sharma <aashish@aashishsharma.net>
Cc: Wei-Lin Chang <weilin.chang@arm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Ricardo Koller <ricarkol@google.com>,
	Shaoqin Huang <shahuang@redhat.com>,
	Gavin Shan <gshan@redhat.com>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] KVM: arm64: Do not free split_page_cache in kvm_arch_flush_shadow_all()
Date: Fri,  4 Dec 2026 15:36:08 +0000
Message-ID: <179639847318.1420428.2204358328718716160.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130221638.3810805-1-aashish@aashishsharma.net>
References: <20261130221638.3810805-1-aashish@aashishsharma.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-SA-Exim-Connect-IP: 185.219.108.64
X-SA-Exim-Rcpt-To: oupton@kernel.org, aashish@aashishsharma.net, weilin.chang@arm.com, fuad.tabba@linux.dev, joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, ricarkol@google.com, shahuang@redhat.com, gshan@redhat.com, kvmarm@lists.linux.dev, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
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
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 14:16:38 -0800, Aashish Sharma wrote:
> kvm_arch_flush_shadow_all() is called from the MMU notifier ->release()
> callback, which can run concurrently from __mmu_notifier_release() and
> mmu_notifier_unregister() when the last mm and KVM fd references are
> dropped at the same time. Calling kvm_uninit_stage2_mmu() there invokes
> kvm_mmu_free_memory_cache() without locking, which is not thread-safe
> and can double-free split_page_cache.
> 
> [...]

Applied to fixes, thanks!

[1/1] KVM: arm64: Do not free split_page_cache in kvm_arch_flush_shadow_all()
      commit: 69d2d6dede2d6e424c58d74031a2680994374b73

Cheers,

	M.
-- 
Without deviation from the norm, progress is not possible.



