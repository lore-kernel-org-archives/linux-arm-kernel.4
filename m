Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 211AB606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 13:17:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iDRWUYdf;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P0uUrAhV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=fKtJ9wcD3EuR/viX+jfB5xGOpmt0YI205nPgAomelRo=; b=iDRWUYdf6l6bSzSO2afeH6lXjq
	XTh3cALTfPNWTW8JZSwYe7FSaFihboSM6TjXl+HV5HFW8S/w6t/ygMgwPLTSEctoruPnXzKMIiCQC
	A8yWLwhZIJDJZRRBm5ss6cDo1fBfV7OsOHOWj9GfgMAbt0QVZo0FHWwEoKuqzrHUdSgL8ZBhLjo2g
	UQm1xefxY0jO6oYiZYFYy0VoZ3ijP/L3ZbtUoPWgXHRfX11TFBT6lPsPhJu5wvBEg2VMXX2E72OkL
	yRkGIzv+DDW5+Qb/8VHWobM8XI6j8/KA/XVXlokZzNH0bqDH2OnPAdXHLVxjgN31VOchFDX8ukzZo
	MuRG0ZQw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgigy-0000000FBsL-05W4;
	Thu, 24 Dec 2026 13:17:12 +0000
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgigu-0000000FBrm-2oRW
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 13:17:10 +0000
Received: by mail-ej1-x631.google.com with SMTP id a640c23a62f3a-c56bf0629c1so503431666b.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 05:17:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798118226; x=1798723026; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fKtJ9wcD3EuR/viX+jfB5xGOpmt0YI205nPgAomelRo=;
        b=P0uUrAhVlaSAmvrRk2sE+VkKbPRXsnqaa9hRsKVuBj1kFN10OO5SfoqHh1umi0yuB/
         Z26e3kAoem7Gn2O1gW/QZx6VpRl0OrxDgiVQtcF1Uxn/ZXJ2ExUvSBB7nWyC8IMmlPfu
         I0zo0H77XHVLGfYWpsGbdUKELQNdrjY16OIeKM1k6i/c2l8S5pKEltMffPKSXfgxFQyF
         vhzfk1br9dHFREQclxA14G7+6LvhjmeVpYB/ao5Wb8XT1aRn5h/l23VrVgMh1ronl6ic
         jUwkEY9wNLY8Fx8mU+EJu0GP4htIEJ19185K2G982ED879T1lbSDnGQXQgPpdLuuQzeu
         afcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798118226; x=1798723026;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fKtJ9wcD3EuR/viX+jfB5xGOpmt0YI205nPgAomelRo=;
        b=gcFkN/qpHuK02Ehfg33Bd1iz4SP5tZTNt9mqQQuoIiaOSaiEdLtGC3W1aefRpacPOh
         uDwxYQiQKNx/qJVGrXJbkrf/SuTQ6usK/wNnc0Q3sVXN3wiYRnrhB0fu9Z2DZOeLkJiS
         qq+joTaU960CoYcEwRU5n+wgdyxeHyNosNrCgV3A+aj+qrbL3Ns7/9wj6WB2xlQfPFlQ
         Q4z4liVpCESAefb+5Jc2anySY3+BJh5WelNNa7g0QsbW2D0Lk88f+ju/zuR7WSo0quoE
         iFSxylHrqGYudwXRy5pW1h+4cHhwLboRXjZet1C9YWAhk1nmQYZdyNJiWqSM6Ka0hydN
         8upQ==
X-Gm-Message-State: AB4q+uG1BJbBniG7pYQuvM+nFjELVVqnxBPXme2gSqc/zvYD4ShsCJRJ
	b0+I+F7d+i7DeHPghN5OHLQzNZvEpZZkUaZMeUs5Cqv857vSYLvXkQi4kVd91A==
X-Gm-Gg: AZFdTZdMyhi7b8bJMrUcY3W9Iqf0XtKbPkzOA0Wr1SMrHOAVev5Y+ExlFrdLM3lh+LR
	we/+UVjoG6O6niY6kW2n/cvKPaiExlT4LQ86ihrUBTIdjl19GfHTYyyIchiPwQOnsZShHaTBvxX
	TNNUtptdiwhZFOBXUg8yFEJUOX+Z4niyzpad+ixtpz/h5w5ne6dyADyne4xARGkozGds0ow0buJ
	GaIZhBqt8I2ATVi9+iPJ9oRSgSVagVYjLvuCpIKxYKfyVww8zDiBBE/cmn1yM1Irp/wT7ZyUzH1
	9Qc3xdj9AWGqSlNnL3EmLcNSfpm3TXdM7eSX/qS5qZRX37JaQyrA/7cMN5gJv9p6wWqbMfpcxY1
	9jCgAvpvo709AaNNkyU6IFT6RUWXqHzykFhjilmpc4W/nHFR9DJkwF+BeflcKOokMZsOzPDvs6Q
	f1h/eRMsCy5Q/5NN7wTqeVdHicmlTZQ7n8rtbMDI/kyiJldUq5vq9qnfPrblm3X+smDj29FXUSf
	LDmCPXbk+HoL7rVr6qhBMLUwTp06L9P/PMsVTUyecTBdfH1vl4foIO7AF3DGlqnMbIU1WybxPB0
	ori/y5TniRdqMHWjEy6fP4UjW6gdbW7K8H3kSvM7HFePShXpGsSLbe1GPH/Uida26GC3i1QKwEV
	d
X-Received: by 2002:a17:907:3e85:b0:c59:b221:e1ed with SMTP id a640c23a62f3a-c59e126d823mr690074866b.10.1798118226210;
        Thu, 24 Dec 2026 05:17:06 -0800 (PST)
Received: from [127.0.1.1] ([195.155.170.199])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3168sm432640166b.35.2026.12.24.05.17.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:17:05 -0800 (PST)
From: =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
Date: Thu, 24 Dec 2026 16:17:02 +0300
Subject: [PATCH v3] clk: samsung: exynos850: keep APM RTC PCLK always on
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261224-clk-exynos850-rtc-pclk-v3-1-3100b968f26c@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNwRKCIBRFf6VhHQ0ghrXqP5oWgE+lVBwwRsfx3
 wPbuGlanjf3nbMgD86AR9fDghwE443tI2THA9KN7GvApoyMGGFnyijHun1hmObe+iIn2I0aD+n
 ESalEHGlJBYrPg4PKTJv4/viyf6sn6DHZ0qIxfrRu3sqBpt3fSKCY4gqYziueCcngVnfStCdtO
 5Qige014qeGRQ0R9MJVSagqyF6zrusHHxifbBUBAAA=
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
X-CRM114-CacheID: sfid-20261224_051708_756573_324A794E 
X-CRM114-Status: GOOD (  16.61  )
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

gout_rtc_pclk has a consumer the kernel cannot see: the APM (ACPM)
firmware. In the handler it runs for a coprocessor MIF/power request --
i.e. whenever WLBT, GNSS, CP or CHUB powers up -- the APM reads the RTC
tick counter (RTC CURTICCNT) over APB before it issues the PMU grant.
(The APM emits no log over any channel, so this was found by tracing the
firmware image statically, not from a device-side report.)

The s3c-rtc driver gates gout_rtc_pclk after probe. With the gate off
that APB read never completes, the APM microcontroller stalls with no
fault reported, and the SoC warm-resets roughly one second after any
coprocessor power-up -- deterministically.

Mark the clock CLK_IS_CRITICAL, as is already done for the APM I3C PCLK
and the APM PMU ALIVE PCLK; holding the gate on removes the reset.

Fixes: 579839a918d7 ("clk: samsung: exynos850: Implement CMU_APM domain")
Signed-off-by: Adil Hüsrev Tepe <tadilhusrev@gmail.com>
---
On Exynos850 gout_rtc_pclk has a consumer the kernel cannot see: the APM
(ACPM) firmware reads the RTC tick counter (CURTICCNT) over APB in its
handler for coprocessor power-up requests. Once rtc-s3c gates the clock
that read never completes, the APM stalls, and the SoC warm-resets about
a second later. Mark the gate CLK_IS_CRITICAL so it is never turned off.

This is a single-patch resend addressing Alexey Klimov's review of v1.
---
Changes in v3:
- Expand the commit message with the ACPM firmware trace Alexey Klimov
  asked for: the APM reads RTC CURTICCNT over APB before it issues the
  PMU grant on a coprocessor power-up, found by tracing the firmware
  image statically (the APM emits no log). Drop the "APM watchdog"
  attribution for the reset, which is inferred rather than measured.
- Add a Fixes: tag for commit 579839a918d7 ("clk: samsung: exynos850:
  Implement CMU_APM domain"), which introduced the gated gout_rtc_pclk.
- No code change from v2.
- Link to v2: https://patch.msgid.link/20261217-clk-exynos850-rtc-pclk-v2-1-07194bd01b80@gmail.com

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


