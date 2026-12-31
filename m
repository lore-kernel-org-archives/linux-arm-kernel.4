Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11D05606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 09:47:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Rr2mVgsC;
	dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=jK2S3iBB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=r/UcM+3DgJEx/3TW6OwR7ps/Z5l5vrLLSMW3oqy20fU=; b=Rr2mVgsC2wwLt3
	c7ijPTw4ifqWiD7hiJxXynn6w8/+yjeGfabaljvH+Ms4YN3brcPggmUx4Af45F/T7Z3CWb8EDMSqH
	UeKIAsRp0wXczkimhcepIy6SuE8Djl+ZV2bd3kbqCguZqMPJ8focfP1JwcSsIRUUuNlmD1Co7OIch
	ESkdVlCTN1a4IC+kau2q/oEZApmDkm8XDHtSKV1A9FUZk0+dzxwX+Km2+gmbFkPrS1rpD9jJIf5iz
	QfsSxSey0EEzgaMg1pG1U8j4eLW/7pG5w3fBLicEIYjcNU/MHTfRfGzB+fr/Cbf1HYHol0yb0ZSg6
	SfLa4k2Ie3XZ06/w1yig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCl9-000000079MI-1bio;
	Thu, 31 Dec 2026 09:47:47 +0000
Received: from smtpcmd13147.aruba.it ([62.149.156.147])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCl4-000000079I2-2SE7
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 09:47:46 +0000
Received: from localhost.localdomain ([87.2.175.133])
	by Aruba SMTP with ESMTPSA
	id jCl0xwck0ct6mjCl0xe4rS; Thu, 31 Dec 2026 10:47:39 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
	t=1798710459; bh=7vLjPFATTBuwNi9GQ90Jvhvo7ZoOVkVbc3MRxXqDVOs=;
	h=From:To:Subject:Date:MIME-Version;
	b=jK2S3iBBNtVou9TLu1XnLs45O/vEAOdYfotebTm7SBjOZ0JXxms7I3cjkHqeoMqOc
	 FnTbteV9gnz+2kb5nUdSDubDaRKeNskIaIRSq5J7ZtAdrKF1fIqQwwqzCytMfWYToe
	 qR5a+lsyE/7PdijD2eZg9sPy0cWWoim4Ad3FdqiH7gmBwZVyPWnTcT1Wi+7a6wJAbZ
	 Pw2SZjN8B43ml+zaPJpi2/ALB8a9b954w/+ys4PrByFtdcPjo0iKt4imWF5NDJ5c/f
	 z3LkcYNunvWx429dNATlsyYPQ6WUslO2n+WruJwTVi2v6Vd5Ghv3ddznRYFKdZcaBi
	 iqR9RRarnWvLA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Heiko Stuebner <heiko@sntech.de>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Elaine Zhang <zhangqing@rock-chips.com>,
	Finley Xiao <finley.xiao@rock-chips.com>,
	Jagan Teki <jagan@amarulasolutions.com>,
	linux-clk@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Giulio Benetti <giulio.benetti@benettiengineering.com>
Subject: [PATCH v2 1/3] clk: rockchip: don't ask a fractional divider for more than its input rate
Date: Thu, 31 Dec 2026 10:47:35 +0100
Message-ID: <20261231094737.1916649-2-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261231094737.1916649-1-giulio.benetti@benettiengineering.com>
References: <20261231094737.1916649-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMAE-Envelope: MS4xfNK0+0r5KSKxARbeNDhlSw2EKir5QOo8rFFRw6P+wCV2QmvOgrLuNgaTdv0nhb/R7cYxS5pO5IiMwfqcyb+770Ar67wvFLc+8q3LSIfhkR4M1etp/Nu+
 ccsAN5WBzsukCxTsIuHOu8r90gIFcuA9m3Io/9xPwS4nFfOQ1j6vFK4F6mj9AHBguuOtz0r9Z1p4jHIVIMQ2C4Uy8RyTKURTGZqNE9enWbjOlMJ4adXn1Neo
 pFVG8tasw4ZwJPrKXjgJncyrq3/OXSqhhh92HDuyoIEqwKH8A2XDfSpI2HPFX6/9FDE3S7qcfK9liy+GA8Yl/D1Kzpj6KmjvZuWnBA7Pt5xtGCAgAuGnR9Tt
 h++V7BsOwlg3vPs9JpZOZfBs1Q8lH6cvJXea3pmOeVpmUHFyTd9wDujUjsjMGNJarUC9HIjsGFwa9HPVViD4VSUJI8a+qlqssHseOCoi101um5lf8CVdi1p9
 jNPYDtbxObmTaH4Kf7c6/+x+0n1hinpGXGX3PlemaAbUOaRkVsS8iuC0bs92pauv6H6tfYxqyjIdEfqRxYihXGgZavG+PC8XI1xbQ29UyBduW2aImJqPe8S1
 FzjBGd7hKjTx0NyLWlBCsV2h6RK49EAfSjRylpmElhXYyOckxfCbIlfQKr3g4O91HEXi6WUwsEqdNRFpWTOLAnYe
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_014743_346004_8152D0F3 
X-CRM114-Status: GOOD (  10.78  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the requested rate is higher than the input rate of the fractional
divider, "*parent_rate / rate - 1" in
clk_fractional_divider_general_approximation() wraps around. The rate is
then shifted by 48 bits on 64-bit and the result is a divider of 65535/1.

This happens for example when a UART asks for 48 MHz while its divider is
fed by the 24 MHz crystal.

Use the input rate in that case, it is the highest rate the divider can
give.

Fixes: 5d890c2df900 ("clk: rockchip: add special approximation to fix up fractional clk's jitter")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 drivers/clk/rockchip/clk.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/clk/rockchip/clk.c b/drivers/clk/rockchip/clk.c
index 8160e07ed102..bb148737b5ae 100644
--- a/drivers/clk/rockchip/clk.c
+++ b/drivers/clk/rockchip/clk.c
@@ -195,6 +195,10 @@ static void rockchip_fractional_approximation(struct clk_hw *hw,
 
 	fd->flags |= CLK_FRAC_DIVIDER_POWER_OF_TWO_PS;
 
+	/* The divider can't multiply, its input rate is the most it can give */
+	if (*parent_rate && rate > *parent_rate)
+		rate = *parent_rate;
+
 	clk_fractional_divider_general_approximation(hw, rate, parent_rate, m, n);
 }
 
-- 
2.47.3


