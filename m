Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A862606A6A4
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 12:57:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WQ19gtbe;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KdlLrqFt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=z49MEnSEMTTPulUvnX3mC1j6+RjZ98X7wWOuw2hUt64=; b=WQ19gtbeQYTkyl
	FcRpysRvIPfYC8Gs2yWP6DfrnCjmuNIr2zF7pMxUJgr9Iz+SlgViI0bXDNsP+76UoBYc24dFrFIIs
	5NFB+pkPeagUpmvBrixyx7cMFj0oBKhq/HcgtHwZt/4jh8eJb78hsUR2iDj/vObCMIbVlGhkBgrJH
	UbIAWPBCLlWelHlZe8LNj1wsmuLk0IAECickAnDTAsm/paiw5BXwATsuI7vrxnjvItp25D836ZVn9
	8ZRFfuNSD5kaIkHWaWgxLvkPiPW8v3b5tVI8G5tAyTQA/BjIlE+YwrTHuk0B68jeapKPml4wdFTBu
	tyXZX+Q5DMtLjkKEokBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0vr-00000004Z3L-2cjj;
	Mon, 30 Nov 2026 12:56:35 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0vS-00000004YpV-3BBp
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 12:56:13 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so61264125e9.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 04:56:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043369; x=1796648169; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z49MEnSEMTTPulUvnX3mC1j6+RjZ98X7wWOuw2hUt64=;
        b=KdlLrqFtv8P4j29OhFRJ5VA5k7sefFYRXYWFyJL3xeIqesye6/dYiVMSvTuUL3Ne3e
         ftfTMwYxacZwQj5NoZeXw0aibcyCOPiy+OYLtkI6+avOR5bWidG99JFA1d0wwEixAUwd
         rme5DQX2rA3qbeneWVPeIjV47p858GrXgYXXXNfPSkPlNHd14i9Ub+csGnKxpNVWnG+D
         8867CSAPGDDRScGUlNXcTn9hB+PHyPP3OQyNxHP6Y9rm5q7kr07GkLPPaf8/29AukcVV
         xJGX7HU8ytS+Xqgo7EJqGshRTjAvPVQCcgScgpRorjWx+fgILV49G6CVDS3o4p40JrSP
         dV5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043369; x=1796648169;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z49MEnSEMTTPulUvnX3mC1j6+RjZ98X7wWOuw2hUt64=;
        b=QjCO9kcAtQJtgBIKMsuNZ5mi9//kgOUXyf1VUqXrGwIbF9Ypr9LRn3qtVXdIT1XNay
         A8sJqubKmuhZfzj+rO3JG8j3DsCrJJfHTxPbkib3e2+COsVlGCu/4wAMBf4jV3a7kFw8
         5QJYVvEK5x/zkDZoMhT291E89sucCbtoB6DCzThiE5XAVwWgpphNEYOim5PVA+jYBgTm
         ElQfLomRV2PjJDDF7ooqD3JqAZvyBma7KZbyYm4B2r1Gl9qO0f9zzk9MeI2Y2eTjA+kR
         pfqpBYXfpQQR8ReR+Yc/LcY90+W+gvFdWksjRNynX/zrlcynCUYzKqgwpt5cfaBGvlxX
         qE0w==
X-Forwarded-Encrypted: i=1; AL+hErHjas9S+/F+d4e1ludB1phkqzSNsW0Fn4Eg5vQT3OHveC6pOxUIu89bd895b378ICfIt73Trx7tx1rK0i7V7Q6q@lists.infradead.org
X-Gm-Message-State: APuU4Z+7YDAOMKeUsLRUe0gyA4wM6f2hpLqiQz7z0jSwpsrQBgk4N5om
	0EkJopUONCjwuwXfwpXolwWsEAQuYvnCcP103+A4HTtp20ClGe1tGGWnYP7+DxJdzE8=
X-Gm-Gg: AZFdTZeq5/cDB4B352vlF9xAo+Gju2dcgQb9ncI0cpoki4yAex2HXrENzt8FQK4upy9
	CMPOc03ONn3iHNIM3o6LXolkmT20pdvpq4vtPfd+Q6g18PumABQyHnudai8Yp/2II8RARDHyCak
	sWbnsY0v9bBeDs1y24ZfZrLSyvbmkL2jbDkxzh43Ve2DX/yJEkt1vUKsg4a12uZO5GSpvlzxqMy
	UXL70jj5s6EcxX3hed3QfUeqmGs+lwZwiF8TowGA0v2fiU2m4yCZmpMUpsZnhrdnjC+BpTuPXON
	zcHuLXPFKGVO/XA7zOR9dEx5IqKoRuTveWgoybFseAb2+X/5Zx9BoFXs7zDaRk/eHBfavR3F6QV
	qLhBZAAOwnle0VaiQzXkNtUvfeYgb+UoKpNhW/+LovWqE3OsmECc0tfe2dbC9mZ9fCfqIWgUdoj
	uBAfZMCaYKWw7LYe4BnMAVGdtFA5M2XsTa2Zi2iZXV+k55LWPonhzDwX/m97GnHeYNWFafevpGp
	ITecshieeLGsYGp+iySk68udu7B3dChs20CGo1e4/2zxoHuaSKyCFnWDy38RJNVEaCphKpgms8a
	MszEZSe8GF0HipfW2xfDRxId+iSZ+OIK
X-Received: by 2002:a05:600c:4e48:b0:4bb:c507:3d74 with SMTP id 5b1f17b1804b1-4bbc5073e19mr55964535e9.30.1796043368828;
        Mon, 30 Nov 2026 04:56:08 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.56.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:08 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:20 +0000
Subject: [PATCH v5 08/19] perf cs-etm: Use instruction length in
 disassembly script
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-8-f1bcc4d18c9b@linaro.org>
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
X-CRM114-CacheID: sfid-20261130_045611_603052_95C90F89 
X-CRM114-Status: GOOD (  14.83  )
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

The disassembly script adds four bytes to each branch sample's IP to
include the final instruction in the range. For an exception sample
whose IP identifies a faulting or interrupted instruction, this
incorrectly includes an instruction that did not execute.

Use the decoder-supplied insn_len to calculate the exclusive end
address. This preserves zero-length exception entries, includes executed
syscall instructions and also uses the decoded size for Thumb
instructions.

Reviewed-by: Leo Yan <leo.yan@arm.com>
Tested-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/python/arm-cs-trace-disasm.py | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/tools/perf/python/arm-cs-trace-disasm.py b/tools/perf/python/arm-cs-trace-disasm.py
index 5a7daf927bea..7cf0af5d2780 100755
--- a/tools/perf/python/arm-cs-trace-disasm.py
+++ b/tools/perf/python/arm-cs-trace-disasm.py
@@ -315,11 +315,12 @@ class TraceDisasm:
         #     [ sample_prev::addr .. sample_next::ip ]
         #
         # sample_prev::addr is stored into cpu_data and read back as
-        # 'start_addr' when the new packet arrives, and sample_next::ip + 4 is
-        # used for 'stop_addr' so objdump includes the branch instruction at
-        # sample_next::ip.
+        # 'start_addr' when the new packet arrives. Add sample_next::insn_len
+        # to sample_next::ip so objdump includes the last executed instruction.
+        # The decoder supplies a zero length for an unexecuted instruction at
+        # an exception entry, excluding it from the range.
         start_addr = self.cpu_data[str(cpu) + 'addr']
-        stop_addr  = ip + 4
+        stop_addr = ip + sample.insn_len
 
         # Record for previous sample packet
         self.cpu_data[str(cpu) + 'addr'] = addr

-- 
2.43.0


