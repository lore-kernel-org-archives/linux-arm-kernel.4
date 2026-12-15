Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81050606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 16:02:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=s8X++YkK;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=rhss9cKY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rDtztS11tn/d7eGAwlu8ifgzjuU+iH3yPevgVdMTNgI=; b=s8X++YkKTM8vM+nHRXITrq1VI2
	C/mwnJF/oSBmtRxGWt7sZhf29NEFvBtRP1tlBE07VJRdYL/7cqo4GoQ56TLzSiQNl+N8HzBmnjk0s
	m1vLGslaATZs4dTvyj6W7SkOuBblxwfTHKktAqr+c0mUSeRF8rCU5Dr63M52iNVDXhyXHSb6XesNZ
	/iAqjB3dBw4y7TdI8PnCfM1wKg+w54GnNlb+zFd3kgd3FHlqzQuNGHoTC3XdJyg4yA2I10I8yLrxc
	VRAqrMpIYalNrxEiVy1hc1QjvPU/fKG8WbOuR6wUnPqwtTKVerfXN5hQve6j7FoTapwQ9KN//8WPs
	3n7Pzfag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUz8-0000000B7Uw-0Fka;
	Tue, 15 Dec 2026 16:02:38 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUz4-0000000B7Tw-19jh
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 16:02:36 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D81FA497;
	Tue, 15 Dec 2026 08:02:28 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 23CCA3F632;
	Tue, 15 Dec 2026 08:02:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797350551; bh=YFXU6IbLyxwTTPxoF7VZHGJzfoQcUzXTODlrFuaqsdY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=rhss9cKYPlZhn/GXXzflkGlRLcELsflB2MznITq80UOZl9Up/A7/5b1zUxOQdYoxf
	 RTvo5WeUUK23rE2+UHUGj/euiTuwBxiguzynAPvt3plZAtab83WqcKH7a8ygujiEmq
	 W6qO80kVKk8AnveC1nIx/zVDFROkbMQhFyUgpOfM=
Date: Tue, 15 Dec 2026 16:02:28 +0000
From: Leo Yan <leo.yan@arm.com>
To: Puranjay Mohan <puranjay@kernel.org>
Cc: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Rob Herring <robh@kernel.org>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	James Clark <james.clark@linaro.org>,
	Kunal Pathak <kupathak@meta.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] perf: arm_brbe: Freeze on PMU overflow only when kernel
 branches are recorded
Message-ID: <20261215160228.GI7232@e132581.arm.com>
References: <20261214143216.238361-1-puranjay@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214143216.238361-1-puranjay@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_080234_487806_F8991317 
X-CRM114-Status: GOOD (  20.53  )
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 06:32:14AM -0800, Puranjay Mohan wrote:
> BRBCR_ELx.FZP is set for every branch stack event, so the branch records
> stop at the counter overflow, while the sampled IP and callchain are
> taken when the interrupt is taken. Branches in between make the newest
> branch record disagree with the callchain leaf.

> The freeze keeps the overflow handler's branches out of the records,
> which only matters when EL1/EL2 branches are recorded. With only EL0
> recording enabled, neither the handler's branches nor the exception into
> it and the return from it are recorded, since exception and exception
> return records are only enabled together with kernel branches.
> 
> Set FZP only when the merged BRBCR value, which is shared by all events
> on the CPU, enables EL1/EL2 recording.

I agree this improves user-only profiling. The kernel is a prohibited
region for BRBE, and the PMUv3 driver already leaves PMCR_EL0.FZO clear,
so counting can continue after overflow. Leaving FZP clear as well lets
BRBE record branches up to IRQ entry from EL0, consistent with the
sampled IP and the FP callchain.

> With FZP clear, BRBE is no longer
> already paused when the interrupt handler calls brbe_disable(), but the
> ISB in the PMCR write that follows it still orders the pause before the
> records are read, so only the comment needs updating.
> 
> On a Neoverse V3AE system, with system-wide perf record -e br_retired:u
> -j any,u --call-graph fp, llvm-profgen rejects 76% of the samples as
> bogus traces with the freeze, and none without it.

A side topic, could llvm-profgen also check the callers if the leaf
doesn't match? This might help with kernel profiling, where FZP
stays set.

> Suggested-by: Kunal Pathak <kupathak@meta.com>
> Signed-off-by: Puranjay Mohan <puranjay@kernel.org>

Seems it is good to add a Fixed tag, as Sashiko suggested.

> @@ -511,6 +511,10 @@ void brbe_enable(const struct arm_pmu *arm_pmu)
>  		}
>  	}
>  
> +	/* Freeze only if the overflow handler's branches can be recorded */
> +	if (brbcr & BRBCR_ELx_ExBRE)
> +		brbcr |= BRBCR_ELx_FZP;

Could we spell out why leave FZP clear for EL0-only recording?

        /*
         * Set FZP when recording kernel branches to keep the overflow
         * handler's branches out of the buffer.
         *
         * For userspace only recording, leave FZP clear. The kernel is
         * a prohibited region for BRBE, so recording stops on IRQ entry
         * from EL0. This keeps the branch history consistent with the
         * sampled IP.
         */

Thanks,
Leo

