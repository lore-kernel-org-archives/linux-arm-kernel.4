Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20773606A331
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 15:19:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U+4jNLHA;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cFcRSx6n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IJbgkhOmeYB4stPsuh64L4t23ZSjMK9QHG1HDwc50go=; b=U+4jNLHAzcJJMD
	7WbDgOkFWYMZigizJ91nG2OCl+nbr0yz0MOnSDWe9LIoSkjsSSUeTW6T4bbXoijSE8ng00fBweEiv
	p7BRbf7SYFhQ/YE3wk0gDGzjYLcDRtAnb1FU3khvsrlJQVsKpcUu0RNJeNxkkMYhJmcFEQk8NYDJO
	gKPf42aqz9FVkg0QxMTPA+LmNTN1mhomb9LR5pyX5n2ECrmCgoJL9L1WT1BY331AGi93IciVAGOTo
	nPyH76hL0z6slRQwJL9vs5hVuQ5sVVuTixPE1125SOTt3mOfwXibXnoE8brHNGE35bZtwW6yNXcHh
	q305PD9mQ4gGHtYaSkzw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7py-000000081wd-1Hvl;
	Mon, 14 Dec 2026 15:19:38 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7p8-000000081hT-0tYX
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 15:18:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F287545066;
	Mon, 14 Dec 2026 15:18:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8236A1F0156B;
	Mon, 14 Dec 2026 15:18:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261525;
	bh=IJbgkhOmeYB4stPsuh64L4t23ZSjMK9QHG1HDwc50go=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cFcRSx6n2RSnoe/2yHeZX/HiCXm/62DQ+zs5hn4CmlKxWg+dlrHdqb/n6qQd8+7JZ
	 veVnCvbo8ZxPuQunYbW0xBE38YEDl0LwkH753p9AgLyYcsAiM52abgE9yf1wzut+TM
	 uLg9lf2svY6uhKM6alLIJsLi57Xr45XNhpi0kXba6HO7i4HkwSLs9okCuVGVXgb4tC
	 o1HsMzD+XNS9i+XfRjh27otpaTJQwy0+gjzj75gXxPTQPNwLnj5D/K3O7lBvOHr+z+
	 fRsbk+kAEaiTw4I2qlXk+dSjfBP3UwLph28tZafkZS5JSv0AWzJpuH2gxs1cHqAiYx
	 nJdDJ+ilxGk/g==
From: Will Deacon <will@kernel.org>
To: Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Xuheng Li <xuheng@cs.columbia.edu>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	Mostafa Saleh <smostafa@google.com>,
	linux-arm-kernel@lists.infradead.org,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Jason Gunthorpe <jgg@ziepe.ca>
Subject: Re: [PATCH v2] iommu/arm-smmu-v3: Invalidate a new level-1 stream table descriptor
Date: Mon, 14 Dec 2026 15:17:09 +0000
Message-ID: <179724955660.322018.212562909212699569.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261110-smmu-l1std-cfgi-v2-1-dabcae9a593c@cs.columbia.edu>
References: <20261110-smmu-l1std-cfgi-v2-1-dabcae9a593c@cs.columbia.edu>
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

On Tue, 10 Nov 2026 15:16:19 +0000, Xuheng Li wrote:
> arm_smmu_init_l2_strtab() allocates a level-2 stream table when the first
> master in its range is added, and makes the level-1 descriptor valid. It
> issues no invalidation, and the attach that follows sends only the leaf
> form of CMD_CFGI_STE.
> 
> IHI 0070 5.1.1 requires the non-leaf form of CMD_CFGI_STE when an L1STD
> changes, including when an inactive descriptor with Span == 0 becomes
> active. An SMMU that cached the inactive descriptor can keep terminating
> the master's transactions as if its StreamID were invalid.
> 
> [...]

Applied to iommu (arm/smmu/updates), thanks!

[1/1] iommu/arm-smmu-v3: Invalidate a new level-1 stream table descriptor
      https://git.kernel.org/iommu/c/074498002da6

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

