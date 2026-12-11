Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95CA1606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 19:13:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=N29MqyGK;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Mk3CWHbc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=H4qw54s01vKShr6TgnES0a27mwkY9MVYEutYgP7n8F4=; b=N29MqyGKDfK5N/u1K+ctYIILvP
	7U+ATpuL29KcjbbScfcFaTcJXFRCnx9OPO8d11H/8yvStYFk3878k2VrUgGYmDnXXyD9W7YUeBYVl
	MMBDoTp1PObV+oBeRYMqFUaPMtilUodTpIjDNZRSLZu4aygCM8Vat74g4DPSguSFwZg0M8SOGBKAS
	aeJtrN6HNS2fXGIrwWSmw98Es6UBBAopkTmEhfouad4mRF2RLyKl2uieinvuF1769mkZ9ndulupzZ
	4Yozqi+5YNhf6fyuCqQcJUnmchCp+JfKPsAF6DmY2Gw+aFZzpfPxyXqAl3Sppn6kfANXlKnK87BUS
	ijvfrvgA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc63W-00000001lZN-1FX0;
	Fri, 11 Dec 2026 19:13:22 +0000
Received: from mail-pg1-x545.google.com ([2607:f8b0:4864:20::545])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc63P-00000001lVg-2wk3
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 19:13:16 +0000
Received: by mail-pg1-x545.google.com with SMTP id 41be03b00d2f7-ce138b2a7c7so971976a12.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 11:13:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797016394; x=1797621194; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H4qw54s01vKShr6TgnES0a27mwkY9MVYEutYgP7n8F4=;
        b=Mk3CWHbc09Hmt87ME5MWSu9xrmCAhucd7LZRA+t474KGyFhQ20aFX7wDh/de12T2DA
         EnsYVfgxSVGOlgZD3n3pwdkSVprxwIDdSM1Za/eOVYDx9gwwpj6+0t9MQuGwxgAL1fnx
         nJEndu7yzqlqPi4qYW3/oaG6MeaRBkDlb048o4PV7VaTsYh/DgWYWBksshDRiBbEYT/k
         b0a94WR87uTdNBSrqzDWtQZ4G1wO1Kl6NxOZrktWFoBGO7lCkw2GM2O3YS6vR/d3ZFdZ
         bvOwwyiK7TJ7I62m/n7kc8h25zcMHePWfFl6rtqV13gtJtK7ntw2097aiwYGg1/BA7q+
         MYtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016394; x=1797621194;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H4qw54s01vKShr6TgnES0a27mwkY9MVYEutYgP7n8F4=;
        b=qAHrv2/BTOkwL6THfx6fOcrnOuE1T2wjqd4vTgxPsClXJ1Q3LgGrIdFAqnYfXyqH36
         XgZZx69y0b2WLBeZhIpReVBSk/qNiky/ZNAArmggA2xXNjeNb4NDMtj0J87di2aEAM5/
         Gdp7ExCTkazc3UAJdCYGKPDhviltkg1o/Nilg9oW1R03Iad20vTqgrvr/bZsNVGF47Hm
         zq269GV7cfI0DbLvA3HaAXoSEC06m0KW1lkhySC8I9rIDt3l8dspxuzb4VmZqoqCeDX8
         a1cV7L+b+s1dR8elyPXIfrfoZuqAe19nz7EkrPt1OXrG41DjL554d/Fhu7cnRjENI+A3
         GjHw==
X-Forwarded-Encrypted: i=1; AL+hErES6R6rGYhCI0k4+oEdKVswRkJ1ag7n4bzzVdgsJizb+T+qQP0jsu+CpGgZYrfgUU3Eg1QrbyXqrpra0dtgu5bp@lists.infradead.org
X-Gm-Message-State: APuU4Z8wswDUPzK+DAyaXrlZflE1zDcyZM0ghThfK2q6sypZCAOeMfj6
	BoSN3NeLaJ2F4kXxKT61i551CJ/2h/w1jnCpJvuZKjEmXPT1PpFIVpqALDuwK0rV5RWCQ/W10Lz
	uA0iBH/Y5snuX755p+V3v8g==
X-Received: from pgin29-n2.prod.google.com ([2002:a05:6a02:879d:20b0:ce1:5921:fc59])
 (user=ericchancf job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:2589:b0:3f8:7d30:49fe with SMTP id adf61e73a8af0-41f339d139dmr3957445637.51.1797016394443;
 Fri, 11 Dec 2026 11:13:14 -0800 (PST)
Date: Fri, 11 Dec 2026 19:13:10 +0000
In-Reply-To: <20261211191311.1121886-1-ericchancf@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211191311.1121886-1-ericchancf@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211191311.1121886-2-ericchancf@google.com>
Subject: [PATCH 1/2] coresight: tmc: Support stop_on_flush in ETF link mode
From: Eric Chan <ericchancf@google.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>
Cc: Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>, 
	Leo Yan <leo.yan@arm.com>, coresight@lists.linaro.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Eric Chan <ericchancf@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_111315_742019_58B53AF5 
X-CRM114-Status: GOOD (  13.05  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-27.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Currently stop_on_flush is handled in circular buffer (ETB/ETF sink)
and ETR modes, but not in ETF hardware FIFO (link) mode. Because
__tmc_etf_enable_hw() does not set FOnFlIn or StopOnFl, an ETF link
ignores FLUSHIN even when stop_on_flush is enabled.

Set TMC_FFCR_FON_FLIN and TMC_FFCR_STOP_ON_FLUSH in
__tmc_etf_enable_hw() when drvdata->stop_on_flush is set, so a
CTI-driven flush (such as a downstream sink-full trigger) can stop
upstream link ETFs and preserve their fill level. The default FFCR
value when stop_on_flush is 0 is unchanged.

Signed-off-by: Eric Chan <ericchancf@google.com>
---
 drivers/hwtracing/coresight/coresight-tmc-etf.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-tmc-etf.c b/drivers/hwtracing/coresight/coresight-tmc-etf.c
index 8882b1c4cdc0..c9493a96d8aa 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-etf.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-etf.c
@@ -108,6 +108,7 @@ static void tmc_etb_disable_hw(struct tmc_drvdata *drvdata)
 static int __tmc_etf_enable_hw(struct tmc_drvdata *drvdata)
 {
 	int rc = 0;
+	u32 ffcr;
 
 	CS_UNLOCK(drvdata->base);
 
@@ -121,8 +122,18 @@ static int __tmc_etf_enable_hw(struct tmc_drvdata *drvdata)
 	}
 
 	writel_relaxed(TMC_MODE_HARDWARE_FIFO, drvdata->base + TMC_MODE);
-	writel_relaxed(TMC_FFCR_EN_FMT | TMC_FFCR_EN_TI,
-		       drvdata->base + TMC_FFCR);
+
+	ffcr = TMC_FFCR_EN_FMT | TMC_FFCR_EN_TI;
+	/*
+	 * In hardware FIFO mode the ETF ignores FLUSHIN by default. When
+	 * stop_on_flush is set, also flush on FLUSHIN so that a CTI-driven
+	 * flush (e.g. routed from a sink-full event) stops the formatter and
+	 * preserves the latched buffer fill level in LBUFLEVEL.
+	 */
+	if (drvdata->stop_on_flush)
+		ffcr |= TMC_FFCR_FON_FLIN | TMC_FFCR_STOP_ON_FLUSH;
+	writel_relaxed(ffcr, drvdata->base + TMC_FFCR);
+
 	writel_relaxed(0x0, drvdata->base + TMC_BUFWM);
 	tmc_enable_hw(drvdata);
 
-- 
2.56.1.987.g2ec0ab4260-goog


