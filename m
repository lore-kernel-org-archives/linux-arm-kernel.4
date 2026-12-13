Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ECFF606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 21:47:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BWdLDMQ0;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cEmfdkMx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ra11YUsuM3CbMqQKArKFS/P5WZ9GKpqkqL0HSd4oLIA=; b=BWdLDMQ0tlkwOX
	nUJcsjRQq91DW8Zo2teLHAP77dpMNJSiNLQ5dvTPKWBjqXs07wOD4mETDAmJD1zHO6q8r5w3lHHW1
	Z9EKZaj71dUlXmamnrAFMUi00cEKXHAwyulVUtg9DMUuwd4XAAt+Mekq48nF45qdoyD1Aj2+EJ3GW
	+s7YiT16kA0RnB6lp5PVNpqtWUpZNqVGsRvHm5jzW2bren9D9OfGlqF/x5KlgGYiNxaqzTWZOQuEX
	hDKXQ4vJsSKgHNSMXuze6BqEq4gyTAtd0kTk/HadcNlwIQxvWKZQMkriuSfs0D5btCKvFHvh23VNr
	kcbfXqhFqGDoff2aIYHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcrPs-00000005mWp-0XWy;
	Sun, 13 Dec 2026 21:47:36 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcrPq-00000005mWP-48rw
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 21:47:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5B59C6023E;
	Sun, 13 Dec 2026 21:47:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6771F1F00936;
	Sun, 13 Dec 2026 21:47:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797198454;
	bh=ra11YUsuM3CbMqQKArKFS/P5WZ9GKpqkqL0HSd4oLIA=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=cEmfdkMxbFfPOBwqmAyiX+CXCGNPe9PHcsP3kjcsNk5Bs5bnEWX9jswiegWuN7kOH
	 weprFhzNFPlN+V/22y3OM7ubi4PK17mkhmpA3zO4idUIquPF9cIwjsLRnx7+1Ci7o6
	 ZvzhbiYeNn0YAgoizp9eeCYCrwZXSO44VSUBS2jAiRya+yZgfUYnWt0aey+K4M+hHm
	 CzDNICvsJ4gzmi4lHLpsKad6JD56pFa3G9JAMP01eDS3c5SFvNDh8JNF1rTFDibMl5
	 Mqwqkra/LdRJuM1Knt1Mzk4Lsadr2YeCQo2N0Ozr1Sa4JX8341rTWR+qGo9rMjiuuw
	 es6K8SXjqb33w==
From: Namhyung Kim <namhyung@kernel.org>
To: acme@kernel.org, will@kernel.org, bwicaksono@nvidia.com, 
 Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Cc: john.garry@linux.dev, james.clark@linaro.org, mike.leach@arm.com, 
 leo.yan@linux.dev, peterz@infradead.org, mingo@redhat.com, 
 mark.rutland@arm.com, alexander.shishkin@linux.intel.com, jolsa@kernel.org, 
 irogers@google.com, adrian.hunter@intel.com, sauravsc@amazon.com, 
 linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261210032150.559129-1-jiangtianfeng@linux.alibaba.com>
References: <20261210032150.559129-1-jiangtianfeng@linux.alibaba.com>
Subject: Re: [PATCH] perf vendor events arm64: Fix Tegra410 load average
 latency
Message-Id: <179719845336.346765.1981018567728153942.b4-ty@b4>
Date: Sun, 13 Dec 2026 13:47:33 -0800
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 11:21:49 +0800, Jiangtian Feng wrote:
> The load_average_latency metric divides the number of outstanding loads per
> cycle by MEM_ACCESS, which includes both reads and writes. Since the numerator
> tracks only loads, stores incorrectly reduce the computed load latency.
> 
> Use MEM_ACCESS_RD as the denominator so the metric divides outstanding loads
> by the number of load accesses. For example, 100 outstanding-load cycles from
> 80 loads and 20 stores currently produces 1.0 instead of 1.25 cycles.
> 
> [...]

Applied to perf-tools-next, thanks!

Best regards
Namhyung



