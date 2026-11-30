Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 482E1606A32A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 12:56:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SkHyCDLy;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=U5iBuOk8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=urrgTOdhrZbA2FGtYgxftgMNBud/Y8/6+LuWZZfe/7k=; b=SkHyCDLyQ8hb80
	+FEw+oATESLdnVonsJm8C3v7lnTC6ICFiQXY7zVOs5GWcmyprLsFV1veBuw8kWgHEiGrvyx/1irqx
	iDsnb1cNa9Y9eqYvdJI494n944coYvNUwzouSUuIWbCuIU/G2cHXng4bgJQe0stb4Kb3QuqLJQ7dV
	ucUtdXDhmzb0ZXhEOnz8/aTeHkI3//u+HWKD+MUQtZnmA9ujsAoEtQga1MVWAtWULl+ohcFXSfqzp
	FivpiDANNCDjLd8lf/BWq2TcY6w5XSA2lRTw5G6zINEhtp1HSul3KF/ELuBEMnq5fCBTOkBbldWxz
	uHuSPqoHUs7bgK/mU5lA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0w1-00000004ZFT-47II;
	Mon, 30 Nov 2026 12:56:45 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0vf-00000004YxM-0PaW
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 12:56:26 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so94880525e9.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 04:56:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043381; x=1796648181; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=urrgTOdhrZbA2FGtYgxftgMNBud/Y8/6+LuWZZfe/7k=;
        b=U5iBuOk8AE7zK8CS/neL/2nwiFIUz/JHlnNrABkjE5s7g+X0XTdNykv4qDpeXavibT
         5QlC4YdLyZIxgUvzhX5jua5H+7dy4o+W80affSRQzzFHaXExWpMLcQBgDyS9hZdjN+uF
         sCoSApuK9+242OqSGJ/ni6myjr0gr6Gm20oUMJVQerkweh9/sRzq/uVaBKLgLj9I6z59
         MZDvVsakj8+9D7soiyM4zUK37y9FyDoB7CoyrFBaP697E5xCwawGXmP4+10s0Hln1fJE
         HPLfPvsmwLN+hM6TaAXqou17cc2AYepeSawQPwa1yxjULCmPIFb30aNmpDYTR7PPrxRA
         XTXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043381; x=1796648181;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=urrgTOdhrZbA2FGtYgxftgMNBud/Y8/6+LuWZZfe/7k=;
        b=gC5JSIe394DHgm2OlHC0uguG5DLLBE9L7ri9i7tjDvtCfct7sOAab/uXgz4WqISpbu
         T35Oqy2N4Jro9Pp925OUK9j4HTaH7n4uN5KgPw7pGLWuOedIkGLFXaULhfWfJGw9VJHe
         5MmCfMlojxfv6+++uIanqBnOhgqLPp+whIqZa5IoNiQLVbRHBWjDcwcIJThqdWL/ZYf8
         6FmZHph9CKpDnhEdCkL6A6FqUs05ZhsjEDj8eQTwx0ATSU++c05m129dTaUg6XcZnpQQ
         UC++QodIc6AND3tXCnxVXaJRHAZ/IS0r5Bcw3zOGVznpw6Ym1mt9sYoYf9/Mstd3712G
         9faQ==
X-Forwarded-Encrypted: i=1; AL+hErGHuKkTkgzM21/YWE6PohCOhGNF84bny3r5z0goYBCwi3DIw6SJ1MICLfPaBatO01PrE2eVCSpLXlocTb5/c6bh@lists.infradead.org
X-Gm-Message-State: APuU4Z/nsWAWn94BRK3bddYFzcEWlcQbmoy3oeVNsJRu8Em7zEBdaUX0
	joxZ6gIum4t6Nz8x8QKc2ASjI1eFOzwzhoHo2s5T+yGwWtvHVvGnS43ZZ5mrzJkhLaw=
X-Gm-Gg: AZFdTZfGVySKR9o61RsvrignJJOjiD0YkTMk+BvYKa3MNG7I7byj2aypHJb2IrkeaLb
	/IkgtA251QXeTNmHdB5c+qUdtJ84Q3wcGsEWATngLyGo8U+9YaZTyNul3FGhUw++b2sD9KnJLoC
	bK6Q4Ne8wS5HaH77Wk1b7eR31tbaYQBuTLpN9Z5wM6i2ZeuSXhMGLjTqiwFkcNlCAphyYfwqpli
	bpwwplfP1OraBsLNn/9mf3v46GWPQg6hsEgEjitHyeEEd5nFiLeUTuicmm/41QM+nkjtPokpisr
	0a9PbTLLxbpF/qFtk1/Otf+a0JNLU9CyDoV2ZhGO+LQuo8CFfTx/U0U0RC/RW+3IGUtOzb+KVMG
	jz/9+zVPiQUvE0VmgfCcxkAEp3BZ8sZ+XMRZ2zmFgeiGBqLogjJrWGckOCK2q8oVF2lb3veKQBS
	v5qB58/aLo91ua0IsapPgO2y09c5e7wqoTaadUuZd2uGMgKwig7QcJ2E1p6UHfhXXmXwkhfXBUJ
	nIWzy2U8il0EW7tdUIE7NgGtQmYrPBQpreuIxwQzTyLJ84SOAqVCbWr4phUnJfl1o5qbprGn1yx
	Dqd9oCZ66ZG//f+3izSEj/cB+uZMt1Y1
X-Received: by 2002:a05:600c:1548:b0:4bb:7347:d5df with SMTP id 5b1f17b1804b1-4bb88814405mr687408385e9.13.1796043381519;
        Mon, 30 Nov 2026 04:56:21 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.56.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:21 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:30 +0000
Subject: [PATCH v5 18/19] perf test: cs-etm: Test multiple per-thread
 threads
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-18-f1bcc4d18c9b@linaro.org>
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
X-CRM114-CacheID: sfid-20261130_045624_573206_7BC50511 
X-CRM114-Status: GOOD (  16.97  )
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

Launch something that has multiple child threads, attach to it and
make sure that all child threads are present in the samples

This will only work with 1:1 sinks/sources, and looking for TRBE is an
easy way to guarantee this. In theory this could also work for ETR
sinks, but we'd have to attempt to record and skip if that fails, which
would make the test silently skip if the record command started failing
on TRBE too.

Tested-by: Leo Yan <leo.yan@arm.com>
Reviewed-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 .../perf/tests/shell/coresight/per-thread-multi.sh | 76 ++++++++++++++++++++++
 1 file changed, 76 insertions(+)

diff --git a/tools/perf/tests/shell/coresight/per-thread-multi.sh b/tools/perf/tests/shell/coresight/per-thread-multi.sh
new file mode 100755
index 000000000000..bace76cb6a51
--- /dev/null
+++ b/tools/perf/tests/shell/coresight/per-thread-multi.sh
@@ -0,0 +1,76 @@
+#!/bin/bash -e
+# CoreSight per-thread multiple threads (exclusive)
+
+# SPDX-License-Identifier: GPL-2.0
+
+# If CoreSight is not available, skip the test
+perf list pmu | grep -q cs_etm || exit 2
+
+if ! tmpdir=$(mktemp -d /tmp/perf-cs-per-thread-multi-test.XXXXXX); then
+	echo "mktemp failed"
+	exit 1
+fi
+
+cleanup_files()
+{
+	if [[ $parent ]]; then
+		kill -9 $parent
+		wait $parent || true
+	fi
+	if [[ $perf ]]; then
+		kill -9 $perf
+		wait $perf || true
+	fi
+	rm -rf "$tmpdir"
+	trap - EXIT TERM INT
+}
+
+trap cleanup_files EXIT
+trap 'cleanup_files; exit 1' TERM INT
+
+# Multiple --per-thread events are only supported with 1:1 sinks/sources
+if ! ls /sys/bus/coresight/devices/trbe* > /dev/null 2>&1; then
+	echo "No TRBE sinks, skipping"
+	exit 2
+fi
+
+# Launch 2 threads to run indefinitely
+nthreads=2
+perf test -w named_threads $nthreads 0 &
+parent=$!
+
+# While parent still exists, wait for the 2 children to spawn
+while kill -0 "$parent" 2>/dev/null; do
+  threads=(/proc/"$parent"/task/*)
+
+  if (( ${#threads[@]} >= $(($nthreads + 1)))); then
+    break
+  fi
+
+  sleep 0.1
+done
+
+echo "Recording..."
+perf record -o "$tmpdir/data" -e cs_etm//u --per-thread -Se -m,128K --pid $parent > /dev/null 2>&1 &
+perf=$!
+
+sleep 1
+
+kill $parent
+wait $parent || true
+unset parent
+wait $perf
+unset perf
+
+echo "Decoding..."
+perf script -i "$tmpdir/data" > "$tmpdir/script" 2>/dev/null
+
+# Check all threads were traced and they have the correct thread name and symbol
+for i in $(seq 1 $nthreads); do
+	if ! grep -q "thread${i} .* named_threads_thread${i}" "$tmpdir/script"; then
+		echo "Error: thread${i} missing" >&2
+		exit 1
+	fi
+done
+
+exit 0

-- 
2.43.0


