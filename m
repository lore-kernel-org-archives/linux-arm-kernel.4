Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6280F606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 01:00:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=n1gjew/n;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uWL0BOSg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uH5HiBeZo2SKR+rQ4UFnt5loJLVraLYvDH4TdcGE6cY=; b=n1gjew/npsBvdz
	2MtTMFVRtA+RAxQ6W4GfPUxasLII7Fao7EHlAZzsxmx4y3SNP0vNVS0doQi+UlyxumZerOraTX8MC
	P0c6AfJKIRqy1FjdCxXjhgltY/1KjpxRBlnYiIoKGzhVTOrJ6FglUSsieMkDXEBydwNRWVft3TXzE
	rQb5DHkRqco12npULIk/hEyeWxeNbM5evOlnDVC5rUZ20dulnJiIjOrJUERZUt+IsWdas+b3Ia2Jd
	G1frcLmm9uuONezeWUMkQUgsBUfnDXcU7wXtOYmR7o84C8+y2d5tvxGVFOCfl1JTc9MMMYC7TI837
	v1EjQI3y21uN1YYhf+hg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcXwv-00000003oMa-0hdw;
	Sun, 13 Dec 2026 01:00:25 +0000
Received: from mail-oo1-xc33.google.com ([2607:f8b0:4864:20::c33])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcXwr-00000003oKm-20fi
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 01:00:22 +0000
Received: by mail-oo1-xc33.google.com with SMTP id 006d021491bc7-70b875f6f1fso2988169eaf.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 12 Dec 2026 17:00:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797123620; x=1797728420; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uH5HiBeZo2SKR+rQ4UFnt5loJLVraLYvDH4TdcGE6cY=;
        b=uWL0BOSgyzUwKUAitCHuKv4W6Ux+gOVFTmfu+GJk1nHBRDFZNF5cHp5uuQpI8tP8X9
         +qYnyug0qGttlnqXrOztm/VkRye4dYaSY7lJD4CljEwEhpORr5l59taaTgb3M3z1kYsa
         u0H252xaYnQT6ro3vSvxmFQZ66yp/4U0sKiK5v5e9jB8qZ8U20YOcnRp2igwkvkjB/r1
         ozEq0xNpB6O+X6o0jwE59a1UiBN+buSwtXVm6aLPNxSBJOcljFnKfxHw8HaBxn6C//iI
         U7OQj2Y3XSBa3ggrvdp5vUGtPlElNRrUroA6985VrkONzQ+wDDG8DjOqrU8HsETuTjKh
         mzvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797123620; x=1797728420;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uH5HiBeZo2SKR+rQ4UFnt5loJLVraLYvDH4TdcGE6cY=;
        b=1WKU2Om+yoKCpwh+KbBTnBjP9HAydTy4HV2HxjgnIA6lnUxBMB55/wBwpT9zuRCZHS
         utU/DoETYsNTZvPq5Tx4Wxvqditsl431oUevpGSvHesbJ9tPTE54N3DpwUYL6Bljazyq
         50+yuNJC8wrWzafb2kGYrG81DmwGMj132drq+57vTW5PvEuoj+Wp/HYeD2vCQxbWEEsd
         0lvrnCBmAQoux6gys4Bo+XtQO0nmYWDCTf17zAvbMjKRCDVgLRjHgm0yRJQyi+b1zX1t
         EWVKag+40ldZtGQ+voiBwkGq7D3o6B19yZ8UIJhiDixpP3c+4mO3FMuTJ8wWH93bUGex
         wzsw==
X-Forwarded-Encrypted: i=1; AL+hErFPhEpZUywNm9CKlmHzOEP9+i8/yRPEorwy6QR9v99Ul4zHSlUY3Pw3pALacKgUAtEx7QNqwKt6/zjhvKLlCNY/@lists.infradead.org
X-Gm-Message-State: APuU4Z9Bfd4aWDfRZ8BG230iUjhpP9o4JFDJbibzgiDWPU/nsySdao1B
	nr3SrTUSL+UNmtpqekga6EBCI7Bq2bQ/VIh2Eq5MzOA3hlz37+BBsFk6
X-Gm-Gg: AZFdTZeYCfje+DH9ZIfdILqWqr7pnEQqpD6/b2OWWvbwVy3Ks4gjJ9HfgthjOIo5Gjr
	xH1lfeGsDAHLsqDh2oPM0XeKjTrfnyEyTssu8Rp0TXxDFLOBaiqCP+ZHhl+jU81jTxgstyJow24
	BtrlWDG15YtaVeGD/YW8H9fPqOzkNhCZ214Q3Fanw5B6d3kPrf32qgbk48xTgaCWVmYlSpW7sFd
	f5+1pm7muHpU3Fj9r6eFuMmAQKJrEC22deeyj9zxmDtvnx13yJb/rJp71qqjUVKQKY34fGVb/wF
	i455AgArA0PPQv7o/bBjXZMrgu9F8lA3v9naVCFfbQMgt/zSprchkqLlka7zr2iW+NVu5HpTeqz
	WuZYlWoY6exCKARy01/xlhvm5M12M7l/RTWBcki0o3li8X09c+nCEe0rFH9hTuz4tMGrXbPv4f/
	pYG1/Hg/92guc5Gx+k27zk2tPj+oEx5lu93d5DWVo5qvT6xGCXNiwgBFGx5wufbvCqnkF46BHur
	qhhiRhpqA10naTL78MRLgRU5Sw2A0gsG8Ig51FSCH/gUq+QGUQ3vHhBOwnjLVwxyAe5aDnC7oBe
	ZlZoSg4vok0/F5CwQAZo++7X3QVJYwvcWdOysNk9qkuZsqEVe/w84mZIQUVExiohQ7kb2DexYgl
	DVCNnr2Z+TkBAm0PXtS9IYnwGN+iTzQxh3/TRDpnshHHDt/A6I1Yk/NQmMjWIhCF2u9k=
X-Received: by 2002:a05:6820:1396:b0:71a:f794:49c2 with SMTP id 006d021491bc7-71c5fbb4fe7mr2719120eaf.55.1797123620263;
        Sat, 12 Dec 2026 17:00:20 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd1010asm2393871a34.4.2026.12.12.17.00.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:00:19 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: Michal Simek <michal.simek@amd.com>,
	Haotian Zhang <vulab@iscas.ac.cn>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 1/2] clocksource/drivers/cadence-ttc: Unregister clk notifier on request_irq() failure
Date: Sun, 13 Dec 2026 00:59:25 +0000
Message-ID: <20261213010008.1256808-5-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213010008.1256808-4-oss.patchbox@gmail.com>
References: <20261213010008.1256808-4-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_170021_527671_956436F9 
X-CRM114-Status: GOOD (  11.00  )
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

ttc_setup_clockevent() registers a clock rate change notifier that is
embedded in ttcce, but frees ttcce without unregistering it when
request_irq() fails. The freed notifier block stays on the clock's
notifier chain, and the next rate change of that clock calls into freed
memory.

Unregister the notifier on that error path.

Fixes: c5263bb8b794 ("arm: zynq: Move timer to clocksource interface")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-cadence-ttc.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/clocksource/timer-cadence-ttc.c b/drivers/clocksource/timer-cadence-ttc.c
index 3c50d6892849..7353b8372619 100644
--- a/drivers/clocksource/timer-cadence-ttc.c
+++ b/drivers/clocksource/timer-cadence-ttc.c
@@ -465,13 +465,15 @@ static int __init ttc_setup_clockevent(struct clk *clk,
 	err = request_irq(irq, ttc_clock_event_interrupt,
 			  IRQF_TIMER, ttcce->ce.name, ttcce);
 	if (err)
-		goto out_clk_unprepare;
+		goto out_notifier_unregister;
 
 	clockevents_config_and_register(&ttcce->ce,
 			ttcce->ttc.freq / PRESCALE, 1, 0xfffe);
 
 	return 0;
 
+out_notifier_unregister:
+	clk_notifier_unregister(ttcce->ttc.clk, &ttcce->ttc.clk_rate_change_nb);
 out_clk_unprepare:
 	clk_disable_unprepare(ttcce->ttc.clk);
 out_kfree:
-- 
2.56.1


