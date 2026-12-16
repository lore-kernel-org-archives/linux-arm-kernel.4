Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B683D606A321
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 18:56:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CWRNkIDJ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TE2z0yPO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9yqz8wfTUPR7k4iothgNob5TQLByX5ZhmAJmd+zrVSo=; b=CWRNkIDJxfMkYa
	70297CtI1Lx9oMhoOGDxfAKZi6yZRxcHRwHDoZjTjmfL96YClYMTW2ibn6SYd1GcNhLi7TdyLSoSh
	y6zhXHydIbDrUDygah2ppyP6SN8DSj3GTB4w+sfGBrL36GJP65r6rOtLj52gaM/HN46FCJsvkMrGu
	hkf7FG7eZy1rrLn9d61YWrUoBFGI+AixUIh/wsjwxmr/1icZwUqg0y0p/krX7wOC8FQ16T58nOpLS
	RHMhCCGpTlcRr6rrBQZM3Kvzwgo6MX4xoTzrRoG6q5vbPjR/haDkBK+HCAfCQVCbUBVgJezMKtnwU
	0o+D4JPry0Qnz80BvGww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduBJ-0000000EpQY-2vVj;
	Wed, 16 Dec 2026 18:56:53 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduAF-0000000Ep0M-2J6c
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 18:55:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id ECC18638A3;
	Wed, 16 Dec 2026 18:55:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 714FB1F0156D;
	Wed, 16 Dec 2026 18:55:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797447346;
	bh=9yqz8wfTUPR7k4iothgNob5TQLByX5ZhmAJmd+zrVSo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TE2z0yPOyvi8VksxNvNO9k9q1jCH9hyh6H1OoLc6HJ+H4bs/tkTAczSdvvUNn0TFO
	 4l8G4YzNItrOUbcI1xNw1ZCtQEdSgIK9VLDB+jPleweW3wAWzZ30oxl8U6H2Q+F4lZ
	 jJibr3pYjqiL52Cdx2NG54g1sdpgzLPx4Z7ENWQOXOOvO1jP3ifkrlbkzdZl3N3S9a
	 A3c+GCwe4QctAuuvp5O5IJM3aCK8Cj6NCtmp2Xg1KhBSgnNeyv/F+AiFRkFOuE8wkk
	 +njjBDDU5z/jMFY1tF8X2KBz+8SuJXnsSIDHKHNrq7JZxcWxOKMXYXOO+WFU3UcLx4
	 QPS17OBMdLIgA==
From: Oliver Upton <oupton@kernel.org>
To: Marc Zyngier <maz@kernel.org>,
	Cornelia Huck <cohuck@redhat.com>,
	Minhang Zhang <sesame_h@qq.com>
Cc: Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	James Morse <james.morse@arm.com>,
	Ben Horgan <ben.horgan@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	stable@vger.kernel.org,
	Minhang Zhang <zhangminhang@kylinos.cn>
Subject: Re: [PATCH v5 0/3] KVM: arm64: Require RAS support and fix guest RAS/MTE state
Date: Wed, 16 Dec 2026 10:55:37 -0800
Message-ID: <179744729929.1095271.17876294716069263411.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214-kvmarm-resend-v2-20261208-v5-0-1c651d25174b@qq.com>
References: <20261214-kvmarm-resend-v2-20261208-v5-0-1c651d25174b@qq.com>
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

On Mon, 14 Dec 2026 17:22:35 +0800, Minhang Zhang wrote:
> This series makes KVM select ARM64_RAS_EXTN, clears the guest's view
> of DISR_EL1 when RAS is hidden, and fixes ID_AA64PFR1_EL1 restore for
> VMs without MTE on hosts that lack asynchronous tag check faults.
> 
> Changes since v4
> - Patch 1 adds a Fixes tag for the commit that gated the TEA and TERR
>   traps on ARM64_HAS_RAS_EXTN and links to the original report. Marc's
>   code and description are unchanged.
> - Patch 2 follows Marc's suggestion to skip VDISR_EL2 accesses for the
>   nVHE host and simplify the nested vSError checks. The Fixes tag now
>   points to 18fbc24707db, which introduced the state selection logic.
> - Patch 3 is unchanged apart from the Tested-by tag.
> - v4: https://lore.kernel.org/r/20261211-kvmarm-resend-v2-20261208-v4-0-a0e7d79a6ac0@qq.com
> 
> [...]

Applied to next, thanks!

[1/3] KVM: arm64: Mandate CONFIG_ARM64_RAS_EXTN for KVM support
      https://git.kernel.org/kvmarm/kvmarm/c/d990c43d3911
[2/3] KVM: arm64: Clear the guest's view of DISR_EL1 when RAS is hidden
      https://git.kernel.org/kvmarm/kvmarm/c/b0f4f35a0152
[3/3] KVM: arm64: Only clamp MTE_frac when the VM has MTE
      https://git.kernel.org/kvmarm/kvmarm/c/8b3cb3da8c08

--
Best,
Oliver

