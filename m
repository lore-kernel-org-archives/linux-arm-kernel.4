Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79FA4606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 12:57:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QYELEE5C;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gGqhI/qG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1ZW+FRdzvT/p/aouMIfUaY9GOcbpuSIFHLcP+36Vm3Y=; b=QYELEE5CIK2iVh
	xwiiLEKwMOi2YUaaeQQNgFL9HWBG/iIr1G1XLNGgx4TQwSGgdAihHTP2DqMAgO5eMsX6WGwNSbSeF
	uRUUgZO/y9I3F8rr/3PTTUJYOmmmP/+woLNWKgOGAdimxvIIfbtezRjLig8Ye4YKVoC1cbHANHAhf
	niEczMscdBu9HbFEoqB+OrS3uk9lPq7XK9yOUBvTSVScDSF9WAZQgrn76uWL+DSI6yrvFeQE2OeDg
	Gj7Ygso7sfw7YQAhrCWFjqU/UWpjqaDneY9MzNLTO8ovDuyF+uMrsrS0Us3V/KkWwjxvUTTPZr0lX
	lfTXjy2GlDZsa0YuN9jg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0w0-00000004ZCl-27Vu;
	Mon, 30 Nov 2026 12:56:44 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0vb-00000004Yvf-2VEB
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 12:56:21 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso4560179f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 04:56:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043378; x=1796648178; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1ZW+FRdzvT/p/aouMIfUaY9GOcbpuSIFHLcP+36Vm3Y=;
        b=gGqhI/qGekg8ZNxrSayvblrHmm4LgvnAB4e9KqYjKDMSqnFc6aPCS0zBHXeJeDJ7Af
         ghwBEFHSLT7F5i4TDRqav4JUqiV0qscdHhXzOWzgh5rYNUeEYXRroUqSsMhejeKNyMCr
         2WBs4u+MJHwYDBOc77tSFI5eLbnT8k3nDPImPbmqVcrlSQoHLrpyny3NLZi78SqjM7S5
         jGUTUxhWb/f88LB7qBg+FItNF38u085NkKjfrP9lgvGvInQ8q2H6BJz635HQES0flJrg
         YW4SaOarRgOCwViC4qNZ0GdRd4gb5wWGTcjgvkNjDv/L1wLZxRXQwmf9iyEV0SwnXNP/
         uzsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043378; x=1796648178;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1ZW+FRdzvT/p/aouMIfUaY9GOcbpuSIFHLcP+36Vm3Y=;
        b=P6MhASXZzTZJoN+zV0So2tG+p/JeIvBAxJqRi7HNjC92Zg5lrOSklpctL2Z+24xa8o
         H4NNihlK4nkjGvFELX/cKPkQbyvGgaLYTgxD2kVQco3p03zvDsboUeWzWQnhmB8HF2U3
         BlUXGop9ZZvG39NXfNt4CCyWrxWUeCMs2viiEfrGIoP4pwO845+M2ZHfuAqwXzpb8G7M
         LD9QOL002IU9zczl4rJo48EC0HVCv8/MIjfCTHC2/jn4I7lZbK4p0BB3oHJImZNzMh2k
         NahUyG7uqs1A7bT1n109o+cM7JWbkSepGpMUANGH08L/ftYrDL5aQt7HUzpGHVnZS6f7
         CFEg==
X-Forwarded-Encrypted: i=1; AL+hErG+d7N9VZlqrqdqin3uR5nkjJnaULd+lfmX9ddTDpApptgbsgSQRN0IcOaBMgElxxLscAjL/E1wrkTMrU1OzES/@lists.infradead.org
X-Gm-Message-State: APuU4Z8PIDPH9cZFnU3z0i7JQ18cgl75ciGK/1pZwfbPXg3mAPm5ifuo
	d3G02Ok+2DD2puKYAbgvKZliAqdTNuGrgvgzGJI224bq7cTSPNj0j56EhQBt9eoempM=
X-Gm-Gg: AZFdTZe3xKuMTVmk1Tnig7h8yYd092SU3xG0yG43QSlTmYkDAQ8aOEDeXDp4o+3DCPM
	nwYf21SYMfBt5BQ+Jnb/SUne+mSpkveqHff2PcmipUGwm1MJ3CaOjyIdx2HGNURkUaAyR9Gss2p
	hUf4Uc6FdcleweTCFfsscSQwkxsWUExRu2rmjWvHmNuOvEnOJJY+eXN03RVFJlGP7RvwFO8Shd2
	P2aRypIxzquX7gOQCaW6pkS17HCRGK7RXrmVmW7GUhMvRGY79qED8irMAMepFrFWRNcxBBOkSUN
	ad2Hzihp+O5hxnrcSdOjFr1Yn32Rne4muQzyf+To0CGzE2Psd+5sHhvb8MpMmM5Ec+V5W3uHOXP
	um5xrYINShVEyXzhWY63erMBt32IwOIV3Wo6zpVWGr+lTDbsnNSkQfX71WNmkgc4WQ0D+Uuu3MS
	CNYEvv7LsLaqrrH3wqsRMMqLQJSJh6qu1nt+UIJhuzs2ijFMC055hm4yhqjaLlioSJnl27RhcPB
	jjsY9lAOoitFhzqf/d6loZZdJHNONjLqZAw1y3dt10CRJX8n1cnrWutZV31Ss1s2mEE2I7/Gboi
	3zK86UBT3nR0XBNKHApmhl5Tf80PCMfK
X-Received: by 2002:a05:600c:8b6b:b0:4bb:5e8c:13bc with SMTP id 5b1f17b1804b1-4bbba61a187mr167846235e9.7.1796043377682;
        Mon, 30 Nov 2026 04:56:17 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.56.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:17 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:27 +0000
Subject: [PATCH v5 15/19] perf auxtrace: cs-etm: Capture wrapped snapshots
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-15-f1bcc4d18c9b@linaro.org>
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
X-CRM114-CacheID: sfid-20261130_045619_718052_1DA9065A 
X-CRM114-Status: GOOD (  24.71  )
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

find_snapshot() isn't implemented for Coresight, so when a wrap occurs
we only save from offset 0 to current head, modulo buffer size, rather
than capturing the whole buffer. Coresight drivers currently use a
monotonic head pointer even in snapshot mode, which gives a lot more
information for taking snapshots than a wrapped pointer. It means we
don't need to search for data at the end of the buffer to guess if a
wrap has occurred, and we can go back to saving partial buffers after a
wrap by checking if the next size to take is less than the buffer
size.

The drivers will always be able to generate a monotonic head because
TRBE has a bytes written counter, so even if we stop generating an AUX
record on every overflow, we can check if the counter indicated an
overwrite and offset head by a whole buffer size if it wrapped. This
forces userspace to read the whole buffer rather than between last and
current head. ETR and other sinks use software double buffering, so can
continue as they are.

Add auxtrace_record__monotonic_find_snapshot() and use it for Coresight.
A monotonic head can't be auto-detected in the default find_snapshot()
by checking if head > buffer size, because before the first wrap a
monotonic head looks the same as a wrapped one. The search would then
falsely detect a wrap when head is near the end of the buffer, and the
wrapped pointer fixup moves 'old' and 'head' a whole buffer ahead of the
driver's head. With a wrapped head that doesn't matter because only the
offset within the buffer is used, but with a monotonic head the next
snapshot would either save already saved data again or drop up to a
buffer's worth of new data.

Reviewed-by: Leo Yan <leo.yan@arm.com>
Tested-by: Leo Yan <leo.yan@arm.com>
Reviewed-by: Adrian Hunter <adrian.hunter@intel.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/arch/arm/util/cs-etm.c                  |  1 +
 .../perf/tests/shell/coresight/raw_dump_stress.sh  |  5 -----
 tools/perf/util/auxtrace.c                         | 23 ++++++++++++++++++++++
 tools/perf/util/auxtrace.h                         |  4 ++++
 4 files changed, 28 insertions(+), 5 deletions(-)

diff --git a/tools/perf/arch/arm/util/cs-etm.c b/tools/perf/arch/arm/util/cs-etm.c
index 5e7d09b7170c..84a5d7392a5f 100644
--- a/tools/perf/arch/arm/util/cs-etm.c
+++ b/tools/perf/arch/arm/util/cs-etm.c
@@ -922,6 +922,7 @@ struct auxtrace_record *cs_etm_record_init(int *err)
 	ptr->itr.info_fill		= cs_etm_info_fill;
 	ptr->itr.snapshot_start		= cs_etm_snapshot_start;
 	ptr->itr.snapshot_finish	= cs_etm_snapshot_finish;
+	ptr->itr.find_snapshot		= auxtrace_record__monotonic_find_snapshot;
 	ptr->itr.reference		= cs_etm_reference;
 	ptr->itr.free			= cs_etm_recording_free;
 	ptr->itr.read_finish		= auxtrace_record__read_finish;
diff --git a/tools/perf/tests/shell/coresight/raw_dump_stress.sh b/tools/perf/tests/shell/coresight/raw_dump_stress.sh
index bea70d825596..c9459ded4cbe 100755
--- a/tools/perf/tests/shell/coresight/raw_dump_stress.sh
+++ b/tools/perf/tests/shell/coresight/raw_dump_stress.sh
@@ -48,11 +48,6 @@ read -r size offset last_idx <<< "$(awk '
 # everything was dumped. Allow 48 bytes difference to cover 3 frames: current
 # frame length, a partial frame and a final empty one, all of which aren't
 # dumped.
-#
-# TODO: for a single snapshot, offset should always be zero. However, we
-# currently output AUX records in snapshot mode when we shouldn't, which
-# increments the offset. Allow for that until it's fixed so we can test raw
-# dumping.
 decode_size=$((1 + last_idx - offset))
 if [ "$decode_size" -gt "$((size - 48))" ] && [ "$decode_size" -le "$((size))" ]; then
 	echo "PASS: AUXTRACE buffer length matches dumped packet index"
diff --git a/tools/perf/util/auxtrace.c b/tools/perf/util/auxtrace.c
index c7c30adc76d3..1a69a102db6c 100644
--- a/tools/perf/util/auxtrace.c
+++ b/tools/perf/util/auxtrace.c
@@ -751,6 +751,29 @@ int auxtrace_record__default_find_snapshot(struct auxtrace_record *itr, int idx,
 	return 0;
 }
 
+/*
+ * auxtrace_record::find_snapshot() implementation for drivers that don't wrap
+ * 'head' in snapshot mode, so it's already monotonic like in full trace mode.
+ * No search is needed, only force a full buffer read if more than a buffer's
+ * worth of data was written since the last read.
+ */
+int auxtrace_record__monotonic_find_snapshot(struct auxtrace_record *itr __maybe_unused,
+					     int idx, struct auxtrace_mmap *mm,
+					     unsigned char *data __maybe_unused,
+					     u64 *head, u64 *old)
+{
+	pr_debug3("%s: mmap index %d old head 0x%"PRIx64" new head 0x%"PRIx64"\n",
+		  __func__, idx, *old, *head);
+
+	if (*head - *old > mm->len) {
+		*old = *head - mm->len;
+		pr_debug3("%s: wrap-around detected, adjusted old head 0x%"PRIx64"\n",
+			  __func__, *old);
+	}
+
+	return 0;
+}
+
 int auxtrace_record__options(struct auxtrace_record *itr,
 			     struct evlist *evlist,
 			     struct record_opts *opts)
diff --git a/tools/perf/util/auxtrace.h b/tools/perf/util/auxtrace.h
index 9d86f8366ad7..980acb2dc687 100644
--- a/tools/perf/util/auxtrace.h
+++ b/tools/perf/util/auxtrace.h
@@ -607,6 +607,10 @@ int auxtrace_record__default_find_snapshot(struct auxtrace_record *itr, int idx,
 					   struct auxtrace_mmap *mm,
 					   unsigned char *data, u64 *head,
 					   u64 *old);
+int auxtrace_record__monotonic_find_snapshot(struct auxtrace_record *itr,
+					     int idx, struct auxtrace_mmap *mm,
+					     unsigned char *data, u64 *head,
+					     u64 *old);
 void auxtrace_record__snapshot_fixup(struct auxtrace_mmap *mm, bool wrapped,
 				     u64 *head, u64 *old);
 u64 auxtrace_record__reference(struct auxtrace_record *itr);

-- 
2.43.0


