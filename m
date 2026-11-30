Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4FA9606A69B
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 12:57:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Yrvx5BDM;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SsQ7ISGF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gUWiFRM+jw/H+hBVieDnKYNLauqU39ebBR9r6EahKCk=; b=Yrvx5BDMJDNr3q
	dEDveE5Zxrh2bl+AplIuYA7gv/9NfRlgyHmFlKi1JrSsn0p8/LZuZzJ+RJlFP4+VAFTicss02SHQu
	B5v1OcGr/dsaIqdbOKi0Q1V5QUUjSTI0h3ghqyinrpNgLc4wgI5+RVB6kSq1ahtwGNIdOn+/Wqj2I
	bg9oTdZKQqxNIkWiixXp0Zwb3kdrhp6a9x1Qv1kRzqX3C1ciskYbC1HKGvDzqNiKd91P7jIEkuu7U
	sCZizWZ+iGhG9pqJZoKwXMRIxeND8eHcV1KgFv+6EYlE+lB5TNddJ76sz8WavmqzoDBnQC5zbOlma
	EwvTY7dDO7B1FafZyYCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0vq-00000004Z2D-3Z7H;
	Mon, 30 Nov 2026 12:56:34 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0vL-00000004Ymf-40Gx
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 12:56:06 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso128936525e9.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 04:56:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043362; x=1796648162; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gUWiFRM+jw/H+hBVieDnKYNLauqU39ebBR9r6EahKCk=;
        b=SsQ7ISGFB5cMCVHgRoziAFMxV0sfekQJZcClOP4oul9Yv99JpPzPMF9/XeIFVV6apw
         f76u9Ijgrs8iU2/c2MAktduSSwc6DR+1CTUdCbuI3tjvIFjcew2iNu130qPLHS7Km7Ax
         7odt2C1W/06w1pjXB2VImt+Sqj1TVjlyB4xluuOUF+pAVC2S0L6fDLnBLD9VZkXRt0Oy
         ggen1r7cEL0TxqZR+DB9LUx/rMjC4N+kMuWTzMytAeNng/lvGMAZdgAYGW9Ea16+htdL
         geIOynIKCnnpUAuuj8xd4M/hBGtWH/QZsDa8Wyo7ldJiJhJYYh3YrcBGBzAmB2hw00LT
         sfow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043362; x=1796648162;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gUWiFRM+jw/H+hBVieDnKYNLauqU39ebBR9r6EahKCk=;
        b=ugjKI/58mt966Fgr3/zYpAAV19YiEp9/Qay8LVIdyBFtoeZ1SrsQzDrhCSTYJWchSI
         z2vrEq0Z+Xwa24CGRQMz4LmaEQYWD8ECMfwdwoPK5cnWlmTckdjt7hUnAVp2PoC7a/k3
         BJMeTJZhhZt3tFKYoS5oIaGhy26t0QbXLu3Wjh1eNUj+QNOt5X8rlXiojbMKr4RyCl3V
         SCO0Ud2v4e0DhIeAOQFzqPqKv2YMCeYPNaJGRDLqo9tygENINXpg1QgfFdLJWeWm/GQy
         AbE/1HHcH/vV4+wOscEJmntbBtv8J1YCRZlCnEvS8rWmpkeaRcLghoqX+HzWD/JEwzkS
         TbPw==
X-Forwarded-Encrypted: i=1; AL+hErEEaPUCURQEiu9X8QRBspzWqIfX2GbzwAJ+21IGE1NeH/LdJsYhNZV1h4OOGMP6K5JSYA4Bg3kkItnDQkopllXG@lists.infradead.org
X-Gm-Message-State: APuU4Z9y726HZ/h22mEPLE25B8QzbcqpJqlDUGex+satmDtXTHeUlLEN
	pLHboNoPhxw+233xHFPWrUVdf7FwPIajOgz1i45k3F6xubzM0tH/mPIR+sMKbH9uKO8=
X-Gm-Gg: AZFdTZelxYc2fRZOeNq+HjYEZMdP1deApJwwdpTspczs++2xdVai1h20uT7Tz8es8nA
	H13ckAsOVXg9XKmxGOGS39ILTSGJ4byknNYcgcSzQmAwJ15K4ZUPCzA9W3ljKxmOECUT1818Q6/
	gnMPU4aaD09DXx50c9xcOms/ClSul6QWpTkcS47qpbTkeAmreXaU8HSRLl0JtN6++K1ftzRn0On
	Kwp+PeKuUWdf3AZITX9qMeK4UdmgRI+tyQG9+OqhMMH7XvHrHwsrOhybwGarl7GlxybbM9jGlrb
	09ePP6V7zPUpmarwZEOpcYlpt2XH+/AKgTrwYgbMPJ9IALaakX6DTRwFRMHS5SrTHWVGQl7mxSI
	EuymeYJYFzCCBeA5J6uT9CfIk2ZYsGEikOK4hIgHcfwivJvBLflhBrHT8R77BjWZWNpU6zQBQnZ
	O7PlXKm/z4ELv3nfKqtVHDxSnFz3eYpSvK4RXj9TG9o3Bun0Ph4EKfFA7AwSbm/Djt8joxtVlgK
	b2piYGCW5s3iiVVf6Mz2l+Fr+3+UByH+KU/noTXf5kcxhEw/sb6MrnUGoKRwRRNVLPuRFhz9TL1
	55Pi88kyMy6VpkSUOcQu/IL+tp9yEE9nOGK/B2cWMwsjcDF42KJCVQ==
X-Received: by 2002:a05:600c:4755:b0:4bb:7033:de79 with SMTP id 5b1f17b1804b1-4bb8881dd02mr699158915e9.35.1796043362425;
        Mon, 30 Nov 2026 04:56:02 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.56.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:02 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:15 +0000
Subject: [PATCH v5 03/19] perf cs-etm: Turn on context packet timestamps in
 per-thread mode
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-3-f1bcc4d18c9b@linaro.org>
References: <20261130-james-cs-unformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org>
In-Reply-To: <20261130-james-cs-unformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org>
To: Leo Yan <leo.yan@linux.dev>, Adrian Hunter <adrian.hunter@intel.com>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Mike Leach <mike.leach@arm.com>, Leo Yan <leo.yan@arm.com>, 
 Will Deacon <will@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>, 
 linux-arm-kernel@lists.infradead.org, coresight@lists.linaro.org, 
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Arnaldo Carvalho de Melo <acme@redhat.com>, linux-doc@vger.kernel.org, 
 James Clark <james.clark@linaro.org>, John Garry <john.garry@linux.dev>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_045605_282605_5FADA33B 
X-CRM114-Status: GOOD (  17.09  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Practically this costs nothing and preempts future changes that will be
made to support decoding trace in order with Perf MMAP and JIT events.
It also helps keep samples in order when we add support for multiple
per-thread mode threads in the next commit.

Reviewed-by: Leo Yan <leo.yan@arm.com>
Tested-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/arch/arm/util/cs-etm.c | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/tools/perf/arch/arm/util/cs-etm.c b/tools/perf/arch/arm/util/cs-etm.c
index acfdb3f53821..47b4e386cc53 100644
--- a/tools/perf/arch/arm/util/cs-etm.c
+++ b/tools/perf/arch/arm/util/cs-etm.c
@@ -453,13 +453,26 @@ static int cs_etm_recording_options(struct auxtrace_record *itr,
 	 */
 	evsel__set_sample_bit(cs_etm_evsel, CPU);
 
-	/*
-	 * Also the case of per-cpu mmaps, need the contextID in order to be notified
-	 * when a context switch happened.
-	 */
 	if (!perf_cpu_map__is_any_cpu_or_is_empty(cpus)) {
+		/*
+		 * Timestamps are required to interleave samples from different
+		 * CPUs.
+		 */
 		evsel__set_config_if_unset(cs_etm_evsel, "timestamp", 1);
+		/* Context IDs are required to associate trace to a process */
 		evsel__set_config_if_unset(cs_etm_evsel, "contextid", 1);
+	} else {
+		/*
+		 * Disable periodic timestamps but generate timestamps for trace
+		 * synchronization. Even in per-thread mode with a single
+		 * process we still need to correlate trace to a specific mmap
+		 * around execs, which can be done with only timestamps of trace
+		 * synchronization.
+		 *
+		 * Use MAX to support the kernel widening the field in the
+		 * future.
+		 */
+		evsel__set_config_if_unset(cs_etm_evsel, "timestamp", UINT64_MAX);
 	}
 
 	/*

-- 
2.43.0


