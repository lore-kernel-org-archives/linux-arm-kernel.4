Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0510F606A333
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 08:21:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kjjpT5Mj;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w+kYd8ej
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=BAYi+csWS2syox6288cZnByx2SzWKSuIe90uqZgLFGo=; b=kjjpT5MjiP2XXUS08ZSGA8W7Ks
	3VkUakUxlKg08/Gj/wmAWeoaFwq1gUJkCY9RHF2w9Co2lvJXhFm8+CdT35PaeNxuCfxPnwFLKUQ+Y
	fgdwUG/OzTs64r9yk0lF3mDGisJ7Rf9erfM2O273Y/rwUn+OrDFRDwyX2uuAXVwZ2Ph72nCgCFeml
	kkvm0kD2qPO/JOmagAGLpzlE7lPiRkDsabL1COUpqoPN4cE89MyorIbYy3BQC0Fvovlhz3AdB1tMF
	OUrZQfSnvTgiALmJXjEbg8qrcfQ7eWhE5vOKwk83pCtGr29ubMLIfacC/qwP8eSEstBZ+DYg/eQWq
	Myrzkv4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfv83-0000000A3xJ-3ruM;
	Tue, 22 Dec 2026 08:21:51 +0000
Received: from mail-pf1-x431.google.com ([2607:f8b0:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfv81-0000000A3wO-2D07
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 08:21:50 +0000
Received: by mail-pf1-x431.google.com with SMTP id d2e1a72fcca58-8b2382bf051so339207b3a.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 00:21:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797927708; x=1798532508; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BAYi+csWS2syox6288cZnByx2SzWKSuIe90uqZgLFGo=;
        b=w+kYd8ej71+z6fVakplQySM/Bc/i5f43BwA3d79q43k7Z5/q7gKvGUm+EItHvvr5pI
         1UZvOOgTN7SELA55Pr5Uj9EiPDL/65btWFqJjaEEQ80jnzej5vEapdSX5icJEke9bC8i
         lVv1qITmCyuCVyRXnWMLmlFUNZVj82dmw+cJ9qJP8xF8lq5UF5++Tk8/RaKmF1e6dFot
         gEHPnJZ1lBIK5FY4s4CMJ4b+POfjvMx4s+cBnMS81MxzjHVRLTPg4cXKbhHBT90fa1Pi
         uJ5anisbRmDmftrwX9OrFKWZHrseVJSRCeZE0OYjT4lpRJ66ezhWTbPlP8Gb2V6Oc7jh
         9opQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797927708; x=1798532508;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BAYi+csWS2syox6288cZnByx2SzWKSuIe90uqZgLFGo=;
        b=YoFCqx3ngIuHfYJ03z7EeTsumwO97nP4XRpbpJROEZVLL8BQL+Stg0gNcNysxCFkIb
         AelxqqnyiTXPX06eSW5W/mBIJA72SU+1mL9Z9h+ETR6SWkJ8PbvydyZaizMeIim/O5XM
         ytb91JxQwOzLhyOBgWoAQu4qIcj3W7Ihk9vIbB47Q+IcDaa9WlEwGTqHfs0OKUxRV4ay
         Svz7JjQc/lzV+G7G99kkSeSWtr8yljgmz1kya02O62sW1pNrSgARxyGc15PWb/lbRXeA
         QZA/07VBFFp7G7SrUA+xdv8jzTbEhbnVLAIQW4OQk5/XB73f2oPi/riksz5B1P9VvUpM
         tp2g==
X-Forwarded-Encrypted: i=1; AL+hErE44fCiFLMHWXCUyv+SybosulyUs8sY1eP7qwT851jOvfQbHaXz0SB8iDeGg9LXIeQZ+Flwsoia5QWDK/gbCMdz@lists.infradead.org
X-Gm-Message-State: AB4q+uGtaecJFJuXrqalnOP/vIfcYBVKtZ1q69S5iYEODVkVcYqSN+uc
	0SAUZhQCMiMHkSOWmcj8Lxnd7FJTBlHe2rrEsudWgIPHFJHf9IL76LR7
X-Gm-Gg: AZFdTZfBXIV5FN4toxuBUYFjsm9U5PGo6jxSjy8kDD6eLaLuHHOsPIR2a6cE+DpRxGy
	DZGRDD/yuNa+LbPTXyCGxeA9tt/Q0lgVMrJ9HJ1HszBlsyXVUPx5IuNtRG+oCoOF6IE0X0rZK21
	xrgTFyJpLDzVPKSVRwVEEFdlQjnyEAoMIIU8H3tVAR41TBTKTpN6ch9Tc9v0yJu1wGdHvV3b6df
	u8em5oSjd0b6/lnLwY/3HEsekDA4DKIk4nycWPf5zuu9+X4gX3a5RcPfhhoRlOUmSX6P72MiQR3
	MAzLN6lPLMuKnOkxDnG6uEvjoc7ch29tUH4QGRDnqUM/OiikN1IhdGJHpey87DHNUxNwjiP6F25
	Lex3Sv+VilspX358YXm8GkN9qQQgbuW63NuwKHyhPy+ywkj0mXHafO80XwFZAihb05UT9pFIlEF
	2H0msvodZKVhyyQ2btEMv0VyhqjyQXF6KNFj+9vHCZPVUm9wzy95+Moq8eX5HueTp1vyJccSRjv
	fvcmA3mT1U58zHcGcwg1MwF01Q/sYdmoohw3+oThqx3az54KyPUA6azgUfEX1gBK5DmF7/tUoZ4
	YxIKcTbgwbdXim+dyaxXXqS1an9Wby8CWBzCk4A0RaO+Cj7dWstaXIZxQMyMT8eCypT0tj5oPrw
	EARQHPq4bapBrKL6BL2U5vR3anBPGG5tppiyj
X-Received: by 2002:a05:6a00:181b:b0:8f2:50bc:d27c with SMTP id d2e1a72fcca58-8f274daf8e5mr1257183b3a.54.1797927708266;
        Tue, 22 Dec 2026 00:21:48 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac1:76a0:450::57b:76])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246273c8dsm7584514b3a.41.2026.12.22.00.21.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 00:21:47 -0800 (PST)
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
	Zhiqi Zhang <zhiqizhangg@gmail.com>
Subject: [PATCH] perf: imx9_perf: Check ida_alloc() result
Date: Tue, 22 Dec 2026 08:21:38 +0000
Message-ID: <20261222082138.2240-1-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_002149_562791_68EE459E 
X-CRM114-Status: GOOD (  14.25  )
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
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
AI assistance: I found this bug. Codex changed the code; I reviewed the patch.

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

