Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43519606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 20:06:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t+QCfsR2;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TlkTFM1U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Yax4DJiWfsJ8TFMOAQzs8tuDuaAoyYv/D9cl0RDBK0k=; b=t+QCfsR2WCcTak54A+vqrHlbgB
	c7TJ8TiTvymVuSU/eNuqdCL4xM6wmmh+X6jb1O78r+t9gV8taGrjl/SSoOs3dbBsCvBLIRgBOXXy9
	btNEMcBz5pXX/JYO0q+H/+wAQrKEGSaxXpBnxo35Sgk81soNH5T3d9l1hfDZFhdrL6c6/Vl02xbcA
	UI39q4gDM4xpRBjyxlAUhH/8+v4XwFv2qdrxp1lYq5n5fpjJfi0N6tvTMNS1iMqBeXX3Oa0jDNM9e
	i/JRbzEpE7f965E+BU1fth0PJWxoX+IEjaKumFdccKi5PaSP1QuDpesLkfGrih1EwEREtaInYm1gf
	w61WWQCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCJG-00000008nwL-2viK;
	Mon, 14 Dec 2026 20:06:10 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCJA-00000008nuS-1vay
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 20:06:09 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-4e8cea62795so127238f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 12:06:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797278762; x=1797883562; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yax4DJiWfsJ8TFMOAQzs8tuDuaAoyYv/D9cl0RDBK0k=;
        b=TlkTFM1UWbqnKb9tI1puIMeF+hzQtoZclBqhR+BFuwlb00HPCBUpd7h2Dt4Gj/jAd4
         SJc3I74eWokcdhZ9MQeFPAQvZwinjqkOVxCv7VqiisJrgT2YVPGpDimgmJVmzF9rSxaL
         ClwOd13l8YBipwr51lK5qWeulaWzMFVAA5ph5RM4HbCg4zbxj8PHCamKiTPBEmIUZ+yx
         o9UP8Fed4CZ5E9dJMvwJ0B8XDhj/BB+lphIHWWsMzjkVygUgNRQb5nwSL4gbH1np4Rma
         2y3/6aWEh2kImy8EAmb1HKPg6K47lLQbECF0Yk6KCxm2NuQoaxJV8xsHoI2inW0emSCx
         pjlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797278762; x=1797883562;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Yax4DJiWfsJ8TFMOAQzs8tuDuaAoyYv/D9cl0RDBK0k=;
        b=A2h2piL2WEvH5jYTm9DYBFyzBXVKxrPcVDNx12k8u8fp4WOubiAKnWSWnNUmnYwfh6
         HFZCLcRKCyit3jATzypmi/5GFhWrqbLw4DzyVUJSM+iN9tDOjHHSkR9CxQmTxMECmHgv
         z6gqF7vmKozosgOwqfmO+ZhVQ6Cwu+gTIQf3B4vWBWQVRptqKTTApRWlZed3/GPr0tQp
         HKZSZw1DFFqqGcnRFwy5tiqgwlikH/avzxtNj8Ou/7jj/UKUk7Ean/o+M5lC6Gqu4WHw
         JFVfGbDe9UMqr4fAUOOVhHSevuCh3Kz+pDLptlZENmDVPSIC9PSrfRaMDjXzueUYNmIx
         MJQA==
X-Forwarded-Encrypted: i=1; AL+hErEMSJ7iky6dvUC9DG1bnbDw72IV5mKHCzfEPucJiSupS/sgiPDEiz/dWHetfQIUmCuZniRQw5I44MgxMdzE4213@lists.infradead.org
X-Gm-Message-State: AB4q+uFaouocgg3y11eq/txvWVcj1ypJ6BXcUfh0knH6fOAK26iqJIql
	hkzStRztN6kb+Hy9sueV8HdpkTnN+oUG6pZLM5bQRCwYPt2cm34KgcfE
X-Gm-Gg: AZFdTZf7Q8vsBu9Apg5yXDD46GPJHcbncZ67GPNWOO32FSruehaH2JYSOs1fpqsu8P8
	rLRuEfioECPyC+Xo8ZRZlzFD4fUBi1CigaQ3a8AJQ1RKjKbkcfdLCWm2W3so506LaIXflPImzZ+
	xgwmtDb1TCIit5hlivm4TNROAo9IHj9y72tQdwir7zbqknB/8AV1xybHTyD0TofZxBXWdXUd+KU
	073Fr4ZtROHaAMNqEWnDN67OtCNTiv/+6i2W+mnOcWBRX13KA8eykXClnW3dCw6yn+AWEzlwdaj
	fhWo77b3L7hmk8eNh5uGtWGH5mYtSkzrRPlTEj4Mj6Yfrv+TIc6XaUaTGhS/Y4Pzkta68K1lVy/
	oTm8K1J0XHpKZHvOuO12gizhsE62K+EWQmziiYvlLUAdkugoA6X+SzfgDCyTKvzHGvVTf24swT5
	YFUJ9+/FXIbg8d9pUcPnu8Jyfp2phWDBjftSQ/tF8CDqtYY78biymlJB3/9biidwe0sXQsBDzd6
	3stXZ1AzQybaI0pBU6nvIa4ZK6oNIsj1RzCs+IDjVV3fAJ+di6qLHnq8MgPSCQfUF+RsygO/UIM
	HbciDfVx9VZwYTQEMQN+YWqPDT0=
X-Received: by 2002:a05:6000:220b:b0:4e2:b53c:87b9 with SMTP id ffacd0b85a97d-4e905ca95f8mr93556f8f.25.1797278761527;
        Mon, 14 Dec 2026 12:06:01 -0800 (PST)
Received: from localhost ([5.83.201.169])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e9043acf52sm99554f8f.41.2026.12.14.12.06.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:06:01 -0800 (PST)
From: Colin Ian King <colin.i.king@gmail.com>
To: Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Robin Murphy <robin.murphy@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org
Cc: kernel-janitors@vger.kernel.org
Subject: [PATCH][next] perf/arm-bmu: Fix spelling mistake "oveflow" -> "overflow"
Date: Mon, 14 Dec 2026 20:06:00 +0000
Message-ID: <20261214200600.404230-1-colin.i.king@gmail.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_120604_504342_40C0CA92 
X-CRM114-Status: GOOD (  11.24  )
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

There is s spelling mistake in a dev_dbg message. Fix it.

Signed-off-by: Colin Ian King <colin.i.king@gmail.com>
---
 drivers/perf/arm_cspmu/arm-bmu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/perf/arm_cspmu/arm-bmu.c b/drivers/perf/arm_cspmu/arm-bmu.c
index aa4ccbdae7a2..aa7d1fc383de 100644
--- a/drivers/perf/arm_cspmu/arm-bmu.c
+++ b/drivers/perf/arm_cspmu/arm-bmu.c
@@ -284,7 +284,7 @@ static void arm_bmu_pmu_irq(struct arm_bmu *bmu, int imu)
 		if (!(reg & (1U << i)))
 			continue;
 		if (!pmu->evcnt[i]) {
-			dev_dbg(bmu->dev, "Spurious oveflow on IMU %d counter %d?\n", imu, i);
+			dev_dbg(bmu->dev, "Spurious overflow on IMU %d counter %d?\n", imu, i);
 			continue;
 		}
 		arm_bmu_event_read(pmu->evcnt[i]);
-- 
2.55.0


