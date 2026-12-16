Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95041606A320
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 18:56:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0XtZ1N5O;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HnVepNvB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=m6Q7JZpi4LaWTX96lRn/vhK47QhYZVN6oyXycidq/2Q=; b=0XtZ1N5OIljGdA
	yymbbfuAdWh94effcUcenYnPODbmWd14ynY6Ajgr/mYYf+xgUMZs4G7+pvkkZBZFPxDlEkiRtoEt3
	jvo18S0GCa6LgiGAqesyHdZZbfAawwGnhApWwQVlBDxfXpX8BO2oZTCllcfww6/nB2inrD33mbz+V
	gq1gLyk3iVt/7/Aqpd7AaSAsbywPC6n0kZzuJlKfy0gKszAyGrwt6c5WZZji5ym1SiIy0TWFILw17
	PyfYuuiltJsGxQn2m1JFAk1CmFKJ8cDdG10z78O/UusrJatyYwjV8Lfp3mo8Hdb7rA6xRAIQgigHP
	uCXBWT1Y7oEkq8MYNuGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduBJ-0000000EpQB-2Qqt;
	Wed, 16 Dec 2026 18:56:53 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduAE-0000000EozY-34uX
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 18:55:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6ABCE46C10;
	Wed, 16 Dec 2026 18:55:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E3D61F01566;
	Wed, 16 Dec 2026 18:55:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797447346;
	bh=m6Q7JZpi4LaWTX96lRn/vhK47QhYZVN6oyXycidq/2Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HnVepNvBfwEhBipNtIXgW/0362HCTYHu32HVJkGYsIT4hX68sp3fZ448NHs2xJuzX
	 8EqeVpDhifSvLOQU7G8/WbJ+Rub7cqsessI+WgaMRmZe842FkPfBY/jZGK2hxmdH0G
	 xHBX+2/xUoOZk2fhIb7WYky6ImkzvDn2NjZVfIbXwNPIG1SxOo6v+RYDOPBeJr7zoQ
	 7y/5pUJyoAbCzAmcz6yfDnqLb9XLJUsgLnKSE3H2nV/2SEy8Lyo/Q6f3bxyhJ0dUSc
	 t6RPt2q7pWNNVcg04gWN61gSiF3bEBUUbrTAYKQQR2n86zHB529OiYTAmSY5xIOOXN
	 z6XmlLQjlmHQw==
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
	Christoffer Dall <christoffer.dall@linaro.org>,
	Jintack Lim <jintack.lim@linaro.org>,
	Leonardo Bras <leo.bras@arm.com>,
	Wei-Lin Chang <weilin.chang@arm.com>,
	Yanan Wang <wangyanan55@huawei.com>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Oliver Upton <oupton@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Usama Arif <usama.arif@linux.dev>,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] KVM: arm64: Unconditionally top up the mmu memcache on user fault
Date: Wed, 16 Dec 2026 10:55:36 -0800
Message-ID: <179744729921.1095271.10214711771392426474.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203-fix-nv-cache-topup-v2-1-afc8fc1f87a2@kernel.org>
References: <20261203-fix-nv-cache-topup-v2-1-afc8fc1f87a2@kernel.org>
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

On Thu, 03 Dec 2026 18:45:24 +0000, Lorenzo Stoakes (ARM) wrote:
> The S2 user fault path tops up the MMU memcache (used for page table
> pre-allocation as the point at which page tables are installed may not
> allocate) except when:
> 
> * It's a permission fault AND
> * dirty page logging is disabled AND
> * pKVM is disabled
> 
> [...]

Applied to next, thanks!

[1/1] KVM: arm64: Unconditionally top up the mmu memcache on user fault
      https://git.kernel.org/kvmarm/kvmarm/c/26b03dc17fbf

--
Best,
Oliver

