Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8231D606A686
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 12:57:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hsW0ReDy;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RQytAqGF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=k1QSb31p/Oi0Ol4yCEQ0wSUGjt3sXDxBet8NmwbGEgY=; b=hsW0ReDyrZ5o1r
	Dpvk8hgxYKjDt3a1aCLW3Nc7fX52t+w/M+CdIZ5MVDmmUYxkMDnQZxqAmKZmro6tzgdCfiFNMlKhg
	liJTHjUezL6SdF9ympLA+xtmGoEKvLhQK8xoXkBPJlx7U0jH8uow1OSJqld7VRZsrm5mKAHSctzhK
	f7VBxl42OTLxsr37CX+Glm75iYIKPz//I0T+f9LljQZj8also2nWyxY58TF03D//PxKwtqbnUPec6
	kIEgDuN4tNrS2c/oLavW3q+jYshJp1XlOq3WqmescajbT4z/mvKric3q5NbvAZ1SjS96bDyZ2K2Jh
	vGdXQWPDr4Xm2hQphyRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0w1-00000004ZDq-1jhw;
	Mon, 30 Nov 2026 12:56:45 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0vg-00000004YxN-2Dxe
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 12:56:26 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so107032455e9.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 04:56:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043383; x=1796648183; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k1QSb31p/Oi0Ol4yCEQ0wSUGjt3sXDxBet8NmwbGEgY=;
        b=RQytAqGF5+6K2sMlUJ7grlqvJwNO6XbYHNq+aY6i3iCbSRp7FRDnmeo5QHvU0J6AkH
         8xQk7DmH3dRYtZpWeV33gXCja6kRD2UB0D3zeTTyRcbne9/z3dCjNoX9rAaaBZYvwPmw
         rTU78uR9zgiqzGxmK8rs17SjS0qHpT+bsfn4TTpgl0xIO5Ku7Hrs9UIoQoNQX2ibD9Fl
         qRXCGpX4PtyAlJn60ZUrXMOiSKfQuQKYYSFQRyQl06eRL+uz5RsInWLQWJMQWk91K2x7
         cgB/C4eoqRZk6Pp2stcoilClATstiDpZ1NXEvqVzs2uuoF0IIZaEfOzuyyPqj/iEIe8P
         iELQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043383; x=1796648183;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k1QSb31p/Oi0Ol4yCEQ0wSUGjt3sXDxBet8NmwbGEgY=;
        b=LHcp4AvS/5ZKvjYVoSjj4GUyDQXpHyZKt1FlDi1J56aubbpyCsCVziQ2XBTXTUtEGz
         FGLFk9XER8LmtenJ35ipklL4V4Zch2wGY6nHeVsvxDthJeQevINUStTXrOhfYlRCOCIE
         yZbptJeJenYpDlwwgfkqiZOf0lGPXwnj+O+8eCZ2VHTeKWqa5WnUJQ8wqtbHogEh6612
         b4zkQ6+UtDkF6NKsFEZPkz3G+AiN3EQdrWPPbo0qxYxqsaOpmz/sOS52VdOoJbamteHM
         TkE01Oipe0weZB1jiRAbq2Bw4TbYNX7OCWY3dsJ/OlDlErZjvVqbkLvBRltrAvoElO9a
         bYhw==
X-Forwarded-Encrypted: i=1; AL+hErHFXHDZGnSxZ8Re/f3/uOFs2tLsUUEQOEBlYbxmytvCa8F2CnTxM20K4p8LhrAFMNKqj9QqBevCxZv9lPJyZzYz@lists.infradead.org
X-Gm-Message-State: APuU4Z8FcO/azKeFIcNFfbAxt4bh+0T9boutCxPSk5eFiOV/RjBtD15r
	imiaFdSXggjlMdbeGxMHk5bQT6cF/2tLoczY3DXgqMqBwV/ENnKM1bRaPwOuDfjfq+0=
X-Gm-Gg: AZFdTZcrxixOY1nwIYOIRRo6RQu+4Hep9qBfl4i4KtdzkE7C2K4TapkdacR2A//U1ap
	H67bVGyZzDx4XS08nn2XhG2GpfkQFbsyo0nBze0b9DFfMer5EDLT9+pKtqGZFttUJfgMyUO0GIA
	tjfnamKdDy3X7NX8m+EAQ2yusQ03oAyK6hsqDxy0SYJao1hs11Pm4joG6Fdz06F/+LH3JVreT5w
	gnnDY8/dUwRFIRra7DBK2PXJiTEo/8Df/f/L1RoLU69aF42VQqpqX7IO/6f0ALZYZKmX20xRK9p
	Ua4z982uWUuD8fDynBeG8H11FLuTUZxxTw2vjtAYpYRHiUWvnBjUCFSi5HI4aiEazTYCnwMkL95
	HO4QnaGExS9Z06VEH4fTshZhafBWp5K4S7WsFiug1bbLHdyqwidJkQmJKPsTpwh1uea8BIr4R/Z
	i0i8peel6EQ9eRR9NbSOZRxgaQyaFRRKU5GkhhQd2iChRNx33RD3d9JLf1jAaq8Pxb5p+YIzx4A
	3Fz4vDKujkD7Dal4hw94i5ak6TewBQdQJCv8F3EnzjryAXsKF2A1ftEmB2VhN3m0FgCPc33TW3/
	tR8rLGGTys3JLdcKWEdUOHx80c7n9LRpzY4BrRiiP2KL9LUALAh9vg==
X-Received: by 2002:a05:600c:3547:b0:4a2:a6e:80f5 with SMTP id 5b1f17b1804b1-4bb888098bfmr680328275e9.11.1796043382750;
        Mon, 30 Nov 2026 04:56:22 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.56.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:22 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:31 +0000
Subject: [PATCH v5 19/19] perf test: cs-etm: Increase snapshot size
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-19-f1bcc4d18c9b@linaro.org>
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
X-CRM114-CacheID: sfid-20261130_045625_354020_AAB9B962 
X-CRM114-Status: GOOD (  12.50  )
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

AUX maps require at least two pages, so for machines with 64K pages,
128K is the minimum.

Reviewed-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/tests/shell/coresight/test_arm_coresight_disasm.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/tools/perf/tests/shell/coresight/test_arm_coresight_disasm.sh b/tools/perf/tests/shell/coresight/test_arm_coresight_disasm.sh
index 236c4160e480..404317c2b96f 100755
--- a/tools/perf/tests/shell/coresight/test_arm_coresight_disasm.sh
+++ b/tools/perf/tests/shell/coresight/test_arm_coresight_disasm.sh
@@ -48,7 +48,7 @@ branch_search='[[:space:]](bl|b(\.(eq|ne|cs|cc|mi|pl|vs|vc|hi|ls|ge|lt|gt|le|al)
 ## Test kernel ##
 if [ "$(id -u)" == 0 ] && [ -e /proc/kcore ]; then
 	echo "Testing kernel disassembly"
-	perf record -o ${perfdata} -e cs_etm//k --kcore -Se -m,64K -- touch $file > /dev/null 2>&1
+	perf record -o ${perfdata} -e cs_etm//k --kcore -Se -m,128K -- touch $file > /dev/null 2>&1
 	perf script -i ${perfdata} arm-cs-trace-disasm -- \
 		-d --stop-sample=6 -k ${perfdata}/kcore_dir/kcore 2> /dev/null > ${file}
 	grep -q -E ${branch_search} ${file}
@@ -60,7 +60,7 @@ fi
 
 ## Test user ##
 echo "Testing userspace disassembly"
-perf record -o ${perfdata} -e cs_etm//u -Se -m,64K -- touch $file > /dev/null 2>&1
+perf record -o ${perfdata} -e cs_etm//u -Se -m,128K -- touch $file > /dev/null 2>&1
 perf script -i ${perfdata} arm-cs-trace-disasm -- \
 	-d --stop-sample=6 2> /dev/null > ${file}
 grep -q -E ${branch_search} ${file}

-- 
2.43.0


