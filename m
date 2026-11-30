Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBE9D606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 13:18:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vKWlEiJp;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yAJl9JBN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5VpZmLsY0AR9D5+9nolz44ebXrVtzXazwol1LfNDNM0=; b=vKWlEiJpdBr+jP
	vEjiWTAKCPteElL6HBTZEoi7wHRUsGidOUefzuDZDf0t6HQo93NisWAudkbS+RfArF3VHa0M1YmSH
	iIUa8dYyR5YNhjGPzAMt7jcjXpB9BVn//qG3bc+VvDeJU+4hAp1H9/z4FNEGbohOzm5S05goUwl5u
	PZUGqKrJ4hysUMlh7hM7IQBxJkBmd7kb5vFG9Kzlx2x/0o4cERSZF12YMvwkzPVuwQolLSNOnD0KX
	0f6YH4cStdLFhEGjP5IDIT5Xcj0JGI0SG9icvVglTICjI0PWicUfkgMribhV1WFR9MhlHfi10ePr2
	DfGhRtKkvvWcPFrk7mig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0vL-00000004Ymg-26Rc;
	Mon, 30 Nov 2026 12:56:05 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0vI-00000004YlT-37zM
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 12:56:02 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so94876345e9.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 04:56:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043359; x=1796648159; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5VpZmLsY0AR9D5+9nolz44ebXrVtzXazwol1LfNDNM0=;
        b=yAJl9JBN4UjTN0nliH5uELTfU/NlFTKbBJXdYxUXWfG83D9l4lgF/MZsvTSKoehS/1
         JpZWQUtPnKLAgKnjZFDzJ335oFuma8taJcZ3+KVquOf8ci3G+x7q0ptsSffd9D+4w0HD
         mbysCeYLqT0qqY50+xvHyP4BHkQCLbkKECE4Z67h1YFnjFnegnK0oupW2qSQT+HpFr4O
         HIEswJUrvxb2xcjA8sR8MmL6xIxpISsNWTT1Rz0IBnrFJu8syTMccXB83aT1NeK94fxU
         XvDlIQyNWWWaeVGm/p5vIifQEa3zgK/m4gipmDcpnD4I/CoVvryWVp3EDYbXYI8lgKZe
         vDoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043359; x=1796648159;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5VpZmLsY0AR9D5+9nolz44ebXrVtzXazwol1LfNDNM0=;
        b=CkkN7K7CA2MnVYR9ol8f+dllgEsLP0AaaGrmJMp9pRLa0NWn7JVP5Om7sQYSOdMu9b
         9Tkoq8sgf5gB2n2rRcEBrlfTyQycsiFYLUW8NZAbI1spsQDycy8VjdHcwDkpEeGNl6h5
         DiYlpzMJjMHUJDCiNwr6VM7wJeqZZDpclQx20/J7cj1JKO6wyAKtL25PPXxkNZq7kmL1
         3VfUfZsWU1MXNKzlaR/I6mROD6kAhjZw8Qx1hDpgvw2u4nJr+hPG3sOc1BssJRUpL7y9
         cc78/18Sbe43SH3kpVd3JT1QD9s3n2kINH7DBD1Ksn2Awx3Xqaaj+4s5xnrJ4KI/1OyS
         sNdQ==
X-Forwarded-Encrypted: i=1; AL+hErHBqa38EQibdbSOOhg1uIIsj5EdWE8EIW7zubW8tHLTbL+ByRiDSyiK/9vWznA0Wbm/6MIEZuddY7PLM+Yq176u@lists.infradead.org
X-Gm-Message-State: APuU4Z9DKpdzpfd43qsceJoNe4QLPW1yDmc2aAJSttl7PNsMugIK+XQa
	CmSrPXxapXfbZzllj6OZps/nXTFObYQ+6TgwkvTZM27I8XZ0JpqMkOb/gTh7PrN+I3U=
X-Gm-Gg: AZFdTZdyuRhq27pKx1nDJBihAG6OGi7+w5oI+9HoLizPrqEkmNfCROVrhTFq7ynFZ0g
	Zqb8zj+t6FfMzmhzHSru36fKbc7Dww93oTP0VMUiT2Q397xDNx0Vrr3xbUlJc0TzHamkFHTjSkH
	GivZgSFXhnNn7b0OFKaD3Na460E7fcrB2h0WoRhLIQrTxHTgWe3Za3sW/D3N3lP7YuyP6PTxc0N
	MMqIwIv4YMmqWbGKoOVSLtkIzLBwRqAV8ZizVMAxOuECm/piraAV2ASUjVPKxdFrmwroCE7fbZ6
	PhsJO2DtBu74o6XMdBPxy5LL/KJqkk3/isBWSMxHjPguxiWvuUTzTRR1mN5FLqXnJt8YcPJNFjY
	+P44eCzx4y8imP9pOgRInP/RP85XQAfO1TOgwyaXEQ9tdxOwKw5tUhGsWqwYyIWqBaXte5+2hlR
	maCiHovQ6sUu/4Im6rNx+cjWZX//hoUijVLE1ah4xXFIkWeOaSYaxR1QOJHd1sQ59Skv3s2GpV5
	ynHCrbWsXJKLayL7kF+5OHMWmC/WjuyIA6jnEjllII5VFxP6cv4Yy9m5cBLy1fGqF8zNzoui9NB
	pTITKoo4AZaexXMWjjhOOtJUx44Bjoin
X-Received: by 2002:a05:600c:5246:b0:4bb:6de4:2f7c with SMTP id 5b1f17b1804b1-4bb8881c5bdmr681726105e9.20.1796043358993;
        Mon, 30 Nov 2026 04:55:58 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.55.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:55:58 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:13 +0000
Subject: [PATCH v5 01/19] perf cs-etm: Fix nVHE per-thread decoding
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-1-f1bcc4d18c9b@linaro.org>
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
X-CRM114-CacheID: sfid-20261130_045600_803608_D7B2481B 
X-CRM114-Status: GOOD (  18.01  )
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

pid_fmt is unset in per-thread mode because we don't need PIDs, so we
can't use it as a hint to determine which EL the host is running at.
That results in falling though to the next part where EL1 is treated as
guest, which is wrong for nVHE.

Fix it by only returning a guest machine when run from perf kvm where a
guest image would be provided, which matches existing behavior in other
parts of Perf. The exception is when pid_fmt shows that the host is
running at EL2 (VHE). Then EL1 is always a guest, so keep using the guest
machine rather than decoding guest trace with the host kernel maps.

Reviewed-by: Leo Yan <leo.yan@arm.com>
Tested-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/cs-etm.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
index 303e16a54445..6f981ea53ca2 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -1102,6 +1102,20 @@ static struct machine *cs_etm__get_machine(struct cs_etm_queue *etmq,
 	if (pid_fmt == CS_ETM_PIDFMT_CTXTID)
 		return &etmq->etm->session->machines.host;
 
+	/*
+	 * If guest processing hasn't been enabled, also assume everything is
+	 * the host, unless the host is known to be running at EL2 (VHE).
+	 *
+	 * This matches Perf's guest handling in machines__find_for_cpumode()
+	 * etc where guest machines are only created and used when perf_guest is
+	 * set. This also guards against accidentally using guest machines when
+	 * pid_fmt can't be used as a hint (per-thread mode). With VHE, EL1 is
+	 * always a guest so keep using the guest machine to avoid decoding guest
+	 * trace with the host kernel maps.
+	 */
+	if (!perf_guest && pid_fmt != CS_ETM_PIDFMT_CTXTID2)
+		return &etmq->etm->session->machines.host;
+
 	/*
 	 * Not perfect, but otherwise assume anything in EL1 is the default
 	 * guest, and everything else is the host. Distinguishing between guest

-- 
2.43.0


