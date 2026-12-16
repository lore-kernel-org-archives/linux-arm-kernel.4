Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30C77606A331
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 18:56:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d7gyBbTz;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jw5G1XSm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=P6bPhe+mffMf7dFHiEZ7NphowxkIOGZwM85wXF7ffHs=; b=d7gyBbTzAP3Emo
	LQJySDJJUw/HPVsbnYl5+PfgUsWnlQCBj56UYM9Quc/0NDVejGKMRpJnj9y1a7htYV6AEhnuSapa/
	mtKYuy4FlDUv88O78J+IsKj5awjWE4jKGTyWR8WYZCcAsXphZaIhxEqeJobAPATjVjlZYfxUs7cAn
	e58v8VkpSEC19GL11TIDVkeL2WAguIeAXekPc7e+UUnYjDxUcK02+2mLgr+QyOjpvAbsMOBCk3Xso
	Qy1S/PBe3D0kuEN323eYQ1t0vefKX0mOCUVD/AqcESJYY+tFxyKdKKPdm9I3kQiDOvtuJ1qGaDy9t
	DOFV59GHSTePfDRmdLOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduAF-0000000Ep0D-09E7;
	Wed, 16 Dec 2026 18:55:47 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduAE-0000000Eoyx-0D9Z
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 18:55:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7EDDD6239B;
	Wed, 16 Dec 2026 18:55:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A3CC1F01569;
	Wed, 16 Dec 2026 18:55:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797447345;
	bh=P6bPhe+mffMf7dFHiEZ7NphowxkIOGZwM85wXF7ffHs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jw5G1XSmXbls4sDWewUw7MggbQKqpljRvyWhTm+eSIfo4FzJG2Ng38+7ZposA/k6n
	 AHI8mRA5DvvRV6pqIznMdRqcKXVs4VxBELU+2hS5zVBjQe0or4sSRfYQbWjcAe6QkL
	 BWq/fpbFto4jaqHh4+ZjrcoK7fAnK6FwShJa9jmKYcPGKuiC0x27KJ6BSjOv+g4gJ8
	 gHaIUXCIVa3V9vK0yuAcDKgJtPmHg+jv6LMxI7HR3jDqBt9ADywbaINDLVtymSgd2n
	 yFBUwz0Xf6FCdmM+2GEw7EmxQoSxyQ8B1aNEwCe1q9I4YQSEP5ngaO28f21VSo/S+D
	 7GRvOwVCtj4ig==
From: Oliver Upton <oupton@kernel.org>
To: Marc Zyngier <maz@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>
Cc: Oliver Upton <oupton@kernel.org>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/4] KVM: arm64: Fixes for a vCPU caught in a disallowed AArch32 mode
Date: Wed, 16 Dec 2026 10:55:33 -0800
Message-ID: <179744729930.1095271.4225586812413016149.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208084618.2006915-1-fuad.tabba@linux.dev>
References: <20261208084618.2006915-1-fuad.tabba@linux.dev>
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

On Tue, 08 Dec 2026 08:46:14 +0000, Fuad Tabba wrote:
> Changes since v1 [1]:
>   - Kill the VM if a guest enters AArch32 when it isn't allowed. (Marc)
>   - New patches to kill a protected VM in that case as well.
> 
> If a guest enters AArch32 when it isn't allowed, KVM lets the VMM
> initialize the vCPU again. With NV, that can free the VNCR page that
> the virtual timer still reads. This series kills the VM instead.
> 
> [...]

Applied to next, thanks!

[1/4] KVM: arm64: Kill the VM if a guest enters AArch32 when it isn't allowed
      https://git.kernel.org/kvmarm/kvmarm/c/53dedc90e151
[2/4] KVM: arm64: Remove AArch32 from the host's view of protected VMs
      https://git.kernel.org/kvmarm/kvmarm/c/a8cd5754a3ca
[3/4] KVM: arm64: Update the host's copy of a protected vCPU's mode on every exit
      https://git.kernel.org/kvmarm/kvmarm/c/2ae542c224d1
[4/4] KVM: arm64: Use the VM's ID_AA64PFR0_EL1 to check if AArch32 is allowed
      https://git.kernel.org/kvmarm/kvmarm/c/e07fdc67ceba

--
Best,
Oliver

