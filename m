Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABDF1606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 18:24:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vwktKp1V;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rqu1xd97
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3XCr2/CRgHc5fXSuykFPaC1zdgHT5MlNYo2sKvQaZlI=; b=vwktKp1V6Pd+uwwtib9MusdzeN
	LQeqiEGTSCQy5j0NYAYu5USUQ84qLZ+3vkKTNsLtW84OOWUBy3SlCssWqHa696itNKB5YBP7xVsxl
	wQnBYyWU5RXTd8Kh9ak68Ws8mKIy+EMlaBBDBWWkZgZS3syahl1g6INqdeykFfJap4duID93GcSOS
	e3MxEYXTBUpnkIk6r3lmp2/LNe+W4I1snLwhK4VIv8o1yBxb4K7LGDiiHHAfDiqJMJuLE0dACiTm1
	k561xMmbtHUXysKQfsdADwLwsJVsNLvHnKgiaojmSdGHF61Z18+mAGiInw+G+pz3YBzagKWf9+SKr
	qcvW1Thw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeG9o-000000005sd-0JWa;
	Thu, 17 Dec 2026 18:24:48 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeG9M-000000005RS-0zNt;
	Thu, 17 Dec 2026 18:24:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 01FA243443;
	Thu, 17 Dec 2026 18:24:20 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797531859;
	b=lVViW0L7kBKPs1QELP7s0+8TCknHvbukX/Sf7VbJCB7j1dDyUxhIdYHCkoigYVRwafGg
	 LJp8Q3wu8loTOJI26jwRLr4WjuvDqEpRsfspxPo3JCzBo8By7X8yzyIVxXb1woXiWdUEW
	 XLtQCx7/x+7cnxzqFbcIHTaxJp0W3x16qd4mA4xzPC2ghyDYrbNk62/wHb2qX+0KnXf9M
	 5LeHYb9Ifpf1GJ+qVvoIE8NHiYE6L7H4muEI5xzmiTcpM/OqoDseE8dGrIf6xyYzcZVND
	 E+fclRyyf1NNcnmW45Ti02hEr4U+KvZXu3hbikj3Npemy4r4R81JBghaH6vHnq/axow==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797531859;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3XCr2/CRgHc5fXSuykFPaC1zdgHT5MlNYo2sKvQaZlI=;
	b=kY49nRGQ6AmyQKeJX9vvBMDvvUBsCvUonjiQF4UASLulTPIB5Nb5OgQxFkE+aLREGI8V
	 KQvwOlRDT1k366bZd36j/BTLRDyRpOqEHaoi5JNyGrreTDLmo5MHFfjze0MUpIQVZQChg
	 DQLQNEwCBFfmGC22Qsmk5Sz1onDKqazSNL54NCBk4tlJ7hUFeGRXZ8XezIkhRvFPB3F/4
	 N52mmwtAG0RgVnOUKhbxURwK/EZEDZd/0FnfR8rX6z9iAfuAQI7aeZO5ET+3nXYeNtOPR
	 BjSP0Zxj4gJKvTK0gOMaBW4LfoobttbV/bG+sI3P2ojQo+4ntSTIZPC7P5hjf4Ncs8w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 53CC41F008B3;
	Thu, 17 Dec 2026 18:24:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531859;
	bh=3XCr2/CRgHc5fXSuykFPaC1zdgHT5MlNYo2sKvQaZlI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Rqu1xd97DgstvpTT4aUHzVkknS2PLOVMXq/ZGKjgFEC/bUZt1zxx1yDoAr4RfHhXH
	 WU8GQvXh2Y6gVv3ZJ4vZMSZMVmGugcoet84iTv9mmYOX4nbwq/clAW9kkOdmXZ3f1V
	 vjlKp/V6c3TzKo4lBee9Dh9IG57hDCvz4WstlynVFvONoC5fG/8628N0VyeM2F1loR
	 wOxCv9jmPphJyBkbtRWIixV3sX4u0w99aYf2kGIWQgxDtAQdjKOqwLN1q7ejNtL+4c
	 UH+UENAmGvqn92cPtoGzwjy2+D/K6+DOPF3kquhJyJ4+1YTii8RahjEyWYATgCPbN8
	 otympfjnVddJg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DB806411F1;
	Thu, 17 Dec 2026 18:24:17 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Thu, 17 Dec 2026 19:23:58 +0100
Subject: [PATCH RFT v3 09/11] clk: meson: pll: add optional prepare_lock
 callback
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261217-aml_pll_clock-v3-9-a4a73d5a8d9a@aliel.fr>
References: <20261217-aml_pll_clock-v3-0-a4a73d5a8d9a@aliel.fr>
In-Reply-To: <20261217-aml_pll_clock-v3-0-a4a73d5a8d9a@aliel.fr>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jian Hu <jian.hu@amlogic.com>
Cc: Lucas Tanure <tanure@linux.com>, linux-amlogic@lists.infradead.org, 
 linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Ronald Claveau <linux-kernel-dev@aliel.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1724;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=7DnGO9jz3mvVDsdcsPhzED7TMReP7n87JWsK8jfrTsY=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7aKxuk2mevNt51kWuv6Cn6zm8oWrdfc8IFXSu/IN6OAG
 VuC9X93lLIwiHExyIopsvTPtTzx7vLRM1/3qKfAzGFlAhnCwMUpABN5HM3whzfaiYH9iG8xp9Zd
 96C47xs+rDg1r8hkzSS+Tv/A6zJBAYwMkwW4hd5PdWK83ZzY+/lchP6BglXtygd1tj7tPlA270Q
 YBwA=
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
invoked in meson_clk_pll_set_rate() right after programming m, n and
frac, and before enabling/locking the PLL.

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



