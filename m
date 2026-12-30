Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A47B2606A69F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 12:16:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e5mtE9qf;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NTO/r4X6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EDWafYjn9NQ44+57PKYHBKeEOCxbCzIZapa2V7D96ug=; b=e5mtE9qfTr9DO+Ck9NtFtIM4Fs
	eJ82ujBY05ygrOrqCx7xvFfMaTKjAm0Wvx3OH6H7lg8RagXJIMsGdbPwed1pRaNxXcL/Mca/4JgCb
	p+SgQPrAwO4rzDY4hbuEkJ1frvOMcL71Xd+lZyxmCfCPUr4RfZ9l8TOd8xHBbbZaB3ngnm48PHaRO
	11OTzaxdMW3Z21ijsrEpZLoGKdEnFkCUVlA8wA9gPHxwZw8cfQmmzeE4cKPlt5B6tZwmeittJSFTi
	p2C4oxvNA0It9PaaWs4s5xdbp7UY5o8uvzSofDIUygqhCrHw1C911LcF+avLDlz3ebFEPzPhxu9FE
	gujOq/sg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xisbD-00000005ZSe-20dC;
	Wed, 30 Dec 2026 12:16:11 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xisbA-00000005ZQV-44eF;
	Wed, 30 Dec 2026 12:16:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DA94160EE8;
	Wed, 30 Dec 2026 12:16:07 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798632967;
	b=n4AzO8jk8tEJZ4cSJAs3yOunfCQlvO7j8+IUv4ZQSPrxUtoF14HbOavZ6JqOY1rzC9UK
	 zSN7SNCwrKepH+sz6OmXg+ThwIKq+Uiu5bMXZJZ/uqzSgLGKiLXWleWfYVy92k7rKRPgh
	 rxRoGy8sjBCsUA1i4F0rznYvtkUVDwfdrP22Ts8EJrnRhq41IFt01K9ynDbgeU0ksS3iP
	 5ORB4y8pUSKMCTKzLNuT97i5cj0YLpW3ZL5b2S7Sd7Bn4+9uQJR6RIcNnIKBhld25DRds
	 M8UjXH8T/EZ+oKWkukFmBIfEKNgNsd+QcYI6+RA/Lf+B7U2O9SUknWltkwcplGIekXQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798632967;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EDWafYjn9NQ44+57PKYHBKeEOCxbCzIZapa2V7D96ug=;
	b=FUN4oOW7fqRL+5g//70qBtwWZiCnruxaeCprKMF5TzFT6f5+I79N48BjCnCZdRPtgOcV
	 t0QqZZJ9c9Q7ye7RTADIJrFHO6wKaKyp0ymy7W0n/FW0Fq2rUFC8oAegXZmodlw+hNd63
	 Ae2SSGLH37mr9fjt+FJ4RlJr0EM3ieUSTgwdJnAuwWY0Ezopes5JdTWHLicub9ZL6tKjD
	 jqzthH2m7qNoxAIiH2iJ1qdsDmNuwlfudAVlM3PgKzUIhtchQMWfRz7Nflwv5EDov0GyC
	 7RjY5mRg8bxnQZf1JmflZaKjtD5sU0OfHfp00vDIHVnc9NSZK/iEcW4HJWHVppikqJw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B96AB1F000DD;
	Wed, 30 Dec 2026 12:16:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798632967;
	bh=EDWafYjn9NQ44+57PKYHBKeEOCxbCzIZapa2V7D96ug=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NTO/r4X6PpQNGJJhlcjmdrfjedMQHzl0HjltcPdACppRDNBJTnLbFZNjbhsGWp6bf
	 h3Cb022wlgclLWBbK1Kuc4FiEQMQWuGx1uk/BS+1wLzrsIpUugp9n38PyM1dEqk7gH
	 BU6F05zZhKMdBUX8DTgHUC/qUUx1ms2ml+itg3I1z9S7ghgMSaeUr3Sy3tmqieTb0r
	 XUOsqrJS0/dzJ1DkVVKS5TtVjyWyFO4UzF3u3Mkm3WvYtlo9PqiIp+BjDg6FZCujNN
	 XmAiCaxS4qXU7ovfj89tXzHgHKgAkh1smbM+zpL3DBeOutFrkAYtyaPJ4wuj0LFFZu
	 Ulac2ME5hjyMw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4154858ADE;
	Wed, 30 Dec 2026 12:16:06 +0000 (UTC)
From: Jian Hu via B4 Relay <devnull+jian.hu.amlogic.com@kernel.org>
Date: Wed, 30 Dec 2026 20:15:40 +0800
Subject: [PATCH RFT v5 01/16] clk: divider: Fix a division by zero in
 divider_ro_determine_rate()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261230-meson_refactor_n-v5-1-d2400c9284d9@amlogic.com>
References: <20261230-meson_refactor_n-v5-0-d2400c9284d9@amlogic.com>
In-Reply-To: <20261230-meson_refactor_n-v5-0-d2400c9284d9@amlogic.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 James Hogan <jhogan@kernel.org>, Michael Turquette <mturquette@linaro.org>, 
 Haojian Zhuang <haojian.zhuang@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
 Arnd Bergmann <arnd@arndb.de>, Rob Herring <rob.herring@calxeda.com>
Cc: Carlo Caione <ccaione@baylibre.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 Jian Hu <jian.hu@amlogic.com>, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798632963; l=3340;
 i=jian.hu@amlogic.com; s=20260415; h=from:subject:message-id;
 bh=+9oUUGEydTYi/5QSAoV/GIW7PozXnzOR+RxcF15P8bE=;
 b=taHqimz7ikQFN32f4ZRA6pmdn8VBb6fnVKXuVqXSTNiERHaSvefbpR3ZDJEZWV8f4JXPy4YyG
 ftgOp7oXy3ADQp0Xzs2S24FikPluE7DekWnpIG3t53ZaoRMkTmxWYli
X-Developer-Key: i=jian.hu@amlogic.com; a=ed25519;
 pk=zHUE+rNtH9z+Sb8au1/elWknjFQmy5QDVkBoxleuOIA=
X-Endpoint-Received: by B4 Relay for jian.hu@amlogic.com/20260415 with
 auth_id=735
X-Original-From: Jian Hu <jian.hu@amlogic.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: jian.hu@amlogic.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jian Hu <jian.hu@amlogic.com>

divider_ro_determine_rate() decodes the divisor from the register with
_get_div() and then uses it as a divisor. Nothing guarantees that the
decoded value is not zero: a divider table may not describe the value
read from the register, and CLK_DIVIDER_ONE_BASED encodes a register
value of zero as a divisor of zero.

With CLK_SET_RATE_PARENT this asks the parent to round a rate of zero,
without it DIV_ROUND_UP_ULL() is called with a zero divisor, which is
undefined and divides by zero.

Treat a zero divisor as a bypass when CLK_DIVIDER_ALLOW_ZERO is set and
fall back to a divisor of one with a warning when the clock does not
set it.

Since _get_div() now handles CLK_DIVIDER_ALLOW_ZERO, the condition of the
WARN in divider_recalc_rate() is always true; simplify it while at it.

Fixes: e6d5e7d90be9 ("clk-divider: Fix READ_ONLY when divider > 1")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/all/sashiko-outbox-242919@kernel.org/
Signed-off-by: Jian Hu <jian.hu@amlogic.com>
---
 drivers/clk/clk-divider.c | 39 ++++++++++++++++++++++++++-------------
 1 file changed, 26 insertions(+), 13 deletions(-)

diff --git a/drivers/clk/clk-divider.c b/drivers/clk/clk-divider.c
index f68216c65d3d..731eb00f7bed 100644
--- a/drivers/clk/clk-divider.c
+++ b/drivers/clk/clk-divider.c
@@ -94,17 +94,26 @@ static unsigned int _get_table_div(const struct clk_div_table *table,
 static unsigned int _get_div(const struct clk_div_table *table,
 			     unsigned int val, unsigned long flags, u8 width)
 {
+	unsigned int div;
+
 	if (flags & CLK_DIVIDER_ONE_BASED)
-		return val;
-	if (flags & CLK_DIVIDER_POWER_OF_TWO)
-		return 1 << val;
-	if (flags & CLK_DIVIDER_MAX_AT_ZERO)
-		return val ? val : clk_div_mask(width) + 1;
-	if (flags & CLK_DIVIDER_EVEN_INTEGERS)
-		return 2 * (val + 1);
-	if (table)
-		return _get_table_div(table, val);
-	return val + 1;
+		div = val;
+	else if (flags & CLK_DIVIDER_POWER_OF_TWO)
+		div = 1 << val;
+	else if (flags & CLK_DIVIDER_MAX_AT_ZERO)
+		div = val ? val : clk_div_mask(width) + 1;
+	else if (flags & CLK_DIVIDER_EVEN_INTEGERS)
+		div = 2 * (val + 1);
+	else if (table)
+		div = _get_table_div(table, val);
+	else
+		div = val + 1;
+
+	/* A zero divisor is a bypass for the clocks which allow it */
+	if (!div && (flags & CLK_DIVIDER_ALLOW_ZERO))
+		div = 1;
+
+	return div;
 }
 
 static unsigned int _get_table_val(const struct clk_div_table *table,
@@ -143,9 +152,8 @@ unsigned long divider_recalc_rate(struct clk_hw *hw, unsigned long parent_rate,
 
 	div = _get_div(table, val, flags, width);
 	if (!div) {
-		WARN(!(flags & CLK_DIVIDER_ALLOW_ZERO),
-			"%s: Zero divisor and CLK_DIVIDER_ALLOW_ZERO not set\n",
-			clk_hw_get_name(hw));
+		WARN(1, "%s: Zero divisor and CLK_DIVIDER_ALLOW_ZERO not set\n",
+		     clk_hw_get_name(hw));
 		return parent_rate;
 	}
 
@@ -380,6 +388,11 @@ int divider_ro_determine_rate(struct clk_hw *hw, struct clk_rate_request *req,
 	int div;
 
 	div = _get_div(table, val, flags, width);
+	if (!div) {
+		WARN(1, "%s: Zero divisor and CLK_DIVIDER_ALLOW_ZERO not set\n",
+		     clk_hw_get_name(hw));
+		div = 1;
+	}
 
 	/* Even a read-only clock can propagate a rate change */
 	if (clk_hw_get_flags(hw) & CLK_SET_RATE_PARENT) {

-- 
2.47.1



