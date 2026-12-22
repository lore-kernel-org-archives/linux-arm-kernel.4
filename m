Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75625606A334
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 20:52:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u3s2cen5;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fc0Mcljp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cnYL3A0JqGPZOOu9AzD05insWkaBlia+m322keG5LgA=; b=u3s2cen515IaRaTSaE20FFTgpQ
	r9gqW34+zmwk9WBdwiJ9EOBjmQg3RL3x6dZZK9urOLDAvlbSawIQhAL+BSbxab/CmLBQQ3OoBFpUs
	dXvm6JvgeNRCBvRLu3ED1qLw1bEXghkticPMupt8MeGSsdJlqFKhcD689a1r6dXrY8Q5ru5KUXuOX
	+wcEynPbX9JiLg+9WVzZkr/IJAbaHyKuN8nbBZaC3k1MtsUb0PCF+xETp5/iod5+Q+qJLZAvupJrY
	kYGDNBos/Y+4EMVm5dkEqC+6k/I1JR2gYgOoJFWjluqAJ7FvXexge4Ki9gt6E6s7eu6vVlFdSSrJ2
	pmeBgQ7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6pw-0000000BYe7-1eEn;
	Tue, 22 Dec 2026 20:51:56 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6pG-0000000BXuW-1rvQ;
	Tue, 22 Dec 2026 20:51:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5AA3242AAE;
	Tue, 22 Dec 2026 20:51:14 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797972674;
	b=WeHyH66CgBA/aokhCkCpwDg4g1y3kGgHZ/OQc13NwJ4CzqpH6xUykAQ4HNVcmMLfvBm3
	 US6Z1BUO7D/iEXcZLSiiF4DErdhdIDwjMfksqKGlO4jdZSfwo2QqpRqY8V7yKvmx7qA/X
	 RtFK4uh5bU0Q8k/XIveVTk/qrtH5R7ba/Peyhg3ZouAKEIdEB30Syq8fVVZ0h4S1MXqhQ
	 eIDFAcZ+N0VI41kxKaUUS6O8QFhcMsPKI6f889mDM3a6YjULehr3X8e5VXCADVBRGKIfp
	 9pRYS6dvEy9lEYPjsd0QG5g/sacnVebVyxDwJw7ANNkKjSui6BmqJT54NlDwpbW3qyg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797972674;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cnYL3A0JqGPZOOu9AzD05insWkaBlia+m322keG5LgA=;
	b=MtmW3/PTDnAMRIMb53xeAvZFNaGM6BX4j47q+EUC12mM50YKhUEqC9d5JLEM9D489B9H
	 ZdSYf3nTtZyqKCXWHtttPjCZjnGquklerR164qZfhENzwNutg3bBY38dR75URJpi5uwgQ
	 +KY0igoTzJNROurNEiwWo28MaND+wagJ5h5WHHh6qFAAAoBmZeuaIc0OnNR8shQjo6Awz
	 5r78tlKp5qcKC/xgw2v9BP0P1HCom9cCV/jhx1pdEsKuNVQ/WNSzYmZjCKxyaGZzGoSde
	 YpCGIzuTq4hp5nYj3wuSRFQtMoGJji5+n2sx/2LCGG+zOld4EecJNVvD5b4VNwN0XYA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8F73F1F00AE7;
	Tue, 22 Dec 2026 20:51:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797972674;
	bh=cnYL3A0JqGPZOOu9AzD05insWkaBlia+m322keG5LgA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fc0McljpfJ9vIDkvLH4mtm3nCNtm85kxh9woUs6u/ILxx4Zfs92XxLUJkxN+rijE5
	 UqHjLNOGMZYLxOPDBdLRseDQD/5p8QcuhFjFzEto1BdzqAZFzRDc2i2rXDmI+bNC/Y
	 N3xqDv81KBfQNyYgH1j+adAwr2BC9n3+6Mb4zAX3l1laYcpZDjgs3QL5MzjVjeGy0A
	 auVJrvW7PS74oFe9S1U+8lys6UonkBVRba1G0RUfLmnVEg6I6jkjLcMRcXSkpVlGrJ
	 h5JC92aDmw8idcgUKdOsR4uwkBO07EqmE1nzcVArF/0ctqkr6ANOxky9BpIcw8AxsY
	 EyGIVfuesL7ZA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 050B256AEB;
	Tue, 22 Dec 2026 20:51:13 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Tue, 22 Dec 2026 21:50:21 +0100
Subject: [PATCH RFT v4 09/13] clk: meson: pll: add optional prepare_lock
 callback
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261222-aml_pll_clock-v4-9-ea35e7707803@aliel.fr>
References: <20261222-aml_pll_clock-v4-0-ea35e7707803@aliel.fr>
In-Reply-To: <20261222-aml_pll_clock-v4-0-ea35e7707803@aliel.fr>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jian Hu <jian.hu@amlogic.com>
Cc: Lucas Tanure <tanure@linux.com>, linux-amlogic@lists.infradead.org, 
 linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Ronald Claveau <linux-kernel-dev@aliel.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1721;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=SHFFfcZFNZCWaA2Sf5J/QrQslB6b6rf4xyngpKUat/A=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bWox177Zwma291FlavbjM/fPJsY1fE+3PZDyumX/yrt
 fMoA2tLRykLgxgXg6yYIkv/XMsT7y4fPfN1j3oKzBxWJpAhDFycAjAR55sMfzi6w9brP56lesp4
 08+vtiVrt00OVq2/MnnD+zCfRfHqTm0M/5NP+y+aXirgtDF+46mNnqfv+ZyYf3/Lix+p62PX8Rq
 X/+YBAA==
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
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
Reply-To: linux-kernel-dev@aliel.fr
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

Some PLLs, such as the HDMI PLL on G12A, require adjusting analog loop
parameters (e.g. CNTL3 to CNTL6) dynamically depending on the computed
multiplier (m) and fractional (frac) values before locking the PLL.

Add an optional prepare_lock() callback to struct meson_clk_pll_data,
invoked in meson_clk_pll_set_rate() right after programming m and frac,
and before enabling/locking the PLL.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 drivers/clk/meson/clk-pll.c | 3 +++
 drivers/clk/meson/clk-pll.h | 4 ++++
 2 files changed, 7 insertions(+)

diff --git a/drivers/clk/meson/clk-pll.c b/drivers/clk/meson/clk-pll.c
index 0f729ac1f9da..d233b81887a9 100644
--- a/drivers/clk/meson/clk-pll.c
+++ b/drivers/clk/meson/clk-pll.c
@@ -500,6 +500,9 @@ static int __meson_clk_pll_set_rate(struct clk_hw *hw, unsigned long rate,
 			meson_parm_write(clk->map, &pll->frac_mode, !!frac);
 	}
 
+	if (pll->prepare_lock)
+		pll->prepare_lock(clk, m, frac);
+
 	/* If the pll is stopped, bail out now */
 	if (!enabled)
 		return 0;
diff --git a/drivers/clk/meson/clk-pll.h b/drivers/clk/meson/clk-pll.h
index c8ca0a037413..1d5127c764ca 100644
--- a/drivers/clk/meson/clk-pll.h
+++ b/drivers/clk/meson/clk-pll.h
@@ -10,6 +10,7 @@
 #include <linux/clk-provider.h>
 #include <linux/regmap.h>
 #include "parm.h"
+#include "clk-regmap.h"
 
 struct pll_mult_range {
 	unsigned int	min;
@@ -35,6 +36,9 @@ struct meson_clk_pll_data {
 	const struct pll_mult_range *range;
 	unsigned int frac_max;
 	u8 flags;
+
+	void (*prepare_lock)(struct clk_regmap *clk, unsigned int m,
+			     unsigned int frac);
 };
 
 extern const struct clk_ops meson_clk_pll_ro_ops;

-- 
2.56.1



