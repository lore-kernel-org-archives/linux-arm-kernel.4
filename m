Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06296606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 17:49:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=An+dbr29;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O3eZBNY4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eDffM7AB8QcbBQRiLRfc4+Yzm/AzafgwVKAHag3lBfw=; b=An+dbr29X0JNj4
	r4Hj9U+ZtuH7AEDFeSQt/Wcrjd9SRkV+EVAvBioC83pOtUQ/McXBRi47VuwJir3CN1nYNVFXHaFSk
	fBxgm94lMBBGaQhRbWMmOObX+Lqu//6pgm+ebPMNxBR1EBtY93zASOZMg/kyHjL58LoJlQ86IoRQl
	pBC2I2pJSDUOm5oGQxL2arQ+R3GS18hSw1MCQQN474CUhBeUuT4LcZ06YsZODSuYayE8Uo/iL/3ZX
	IuroA+d8J1gUQYeE7Jy4iY5YXNtTJ/dy2KWDEgYhdOIpVO9g5nC1EzfgiLgo93IcyMQsSzqweRUq0
	tDhSNlijXw2EhM3mn7Qw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRyG-00000008zB8-243L;
	Tue, 01 Dec 2026 17:48:52 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRyF-00000008zB1-3WJb
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 17:48:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7299C43771;
	Tue,  1 Dec 2026 17:48:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BC351F0089C;
	Tue,  1 Dec 2026 17:48:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796147331;
	bh=eDffM7AB8QcbBQRiLRfc4+Yzm/AzafgwVKAHag3lBfw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=O3eZBNY41J/kEgvgvqI39/ilcbG6MyLGWleRT/98+QDEUqurhHStVzy3izHfXZHJ3
	 WO8QWsbgYvGZu1FlYaKJ5LjIgbtuygknQcMQobZBWRZO18vEm07KxOQM/EvnTYOd7l
	 7Nn4FLMhLGHL9aHxUSBQvy6rJ7lcMH+EgZfED5QxsQ8GvyslTy2Revo9rL2ztSF2qa
	 Ps3yfFeimSwQ5zPU70yMP5036wacgF6P8UcjQAtufk5mT6+gh8/VnpudhOOgDpLsKD
	 eDvu9+IkKmgHfe4cne5jQxtvhjNZsz8+RyKQMbBh2Do+idUa/EthRGpwZFrsaFc236
	 nAuZNiJuqvUdw==
From: Namhyung Kim <namhyung@kernel.org>
To: Leo Yan <leo.yan@linux.dev>, Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Mike Leach <mike.leach@arm.com>, Leo Yan <leo.yan@arm.com>, 
 Will Deacon <will@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>, 
 linux-arm-kernel@lists.infradead.org, coresight@lists.linaro.org, 
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Arnaldo Carvalho de Melo <acme@redhat.com>, linux-doc@vger.kernel.org, 
 John Garry <john.garry@linux.dev>
In-Reply-To: <20261130-james-cs-unformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org>
References: <20261130-james-cs-unformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org>
Subject: Re: [PATCH v5 00/19] perf cs-etm: Per-thread mode fixes and
 snapshot wrap support
Message-Id: <179614733058.2217980.8529843858213459433.b4-ty@b4>
Date: Tue, 01 Dec 2026 09:48:50 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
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

On Mon, 30 Nov 2026 12:55:12 +0000, James Clark wrote:
> Fix a few issues with per-thread mode:
>   - On nVHE, everything looks like guest trace instead of host
>   - Tracing multiple threads didn't really work
> 
> After adding a tests for those, it turns out there were some snapshot
> bugs not picked up by the other snapshot tests. That showed that the
> different snapshot searches for Intel BTS and Arm SPE were inconsistent
> and I think all tracers can benefit from using the same pointer fixup
> logic, so that gets refactored into the common auxtrace.c. Then SPE can
> just share the Intel BTS search as it was obviously copied from it
> originally. IntelPT keeps the more advanced duplicate data search, but
> in the future that could probably be made the common one and all tracers
> would benefit from using it (except maybe BTS if it always has a very
> small buffer, but I doubt the overhead of the duplicate search would be
> an issue). For now this is more of a refactor rather than behavioral
> change so don't do that yet.
> 
> [...]

Applied to perf-tools-next, thanks!

Best regards
Namhyung



