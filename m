Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6ECF606A334
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 06:46:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QVW9EEDm;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wA6YdMFu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=41I7+FwRaevIki8WN58yzbvMK3E0QAms8HeDBI/bKr4=; b=QVW9EEDmbzNG3a
	dMeUotnuFcNl8sNKlrGyW9587S6KayctyC0n/wpBpo1lrzzLz+kHmryuaR7So4hLlTEsTmBFjwit0
	mERZsKE9zceFo1RTtOAZzzT/TZAJS4R+BwuPXGm9Kky09B0nxRdxAduyE5nzhwLPri0ri3EGyDYvF
	qA4Mt/b9fcgGkHZ9DuvmMGef+O6OeV159ANRsPoNlIeulhVHywdMaKlnVhpl982xslK7nGa5TPAkh
	CkJ9ON4+ZGexghlu78E5mlwOF8SSAIOAojKyD5+W5kLS/df6KJy4zE83tDOHEkdm1U11d4Cf2CwI5
	7/AZNzu1bKylXmEypwgA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfXAS-00000007IPd-3FLa;
	Mon, 21 Dec 2026 06:46:44 +0000
Received: from mail-dy2-x0a.google.com ([2607:f8b0:4864:36::a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfXAP-00000007INr-1cA5
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 06:46:42 +0000
Received: by mail-dy2-x0a.google.com with SMTP id 5a478bee46e88-38753d0732aso1266178eec.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 22:46:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797835600; x=1798440400; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=41I7+FwRaevIki8WN58yzbvMK3E0QAms8HeDBI/bKr4=;
        b=wA6YdMFuVo4fS0LCGwfQp8nQvmOURKe5JaoheNuiazO7lgd4c0ZsGb8spQoEbTJtDk
         PCOX1GZ3Yq3xFvjVeXnYfhUjn7O+NRJHEpDHDlKJ8FSxbyJMVPMpJEmYd6wpSA2C4qfM
         W2FMuBmRf4uOAFT5hn0/kiuYH4EqJZVwcR72yw6EMUV4ldDfwshmuvKmBMduj8i0RR2Y
         MO7mLpTmnIsxhh9eupEpMQmzm4psb3Om3Hw8tufnjL+/uhCgbL0pYe+xJT3Cm3ChmcMb
         VbFmATBZgj8m63L9DLJSfBVNKjSxf2Heqe5MnB7U5OBx74ouvmjt46eU9oE+YQP2PME4
         FhrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835600; x=1798440400;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=41I7+FwRaevIki8WN58yzbvMK3E0QAms8HeDBI/bKr4=;
        b=lcz9STB3wHAR3tx/Dop2ueRWswVdksw7g+Ksno5/90db1hR6Ch8BUdrW2Z0WSAcUZE
         vLjG91t0mjCcDcwWF2d9KhRFQ6KAQ9FbXanjt+j/u+lxtaxNAglsY0BcvIn1ri9TdIn+
         p/vqZ+4yBJDoVnq6SLItqtCE7zADejOwqF35Qiq7Ed7sS20QyGOD19Mz4SQHCHuYhfit
         IAkdLRl8njRRhohXNpSYOAnatOZ/5U8SohcxFrRrBp1vzlOa7lZ6rLqpmEheyU8Z9PGy
         7/DJsnQ8ZIkQQ1yLylQ3od3bNSu5Ls+pnJ3a8/5GpOFyHjJus8oCqsv+DY6ZM6kr0Nc2
         LNyg==
X-Forwarded-Encrypted: i=1; AL+hErGc/H33KnpjwxUguVjSFTTmXwWRRF21l29HwZ7lex8vGO98Q2NPc1Ym5XC5Tu+DQelgqj/IzZcIyR/GVg/0T+ag@lists.infradead.org
X-Gm-Message-State: AB4q+uGedtULy8Mj2Ns0VbrGoY3Q4+uGJs+klGZpZkmQjpTeezgGplaN
	82XDvq/NVWXw6YsDoCE14xPuKR1gIDOqDFYUte0MhKz/cekuNOZ6rK4P
X-Gm-Gg: AZFdTZfngzh+AWRMbtWChIZ15nzCfd7cq48MoKOj2NOQBALGM0ipyqbp/xpYx1MyP8e
	GXUMMuML/t0fmca5LJKPoPLuOH9n/yL9h3LBFPTN6Etbi50NZqdyP2FWsOtN6kRPAjYWNABdhfg
	m55qI/rJDETucNmZUiWj3WIuEwJy2Sq4uyHbnT+HHO263IU7p/Nk6gOhozJ8aTKZ4Gw0SPJETOK
	xFYm0OdsXjqe97hFaOoaH8zXyks/yotrDfQ1/dPJ4On68bsmcwSP1cdQekuasYj7S4kipvjHuWT
	f++qA4tP/60rYUh3llG6ErKTMGZ2zsoV8827yqIisAEzkk5pLOxsDZuIaCETR7cMQVC2suixgEW
	m3ZrAQlswL1wcgjY7Qz/lNe/TQI+uQdNUZzRbml4Nrx7w5o4sS5iwu9u2dBw+USpHCZmW/elAmE
	qme0nhAOcilR18l3+MotTu9wIQTu4KdfoRA6VYk1ZpHm92QzCRN3jSrc+GcBEMtE0fWZLNCr0xR
	JbVBUuBbMCryr3NfMmgFfgc3pQAOsecmf8K8D52sPhM9AcvLgUUJjOeHcPOfu4dl4GOcx7udOC+
	KgLLjjCJfuoF4NZeSmx1i0Zuq4iAEitIUWxXpDp7ymR5+Q==
X-Received: by 2002:a05:7300:f692:b0:384:3123:a0cb with SMTP id 5a478bee46e88-38a9a362dc8mr9703257eec.27.1797835600259;
        Sun, 20 Dec 2026 22:46:40 -0800 (PST)
Received: from MS-A2.. ([38.71.27.225])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3c46ccsm21401365eec.28.2026.12.20.22.46.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:46:39 -0800 (PST)
From: Li Ruijian <li.richking@gmail.com>
To: Adrian Hunter <adrian.hunter@intel.com>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Vasily Khoruzhick <anarsoul@gmail.com>,
	linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] mmc: sdhci-of-dwcmshc: Fix the minimum clock on Rockchip
Date: Mon, 21 Dec 2026 14:46:16 +0800
Message-ID: <20261221064624.129757-2-li.richking@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221064624.129757-1-li.richking@gmail.com>
References: <20261221064624.129757-1-li.richking@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_224641_551801_AEFBCBA1 
X-CRM114-Status: GOOD (  15.55  )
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

The Rockchip driver reports the maximum rate of the external core
clock. Without a get_min_clock callback, SDHCI divides that rate by
2046 to derive the minimum. On RK3588 the maximum can be 1.5 GHz,
giving a minimum of 733137 Hz.

The MMC core then raises the initial request to 733137 Hz, bypassing
the driver's special handling for identification at up to 400 kHz.
On a TL3588-EVM this selects the 24 MHz oscillator divided by 33
during CMD0 through CMD3, well above the 400 kHz limit.

Report the 375 kHz identification rate already used by the driver
as the minimum. This lets the core request 400 kHz and the driver
select the 24 MHz oscillator divided by 64.

Fixes: 49502408007b ("mmc: sdhci-of-dwcmshc: properly determine max clock on Rockchip")
Signed-off-by: Li Ruijian <li.richking@gmail.com>
---
Tested on a TL3588-EVM with RK3588 and eMMC as the root device.
With the same DTB and temporary logging at the point of issuing
CMD0 through CMD3, CRU_CLKSEL_CON77 changed from 0xa090 to 0xbf90.
The mux selected xin24m in both cases. The divisor changed from
33 to 64, and the clock framework reported 727273 Hz and 375000 Hz,
respectively. The card enumerated in HS400 enhanced strobe mode
with CQE enabled in both boots. No scope measurements were taken.

I used OpenAI Codex to help analyze the clock path, prepare this
patch and run the tests.

 drivers/mmc/host/sdhci-of-dwcmshc.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/mmc/host/sdhci-of-dwcmshc.c b/drivers/mmc/host/sdhci-of-dwcmshc.c
index 1ec3256e2db1..66ce9d049ef0 100644
--- a/drivers/mmc/host/sdhci-of-dwcmshc.c
+++ b/drivers/mmc/host/sdhci-of-dwcmshc.c
@@ -439,6 +439,12 @@ static unsigned int rk35xx_get_max_clock(struct sdhci_host *host)
 	return clk_round_rate(pltfm_host->clk, ULONG_MAX);
 }
 
+static unsigned int rk35xx_get_min_clock(struct sdhci_host *host)
+{
+	/* The external clock provider supplies 375 kHz for identification. */
+	return 375000;
+}
+
 static void dwcmshc_check_auto_cmd23(struct mmc_host *mmc,
 				     struct mmc_request *mrq)
 {
@@ -790,9 +796,8 @@ static void dwcmshc_rk3568_set_clock(struct sdhci_host *host, unsigned int clock
 		return;
 	}
 
-	/* Rockchip platform only support 375KHz for identify mode */
 	if (clock <= 400000)
-		clock = 375000;
+		clock = rk35xx_get_min_clock(host);
 
 	err = clk_set_rate(pltfm_host->clk, clock);
 	if (err)
@@ -2060,6 +2065,7 @@ static const struct sdhci_ops sdhci_dwcmshc_rk35xx_ops = {
 	.set_bus_width		= sdhci_set_bus_width,
 	.set_uhs_signaling	= dwcmshc_set_uhs_signaling,
 	.get_max_clock		= rk35xx_get_max_clock,
+	.get_min_clock		= rk35xx_get_min_clock,
 	.reset			= rk35xx_sdhci_reset,
 	.adma_write_desc	= dwcmshc_adma_write_desc,
 	.irq			= dwcmshc_cqe_irq_handler,
-- 
2.43.0


