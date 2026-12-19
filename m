Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2EB0606A333
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 11:34:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wDaOMqxW;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=mnlsPYeS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/xMFVQw2qHZTU+Q5P4mvxG01z4nMZUTeM+qQevn6eLc=; b=wDaOMqxWd79WDq
	tjRtbzilzgfKhMt2Psn+Nfti1uvPOCiUYnKiQbeamBOOutIYs/L/gXxSdxEo2HQWNeZahZBslUT7x
	+Oa2dWPQSV0n4wSUQw8CWj9DMYapFzmlQMl0tLeBC6vyqymm+0vj/JJouZtJ4uVU+0XofmkmvCLYg
	mEcv0buA5rB4JgnOAFODw8oBKm/dX1hvxfvaUNTbTIhcjWB2l5StQ7URk4y3FA7nRda44+sjFGRoM
	Y5aHBRGDaNy3JzJ0vTlsBCn2OerFFaNfqrSKEmJnR7KhuoAqzd18ctc7F838pmUTE6KYhs28sA47d
	etq3ry+ZMeW9qHn8icZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeshL-00000004hUR-3Wqd;
	Sat, 19 Dec 2026 11:33:59 +0000
Received: from smtp.cixtech.com ([140.207.15.114])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeshA-00000004hMf-2yY3
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 11:33:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797680146;
	bh=/xMFVQw2qHZTU+Q5P4mvxG01z4nMZUTeM+qQevn6eLc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=mnlsPYeS7/cvMAhN7/etu/5VS3BWawwP8b61DM2SoV32E6E2QYnrXtkesatMPSp/Q
	 yOdhjCIQzNPdJdLNlf4UPj68jJfV7NaKHVMJXSsqfRjLO4syEA3Z1fDrHdCbSXLxR2
	 PSan+V43LBwEBnkawZc3eM3CMCXQL9ubHEa+i1LFWQr5yGjZ5MO0uRDjINhX9n16zI
	 EN9fJor1zzV5iotGcyLnTKcnD/UsusimCXa0PYKnfFsmCRb07wtMNHWGuZkKXJRxZV
	 HAeyARlAtLAzaSg2ksnqxhD4LVD/hsY1xIpIjJt4JAFRADOw3l1F9wjUEttvjmOjN0
	 iMh8mWXDs86iA==
From: Jelly Jia <Jelly.Jia@cixtech.com>
To: vkoul@kernel.org,
	Frank.Li@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	robin.murphy@arm.com,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	tglx@kernel.org
Cc: devicetree@vger.kernel.org,
	cix-kernel-upstream@cixtech.com,
	dmaengine@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jelly.Jia@cixtech.com,
	linux-clk@vger.kernel.org,
	joakim.zhang@cixtech.com,
	radu@rendec.net
Subject: [PATCH v6 3/6] clk: cix: Preserve Sky1 AUDSS interrupt and reset context
Date: Sat, 19 Dec 2026 19:33:16 +0800
Message-ID: <20261219113319.2901444-4-Jelly.Jia@cixtech.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219113319.2901444-1-Jelly.Jia@cixtech.com>
References: <20261219113319.2901444-1-Jelly.Jia@cixtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_033349_389413_42CED934 
X-CRM114-Status: UNSURE (   9.87  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The AUDSS CRU saves its clock configuration before runtime suspend, but
the save list does not include the AP interrupt gates or software reset
state. If that state is lost across a CRU power transition, restoring
the clocks alone does not restore the configuration of its consumers.

Add INFO_AP_IRQC and INFO_SW_RESETN to the existing save and restore
list so the interrupt gate and reset configuration is preserved with
the rest of the CRU context.

Reviewed-by: Brian Masney <masneyb@kernel.org>
Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
---
 drivers/clk/cix/clk-sky1-audss.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/clk/cix/clk-sky1-audss.c b/drivers/clk/cix/clk-sky1-audss.c
index e096b8121df3005774a6c744f6b486f842bba4af..1da86f6def4f71c828b2399117c9edeea95bff5a 100644
--- a/drivers/clk/cix/clk-sky1-audss.c
+++ b/drivers/clk/cix/clk-sky1-audss.c
@@ -18,7 +18,9 @@
 #define INFO_CLK_GATE				0x10
 #define INFO_CLK_DIV				0x14
 #define INFO_CLK_MUX				0x18
+#define INFO_AP_IRQC				0x54
 #define INFO_MCLK				0x70
+#define INFO_SW_RESETN				0x78
 
 #define SKY1_AUDSS_CLK_PARENTS_CNT		4
 #define SKY1_AUDSS_NUM_CLKS			(CLK_MCLK4 + 1)
@@ -28,7 +30,9 @@ static u32 sky1_reg_save[][2] = {
 	{ INFO_CLK_GATE,  0 },
 	{ INFO_CLK_DIV, 0 },
 	{ INFO_CLK_MUX, 0 },
+	{ INFO_AP_IRQC, 0 },
 	{ INFO_MCLK, 0 },
+	{ INFO_SW_RESETN, 0 },
 };
 
 static const char * const sky1_audss_clk_names[SKY1_AUDSS_CLK_PARENTS_CNT] = {
-- 
2.54.0


