Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2492606A337
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 02:48:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=igKzvoli;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T3Eqiilq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=pd4HzXk1X2lI/hFejYvU9nPgiViM1mtFwVilRx6xwd8=; b=igKzvolis+hh3F9WMznN0pflKc
	8X7ekIR1BDocr1fWmciGktMabAyv0N/PG8zE0+KBk3+QZYmGHM8b9qSjTqjePyuzG9aPwtZAe+XlT
	nNK8GlAZ4lkEYlXJQnVfJS+Lp4RKiedi46QJtt3abAN8WLF0umrJtuok8eQ0VwY2OMshN1zfIG/c6
	i6FipyACKemJ5Lk7fiVho8OqpyDQ2i4s2QsBMe5z7fw9gyiLyH2RK9hhUmSvzqTATA87oyYoJVZVz
	ZJW8O4/fg+Plmow2gCnXaBeBi6HIm3aq9dI44dv8b2OEHjfzbQDqIopYy7MnhJgT1R8tccjb/oYMJ
	W7YyRHng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgYs8-0000000ELee-2M0o;
	Thu, 24 Dec 2026 02:48:04 +0000
Received: from mail-pj1-x1029.google.com ([2607:f8b0:4864:20::1029])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgYs5-0000000ELeE-4Av2
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 02:48:03 +0000
Received: by mail-pj1-x1029.google.com with SMTP id 98e67ed59e1d1-3bb73499772so1495162a91.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 18:48:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798080481; x=1798685281; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pd4HzXk1X2lI/hFejYvU9nPgiViM1mtFwVilRx6xwd8=;
        b=T3EqiilqYRxrlwvbD8uvcJ8G4Lb2JuEidkP+7lwvOXcCp4BDUDc6psC4SH85ZvUSie
         p6LiFVdRNO6eYXqAwUXSQsYJ4b0/8PUEQ97dgPRx8SaxkyLQl4p7/ptEou4prewel9mX
         6/oRGyqMaAGTuZ7rzyvIhgQv0HS4LBBKVbfUCDqgTTde91KKJvQCiZZZHGfhcHLhw+5u
         IfKYMgflOTlP59EEl6tBI60QJMoU5nRl82UhQyoH8oKCExZj6N2yIjiO5MuVFjhZjuPy
         6plTDjHmw4MmOPUNEMy0t22KurN0R4RoXwOhjo+wua3Htmeq7rdzzGPUiMIXMh6c+pvw
         00+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798080481; x=1798685281;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pd4HzXk1X2lI/hFejYvU9nPgiViM1mtFwVilRx6xwd8=;
        b=bPGoNNffd0jB0Hdnsk8ySbtzTsWD7LqIA1pZXf2dRX+ThOACBj/Io6zSfF608cbVSw
         lOgmG9rqDC4b77yE3vwkmqUzteqkQ1KwXARz5NEFjPgR+0YsgNxGJT4/ooKKbVl/T9Ok
         MzSl3waNqhjJw/U/kFE2KWpj63oNOo2mAoJtbybkT2bR81GkQjM3AwQoK4DTQ5g9LkLZ
         rn0PB6sUVkblxDcImUDIt0QlXhsZx4d4Kko2nW4oe9qgOmVWiFl0ViYht7VktUhvfd95
         Jt6B2wPbMc2VZELexGojEDH4JGy2m+P4CkpRsBcW7NuFaFwFDKdZ0E/S/EfPYhfJ3Rz5
         0CEw==
X-Forwarded-Encrypted: i=1; AL+hErG2HXjDfMJCP6XBSJuzVJe8md8ozhY8WzO/ht10XU0JIXkcrxUTV4K0u25sHQeWJlgqCs1R1HC+J7IyW/wZxOPB@lists.infradead.org
X-Gm-Message-State: AB4q+uEdfzBLqq+F4Yd+dzBJIFSZUo4JSN5IKigBVVkfDZ8aXl1IO6NE
	1j/Z6ojbO7NLaBNV8PLxpuWS3CbWzykDd6R5/7KgEkJxSACDd/zzDS1b
X-Gm-Gg: AZFdTZfIizLO8CUHLxnUlaFoYo/Lk7z8La0xpBspzzFNsw9yCybSt5e9odvCqZnTKvt
	CgQDfwd9/tzjOonbSfRxcfaioZqgbnSlOROXZhVR7IdZ7fPF26Yr7qePsPNw67WwrXGHBfQ+VfF
	jzP3esokuvFtxM8lhtVKZ33QIfxC3EaLMppxzM5sCO+Aq6KXcDK8QQCOcoGFfyG9lawWr8OLuXe
	9xOLVVvjTte64zzvWoxqsYe/c9KyyrXjNOY238yznyIy5LEHb8rd5IKzm4fKrJ95j8yRrerbXes
	17qFLZskMk+br/xxzJQ8aLBy1B3GVyjlW2KnGaNu6Swtmb2XZZtVAH1p0rvnGe3/CmC56P2wZvE
	ZmmDJl+VRSB96IGUP7PRYpu67a+VHS6O3lYb2pyRAHp6M29BIxF/ZyDvxpETtgOWTXfsc68atG9
	OkyK8ZF8YlnJEF/c74Hp6091l+u6vikSANQ/yCq7nZ9wR/bjVnSb2HtyhX+e+WGo39Y2NY05USP
	YR1Lzf7dfZtPpBgEjhJSPK6fTG0Wf0dSUzjMvfp8iQCzVqjY9d/7m30y/w+F2lv9Sm1UpaBsJIC
	xgWCg7Z6T+Kw7qZMYAHnMVL/6uMkaR5b99nHdTUeoTUS+Of9zEMsKLtZe8kKogfVcoazpsNvKnI
	yWf2DNggCHx207JD3lLSVfE8=
X-Received: by 2002:a17:90b:1c91:b0:3b7:e5d3:2f29 with SMTP id 98e67ed59e1d1-3bbbb8e30d5mr6392610a91.58.1798080480534;
        Wed, 23 Dec 2026 18:48:00 -0800 (PST)
Received: from [127.0.0.1] ([2a09:bac1:76a0:450::57b:76])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb75416c47sm20908486a91.13.2026.12.23.18.47.53
        (version=TLS1_2 cipher=ECDHE-ECDSA-CHACHA20-POLY1305 bits=256/256);
        Wed, 23 Dec 2026 18:48:00 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Frank Li <Frank.li@nxp.com>,
	Xu Yang <xu.yang_2@nxp.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	imx@lists.linux.dev,
	Zhiqi Zhang <zhiqizhangg@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] perf: imx9_perf: Check ida_alloc() result
Date: Thu, 24 Dec 2026 10:47:50 +0800
Message-ID: <20261224024750.33264-1-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_184802_068662_D4B0313C 
X-CRM114-Status: GOOD (  13.89  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ida_alloc() returns a negative errno on failure. ddr_perf_probe()
stores the result directly in pmu->id and keeps initializing the PMU.

If the allocation fails, the driver can create a name such as
"imx9_ddr-12" and try to register a PMU without owning an ID. Check
the allocation result before assigning pmu->id and return the error
immediately, matching the pattern used by the i.MX8 DDR PMU driver.

Fixes: 55691f99d417 ("drivers/perf: imx_ddr: Add support for NXP i.MX9 SoC DDRC PMU driver")
Cc: stable@vger.kernel.org
Reviewed-by: Xu Yang <xu.yang_2@nxp.com>
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
AI assistance: I found this bug. Codex changed the code; I reviewed the patch.

Changes in v2:
- Add Cc: stable@vger.kernel.org as requested by Xu Yang.
- Add Xu Yang's Reviewed-by tag.
- No code changes.

v1: https://lore.kernel.org/all/20261222082138.2240-1-zhiqizhangg@gmail.com/

 drivers/perf/fsl_imx9_ddr_perf.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/perf/fsl_imx9_ddr_perf.c b/drivers/perf/fsl_imx9_ddr_perf.c
index 739c6567cd..2fc4d35009 100644
--- a/drivers/perf/fsl_imx9_ddr_perf.c
+++ b/drivers/perf/fsl_imx9_ddr_perf.c
@@ -797,7 +797,11 @@ static int ddr_perf_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, pmu);
 
-	pmu->id = ida_alloc(&ddr_ida, GFP_KERNEL);
+	ret = ida_alloc(&ddr_ida, GFP_KERNEL);
+	if (ret < 0)
+		return ret;
+
+	pmu->id = ret;
 	name = devm_kasprintf(&pdev->dev, GFP_KERNEL, DDR_PERF_DEV_NAME "%d", pmu->id);
 	if (!name) {
 		ret = -ENOMEM;


