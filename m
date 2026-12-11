Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C87CB606A339
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 10:24:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a2WprF/z;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EO5M4qOm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qw2r2996Iag51+7L0AUduEw3jyQYgJ5CdBRQstLReWU=; b=a2WprF/zkTqzba
	SD8a2cUe1iWxOsA1v7kc2Sl9sGyNSCA3O/SweK8BQQYZAPV3D2Y5S3dJY98YU/C6o7RsxoKnYF3JQ
	1z8HUUAkW3lsxS0LP3F1iZoFiq15T4xDgqja0R0V0NCKrutu/DAlzw1djDbYbtm/Ix9Hs5NwrNY2J
	xVLPOcPWzInbqe5Zxe+MpjZ/td1Z4U7d1fmcr8L3DhXEaBv/SPfee+8DZVohjR9MUeGruMqshKsHf
	Y3Yt04L9kMKF0DwKXWG0qfE19uwWtenW0btm+gq66YLsYm0mFK4ZEgHluLa/XfWJIVmXvLQ8hET9G
	zUl+hBdsS5Tqz7R5z8JA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxnQ-00000000PU1-2Gco;
	Fri, 11 Dec 2026 10:24:12 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxnO-00000000PTb-2wXK
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 10:24:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 322C443882;
	Fri, 11 Dec 2026 10:24:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BB161F0092B;
	Fri, 11 Dec 2026 10:24:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796984650;
	bh=qw2r2996Iag51+7L0AUduEw3jyQYgJ5CdBRQstLReWU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EO5M4qOmTF4oYp8UXB9lMgxO0PH3jlx3h5V+23K8/rGDzEqKTOTrbxOiozedgT/mN
	 gSjhN/QEBveAHKMZoua2JjUCzr5F4vkASwSXZvbc7K0VHHlY09vIuQthn3SbSzJ0Db
	 dtCpR60JbTQtYoMd8VQMmLzQuILIB3MMqx4M1oDQKC7PhqpViPG4sbiUgjddMHIsLs
	 V63YVb2eJ/JPDcTjZc+rgZ9+jnfETvBHvJjDF6axnLVC/uzKZ3BIIbIoPUytGOe9NT
	 XqoAGnHWQc1+on49ya5vo1UNfO4bJxXM3RlIEqSqgGmBcn1l7xgR08sAZHKTT6OdFE
	 kW1v5+tJZkrqQ==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xbxnM-0000000A3gj-0dbT;
	Fri, 11 Dec 2026 10:24:08 +0000
From: Marc Zyngier <maz@kernel.org>
To: Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Jia He <justin.he@arm.com>
Cc: nd@arm.com,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Sascha Bischoff <Sascha.Bischoff@arm.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Dan Carpenter <dan@pereq.eu>,
	Yao Yuan <yaoyuan@linux.alibaba.com>,
	Wei-Lin Chang <weilin.chang@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH v4 0/3] KVM: arm64: Initialise vCPU state before vcpu_load() in pre-fault and set-events
Date: Fri, 11 Dec 2026 10:23:58 +0000
Message-ID: <179698462864.2285069.8664181641013969756.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207142851.3709151-1-justin.he@arm.com>
References: <20261207142851.3709151-1-justin.he@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-SA-Exim-Connect-IP: 185.219.108.64
X-SA-Exim-Rcpt-To: oupton@kernel.org, fuad.tabba@linux.dev, justin.he@arm.com, nd@arm.com, joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, pbonzini@redhat.com, seanjc@google.com, shuah@kernel.org, Sascha.Bischoff@arm.com, ljs@kernel.org, dan@pereq.eu, yaoyuan@linux.alibaba.com, weilin.chang@arm.com, linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, linux-kernel@vger.kernel.org, kvm@vger.kernel.org, linux-kselftest@vger.kernel.org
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 07 Dec 2026 14:28:48 +0000, Jia He wrote:
> KVM_PRE_FAULT_MEMORY and KVM_SET_VCPU_EVENTS call vcpu_load() before
> the first KVM_RUN, while arm64 only initialises sysreg_masks, traps,
> vncr_tlb and nested vGIC state on the first KVM_RUN. On NV, this lets
> userspace trigger a NULL vncr_tlb dereference in kvm_map_l1_vncr() and
> evaluate KVM_SET_VCPU_EVENTS routing against unfinalised sysreg masks.
> 
> Following the v3 discussion with Marc and Wei-Lin, v4 replaces the
> partial-loading approach with early one-time vCPU initialisation
> (kvm_vcpu_first_run_init(), tracked by VCPU_HAS_RUN_ONCE instead of
> vcpu->pid) before vcpu_load(). The kernel fix is split into patch 1
> (KVM_SET_VCPU_EVENTS, Cc: stable for 5651590be08a) and patch 2
> (KVM_PRE_FAULT_MEMORY, new in 7.4). Patch 3 updates
> nv_pre_fault_memory_test.
> 
> [...]

Applied to fixes, thanks!

[1/3] KVM: arm64: Initialise vCPU state before vcpu_load() in KVM_SET_VCPU_EVENTS
      commit: 45b49b9ae9dc730b0903a5d7497e7fa7c1c64995
[2/3] KVM: arm64: Initialise vCPU state before KVM_PRE_FAULT_MEMORY
      commit: e0c6b1757f6684eb9fb10f83dc17d25768a64dbb
[3/3] KVM: selftests: arm64: Test pre-first-run KVM_PRE_FAULT_MEMORY and KVM_SET_VCPU_EVENTS
      commit: f60bffcd0aecfaee169d708ec072eb8626780a49

Cheers,

	M.
-- 
Without deviation from the norm, progress is not possible.



