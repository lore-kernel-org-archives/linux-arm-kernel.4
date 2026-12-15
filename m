Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B6F0606A322
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 13:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AUvPxO+0;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZKcj+vN6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YZvmUllYQDwZALkdVQeuyxHPQkzEVkjQDztnm1GVbdw=; b=AUvPxO+0t7F0AMqNOH/YA9IkHn
	mOeBV2dTYdvBtQEjooTUXAYsMuYgj8NtdIxHzhKhdD3cHHFClqmZtPMNPf1MVKTH/qFjxeajkdFUP
	xXUOw73efxpo5bAYq2Ss6StnH+kjTNXDvNr91UEyVticXP+1kwNdo08EX41GXb+4KjEIeXA3nV333
	xfnFAiTd0dBewoyVGNB9LJYQ0A67d0EolCZDEDVzUFEP2CTfllzCFrH0+5r6Bb2oE+L/roPX9O56Z
	SK7AWi3tBs09hPSemsOn6LtQzt86LdapYPilGGkshIisMjVlQ+svaoOAWh0vhzGA8C4DBAb+lKd75
	cTWqL2Tw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdSUO-0000000Ac8e-3o9P;
	Tue, 15 Dec 2026 13:22:44 +0000
Received: from mail-pj1-x1046.google.com ([2607:f8b0:4864:20::1046])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdSUJ-0000000Ac4x-3gQK
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 13:22:41 +0000
Received: by mail-pj1-x1046.google.com with SMTP id 98e67ed59e1d1-3b40b011aa4so1151796a91.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 05:22:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797340958; x=1797945758; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YZvmUllYQDwZALkdVQeuyxHPQkzEVkjQDztnm1GVbdw=;
        b=ZKcj+vN6xlDthg9h283OihDXisQIuJIZe/CBY6WwKMufp6BOPDgmv4X/nnnKBp2vQv
         2RPqzS00UnZ5MuvGEbzbnL0ARVQUdx9BFLeXQbIePgShVqEhkfUtegLKIKog/RYSR2Mt
         twRjZ7zU2FKVle2GgUFItliyAUMfNcNIIIhO/gPsrQ7svQ6tA/SUkCxeyK79PGNXR0G9
         uE29kvrefiukZiWAlGOXm+BV2+3TLULxZAAZheL82Q93fAWZQ60XfKv9FLlIW1IQB2/6
         J82Q7xJhJ8keiFKIArImJPHmKb/m1+j/SHGZpAnPC1+dev1D6EuMcVsVxCRMYgWEi8n9
         yszQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797340958; x=1797945758;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YZvmUllYQDwZALkdVQeuyxHPQkzEVkjQDztnm1GVbdw=;
        b=x7eL6VPM94dJFffZ4kIE6mi+Ei0NbkeY2hiOsEzi80w0pwpFwerACha6x5z9LuS5uK
         fkiyW9oLKf5O9bBuiiR4s1vsD5y8CcdkEe9iP010OMZWceSe8JT7zi/743I5JKClt5bY
         Td9ySL5SVmlqJ49GXl3oEEEC5VLp78Yh4ARinBAB87cMmIYIcEnRt6U4TBdgScbe7M/A
         HxWi0DRiOdOEp6CotweJuz3tRvp52JsL5HA8N/4NCoPx0RD0FUYtB2tbvmy+Xj39GaE5
         WCsPTn56525hMnwZ+UlBra1CHwR7fZcwudLb2zkG2rficpT7QJnVIklqIvHixp4NcIHa
         LGKg==
X-Forwarded-Encrypted: i=1; AL+hErEd5lhLITSjSh9Xn1Mjup3dWILg6+tVxXu+kQXqPCTmO4GN0Ca0EusyjCyL6Jgkibp/IMGqVQs1PERMuy1cBwjQ@lists.infradead.org
X-Gm-Message-State: AB4q+uGAPFkZNCOSjr3yslhCvvLtrtdEPGD1zWZTLZ/DiLyGr6iihElb
	elAzcOcfa1NOuYDm8Ni+T9j06wptxyp3fDdCjCOPmwSiYphPS5s4aHcPARKsFokj5jNuC6xg4Fy
	lcGmEXm2i8daBCRoeJ3uNBw==
X-Received: from pgum13.prod.google.com ([2002:a65:6a0d:0:b0:ce1:ca72:f24c])
 (user=ericchancf job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:5583:b0:3ac:6fcf:91d2 with SMTP id 98e67ed59e1d1-3b8e9fdd183mr7775867a91.19.1797340958274;
 Tue, 15 Dec 2026 05:22:38 -0800 (PST)
Date: Tue, 15 Dec 2026 13:22:32 +0000
In-Reply-To: <20261215132233.3017967-1-ericchancf@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261215132233.3017967-1-ericchancf@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261215132233.3017967-3-ericchancf@google.com>
Subject: [PATCH v2 2/3] coresight: tmc: Extract common sink enable helper
From: Eric Chan <ericchancf@google.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, coresight@lists.linaro.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Eric Chan <ericchancf@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_052239_941246_A6674A8A 
X-CRM114-Status: GOOD (  14.12  )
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
X-Spam-Status: No, score=-28.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Both __tmc_etb_enable_hw() and __tmc_etr_enable_hw() end with the same
sequence configuring TMC_FFCR (including optional stop_on_flush),
programming TMC_TRG, and calling tmc_enable_hw().

Extract this sequence into tmc_enable_hw_sink() in coresight-tmc-core.c
so existing sink enable paths and the upcoming ETS sink can share it.

No functional change.

Signed-off-by: Eric Chan <ericchancf@google.com>
---
 drivers/hwtracing/coresight/coresight-tmc-core.c | 14 ++++++++++++++
 drivers/hwtracing/coresight/coresight-tmc-etf.c  | 10 +---------
 drivers/hwtracing/coresight/coresight-tmc-etr.c  | 11 ++---------
 drivers/hwtracing/coresight/coresight-tmc.h      |  1 +
 4 files changed, 18 insertions(+), 18 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-tmc-core.c b/drivers/hwtracing/coresight/coresight-tmc-core.c
index 2e67e4a6d963..585a0aaffa9a 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-core.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-core.c
@@ -71,6 +71,20 @@ void tmc_enable_hw(struct tmc_drvdata *drvdata)
 	writel_relaxed(TMC_CTL_CAPT_EN, drvdata->base + TMC_CTL);
 }
 
+void tmc_enable_hw_sink(struct tmc_drvdata *drvdata)
+{
+	u32 ffcr;
+
+	ffcr = TMC_FFCR_EN_FMT | TMC_FFCR_EN_TI | TMC_FFCR_FON_FLIN |
+	       TMC_FFCR_FON_TRIG_EVT | TMC_FFCR_TRIGON_TRIGIN;
+	if (drvdata->stop_on_flush)
+		ffcr |= TMC_FFCR_STOP_ON_FLUSH;
+	writel_relaxed(ffcr, drvdata->base + TMC_FFCR);
+
+	writel_relaxed(drvdata->trigger_cntr, drvdata->base + TMC_TRG);
+	tmc_enable_hw(drvdata);
+}
+
 void tmc_disable_hw(struct tmc_drvdata *drvdata)
 {
 	writel_relaxed(0x0, drvdata->base + TMC_CTL);
diff --git a/drivers/hwtracing/coresight/coresight-tmc-etf.c b/drivers/hwtracing/coresight/coresight-tmc-etf.c
index 8882b1c4cdc0..932f26fa7838 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-etf.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-etf.c
@@ -19,7 +19,6 @@ static int tmc_set_etf_buffer(struct coresight_device *csdev,
 static int __tmc_etb_enable_hw(struct tmc_drvdata *drvdata)
 {
 	int rc = 0;
-	u32 ffcr;
 
 	CS_UNLOCK(drvdata->base);
 
@@ -34,14 +33,7 @@ static int __tmc_etb_enable_hw(struct tmc_drvdata *drvdata)
 
 	writel_relaxed(TMC_MODE_CIRCULAR_BUFFER, drvdata->base + TMC_MODE);
 
-	ffcr = TMC_FFCR_EN_FMT | TMC_FFCR_EN_TI | TMC_FFCR_FON_FLIN |
-		TMC_FFCR_FON_TRIG_EVT | TMC_FFCR_TRIGON_TRIGIN;
-	if (drvdata->stop_on_flush)
-		ffcr |= TMC_FFCR_STOP_ON_FLUSH;
-	writel_relaxed(ffcr, drvdata->base + TMC_FFCR);
-
-	writel_relaxed(drvdata->trigger_cntr, drvdata->base + TMC_TRG);
-	tmc_enable_hw(drvdata);
+	tmc_enable_hw_sink(drvdata);
 
 	CS_LOCK(drvdata->base);
 	return rc;
diff --git a/drivers/hwtracing/coresight/coresight-tmc-etr.c b/drivers/hwtracing/coresight/coresight-tmc-etr.c
index 361a433e6f0c..9a2206ae5c1f 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-etr.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-etr.c
@@ -1056,7 +1056,7 @@ static void tmc_sync_etr_buf(struct tmc_drvdata *drvdata)
 
 static int __tmc_etr_enable_hw(struct tmc_drvdata *drvdata)
 {
-	u32 axictl, sts, ffcr;
+	u32 axictl, sts;
 	struct etr_buf *etr_buf = drvdata->etr_buf;
 	int rc = 0;
 
@@ -1102,14 +1102,7 @@ static int __tmc_etr_enable_hw(struct tmc_drvdata *drvdata)
 		writel_relaxed(sts, drvdata->base + TMC_STS);
 	}
 
-	ffcr = TMC_FFCR_EN_FMT | TMC_FFCR_EN_TI | TMC_FFCR_FON_FLIN |
-		TMC_FFCR_FON_TRIG_EVT | TMC_FFCR_TRIGON_TRIGIN;
-	if (drvdata->stop_on_flush)
-		ffcr |= TMC_FFCR_STOP_ON_FLUSH;
-	writel_relaxed(ffcr, drvdata->base + TMC_FFCR);
-
-	writel_relaxed(drvdata->trigger_cntr, drvdata->base + TMC_TRG);
-	tmc_enable_hw(drvdata);
+	tmc_enable_hw_sink(drvdata);
 
 	CS_LOCK(drvdata->base);
 	return rc;
diff --git a/drivers/hwtracing/coresight/coresight-tmc.h b/drivers/hwtracing/coresight/coresight-tmc.h
index 319a354ede9f..1dfed64c92a6 100644
--- a/drivers/hwtracing/coresight/coresight-tmc.h
+++ b/drivers/hwtracing/coresight/coresight-tmc.h
@@ -323,6 +323,7 @@ int tmc_wait_for_tmcready(struct tmc_drvdata *drvdata);
 void tmc_flush_and_stop(struct tmc_drvdata *drvdata);
 void tmc_enable_hw(struct tmc_drvdata *drvdata);
 void tmc_disable_hw(struct tmc_drvdata *drvdata);
+void tmc_enable_hw_sink(struct tmc_drvdata *drvdata);
 u32 tmc_get_memwidth_mask(struct tmc_drvdata *drvdata);
 int tmc_read_prepare_crashdata(struct tmc_drvdata *drvdata);
 
-- 
2.56.1.987.g2ec0ab4260-goog


