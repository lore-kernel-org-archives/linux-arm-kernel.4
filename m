Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93575606A6A4
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 12:57:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D00EQKNw;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EJU2NRsC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SBB4E1cdIK6ypRojxJrVPdhDpxyA24gDAz038IMcsCE=; b=D00EQKNwGbeGu+
	EbQMMamrf14wReGZdsKNp8vm9pBTwMYfs8uBwNqMSAZKt+o0sDsXc/DxvtLIYMg11PswQcgQzvHn3
	cAP0nmjvnQk+C+zI1r0zvl9jSbhXY60XZV/YQZ7ATkN3vdkHLxgd7hIFvWkFMOCZyYgsb8VFpOaw7
	2zvpNQKjop8EXew7HyyeBdH+en3iSFY1Dx07GdtD8j7tFYVGSS0EJb3cRyVi7GivborXGxJNmv0YC
	ppqlV73dkvdg5uQFEOpLDMhXEMQJSlJ2v6rOOc/uhqAZKgsOXN7Wt3j9T/bTVJHbmtccbHZIWi6UG
	25VNcuHAKcKwA5KPjFxg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0vr-00000004Z2X-0QZy;
	Mon, 30 Nov 2026 12:56:35 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0vP-00000004Yni-07yn
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 12:56:08 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-492690dd5daso8118114f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 04:56:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043365; x=1796648165; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SBB4E1cdIK6ypRojxJrVPdhDpxyA24gDAz038IMcsCE=;
        b=EJU2NRsCPOksKplB+UwJk3WXJj1k8vSgPqkDgzBSwdKlt5TMF9x+jq7eiywdECy7ok
         SAV1NeOqxUIF8Xo0CJM+DLNN7bK6+c8d06hN3wgMOeXiEMiA/2MhEWEm0AiZfHzDN1al
         3Z4twz9BuftR+ADPWfgjXyAvBrL8OB0tqjxMfmuPG0xZil+v2MnTFr1iWGZ3Z9wsNJe5
         5tmxZHFyoDo+7R2CX7ZtgixawXw6kclP/FQcRrhd7MqM2u1o+IunyUvMd3Tyoop93q/3
         7ikSDA4bz0ouUKuiO/nVJ9pI3u1D8X931rLNGzY3cvGd2FvxWCuaD16mySJDlxb41x5R
         fLxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043365; x=1796648165;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SBB4E1cdIK6ypRojxJrVPdhDpxyA24gDAz038IMcsCE=;
        b=dBCeKGB+FrQI0HIX3MBHWtX4P8XS5fW84YABobcbMZvxH2dr2GOZg8JqB71Uw//NCr
         wfR/rOhLZGYB5SnXH1G/Brg3fyTs19cYVb0X/J5p+zBQnC58hDpiTPkHcx6qzC73sCyB
         hfAFcs+P2yvGWMryn9QLaELOhSfmI8ictiuvlGNwUvZl9L188BYdwXPDMm1nOtDp2YU5
         MKEdqzYDRUNbQ8RmeBpS8ugGuw7rpZWwl501BS5Ombnq6YvsK3ObSwKxiFjwJyLMB4+x
         dgf5RjmtjXoaX3mml5rkQzaZsqGVJLhxLSoEWPLcE6mHsOUMLUhXyS/hTdCi1aCONdAu
         lqzg==
X-Forwarded-Encrypted: i=1; AL+hErFvpYpF0Wbc8B7LDEhLjm4AaUrLv/c5rVIxHh4ntSlXvTsZxs8smACzz3CPStM70VEsE1cIQxqUmtfAHwwE1Ohy@lists.infradead.org
X-Gm-Message-State: APuU4Z+KZnCTc/r2TsM8HnsmUv+yw2KVitMTR6TFDlotnuboO6OhUIkV
	JQW31YlexpCeFqnWcJPUw/0FyF4ZnUB5Aeip+IRLp9pZMxAmnfklfFesZ36S/SoyH1U=
X-Gm-Gg: AZFdTZdRifi3mT7ThlUZiWqrATBhZAGljb9fOueBGYwL5vBp6QRydnQGZOLEx0zYA5M
	p0+dlYubNVXNRTRiBJKDadPS3U++zT127lOCADttJOBj+kRcN4K2/yekS9MgStuH2Bm1grSIlWA
	hwXc1sjOMBRxZa1+C3FGvB/1E77RzOTaUEEDQiCApoRwv5eKAtctuoahxu94+gDiQWJ/puJcovW
	6odYYza9yihYEyGHA8NXQKfkpBkJF8iIt09D+DB5TKQDJ0DDU6IdlIFyreVVdcaHiZkyqiBq5+y
	x8FPV5gz2hMdOXy4QRmuvlMpyxyrmYzZBpsBSyQ/iYT7TsrYfAhXKIbuMBo783/P9emHjcVBEZS
	cCP2am1X0FvU3I369F190oSzN/RPNxqKAz+8oFktWmARJQojjEEVb5fmX8zWHc8frkY3qK+vMu5
	DP4SGNmQN1ev+Hvvxmi0tJjaPuBXRSJCEs1y/QzX9de6tMb5TF/CjYQZV+/nzE0+5Wf9zTSsaPs
	93rQt2ghmrQMWMSRKB67ccKpC/mKXsLVGxTN6Z4FnpTB3znopMaoyjbxOgyC2pPKR36jk5W5R2A
	4XPcziEJrQ6266usCHDH64zptBCs/JxB
X-Received: by 2002:a05:600c:848a:b0:4bb:6626:5a25 with SMTP id 5b1f17b1804b1-4bb88813462mr564769215e9.20.1796043365044;
        Mon, 30 Nov 2026 04:56:05 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.56.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:04 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:17 +0000
Subject: [PATCH v5 05/19] perf test: cs-etm: Increase window size in
 disassembly test
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-5-f1bcc4d18c9b@linaro.org>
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
X-CRM114-CacheID: sfid-20261130_045607_133235_AD32E6C2 
X-CRM114-Status: GOOD (  15.27  )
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

When we increase the default timestamp interval in a later commit, less
trace will be recorded. At the moment the amount of trace overflows the
64K buffer, so the exit snapshot trace is what happened at the end of
the process rather than the beginning. With the new default interval,
the entire execution will be contained in one buffer and the first few
samples are always various instruction and data faults. These go to the
kernel so don't result in ranges that can be disassembled.

Increase the window to 6 samples to ensure something with a branch can
be disassembled even with the fault samples.

Reviewed-by: Leo Yan <leo.yan@arm.com>
Tested-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/tests/shell/coresight/test_arm_coresight_disasm.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/tools/perf/tests/shell/coresight/test_arm_coresight_disasm.sh b/tools/perf/tests/shell/coresight/test_arm_coresight_disasm.sh
index d298b18154b2..236c4160e480 100755
--- a/tools/perf/tests/shell/coresight/test_arm_coresight_disasm.sh
+++ b/tools/perf/tests/shell/coresight/test_arm_coresight_disasm.sh
@@ -50,7 +50,7 @@ if [ "$(id -u)" == 0 ] && [ -e /proc/kcore ]; then
 	echo "Testing kernel disassembly"
 	perf record -o ${perfdata} -e cs_etm//k --kcore -Se -m,64K -- touch $file > /dev/null 2>&1
 	perf script -i ${perfdata} arm-cs-trace-disasm -- \
-		-d --stop-sample=2 -k ${perfdata}/kcore_dir/kcore 2> /dev/null > ${file}
+		-d --stop-sample=6 -k ${perfdata}/kcore_dir/kcore 2> /dev/null > ${file}
 	grep -q -E ${branch_search} ${file}
 	echo "Found kernel branches"
 else
@@ -62,7 +62,7 @@ fi
 echo "Testing userspace disassembly"
 perf record -o ${perfdata} -e cs_etm//u -Se -m,64K -- touch $file > /dev/null 2>&1
 perf script -i ${perfdata} arm-cs-trace-disasm -- \
-	-d --stop-sample=2 2> /dev/null > ${file}
+	-d --stop-sample=6 2> /dev/null > ${file}
 grep -q -E ${branch_search} ${file}
 echo "Found userspace branches"
 

-- 
2.43.0


