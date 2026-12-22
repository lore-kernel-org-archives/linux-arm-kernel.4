Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1961C606A699
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 11:39:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kOC2Q96x;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=oPlCj0OO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KmoYnqcrRZAVhUWElibRG4vHpUO5zklVA/U+EUBE1B4=; b=kOC2Q96xrwsnc8aPmfNDRzurSv
	Pz9Ci8krkOQF1n7oMaI1bOQezz+zRlvBDPNdU8ZNdSERydXdaiYX52luYDdRV5YL/4Vr1trYDhRYO
	Gxo/B0hpZYOit7iBIGNYLu6ZlHKdfRI0aGN6uVOGz5MY6CQV3yUCcZbOyW0+80w4Nym4AxK1dwO2R
	kQZ+boN66QZJUkHubnKcz1q2OX81v7zWcLH4jJCU9IdUSy9ksKPh+Ulbz0vBMZ89g1sChfEgPpDwP
	x18uG+Tw0KAz5m2D7mpq3oJGbHdw9v3f0BsVqOcOr5+kxXyx25t2rEYk1slb7yVP9Efg/q9DZHm7S
	01Mf/vRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfyCv-0000000AZCV-1LE7;
	Tue, 22 Dec 2026 11:39:05 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfyCs-0000000AZAQ-3InO
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 11:39:04 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 6EDE9152B;
	Tue, 22 Dec 2026 03:38:57 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id B074B3F85F;
	Tue, 22 Dec 2026 03:38:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797939540; bh=j+LoB+tvAvqpUkRdw9dxcBHtjlURn1wE2nvXvETdnEc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=oPlCj0OOfE372uVhE7xRM1FgehGnTCWbs43gWqXAp8nTGovucgHyemuE/rZW42qmV
	 sWE92vJV3pNHGKd/Qi9WKNJfqXna0wq06n0jRBG2Y1l/OKzks3++GzqmS5Yn0ZdrJk
	 +VsyokzLw6EQESaVVOmVzZsm7GV+0q/CdgeV77bg=
Date: Tue, 22 Dec 2026 11:38:57 +0000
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
Subject: Re: [PATCH v2] perf: arm_brbe: Freeze on PMU overflow only when
 kernel branches are recorded
Message-ID: <20261222113857.GU7232@e132581.arm.com>
References: <20261221120756.2634760-1-puranjay@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221120756.2634760-1-puranjay@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_033902_949173_262F0646 
X-CRM114-Status: GOOD (  11.29  )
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 04:07:55AM -0800, Puranjay Mohan wrote:

...

> Set FZP only when the merged BRBCR value, which is shared by all events
> on the CPU, enables EL1/EL2 recording. The driver already leaves
> PMCR_EL0.FZO clear, so the counters keep counting after an overflow, and
> with FZP clear BRBE keeps recording too. With FZP clear, BRBE is no
> longer already paused when the interrupt handler calls brbe_disable(),
> but the ISB in the PMCR write that follows it still orders the pause
> before the records are read, so only the comment needs updating.
> 
> On a Neoverse V3AE system, with system-wide perf record -e br_retired:u
> -j any,u --call-graph fp, llvm-profgen rejects 76% of the samples as
> bogus traces with the freeze, and none without it.
> 
> Fixes: 58074a0fce66 ("perf: arm_pmuv3: Add support for the Branch Record Buffer Extension (BRBE)")
> Suggested-by: Kunal Pathak <kupathak@meta.com>
> Signed-off-by: Puranjay Mohan <puranjay@kernel.org>

Reviewed-by: Leo Yan <leo.yan@arm.com>

