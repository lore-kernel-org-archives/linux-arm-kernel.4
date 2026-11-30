Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7F09606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 12:56:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=44sdVIXS;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fCUy2U7i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PU/EFB+VchMZfy9q7Y3QQl5gRcVp9NfFdbFPAQA+Sio=; b=44sdVIXSbz4m/X
	R+TkVqg4d9GwZx5aBJy0fT6Fj19ayMEm7sRH1DPnpMj5n1r24g8wdj0Q88ypJib76XmZd+BpSqvBK
	ub1/pXp4Nz+J5TiyZBKfa+Q+1tZbYgWnnwi4WGkuW6jIVzJhI7B6sBLvBz1RF3q2cnNELTlKiVosf
	3thD89knVSmoB10JB6rIMLyWeGNAhrlhQrLg+Mcbex9tDLV5UOvT+BAoJg2NH7Dk2uCgGzV2Aa2tn
	Ta4YTOupI9hjyjvlZW2s5MwiTrtY4gDE7UPFuTDiSJo5TpmGztvSLe0ghd4fLTGc56fDuaIDVoXAw
	77eoF1qe7Frw/yaTbUbA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0w2-00000004ZGd-21uz;
	Mon, 30 Nov 2026 12:56:46 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0ve-00000004Ywh-0WyR
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 12:56:27 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4bb606491faso54456925e9.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 04:56:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043380; x=1796648180; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PU/EFB+VchMZfy9q7Y3QQl5gRcVp9NfFdbFPAQA+Sio=;
        b=fCUy2U7iudZYnK3pajHbMbsGI48b+aOZlMUYKlT9Kh/25//KXy2etO2Vps9+tgs0JB
         PUD7lIHCf6A69yPW8Byn3OlCxL8rjUfsFbiMWITSbCi9SX7SsfRvWbR7xLYk1nXqaojq
         qyF2LXyz9pV9UtBkESG2NKUFAbgh3hBYI9XPmb1htYyFxnL6x510j2mnk/eWccVMr6Zs
         hzfrzdQlvza4ACYRP4pr1pRvSLSC9JXvdkDjFkQq2WaYzfkAoGAnCnjnQ02w0TUhCT3T
         q1FycIH814UsGKKDj8zSM9UFI36vKG9Ngq6qABhZ9u81D5mPtrpWySjeHSRzXPXo5fTG
         lPiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043380; x=1796648180;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PU/EFB+VchMZfy9q7Y3QQl5gRcVp9NfFdbFPAQA+Sio=;
        b=2hb981GJBAQVIr3FS8MYSlVnrUCh86UBzf3LQdY4WSmRTxDRpmqYYwVktTULTHpIGL
         u7MVe5XHeZMA2W7w00XRjJ57iGaXadSkWHpWUcVvJpldwkxNB6Pq8pHc5LJn6clgGoJb
         fsdSY/RwXjpORd/WvlVwIdmgI9MWY6wgVesAqq9I18nd9TypSuDJb2TfRbTV8fuIgYdV
         I4JK4e/n+qoCRGXphlbDeoTzI6i4Ezz55J88Wbaf05xLpbNev4gQkUEmdfYtZe2PCunU
         6UXMWG6z45j7opbNwKsuoEKW3A4FI4HoQUy2tNAbCBgAnFYBzB9Zp8c0UKiA6mZxFtJ5
         nNRQ==
X-Forwarded-Encrypted: i=1; AL+hErH4QSFZi2aE68U/6ejUOFGsHph48MY7Io8f0npsxSgCYzD9f1SR01zsQYaBLOKp5OlrLZ5wODNwFV1U/xFaaxl4@lists.infradead.org
X-Gm-Message-State: APuU4Z9WM1dR/3jcS99RiO++RCvMEIYId3QmCzsxIb6XZDTZYOOOZiMi
	RiY6Ktamaywh/XBe8ASmJKUgqy6NLfGy83vmdubYjWfc635IYwW7D3D1IE+ZUxxdSg8=
X-Gm-Gg: AZFdTZf8RvXQ0+ZBAtSgC3r+80OA/WOTWMIvOOmlHx8IJUVcqs7aUadYjhN66QrEP3X
	P0770DoXLvLMc9B/H5ryGv3MtTb7GA0thOSqCpgHXWrezDUV9HYagRGm5y8Fpg7/mQXZ3Fkr+r6
	meJ8eqqXCgJ8mcKT0D/WamTBgQH/cDiRGrCJurwdmaAh+OrxAutxkKKOGhztGUK0qzT/EeV+T7B
	7x1EC6FcIjglYblf+EVFRe0hpfDMOE/G24cL6MMEVMtHY1rF9mxaZfEa6y6rXEWHEHRQbdq7yDq
	GqHqITSnNZ+r4DgqNRpFW8BC78KwE7+seRmtXAjMT2fe6VgVwONNYmq1w9pcxoFP7AiZxkqv57N
	FDjKT0mS4ce3lIQtcfIM9qK8RG/xfoL3miTV9xyAi/oGPqQUV7k9UVNRIzns+vyvF0KvrCv/Tps
	BvM6F7Xu8dlrxJWv56GsH6EYbqlh6sMUByxDTBU4/TSDKkimxVRkTVaj0u9Ox0q0zKmlhOFxgRP
	NlfwxOpggEXzgdpFOJ6pKIl3dj+TdsnsTxpY8M9WkAs53T63AJhSH3mcx9vqrURG6dFPukdS3HM
	sJc4ea7WT9dJl1Kjf7LWw52NmvmzzojvW3wdW4S/s8XDbn1P4LB/5g==
X-Received: by 2002:a05:600c:8210:b0:4a1:dbdf:17a8 with SMTP id 5b1f17b1804b1-4bb887e25e8mr650821895e9.2.1796043380169;
        Mon, 30 Nov 2026 04:56:20 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.56.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:19 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:29 +0000
Subject: [PATCH v5 17/19] perf test: cs-etm: Add test for per-thread mode
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-17-f1bcc4d18c9b@linaro.org>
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
X-CRM114-CacheID: sfid-20261130_045625_295174_6025A45A 
X-CRM114-Status: GOOD (  15.43  )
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

Test that per-thread mode works when the process migrates across CPUs
and that the decode happens in the correct order.

A TODO is left in for when support for decoding in order with Perf
records is added.

Reviewed-by: Leo Yan <leo.yan@arm.com>
Tested-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/tests/shell/coresight/per-thread.sh | 48 ++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/tools/perf/tests/shell/coresight/per-thread.sh b/tools/perf/tests/shell/coresight/per-thread.sh
new file mode 100755
index 000000000000..8a1ab9d8f1e7
--- /dev/null
+++ b/tools/perf/tests/shell/coresight/per-thread.sh
@@ -0,0 +1,48 @@
+#!/bin/bash -e
+# CoreSight per-thread CPU attribution (exclusive)
+
+# SPDX-License-Identifier: GPL-2.0
+
+# If CoreSight is not available, skip the test
+perf list pmu | grep -q cs_etm || exit 2
+
+if ! tmpdir=$(mktemp -d /tmp/perf-cs-per-thread-test.XXXXXX); then
+	echo "mktemp failed"
+	exit 1
+fi
+
+cleanup_files()
+{
+	rm -rf "$tmpdir"
+	trap - EXIT TERM INT
+}
+
+trap cleanup_files EXIT
+trap 'cleanup_files; exit 1' TERM INT
+
+echo "Recording..."
+perf record -o "$tmpdir/data" -e cs_etm//u --per-thread -- \
+	taskset --cpu-list 0 taskset --cpu-list 1 taskset --cpu-list 2 true > /dev/null 2>&1
+
+echo "Decoding..."
+perf script -i "$tmpdir/data" --itrace=b -F comm,cpu 2> /dev/null | \
+	grep -Eo '(taskset|true).*(\[[0-9]+\])' | \
+	uniq | tail -n 3 > "$tmpdir/script" 2>/dev/null
+
+# Check that the decode says it ran on CPU 0, 1, 2, in that order. TODO: The
+# correct result should be "taskset [0,1,2], true 2" but we don't decode trace
+# in order of the Perf events yet, so everything is associated with the last
+# exec.
+cat > "$tmpdir/expected" << EOF
+true [000]
+true [001]
+true [002]
+EOF
+
+if ! diff -q "$tmpdir/script" "$tmpdir/expected"; then
+	echo "FAIL: per-thread output doesn't match expected:"
+	cat "$tmpdir/script"
+	exit 1
+fi
+
+exit 0

-- 
2.43.0


