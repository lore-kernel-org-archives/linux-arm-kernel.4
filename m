Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA3D4606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 00:22:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XjFSqedl;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CrpcQ5BP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hm8b7sLdgQF3RjBCcHFgejctpNGBiu0/HC9BRvVENKw=; b=XjFSqedlcNnAop
	hLVB7o95jGFAa9F+nIxwtP/v2psErYtBvwpFBUuYl64ddNMo6s9xrGRUB6eG+wugjXIiJbQ+U7vsJ
	LzgOwqWOOObbPhPW33mGF852FuISmlay4BgRUK8TRp3s5xvEUIsNr8yHHRcCjRcxMicJFwdgRcEJT
	ZaHoS9ltAJAXXMC2/jmQqSakCo8nlX9x0pkFAT3FaCapzSv0CuXbo7sgILq1BSc0KqTiqUf1/ZG/X
	hRpCuH6cVBALJvw6/6nV/ZSETobvbwXxQyEsbCTvqlIEqzlD/d8+gcIOJE+W9UTaAdGQcIKSykWdN
	XJ6BeNfkhYUQI+R8nB7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXoXa-00000002dpo-0zvm;
	Sun, 29 Nov 2026 23:42:50 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXoXA-00000002dkh-3eoK
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 23:42:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C577661419;
	Sun, 29 Nov 2026 23:42:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C56C31F00A16;
	Sun, 29 Nov 2026 23:42:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795995735;
	bh=hm8b7sLdgQF3RjBCcHFgejctpNGBiu0/HC9BRvVENKw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=CrpcQ5BP2U1QQ2hqfLDDqOZzk+q00e6pC78KeW5gejrlIdZf4zHKdD4ArNwWdJpiM
	 N2u0yEQpTrKvsPkYGTaxk6TKqwB+I52oWq2grOcSkw04K12T+Gk3SvZdz+9gpnxMJC
	 oYXEc6PCYe43vEEaLL7pdYVGqr9wlMcsHQQT1qalB61uGjeeLdGdqbPSInkmIQL0DT
	 359wtQXS6/SGOOBR94R/pkObRbBfHLyho5zkzFt+noGJMx30+ArlTnqOpozbkazicM
	 8WduURNiSISeVuE6jCLpyEJbGyfaDHPlzSvFtUiYApVpgNPedYeaEwSI9LVyz0gS1L
	 wDaCbk0fcE15Q==
From: Namhyung Kim <namhyung@kernel.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, 
 James Clark <james.clark@linaro.org>, Mike Leach <mike.leach@arm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, Ian Rogers <irogers@google.com>, 
 Adrian Hunter <adrian.hunter@intel.com>, 
 Robert Walker <robert.walker@arm.com>, Leo Yan <leo.yan@arm.com>
Cc: Arnaldo Carvalho de Melo <acme@redhat.com>, coresight@lists.linaro.org, 
 linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261113-perf_fix_gcc15_failure-v1-0-eae592c5ff64@arm.com>
References: <20261113-perf_fix_gcc15_failure-v1-0-eae592c5ff64@arm.com>
Subject: Re: (subset) [PATCH 0/3] perf cs-etm: Fix GCC 15 build failure
Message-Id: <179599573251.1941110.2277991173085530280.b4-ty@b4>
Date: Sun, 29 Nov 2026 15:42:12 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.15.2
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 13 Nov 2026 10:54:51 +0000, Leo Yan wrote:
> This series fixes the GCC 15 build failure reported by Ian Rogers [1]
> (thanks, Ian!).
> 
> Two follow-up refactoring patches use the packet’s recorded instruction
> size for stack events and centralize error checking for frontend
> instruction reads.
> 
> [...]

Applied to perf-tools-next, thanks!

Best regards
Namhyung



