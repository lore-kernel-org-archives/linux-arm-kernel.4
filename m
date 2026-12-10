Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89A59606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 09:39:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0KVGM3ma;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=NnaYOH5g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TnEEJLDQSckhB0QewY60Kl5tVnlj403hYOiXu1fDc4c=; b=0KVGM3mabWJq2h
	swI2N0uL7mdQMog/60SclXD/zf6yWyh8JgzExTbhlRrxHBytgsM00WBFQgYhsG0viHCkFMkqhsCip
	I6s8yGhcTWeIpONxAGT1DALgnl7PAabmllHsAlkI0CR0XbuBdr/IF+fNeX9N1wQc+LIEenKAbLmNk
	yXvfKLjPOt50q9LMBA1lJT/rPaYuh5SjMXrWEpD97EOWGEuimp0ZtOSF6WU6huekx4DVe5a9cVYn1
	i3CQI/Nod8m0Wx5BOkcwD6C2jU3j5GRvrWFFpN3t4wAhD1HADoxoqEaZMRisxm5BqrEmFjxjsTSiD
	6hi1vuZrrwRX59LuRaag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbacc-0000000EOtL-1hY4;
	Thu, 10 Dec 2026 09:39:30 +0000
Received: from out30-133.freemail.mail.aliyun.com ([115.124.30.133])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbacY-0000000EOsK-2lvi
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 09:39:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796895564; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=TnEEJLDQSckhB0QewY60Kl5tVnlj403hYOiXu1fDc4c=;
	b=NnaYOH5gCO4rqJUkLWHxF+LTkG5gJVQDhcVF/sFiOIUbVW3fw9RzStDoVB/s7zszh47vDqkzGtvCU6oqajYxQesJfWBypVqbg/OnpWSfsg78rO50vr9pDyWU5WH7KjlBvCJGVtP0+Pa/l+d7J0gtsHhN6mtwx1ayMufvNA47CVs=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R451e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=21;SR=0;TI=SMTPD_---0XGwGGll_1796895554;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XGwGGll_1796895554 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 10 Dec 2026 17:39:22 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: tshah@linux.ibm.com
Cc: acme@kernel.org,
	namhyung@kernel.org,
	will@kernel.org,
	bwicaksono@nvidia.com,
	john.garry@linux.dev,
	james.clark@linaro.org,
	mike.leach@arm.com,
	leo.yan@linux.dev,
	peterz@infradead.org,
	mingo@redhat.com,
	mark.rutland@arm.com,
	alexander.shishkin@linux.intel.com,
	jolsa@kernel.org,
	irogers@google.com,
	adrian.hunter@intel.com,
	sauravsc@amazon.com,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: Re: [PATCH] perf vendor events arm64: Fix Tegra410 load average latency
Date: Thu, 10 Dec 2026 17:39:11 +0800
Message-ID: <20261210093911.1253232-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <86ae7229-cf9f-4aa3-baca-4bf7b1f48be4@linux.ibm.com>
References: <86ae7229-cf9f-4aa3-baca-4bf7b1f48be4@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_013927_389709_FEAC4510 
X-CRM114-Status: GOOD (  10.16  )
X-Spam-Score: -17.6 (-----------------)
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 13:31:01 +0530, Tanushree Shah wrote:
> The change looks correct to me. MEM_ACCESS_RD_PERCYC counts only
> outstanding loads, while MEM_ACCESS also includes stores, so
> MEM_ACCESS_RD is the matching denominator.
>
> It would be nice if you could share the load_average_latency results
> before and after the fix, if you have them. They would be a helpful
> addition to the commit message.

Thanks for the review. I ran a before/after comparison on real Vera A1Z
hardware (NVIDIA MGX VERA CX, dual-socket, 352 logical CPUs), using a small
load generator that produces pure-load and pure-store memory traffic.

Measurement conditions:
  Kernel: 6.6.102-cbp.git.7dad66dcf.an23.aarch64
  perf:   6.6.102-cbp.git.7dad66dcf (with the Tegra410 vendor events)
  Events: mem_access_rd, mem_access_wr, mem_access_rd_percyc
  Load:   64 MiB buffer, load-only or store-only loops
  Runs:   10s and 60s; both durations agree, so this is not sampling noise

Average load latency in CPU cycles, computed with both formulas:

  Workload    old (RD_PERCYC/(RD+WR))   fixed (RD_PERCYC/RD)
  pure load   2.7204 / 2.6743           2.7412 / 2.6923   (10s / 60s)
  pure store  2.5791 / 2.5482           2.7600 / 2.7246

The old formula under-reports load latency by about 6.5% on store-dominated
traffic, while the two are essentially identical on read-only traffic. This
matches the intent of the change, so the fix is doing what it claims on Vera.

If it helps, feel free to include this comparison in the commit message.

Tested-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

