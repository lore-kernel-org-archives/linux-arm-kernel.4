Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC214606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 23:42:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yWPBkuJF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RfEcljVz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Vejb6j+nmc8LKXM+cDS8rO67sUb7oyVAVoyOD9pYdF8=; b=yWPBkuJFyMn6tU
	TdXALxXYEqJivsaLPaTy4O3cCdpdoXRBO0e+J3wgp1SkepMk9ZVrWvVdHkKfY7pmo+opPdl3pfowK
	+TBjOG/FOw4p5VLssFffh4nJUjD39KieHnbRIp53QZL86gFAw6QFrq2DNjMVTCiXtmiPDYqz4lm7c
	z2ntFqw+44r4/8hqBFpNhfYKY64oYDVZ2bSkRwzRDiNwe89pXESRmZxdQR7avVVp/PiGx+hN1tydC
	iJBOYfPbV5g7/5kkLar+l9Dd6fQoz6b+ZL2lYf3GKUJDTbQNKBqZ28RIhj8L92vWc3LIJ+PzN5z+F
	Fl9Ah1ycnYH49QuBf5/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXoX9-00000002dkc-30y5;
	Sun, 29 Nov 2026 23:42:16 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXoX8-00000002dkS-1PaO
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 23:42:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BEFA64198F;
	Sun, 29 Nov 2026 23:42:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEB751F00923;
	Sun, 29 Nov 2026 23:42:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795995733;
	bh=Vejb6j+nmc8LKXM+cDS8rO67sUb7oyVAVoyOD9pYdF8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=RfEcljVzO989JyHHW5C0/4hFbaOfBiUnrf+r1kqSAQYSfu2Rc9GSyVz7VAeK9WJoP
	 k+bBTGxliC+ci9q9WJ6oyaJlTfwnjviPSKo3yG15r1ZmSWKeJOVkIRHvmn0bzx6xeO
	 nAhSoPmhzG9vVrvPyK8cLnzCdB5Tbl8AWLmINUjlWWQa0uyqPiVMnzayg3aQiUU+Td
	 6skud32yygEOhOr2z8bJEPTnIVv8JkO/ujslu8dCjzn1PHIgIB2hz7rXSeP23crthA
	 stcWJncDmsXezZZE+9KJccVx/KGbK6l905b/v3WENxOgpw7Atx/3QgHekYTOy7DeQp
	 zsRijgIC+pPlA==
From: Namhyung Kim <namhyung@kernel.org>
To: linux-perf-users@vger.kernel.org, Ingo Molnar <mingo@redhat.com>, 
 Peter Zijlstra <peterz@infradead.org>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 TAKANO Mitsuhiro <takano32@gmail.com>
Cc: Ian Rogers <irogers@google.com>, James Clark <james.clark@linaro.org>, 
 John Garry <john.garry@linux.dev>, linux-arm-kernel@lists.infradead.org, 
 Ilkka Koskinen <ilkka@os.amperecomputing.com>, linux-kernel@vger.kernel.org, 
 Will Deacon <will@kernel.org>, Mike Leach <mike.leach@arm.com>, 
 Leo Yan <leo.yan@linux.dev>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>
In-Reply-To: <20261125040016.1675748-1-takano32@gmail.com>
References: <20261125040016.1675748-1-takano32@gmail.com>
Subject: Re: [PATCH v13 0/2] perf jevents: Reject unknown keys in the JSON
 tables
Message-Id: <179599573043.1941110.787110981217565157.b4-ty@b4>
Date: Sun, 29 Nov 2026 15:42:10 -0800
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

On Wed, 25 Nov 2026 04:00:14 +0000, TAKANO Mitsuhiro wrote:
> Rebased onto perf-tools-next, as Namhyung asked.  This is v13.
> 
> The rebase drops the AMD hunks from 1/2: they are already in
> perf-tools-next as commit edd09316bd37 ("perf vendor events amd: Fix a
> misspelled JSON key").  So 1/2 now touches only the arm64 file, and its
> message no longer claims to carry the AMD half.  1/2 now fixes the 16
> AmpereOneX entries that spell PublicDescription as "PublicDescrition";
> Ilkka has acked the patch, which is not yet in perf-tools-next.
> 
> [...]

Applied to perf-tools-next, thanks!

Best regards
Namhyung



