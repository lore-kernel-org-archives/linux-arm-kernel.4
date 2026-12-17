Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68D54606A690
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 17:33:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aivE/0xA;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=WYgltoAJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fPSDwvyoQTKM0bO0OXrBXzov1USuR0miqI4uaWhLDSE=; b=aivE/0xAVgH3NcLVR7bJ6yyje3
	LslQPHL0l1Tu3tiy7I57rQrX11/WJfd4nARCQ4AaRLAiQMB1JsR3B1935UfOBPebLxw6QoxBW8Zwv
	4SkCmPeWHqTAVt8Cs/QtjVWBU7pwgrrU7HFtKSrgNA7aw09aV/Uchl+iWkK/EQOUbryiPAqM2btyb
	2QuQw+YCn0IQ0Wn3bh+NI2DgMclO0/y3+rkCsUwM5iYhFiDZ78gxIPPLZBBm9Xl6xLqRpnJp6CTsa
	oAQ4XpKMnZBQ+SGG2SQD+dYNpG1Pkd92n8cez9NaTXgY83I+NYdvwBmpb2fBfOoA0PM8/3CU84u1j
	Sqhn3y2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeFMF-0000000HYXa-30UW;
	Thu, 17 Dec 2026 17:33:35 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeFMC-0000000HYWj-1naV
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 17:33:34 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 2FB871476;
	Thu, 17 Dec 2026 09:33:28 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 770333F628;
	Thu, 17 Dec 2026 09:33:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797528810; bh=AI3+hmYaHQ1PMzgJJaxtqsHXEaVraoMq1k1qObnm8jU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=WYgltoAJ5pciGuq1YupH8KyE8XpVplO0FDV9r3cQ8s7r2lNK7s6msDYHoVCFJNvNL
	 uKkH5tB0uWrxyd8fTuay4OmsvjVijUFYuGrs06wnlDL99otYrtaZfl63P8tmHlMq1Z
	 qJl5vJ0FiLN24zYXW4s6QYPflmAPvkpO5fhKZntA=
Date: Thu, 17 Dec 2026 17:33:28 +0000
From: Leo Yan <leo.yan@arm.com>
To: Will Deacon <will@kernel.org>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>,
	Mike Leach <mike.leach@arm.com>,
	James Clark <james.clark@linaro.org>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	Tamas Petz <tamas.petz@arm.com>,
	Tamas Zsoldos <tamas.zsoldos@arm.com>,
	Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	coresight@lists.linaro.org
Subject: Re: [PATCH v3 01/20] arm64/sysreg: Define TRBSR_EL1.EC event classes
Message-ID: <20261217173328.GL7232@e132581.arm.com>
References: <20261217-trbe_enable_disable_irq_handle_refactor-v3-0-5dd125dcbc15@arm.com>
 <20261217-trbe_enable_disable_irq_handle_refactor-v3-1-5dd125dcbc15@arm.com>
 <ayQQW1ndGqe9qd2G@willie-the-truck>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayQQW1ndGqe9qd2G@willie-the-truck>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_093332_635024_8E0A0BA0 
X-CRM114-Status: GOOD (  15.41  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-22.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 04:39:55PM +0000, Will Deacon wrote:
> On Thu, Dec 17, 2026 at 04:02:40PM +0000, Leo Yan wrote:
> > TRBSR_EL1.EC identifies the cause of a trace buffer management event,
> > but the sysreg description does not name its architected values. Define
> > the five encodings as an unsigned enum so TRBE status handling can
> > refer to each cause by name.
> > 
> > The values cover other events, Granule Protection Check faults,
> > implementation-defined events, and stage 1 and stage 2 Data Aborts on
> > writes to the trace buffer, as specified by Arm ARM (ARM DDI 0487 M.c).
> > 
> > Signed-off-by: Leo Yan <leo.yan@arm.com>
> > Reviewed-by: James Clark <james.clark@linaro.org>
> > Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
> > [will: Added BSC codes for other buffer mgmt events as well]
> > Signed-off-by: Will Deacon <will@kernel.org>
> > ---
> >  arch/arm64/include/asm/sysreg.h | 7 +++++++
> >  arch/arm64/tools/sysreg         | 8 +++++++-
> >  2 files changed, 14 insertions(+), 1 deletion(-)
> 
> This is already queued in the arm64 tree, so please don't send another
> copy:
> 
> https://git.kernel.org/pub/scm/linux/kernel/git/arm64/linux.git/commit/?h=for-next/sysregs&id=9d3009259f0aa0fe2179f5e09c9c6fc5e4560a0d

Thanks, Will!

As I mentioned in the cover letter, the arm64 tree already carries this
patch. I included it as a placeholder to make the dependency clear to
the maintainer picking up the remaining patches.

Thanks,
Leo

