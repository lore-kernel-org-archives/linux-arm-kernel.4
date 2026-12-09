Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 761B4606A330
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 08:20:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3AduhTja;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YlAJj97G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	References:Message-ID:In-Reply-To:Subject:cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=930gDToug3PbnQTBMMReB7Q2yEmRE0gS0231mDMi3Yo=; b=3AduhTjaI8C9U3FjnK2ye8IRyM
	BH7GRv2sHD5yBRYfcvXmOUm/iLxiOYsIAs8KBhQSrpx5TvS3Mm+AuXv0eyHk4HkzWk/FJlVpMFBWm
	H7oPCLBOvEQaGVpDxAoYJ49yJgdJ9C3/99jAlLV/SIumGVnnY/Hh/eltccjy3mNQO4bcm0CjU2pLK
	hSUUnEmVWx6PXwzCmOMibuBj0IuC5q/pAWn2xy4j0GbDXP2CHwaZ6WAhICFwKMwfwJ5yPd6Z+R/gd
	s1pk3LBjoSBK1vRS2942a3ALdrmYJ1Rju4YB8CaSAsfTxAFSdYDHAzEBEpvj7liv8xxKSyz6NdLH7
	xtpZ7Btw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCtV-0000000BCnK-3PNo;
	Wed, 09 Dec 2026 08:19:21 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCtU-0000000BClk-3IaT;
	Wed, 09 Dec 2026 08:19:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DF11761CB2;
	Wed,  9 Dec 2026 08:19:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 879491F00A04;
	Wed,  9 Dec 2026 08:19:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796804359;
	bh=930gDToug3PbnQTBMMReB7Q2yEmRE0gS0231mDMi3Yo=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=YlAJj97GFXP9DTzaP+QvnIhXDoO/YhZa3CCQ3q2UVX2sbs2Y/xd1DEQtxpIqeiKqw
	 BcVBGl/MbGA6Qr1cjqtrZe5pDEo6kJzcsaSRl1ocgd+p8pyNEK9lFOcRouzUv0W9d9
	 ixRveOgXy0OyFsjufjVCphrML20nUHxXLrXL+T8U3LENsuZnhfvh1z7ZftFSHD9wfr
	 Swx5HVBmo/Prex40GCNjlMCgaDRcTUSy9HRyOmhjWk15M75BZ3MLYq3VFD/3gtxtsb
	 PGzgLpThrC4I+GA+49dbKsepUUx8JZIDwQcDl/oWCYKXpXQ0mzm3G6Ua7BWe7wHrYg
	 oIBqaXsvj06HQ==
Date: Wed, 9 Dec 2026 01:19:16 -0700 (MST)
From: Paul Walmsley <pjw@kernel.org>
To: Atish Patra <atish.patra@linux.dev>
cc: Will Deacon <will@kernel.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
    Anup Patel <anup@brainfault.org>, Ian Rogers <irogers@google.com>, 
    Rob Herring <robh@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
    Mark Rutland <mark.rutland@arm.com>, Jiri Olsa <jolsa@kernel.org>, 
    Krzysztof Kozlowski <krzk+dt@kernel.org>, 
    James Clark <james.clark@linaro.org>, Namhyung Kim <namhyung@kernel.org>, 
    linux-riscv@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
    Conor Dooley <conor@kernel.org>, linux-kernel@vger.kernel.org, 
    linux-perf-users@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v9 14/20] RISC-V: perf: Implement supervisor counter
 delegation support
In-Reply-To: <20260807-counter_delegation-v9-14-58658104e487@meta.com>
Message-ID: <af832d45-c73f-8ccc-45a5-d9e2633ef7da@kernel.org>
References: <20260807-counter_delegation-v9-0-58658104e487@meta.com> <20260807-counter_delegation-v9-14-58658104e487@meta.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 7 Aug 2026, Atish Patra wrote:

> From: Atish Patra <atishp@rivosinc.com>
> 
> There are few new RISC-V ISA exensions (ssccfg, sscsrind, smcntrpmf) which
> allows the hpmcounter/hpmevents to be programmed directly from S-mode. The
> implementation detects the ISA extension at runtime and uses them if
> available instead of SBI PMU extension. SBI PMU extension will still be
> used for firmware counters if the user requests it.
> 
> The current linux driver relies on event encoding defined by SBI PMU
> specification for standard perf events. However, there are no standard
> event encoding available in the ISA. In the future, we may want to
> decouple the counter delegation and SBI PMU completely. In that case,
> counter delegation supported platforms must rely on the event encoding
> defined in the perf json file or in the pmu driver.
> 
> For firmware events, it will continue to use the SBI PMU encoding as
> one can not support firmware event without SBI PMU.
> 
> Signed-off-by: Atish Patra <atishp@rivosinc.com>
> Reviewed-by: Charlie Jenkins <thecharlesjenkins@gmail.com>
> Tested-by: Charlie Jenkins <thecharlesjenkins@gmail.com>

Thanks, queued for v7.5.  As with some of the previous patches, I had to 
make some changes in order to apply it, so I'd appreciate it if you could 
take a look at what was applied.


- Paul

