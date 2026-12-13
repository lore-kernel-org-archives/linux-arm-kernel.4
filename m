Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9057C606A330
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 11:26:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D+FlYopH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QejjYcu5OHLFF9Kd3g5XtIaMErZGUBVF7h/gqY0ikCE=; b=D+FlYopH6OJMCK
	2U0XobflhN7xL7QpoJHcVqPNN0DGPttsEkqTeqhjdZIspnMkLj5xUs0HFOEwFhxPlgLbMbfYCvEKw
	v31+M1F3uZd0zCvcK6MrcjRszbcJR80pryJW8R9U3QVVkKVJSnTCOhTPby3B8TdMfSw9ZMc6YGD5h
	7raqwwxaTG5sBrMDcD52UzokL9reOPHyY+UICFVxNMYBiH8AIgS+0Qf5afnMphpPSW7/cq7IpTgdA
	bYji/yGKH8kD42kGls7BDwS8GAorRAuMyvViD4oN9l4Kuex6D1d4alVoRwfsZzhmo08cWryzHGHzQ
	z4nHQJ2s+kpihLQwSvAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchiY-00000004hh6-29rY;
	Sun, 13 Dec 2026 11:26:14 +0000
Received: from mail-wr1-f51.google.com ([209.85.221.51])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchhg-00000004gbd-3X3L
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 11:25:23 +0000
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4c84abcb549so1662587f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 03:25:20 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161119; x=1797765919;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QejjYcu5OHLFF9Kd3g5XtIaMErZGUBVF7h/gqY0ikCE=;
        b=X+GjAik1qsgL4bsApcGIrJHtPhABjDQqowbT3FjYFSRts3E5o/yKiopXhcla8jYXmk
         tFJs0+zeAUxF5N+sTbXRbkZiZnAIEjE9vXkOAIUMEoDK8eSUDcIcyYy1fpgaIUllrSYJ
         77c2752S+cMkVg4HoTMqbmxSofMW8JtLn1PEclJJafKT6wCisosewgHj1RcBtykl7K9Z
         YLW80P3ZQegVlj9oYmFgn6QHi8ECmI3bECxqRrTg822dzbM1rGpDoq0TZ4uxH5W7s+8t
         iSNNGWjxMWwGl0PHXIHhHPjDe7HT1V68rv7vmC0rfcQK1i0TW+4ZCAJR6S1aBEffPRjz
         RIaA==
X-Forwarded-Encrypted: i=1; AL+hErHEQxV/T6hpPFzTpwc6ae2z3+ZJJ/FHl4VSCz/S2ejDjAK9us7bxIeBPh/9f7BA4x2EEyjtosCOt3PhYJmUKEOF@lists.infradead.org
X-Gm-Message-State: AB4q+uFbCv6ABR8oPMWiF04wzMP0M/oErreW5NTdQ2cNK/jWSGmrAskN
	/MrI7zCOb0prbrjCFAG9JokGRmmpOsbcetGKVZJ7jnzIiCyIW3OGrcvq
X-Gm-Gg: AZFdTZcinO2WQmrIxZB1dqGLz5GPGrtxiWNzFIfBrDXqF2zA6C0K5mjLcHLiL4prGUn
	585cAamw0YuiRhjgVYLIMaV2HKI+rpsTGaR8RzGsg+ysvV8yVf7he2VwNxBRBrq6XXb198eYybq
	xCOOyp/ijP8hCBWTxJeKv7MejgTUF+jAGKGo34ihNMcrUOuizf/u18btZUfcYny77gCIxfz/lBw
	jDnau6jrEviRswyCLlLS4KFXJ+OtXG/H0xQCSszV3s/wKEb4T7Ye1K0TesQK4nZusftdyzgocbU
	0tG7CaaAm7tRpoE+I3pmszy4NEgDnQXjIY6hLzWn2afT8w+n3OjQL+ghbHP/uXUa93vdMWnKFEF
	yv4qNREzz6vMhrO4DiRaJs9a3ix+DJgj7oRd1mKxVhDdX+WPv9pG9uGfxjtBWHHk1gUueZjR2Qu
	GQ3l0+1SZ9kiO4sFf+RhyoCBLeDTfVmqZInMAZGKA0lILieQRtVWXLQbYFp4y9P1WhqNePuz9UE
	y0SZbbPzNGc+Y90ndd087T5i5pGEF2mrvUbMecTl+zVtKW1FR08zN0YV7qQjcb/lb/kfKhooJJh
	96VEp1QMFoJUH9x1dKSnu8v9yHgDVaimDxZP3Gl+u7Qvq9lRGwauj5Beor2KgH6gpg7ozGsAnE4
	ze8MgIuy1UDzFf6ub1rE9b65b
X-Received: by 2002:a05:6000:2506:b0:48d:ff71:dd87 with SMTP id ffacd0b85a97d-4e4e54927a9mr7485079f8f.17.1797161118869;
        Sun, 13 Dec 2026 03:25:18 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:18 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 09/10] clk: meson: t7: add a rate table to the PCIe PLL
Date: Sun, 13 Dec 2026 11:25:08 +0000
Message-ID: <20261213112510.961141-10-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213112510.961141-1-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_032520_997470_66A51326 
X-CRM114-Status: GOOD (  14.70  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The PCIe PLL of the Amlogic T7 has no list of the rates it supports,
so every request to set its rate, or the rate of a clock below it,
fails. A device tree that asks for the 100MHz PCIe reference clock
with assigned-clock-rates gets an error in the boot log when the
bootloader left the PLL at another rate. When the PLL is off at boot,
the request is ignored without a message.

The PLL runs at a single setting, written when it is enabled.
Describe that setting, as the G12A PCIe PLL does.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/clk/meson/t7-pll.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/clk/meson/t7-pll.c b/drivers/clk/meson/t7-pll.c
index 0a622f45fa36..029bde5d13ee 100644
--- a/drivers/clk/meson/t7-pll.c
+++ b/drivers/clk/meson/t7-pll.c
@@ -312,6 +312,12 @@ static const struct reg_sequence t7_pcie_pll_init_regs[] = {
 	{ .reg = PCIEPLL_CTRL2,	.def = 0x00001000 }
 };
 
+/* Keep a single entry table for recalc/round_rate() ops */
+static const struct pll_params_table t7_pcie_pll_table[] = {
+	PLL_PARAMS(200, 1),
+	{0, 0},
+};
+
 static struct clk_regmap t7_pcie_pll_dco = {
 	.data = &(struct meson_clk_pll_data){
 		.en = {
@@ -339,6 +345,7 @@ static struct clk_regmap t7_pcie_pll_dco = {
 			.shift   = 29,
 			.width   = 1,
 		},
+		.table = t7_pcie_pll_table,
 		.init_regs = t7_pcie_pll_init_regs,
 		.init_count = ARRAY_SIZE(t7_pcie_pll_init_regs),
 	},
-- 
2.56.1


