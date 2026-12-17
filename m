Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 039D4606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 07:07:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gv8JfRLr;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VwT5vapY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=JF/yfQDzFOgrmceqsucw/FcnZkdnYEqPA1OoTgqQ+Ag=; b=gv8JfRLrjYlLZmy9Xjd7fmgASn
	EHQlZdh7SfgwMLV/fAsgT1T8m7dIrae9ZrkS4u6vz0wTyVdMIcCVYSr/Agmy2vvLy0gTbFiZGR4nT
	BdefuBRCq7uVF65eLsz1R7u3q//KpcOdC9glZV04ucMQPgTKDrktq8z1m3am9l5VCPxwWOM7t+kHL
	yYT/CtBr6yh0gnNVtm86y8UqtHXGPhtq8SrCDBLQ2e8fsScfKnGEaIMukAUDOwcilb2+KmniQxwUY
	c1zh3a7QOpSdxaNJL7p7j7QfrGyMQLGr9bK0KBzy54hQv8ghWDi61ErI63aSkaUgyhmVNkvm5rZ8h
	7W4vvPJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5aM-0000000FuYT-2TKt;
	Thu, 17 Dec 2026 07:07:30 +0000
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5aK-0000000FuXJ-1Vzo
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 07:07:29 +0000
Received: by mail-ej1-x62d.google.com with SMTP id a640c23a62f3a-c5588e01920so151537366b.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 23:07:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797491246; x=1798096046; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JF/yfQDzFOgrmceqsucw/FcnZkdnYEqPA1OoTgqQ+Ag=;
        b=VwT5vapYSK4YiOaHj6evpg8cP5fJyGwReSQrNlUa4BAwfh1yNguvI3EVJ3c8eBzO7h
         u1CWjxczeBDyRHsdkMRGKAiA3+NdHIoGmZEgvD8nCXc3X0GLLnfoxWZTI9unurqGVAU+
         ung68BTgrToMaNkaltgMzuuM7gB1dQa8VpWTFapLZKSa89uhjoQepzw5/YW1mrdTq6hp
         wFnmLGHbc15tysDZIZtqQBxYS+tiPbzqG3mdmeZjZhbRfMikAU3XYreWEsWT9TMgfwVH
         /s7PKl8NN9QX0Dt26lkcu832pzCuqdaP3o+vKSVPrm7W73lQRlHff0Fw0ZvhQM2J8E20
         xlCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797491246; x=1798096046;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=JF/yfQDzFOgrmceqsucw/FcnZkdnYEqPA1OoTgqQ+Ag=;
        b=vgRRrettmMmS7QYI00OfvLJS/y6ihGlgOkb0mcCDvsn9NOzj9ubUy+cN1fZ4E9//a6
         yP19xAdbzuVo85RD+QcN7IULJ7i8DHgWlpzUFy2K/HiFsn+bVxAQXeJrpLa/tIlGUTdg
         NDrPqWT30XrEhgA0fCO6cshfmAZjpzYMSlqPe9XY82PvT2aVFzw/saZ5A/sN9yCcMJ9z
         GvxUbHG2RyH2XdKTIICkiMjIYrupp2YHq2OTkcUDjHAb/WbketNgRu6mV+yjvqdOBh2i
         qyvyhUwaVpGIbVunNCwYw/s3c2XsmFfACJ5FLPXiBGDJrMA/IasueEz1/Hn2wcaPtH0r
         G59Q==
X-Gm-Message-State: AB4q+uHUsfmktAJWHakELRNMMQPQl40lJcVNLqBPfwKC/4A9X9K4ge8t
	ThaoF1DLkcsmpyduqpYeNQNt/IeSSK9qhjVsvDowaLxVhRKL6sj+sX9C
X-Gm-Gg: AZFdTZdXSF3PxFTYIFiR7ZqFbZzhJ1MqTx6KZ5Q7h9DpPxYe4M3CT0IPkz7LCnCEUBN
	7Mo53n+7+RUDpDDclwFpTT+gAZplcypQkMgQC6bDqWiqN8xzN6gpglfSKi6ZObcwKqXAgeDTCwJ
	rUb7EUoeKOZcHrUaRLjykl6+40xaf4TFR2HOtcYj3DaokYtsg+5LPTsIKfkFIygMK1DN+Ubipli
	2fxgYcNlJNaGBfZlnau47Vj5wQLYud7cydrggoA3DbynsgpAEpnwzFF9YL/Ajf4zVuU3dHB4H3Z
	GBZDVkgQal+ioYgAf8DgVH/kMDcWs2Tt9zyKP1KaD/ROz8u93Gcleiup5Irf6u6TqRbRrCIuiT0
	st/KqY8WXyHSraHdMTatIjaOKDay1tVmM38Iao1CCHJc2M8iS+9FfCKRP+Hj7VXb5ctsOQnb3Qi
	FcDBe6D/9niKZ2Of455kvjQd47g39xQgOHNOsnW+oll/iMBAhVXVWf0/3CimjDXUET83OD9Po2j
	xyx6l+WGJFgSImdKdptaMg/lknahz12f0CkqWRrU8dFBzfSW8C4uupV/nEk4VhgIkuaJkgthisE
	j9BVfe7MbyHYaHZFcGzp437q1ERZRMIRJNPWuBUgaggMBQUaptkrZwNZU/8BvY8Kqq5+B7Nl72G
	w
X-Received: by 2002:a17:906:794e:b0:c56:854f:f80 with SMTP id a640c23a62f3a-c56a36d9d72mr65605066b.10.1797491246042;
        Wed, 16 Dec 2026 23:07:26 -0800 (PST)
Received: from [127.0.1.1] ([195.155.168.196])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e90815sm144427666b.17.2026.12.16.23.07.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:07:25 -0800 (PST)
From: =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
Date: Thu, 17 Dec 2026 10:07:23 +0300
Subject: [PATCH v2] clk: samsung: exynos850: keep APM RTC PCLK always on
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-clk-exynos850-rtc-pclk-v2-1-07194bd01b80@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNQQ6CMBBFr0Jm7RhaQYwr72FYlGGAKrSkRQIh3
 N0WD+Dy/bz//waenWYP92QDx7P22poA8pQAdcq0jLoODDKVVyFFhtS/kZfVWH/LU3QT4RijLK2
 rIkikRAGhPDpu9HIMP8sf+0/1YpriWjQ67Sfr1uN5FtH7ezILFNiwpLzJLoWS/GgHpfsz2QHKf
 d+/MH6wZs4AAAA=
X-Change-ID: 20261214-clk-exynos850-rtc-pclk-40db7202ca17
To: Sam Protsenko <joe.skb7@gmail.com>, 
 Alexey Klimov <alexey.klimov@linaro.org>, 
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
X-CRM114-CacheID: sfid-20261216_230728_420803_52D8CFE8 
X-CRM114-Status: GOOD (  15.42  )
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
completes: the APM microcontroller stalls without a fault and the SoC is
warm-reset about one second later by the APM watchdog. The firmware is a
consumer the kernel cannot see.

Mark the clock CLK_IS_CRITICAL, as is already done for the APM I3C PCLK
and the APM PMU ALIVE PCLK.

Signed-off-by: Adil Hüsrev Tepe <tadilhusrev@gmail.com>
---
On Exynos850 the APM firmware periodically reads the RTC tick counter
(CURTICCNT) over APB. gout_rtc_pclk gates that bus access, so once the
clock is disabled the read stalls and the APM watchdog warm-resets the
SoC roughly a second later. Mark the gate CLK_IS_CRITICAL so it is never
turned off.

This is a single-patch resend addressing Alexey Klimov's review of v1.
---
Changes in v2:
- Drop the "Cortex-M" description of the APM core; I could not confirm it
  from public documentation, so the comment and commit message now just
  say "the APM microcontroller". No functional change.
- Link to v1: https://patch.msgid.link/20261214-clk-exynos850-rtc-pclk-v1-1-fe2c5f437a2e@gmail.com
---
 drivers/clk/samsung/clk-exynos850.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/samsung/clk-exynos850.c b/drivers/clk/samsung/clk-exynos850.c
index ebcdde93bd4..a97098a1331 100644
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
+	 * completes and the APM microcontroller stalls, resetting the SoC about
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


