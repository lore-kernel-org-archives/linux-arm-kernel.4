Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B380606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 07:53:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rh8htNsq;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BHL+q5x+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=6+omB8mX9+Je7d66/M0aIBGzKbW8sVZti0YbNAZU2I8=; b=rh8htNsq6CvAj4KD/zHpuHkH+r
	z6SfG/6ELknYlAhBa3d3QfzE6tHiCHEtOt+ytN1ruRj9zs6NfO+T4XcoF9HWDmaJmP8RUFDVtq9v2
	E8DLwMawcWQBZ3DiiCs5Qwvaaw1teCWGajkYXtai81Tt79GwrX9kaWDdSI+OtrPxhlOespOKGVKmc
	K8Ug1H/I6lB1fqs3P5zayARSn5PxZZEM+QzCdQoZVI1YeHBVMREu0qP91emVZY/6pr+92HBh4opnP
	MriDTYaKjHgeXzLXR4r3dutLdpEhLSeMjSJXe2sTt2ahukhNf2iiBwiDWYQ4HuCSx+o6xHxaZ806Z
	20zM7ULw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0rx-00000006ZkK-2K9L;
	Mon, 14 Dec 2026 07:53:14 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0rv-00000006Zis-1Ltv
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 07:53:12 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4bc36889656so11962145e9.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 23:53:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797234789; x=1797839589; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6+omB8mX9+Je7d66/M0aIBGzKbW8sVZti0YbNAZU2I8=;
        b=BHL+q5x+3VyDLZCSiKonMYhWKEglNRTMiBsqDxska1rn5MavSt/lizBCDBpPl3f5L8
         C4kJ5lMOxy9iX50p15pz9bxyXk1EJUXbRpCYqRxt4grXwOAtGu3UPVhtPj0KzX3mkJyn
         +nYNsKTSHA4g+Kdi3230Z3eqr0GncpZFivmZkQIlYIfjeXZEJ1DAvW16H5JX3x7/OmEq
         p3OiIIdOao+UWb2LyKagABm9FPByshvD5TBmHXoH98mSaIWCbO/lvMLUfO67TIe1Klz7
         aU7aqNgv87ZK2f5n8+4zD7/BWbHf5j63V06qY3uXTJbMcjTLDtm5lo5JlrII0fY3czT3
         0tcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797234789; x=1797839589;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=6+omB8mX9+Je7d66/M0aIBGzKbW8sVZti0YbNAZU2I8=;
        b=k2G6IsPjYrE7pL7Oo/ZzYF4+UhwWc2WBl1v2p1NvWzC7LeusSvF3MKAR0TVW+4f82b
         YIcukNWeOpiwtxbwHru4R5mpP1zRIUXUWlER4gJuL6jYYrCqNyX0CtatOuHJ+PIuUDmZ
         6QGoV0OweNM0pGgJPIuGyFDmQG//wVbp62xEU+k9nzeLeVYWCMb5GT+D3CSzRcxAba2S
         REhx3zjeCM+RkW3zFAONA7+3wClHNUUVIMZNOi5TxF07zJc4dxnfbv5LC3YpotqL3Xne
         bAqZftbYqzEOUw4fHnw9ZuwMZKeN3jrMeZ/fZZ4I3wdOSeQTut8C2sIMS+8gypjVDFiM
         XWbw==
X-Gm-Message-State: APuU4Z/5aQK1Gf5DoU1d6aPL14uRO4/6esI3wS3u36a+Ap2g42VAY2vz
	xVUgfjpXABsa5XPC8qBm6K+sRL7HC9ceKB5ybp5fwE934u90YZ/Hqp0H
X-Gm-Gg: AZFdTZcCgxIlZX7/x+2qnF4agNrDHLN/FlfxO6D+WP3RgclNbsffY7MqexNzBq/Ds2Y
	D60zWGIhzmcuo8bh3gZdVB12U/g5A3AtdG8yCQKbhnacu3K/Dh6uvKW7u89KDQP6k6L+8obhCpT
	4uOHdwYbyjLYvcVCcQtX25+ZIIqopJ3kTTVYauOxpyiYoFRGpD5Y9edS8SGbkdP6ILaFvc37Xyw
	LQVetIuX0QdfdrsW6RgNAKjO6r57mKzanq/vqjpfsT09rAUGkPHay22/2sJvkNLMFbXtvYGaE3H
	aiRxK2+sdZfGxr4g/5GBKSFFBfr0GHqhozy+n6qd3RqJ7gmsFFySbLgjyFZTUt6oBp5jkD4DkbW
	VR89i7Tg18ItjbYktHAPZJne9h6aBQePnuYBCrHL/MNpFD+6E7pMm44MPFCNvlxiCmlnssxS7JX
	FwN8kf0yRkQxUKa4m1J05WWg4eMwY0iwIrSk85PTDjJ/BK0ZvKqiP84dn/oZvOSxlxmg9vAbeLN
	SgIPrCGfARP8mAiB5Z+wI/w3YBMV8NGryB8x/wwArzRMXTdOOSIHOLtlWcg5urwN6xGbH0x6+Ye
	MM1heISq2G+tETzK3b6EAUpc71vlao20I6WUXgSnaC7v6AXMUfP8sw==
X-Received: by 2002:a05:600d:82f1:b0:4bc:2434:ccba with SMTP id 5b1f17b1804b1-4bc36876038mr96387825e9.5.1797234788980;
        Sun, 13 Dec 2026 23:53:08 -0800 (PST)
Received: from [127.0.1.1] ([130.61.107.245])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c20941asm8405100f8f.12.2026.12.13.23.53.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:53:08 -0800 (PST)
From: =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
Date: Mon, 14 Dec 2026 10:53:06 +0300
Subject: [PATCH] clk: samsung: exynos850: keep APM RTC PCLK always on
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261214-clk-exynos850-rtc-pclk-v1-1-fe2c5f437a2e@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQqDQAxFryJZG5gZrBavIi40xjatjDJRUcS7d
 7TL9/nvHaAchBXK5IDAq6iMPoJNE6B341+M0kUGZ1xunc2Qhi/ytvtRnw+DYSacrikzXVvEEzW
 2gChPgXvZ7nBV/1mX9sM0XzU4zx+bqH2AegAAAA==
X-Change-ID: 20261214-clk-exynos850-rtc-pclk-40db7202ca17
To: Sam Protsenko <semen.protsenko@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 Chanwoo Choi <cw00.choi@samsung.com>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_235311_381820_7D2F9290 
X-CRM114-Status: GOOD (  12.94  )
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

The APM (ACPM) firmware on Exynos850 reads the RTC tick counter (RTC
CURTICCNT) over APB in its handler for coprocessor MIF requests, i.e.
whenever WLBT, GNSS, CP or CHUB power up. The s3c-rtc driver gates
gout_rtc_pclk after probe, and with the gate off that APB read never
completes: the Cortex-M in the APM stalls without a fault and the SoC is
warm-reset about one second later by the APM watchdog. The firmware is a
consumer the kernel cannot see.

Mark the clock CLK_IS_CRITICAL, as is already done for the APM I3C PCLK
and the APM PMU ALIVE PCLK.

Signed-off-by: Adil Hüsrev Tepe <tadilhusrev@gmail.com>
---
 drivers/clk/samsung/clk-exynos850.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/samsung/clk-exynos850.c b/drivers/clk/samsung/clk-exynos850.c
index ebcdde93bd4..51784eb0e84 100644
--- a/drivers/clk/samsung/clk-exynos850.c
+++ b/drivers/clk/samsung/clk-exynos850.c
@@ -681,8 +681,16 @@ static const struct samsung_gate_clock apm_gate_clks[] __initconst = {
 	GATE(CLK_GOUT_CLKCMU_CHUB_BUS, "gout_clkcmu_chub_bus",
 	     "mout_clkcmu_chub_bus",
 	     CLK_CON_GAT_GATE_CLKCMU_CHUB_BUS, 21, 0, 0),
+	/*
+	 * The ACPM firmware reads the RTC tick counter (CURTICCNT) over APB in
+	 * its handler for coprocessor (WLBT/GNSS/CP/CHUB) MIF requests. rtc-s3c
+	 * gates gout_rtc_pclk after probe; with it off that APB read never
+	 * completes and the Cortex-M in the APM stalls, resetting the SoC about
+	 * one second after any coprocessor power-up. Keep the gate on; the
+	 * firmware is a consumer the kernel cannot see.
+	 */
 	GATE(CLK_GOUT_RTC_PCLK, "gout_rtc_pclk", "dout_apm_bus",
-	     CLK_CON_GAT_GOUT_APM_APBIF_RTC_PCLK, 21, 0, 0),
+	     CLK_CON_GAT_GOUT_APM_APBIF_RTC_PCLK, 21, CLK_IS_CRITICAL, 0),
 	GATE(CLK_GOUT_TOP_RTC_PCLK, "gout_top_rtc_pclk", "dout_apm_bus",
 	     CLK_CON_GAT_GOUT_APM_APBIF_TOP_RTC_PCLK, 21, 0, 0),
 	/* TODO: Should be dealt with or enabled in PMIC ACPM driver */

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261214-clk-exynos850-rtc-pclk-40db7202ca17

Best regards,
--  
Adil Hüsrev Tepe <tadilhusrev@gmail.com>


