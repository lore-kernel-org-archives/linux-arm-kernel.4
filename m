Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E691606A6A1
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 12:57:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qa6iDhZC;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YMovilKV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=W6GeqvCDvQ3QbN1jcZxC8ady49yeVHXTODTPfPeIuGY=; b=qa6iDhZCQvf5l2
	af5dybJwVabKEuDaHfrMEkNc1torT9cHONIsJ3Jl+FMMQvV2ZgAOjXQsA9z7RYn95G1zzB/3C7OiU
	SApAMyahKA0mwYv/TiOhvOmyb/YJ58StCABFXTlgbOASyNofLthG02uDlahjqp9VdrC/KsBpeRB9Y
	gULb1EXb7+WSqhzTdWso5+Wuf0qE/00vvGgko3pvECCiWhtvTd6FNmsIQHvTwKLf1FbMU62fcrPGZ
	cS/kIHCAkrHltIW1u7xiwfq1FWHHzAZ5PQtIZls1dksvUnn8XNzwm0pvFhivmcdsK7u66Zis8/a+O
	uFnkdE/ZgKAL2IiuDv4Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0vq-00000004Z20-2yHM;
	Mon, 30 Nov 2026 12:56:34 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0vK-00000004Ylv-0SL0
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 12:56:05 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so45897725e9.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 04:56:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043360; x=1796648160; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W6GeqvCDvQ3QbN1jcZxC8ady49yeVHXTODTPfPeIuGY=;
        b=YMovilKVuucr62XRplUuu0nKx7Ct3RHyqqwLJyTqE/G07NSyx4qFslFh12RsQlP3F2
         ozInd+3nWtn3Nnp2ay/EL0l41RM375ZRPrGfO+XZNwE9dsm9gNbeUUZdL6vyZpFyaEUq
         2xJ17z2eb4BTOy/UuHdOG2BkAloNiAxPyYyVw/GsweQIxgew3CGiNoDhOpAa8fMOv+4U
         T+GbZXUfa82D61jlFfboevOUSqKgxxDdcPVUBYrUGpP9ySuEX2XzeixyOmuwoWguwmK2
         bdNBQ9g+VuUTRBqqQfxAN8lJT6hZTb2+K396C2MZvnohXkzeu/7bliXucmh5jRa5pOni
         ewdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043360; x=1796648160;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W6GeqvCDvQ3QbN1jcZxC8ady49yeVHXTODTPfPeIuGY=;
        b=FDlmmkSo1uV3ht4oscm5Ls3pe1BorL3RfmSOnzMkamHC8OGQEt1y9I5Bi5fHqj2wJQ
         d9tMZQ1Z6bKgp9klsbo+hh7emYUh9KY0QyyFEaqxl0AvcpotUZewigjLyArCye8REHQl
         DyyPSnqYquAFNzfcPFi52iTx6ico+W8w+eMs8tMOcl2rUmyr6sOf4hcN18bHWbejSXRv
         t4tpfrlGJDDDBmMD+6NY3v1TPLcW/jS4HleUF+/AQPQ8BY4sepDdnLP33rfgXCYjan+w
         Oa3UV4slyyt/gWgg1KHq26knGSn2NZiL2NGfMNn3hp4WJKVJHFIRZCHinvga2oXhgtug
         J/lQ==
X-Forwarded-Encrypted: i=1; AL+hErFekULmUr0APX6V8p6q/1dXRIPGzmMH2x5qqmJi6/u45vY5IPd6wts4QZAmNvd4Em2Z2T40061/4wD/lGVrngsV@lists.infradead.org
X-Gm-Message-State: APuU4Z/nZ1ZDEZE7tQEYbzgQKsFMSUMcvksu4M+Tb/xXnL0ndZlfONxq
	EAB4q8xYOIDrve4fQETurIZJO8aT/4pXhZjRtWcAkt4k2LmuPABZBgi7j62gGoqa8tnMQV1/4wu
	CUbCw
X-Gm-Gg: AZFdTZc6aP9hbM6wuHzTYtMHHUjtxn/QITvSS+5L7gOARvGVHKymDXQuhL0Y7lL4+IV
	dU4wVkFKOiyf77IrPkahZAuIlnhOefu+T4F90b07sdnRU2CBgJwLzNaGrYyyjtxZpXVaocX1ygm
	gSmDOEzJv4m1at6aerB0E91fe+x6rR4ZpseOBNLSsemmVOZjy3Bx7JYWzyEvBTJ4r/cbbgwZWZR
	Htb5/iAQpgC08a9S62xjJHN9xMA1jHMlcUfFyVc6GCEstoYxxZrDyJ+i9vl94jZbuRQF7Y71Ath
	4egv8N8Eoze0pd6HSn1WEXCPjJlmdAYfFqzIKATfwI8fBQi4GPHDBfgodc2d3MVJJMUi7M39Z2A
	JjTn2cb8wpmYvG5vl5r6hQkWtAacfY5fTRC1a22LEIkLFyb+mp5w70uHz4rLE+HooMliOJ3+/Ax
	m2C8ySwNvlHH72gbZjq6PNH/C44SV7SlCUS1IfP3PbORNDqjduLpKydZNFSYlIzS109oLwsDq2I
	rd0zsmwbovwWUvzoICDWciD2MskGhIQAxAH/FPOrolcVsSzSRjPB0Nb5FRG5eIJzioWiQsr9de1
	DMrFa4lz3wQGRldq/oMLNwj7FbJLSPD+c/PhlN6WgpdRl7d4D6KwXA==
X-Received: by 2002:a05:600c:638f:b0:4aa:2339:a375 with SMTP id 5b1f17b1804b1-4bb8880607cmr639734905e9.13.1796043360237;
        Mon, 30 Nov 2026 04:56:00 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.55.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:55:59 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:14 +0000
Subject: [PATCH v5 02/19] perf cs-etm: Warn for invalid timestamp option
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-2-f1bcc4d18c9b@linaro.org>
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
X-CRM114-CacheID: sfid-20261130_045602_170801_554EBC54 
X-CRM114-Status: GOOD (  13.39  )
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

Instead of silently returning an error, print a useful warning.

Reviewed-by: Leo Yan <leo.yan@arm.com>
Tested-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/arch/arm/util/cs-etm.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/tools/perf/arch/arm/util/cs-etm.c b/tools/perf/arch/arm/util/cs-etm.c
index d2861d66a661..acfdb3f53821 100644
--- a/tools/perf/arch/arm/util/cs-etm.c
+++ b/tools/perf/arch/arm/util/cs-etm.c
@@ -176,8 +176,11 @@ static int cs_etm_validate_timestamp(struct perf_pmu *cs_etm_pmu, struct evsel *
 	 *  0b01000 Implementation supports a maximum timestamp of 64bits.
 	 */
 	trcidr0 &= GENMASK(28, 24);
-	if (!trcidr0)
+	if (!trcidr0) {
+		pr_err("%s: timestamp not supported by HW, disable with %s/timestamp=0/\n",
+		       CORESIGHT_ETM_PMU_NAME, CORESIGHT_ETM_PMU_NAME);
 		return -EINVAL;
+	}
 
 	return 0;
 }

-- 
2.43.0


