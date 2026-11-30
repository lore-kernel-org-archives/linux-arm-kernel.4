Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CD6B606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 13:42:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RgcbCBD7;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WVaJ8+Hy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oqj2T0WXB8ZBG5xgwGVwwKzGsMQkmNW87CSFX8dkW1c=; b=RgcbCBD7EPk123
	TGKlirv5BMsRECLqX8swxXz/1Zo/EzLGXiMwPTiw6xK6TgrTyCyM5dGLkUfs6cjTmkHDHNfhVqwkS
	7sah+8/Xaie19Up7O6IWfC30EJKxzLn/UDeuO4s3SZeUWmEv3yub3PTNt9MW0C13j6nxICyyxJmRU
	5KnWUk4CiCM/3rw7X3jzrViU0Su60nTByz27T0h6hfQ5O177kgz94WnOQocWf0IW6wnK5MiHwhYSc
	/EMKPm1TkF0fOkusI9cclm2/aU/EU7tcbSJmpRJ2LpDkAQDJUlB/c2BKV9eXqBafdKSLheMY+FH1S
	lzJh24arMMA30vZEVNiw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0vr-00000004Z49-40AT;
	Mon, 30 Nov 2026 12:56:35 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0vT-00000004Yqb-2j0D
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 12:56:14 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so107029855e9.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 04:56:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043370; x=1796648170; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oqj2T0WXB8ZBG5xgwGVwwKzGsMQkmNW87CSFX8dkW1c=;
        b=WVaJ8+HyVYOB1Ca/KTTqQOoNWU3nOjU4DhU8ihD1OmW/8xzYTFCMd/wTlX+dJzoiFB
         I3VAa3Q8ntM6nVPi7gIGth/0y7ixafUdD2HhmuOS228ksB+DNsnltia093wjmOp/DXyi
         ifRiKuVjmoppcU7/UhseN/F1FnHKxvMJoMJDoaBRZKZJI+xohCY6XxvusUnAGxFc6BGD
         IjkxkwUesljq+S1nYGmytrgsjySHxknNZ6kMY3xZRmcWAfXHaj5QnOF4vbLdLgUn52Fd
         PhaRYB01EULd1+oz3r7qgf//Fbju419HOjRuQPS+rfG2TgtVu5XdvY1lM7N0L7SNo5JH
         zXZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043370; x=1796648170;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oqj2T0WXB8ZBG5xgwGVwwKzGsMQkmNW87CSFX8dkW1c=;
        b=f3koZsUA+JFpWl8VBi8Bceez8a3pa3O8N8g7iBVYxwLDtIbYRVJVHMN9U+znFwszQi
         o4pg5ze8+/6MGxACFQ3ATIRHLLXG1qjP5ow73KZvYkWkEtsRLRtRnFX+qibLTJOPWG69
         j+SsruORaNlGS+6Bj6vhJvyx+KUwYAOTZOWWAkePfPs2ffdkqxPYNpnCIQNM9glC8D59
         Xp8/ztwl26oFXfMTrn7v2R/zj5Uyuc7+52FfyXzwo1Xnqeh/rtM+zVG6qE9uxJdB5rjl
         XuejhLmv7lSltku5mJQ0SqXpJZrtpW61vZI2d68jvl6rtPrz50UFBuWiFFZu2aeBt34S
         NzmQ==
X-Forwarded-Encrypted: i=1; AL+hErFWGu8GsPOx6AplZmKI4WZtUXtVNQ95qbnWeTTPfiuozA4/5uYsqm7v2qpQL2zq0GO2j+s6X4W/KXWD0X3We+tK@lists.infradead.org
X-Gm-Message-State: APuU4Z898rP3pRT7s1tVF7rtMyGWL3dOBWWn7RTM70Al8LyHQ9CcEMEg
	/pbtJmsv2VgHAjts7UCsWOdRgG8CISLKBauHxaD0V5cDNdPI4mVmTacAHP04vIklbCQ=
X-Gm-Gg: AZFdTZfzsgteVqROUAg2sC1pEPYcUTyAqr0wxTRHLhAMtu8G9vPxFJshH180n3lyWrM
	eCmAbUQeU6MHkgqF4clLYTUKxZHFlpzzop9gDgDVDfESQVWY/g6ZMvuI6jBuPdWrMsFLvWFuCs5
	mliHJyAzhzQ7H/r1YOmRU9WLX3m2yZV3eTT8TqNXu47Ie2T2yifnPyOLq/ZkbdJcl6V0MJnSVH6
	0byH1e6U8UWTZKnmdJxN6/nmIgPA70ep9gJdQLIu0resYeoUex3d4065fxCeyvtficqJRgYXJg2
	DtpJl8Gi4ulotXmihAE3uWHAna+vUMA7ljdpWi6NzHONlxKQvI1hjhgMWsyZmkf9NvKGO3OdeE4
	QApCo5BKJrESc/+yXUpzKPrsxEmHYY2faVqalA7PboBwTahJD/veYx2BHOl6BOVW9AHq6/njPV6
	uy4ev+WgWEzQii6Gmj7922UWKIhLwRRNvoP22oDh2VxOF3h8lWHPibUUXiFwjuZ6FikqMgdOyP9
	L1T39mt5pT0+KHbXMK+ugPEgkMrdGhIQ8LDTHIGggIVsoiHRC2dD1fxlsUn84eW/Df09jcMk/yY
	TpUkP3ZvX4N1TYiaI4eR3EdanjTT7uLl
X-Received: by 2002:a05:600c:a085:b0:4a2:526b:d410 with SMTP id 5b1f17b1804b1-4bb8881092bmr680869835e9.13.1796043370094;
        Mon, 30 Nov 2026 04:56:10 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.56.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:09 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:21 +0000
Subject: [PATCH v5 09/19] perf cs-etm: Increase default timestamp
 generation period
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-9-f1bcc4d18c9b@linaro.org>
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
X-CRM114-CacheID: sfid-20261130_045611_720267_30EDAEC1 
X-CRM114-Status: GOOD (  16.13  )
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

The original purpose of timestamps in per-CPU mode was to roughly emit
samples in the order they occurred across multiple CPUs, rather than
emit all the trace from CPU 1 followed by all from CPU 2 etc.
Previously there was no way to change the interval from the minimum of 1
cycle, but custom intervals are now supported by the driver.

Drastically reduce the number of timestamps emitted by increasing the
interval, which is more than enough to interleave sample generation.
This reduces the size of the trace generated.

Reviewed-by: Leo Yan <leo.yan@arm.com>
Tested-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/arch/arm/util/cs-etm.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/tools/perf/arch/arm/util/cs-etm.c b/tools/perf/arch/arm/util/cs-etm.c
index 47b4e386cc53..5e7d09b7170c 100644
--- a/tools/perf/arch/arm/util/cs-etm.c
+++ b/tools/perf/arch/arm/util/cs-etm.c
@@ -70,6 +70,9 @@ static const char * const metadata_ete_ro[] = {
 
 enum cs_etm_version { CS_NOT_PRESENT, CS_ETMV3, CS_ETMV4, CS_ETE };
 
+/* Default timestamp period of 256 cycles (2 ^ (9 - 1) = 256). */
+#define DEFAULT_TS	9
+
 static bool cs_etm_is_ete(struct perf_pmu *cs_etm_pmu, struct perf_cpu cpu);
 static int cs_etm_get_ro(struct perf_pmu *pmu, struct perf_cpu cpu, const char *path, __u64 *val);
 static bool cs_etm_pmu_path_exists(struct perf_pmu *pmu, struct perf_cpu cpu, const char *path);
@@ -458,7 +461,7 @@ static int cs_etm_recording_options(struct auxtrace_record *itr,
 		 * Timestamps are required to interleave samples from different
 		 * CPUs.
 		 */
-		evsel__set_config_if_unset(cs_etm_evsel, "timestamp", 1);
+		evsel__set_config_if_unset(cs_etm_evsel, "timestamp", DEFAULT_TS);
 		/* Context IDs are required to associate trace to a process */
 		evsel__set_config_if_unset(cs_etm_evsel, "contextid", 1);
 	} else {
@@ -481,7 +484,7 @@ static int cs_etm_recording_options(struct auxtrace_record *itr,
 	 * timestamp tracing.
 	 */
 	if (opts->sample_time_set)
-		evsel__set_config_if_unset(cs_etm_evsel, "timestamp", 1);
+		evsel__set_config_if_unset(cs_etm_evsel, "timestamp", DEFAULT_TS);
 
 	/* Add dummy event to keep tracking */
 	err = parse_event(evlist, "dummy:u");

-- 
2.43.0


