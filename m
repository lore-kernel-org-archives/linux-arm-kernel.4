Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35C48606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 20:46:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=c4SHPxye;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L0Vj1Pkc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DyPvTK4kRk8a+D/cwt4cWMyUXM6F25ws7pGkPuco7K4=; b=c4SHPxyelF4jbltdFJc97d1RgY
	+J/7+VV9Vvys0Z42xeNXushLitF2z8ziFU5YDq6YTb0EizBPCvpgAUmO32+GeoznkefZ/FnpPOxsg
	u2eyVlmEZHz6yEB60zO52SJZYoU3JNb7++Nt8/Tzaj4Mk7FvRj3hwXTnZZDvGfiERyUfZneiAuRh8
	CQ4wJhkE58L/VXoqzivl37zHzFYNFYyxSUSRKmmQu4JtT2WjybXjyAtMNdQSwc8KmehnUZ8dpaJiX
	GACf0rXHGbMsf4O0p8+JSjd1nU66D9U78DJlHX5O12eNI2QMPeSsuy4E9dszaOS0fn6IPHQuZcX6E
	vVw6A4SQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcTz6-00000003bfj-3Bo4;
	Sat, 12 Dec 2026 20:46:24 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcTyg-00000003bD5-2FBA;
	Sat, 12 Dec 2026 20:45:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EFF1F61933;
	Sat, 12 Dec 2026 20:45:57 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797108357;
	b=eYOEsjAWcxzUqXktACCyssj3xZMlyH25eHhwhl8NRc7l6i/h5I2pYfXKpzcD7hpzMh66
	 5amkIayrp8MLP79HluI2nX1mOVn+u6w5E0Qkxz3EY0ROuP2ccAdoYZZuIs89+cf3a1Ii+
	 Ro/uUbeAYLvDnwyeLEMrsqwIJmRaT5+3wvwVjqzvfV9inuekB/D4Q4VjXihAvuvItNd5z
	 CXZ80c6xPLlgexCggzQRvez2LdeCi3s+GzP1gQvIOygxgZh+bNKg6llhzgduI+odtaJ9J
	 70u29/F0sT0Lod9iupKBm2lFO0VsviXBof1KNCI9TlO26HBTsjDqu1dCKseG1MoivZA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797108357;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DyPvTK4kRk8a+D/cwt4cWMyUXM6F25ws7pGkPuco7K4=;
	b=ggbKcvjkC7JLXtwD3Kdd1QXBCfcvLP4cdau+j14OY+SCg1wEQufKp9/Sekd5J0f2tzHn
	 GjsyalB0+0y90ykBvAbO4wL/8wtNIMbz5PvojKforCyCz1V7x5wLn2ZIks07ADpzWZJdR
	 7fz21vK4YpbOEL8tyGQNU73reqkzHg18y8vwlNf+aVE4XyHr6Ep2X7g7drVKPH5DmBcl/
	 ClsLUgyPnZi05RgWoDAI1nwyHyksrQMcYXLeFoP8bQ2D8z12/q3ul348Rr4teGgS8xwRd
	 jhIo8nGzTztMscvUcTtGk9jqvFAn4x1+uPQSo0oYy0pz7F5dgVdAM4hdfLhN6W+cbpg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C9B3F1F01579;
	Sat, 12 Dec 2026 20:45:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797108357;
	bh=DyPvTK4kRk8a+D/cwt4cWMyUXM6F25ws7pGkPuco7K4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=L0Vj1Pkctra5E19Ds3IWnwVx0oL+nUaC/mmcKqrXA98WfNwPlje/quhAavNZmhUSw
	 QPj5bRRHbtzPDMbONGZJxbMTeQTHoaHKY5f0rzT9npdG47eMCw2J1V2j4QzV/sXo2C
	 XPI3mJcP/vyjN0zSXbHe40v3Gc7CmHGUmCMaut2zV6lzY1jOG3jPPYrai+TKeBqqgg
	 sYiBYQuydwVkWRDQtzDaCu677UHV0UIWBWlAeDZkY/mkSoCmRGJcnDVKZgxv/NV5xV
	 /5nZU9pizXDBJ4vLxwZNvBaFO4iStLL/OXgx+En/tyJ8guXdZCp7ETRrCvt6ZHXMo0
	 ETF6aTuC1qKXg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 05D5853094;
	Sat, 12 Dec 2026 20:45:55 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Sat, 12 Dec 2026 21:45:06 +0100
Subject: [PATCH RFC/RFT v2 09/18] clk: meson: pll: add optional
 prepare_lock callback
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261212-aml_pll_clock-v2-9-e23b60e8a3d8@aliel.fr>
References: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
In-Reply-To: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jian Hu <jian.hu@amlogic.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
 Ronald Claveau <linux-kernel-dev@aliel.fr>, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1724;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=2WmGD0/nXa5h5F1f2+4MTFPl81+130niOVBUZm9Q/F4=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bspuJbl13PnNc5/u7D6uI9X3cozFJXPZX8KW9G8pEdN
 Y0CPqVRHaUsDGJcDLJiiiz9cy1PvLt89MzXPeopMHNYmUCGMHBxCsBErk1jZPh9Z4enkbIXA+My
 4cdWQnsbbiR0XnrgXLOD+9TehtWvIx4wMvTY8LRN5rzE7WeUrvldzHWXw8Iln/mUagzuihbPu+c
 iwgAA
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index 27baf9d23fed..425a63026b7b 100644
--- a/drivers/clk/meson/clk-pll.c
+++ b/drivers/clk/meson/clk-pll.c
@@ -496,6 +496,9 @@ static int __meson_clk_pll_set_rate(struct clk_hw *hw, unsigned long rate,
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



