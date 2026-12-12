Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D0B5606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 20:46:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iNptYBwe;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nIiVmdov
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Yt60Ai7svMXTLTMZYCfnXoDbBRK/ysxfAPSDmXjjhnw=; b=iNptYBweMRnkiQSdR6oi5+XNWm
	dSKoI1zDZpW6AD5yAQTKLE9piCz4UObisQKt4qlwS26uT7pX5MyFaIse6xrx6cJAC/VAlU967ILdj
	k24/lvUn3G0lKxofKb1e6QWhLRQiZ2fX6nfM/z9pB3UiHk75K80vwxr7SgZpvc4cWL2dtbOG/1xsW
	+KOEcW+U7GsW7smAY1kUDZLy0+KoQ6Atbgbiy8zHo7efhCWQ6WaD8uzDHWgK9EbDq5RYoyxjRpzyf
	mL5PDlmATfQQmp/awEoZQwbNqTzJeIqQuPygbLYcdxX/mlkqYGvN2G5dk2oUmtYDNzUNTYFIfQhc4
	5KfH7B+A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcTz3-00000003baO-3fwE;
	Sat, 12 Dec 2026 20:46:21 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcTyf-00000003bC4-1jA1;
	Sat, 12 Dec 2026 20:45:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3EEFC61920;
	Sat, 12 Dec 2026 20:45:57 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797108357;
	b=JrIqnG7hWFkQOz2cEl/g6wgOTUdXcnqqVdiWpWMEi7jrlm8UkV9FZWOUoWt19atGqALa
	 nnF/mCOMzf3D5khlXPPVTcUEBh7Hl2xHx9bXgbnuy/LjEOab/FFRzgKU1VvldAcpqNzJg
	 qpwt2e3rF+1YyzyND7MYqytOKJyQ78Uvkb8swZFNc/skOzaPVGGVDNXJaJg+43L8cTCp+
	 TAREWDtC4gGduTM6Qhooh4iDvLkeBItALnLOV34TqqPG7ANJszs06s3YqKyTD/4vqyDre
	 yvzwH5x2ylSveWRHto6kVNQIRXUqWCizsrWU4mO39debfkfrVLLN6dhFZ2/MZdyoGsQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797108357;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Yt60Ai7svMXTLTMZYCfnXoDbBRK/ysxfAPSDmXjjhnw=;
	b=AKz9LTbqox1CLuuWEq7v+nGoQ+kvs+xkWSceF9MtaZ48qOFzD7I7fCZlNp9exmSonaWz
	 Ct9MjJVp9BJuzXNO3QFnKtff4KU8ZXJ7gUy8EyFmp2xgpbvxzxJaIe1DD/HTfaR+4WTh8
	 Q+6sewIHCbK1Eez7lwtHFzjv6N8PKLrRneQhxL7dShiPY+FkI7lqM1BjA7wnn2GIdLzHC
	 y23RaKDDnNHJSKpwFXYDA4G0AVXlvMDOT5v7c0FeIzGaH7jckrSpwkkKN6bY3brtyNlBx
	 QB/DaSO9pQiGKM18n3jKBcK0cbAXkpIep4WEno9g50z28P5qbGxHEMeEq2S+WMpnmxA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6D3581F00936;
	Sat, 12 Dec 2026 20:45:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797108356;
	bh=Yt60Ai7svMXTLTMZYCfnXoDbBRK/ysxfAPSDmXjjhnw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nIiVmdov1lqxi+Axb8Gz0H6Stxci2c9vPc6Cvsz/Na/R0HaXZIEVZHwFMjlaObH0Q
	 Dx97p/pPqPwyAkT+Ua2eKcQPkaQ7fhwpSgC+qY45LNSTJCvDmitdMgaA5drJN4IxHB
	 VhcaslyfJ0GNRffWoYNPEXcMBAn6gJo0MgYTBFoOVIOP9vVG+rxkdafckZE/7EQlB8
	 Voe4F4VqTQyeBEb2gdugIlLGlst9DpNN+2x0AAINXbjTk2MrkghzXA3ZAcGl9+bTq9
	 oxJoUuzDZVeKUs2NW0KFiysK7bAxAup7RrFF570rM8wifFTHaMqHXhuU/ENTnUnBHa
	 xHa3Jeo6tLo9w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 971395308D;
	Sat, 12 Dec 2026 20:45:54 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Sat, 12 Dec 2026 21:45:04 +0100
Subject: [PATCH RFC/RFT v2 07/18] clk: meson: pll: avoid infinite recursion
 when rolling back rate
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261212-aml_pll_clock-v2-7-e23b60e8a3d8@aliel.fr>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2575;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=TIEIEdxqb/zbCpAawFd3rjlwHyercD5cBByO7pEpI24=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bspsLAy2K9jz6wLQt+f/Pz2Zt+PD8u6qwxN7WuXeOe9
 dahadbejlIWBjEuBlkxRZb+uZYn3l0+eubrHvUUmDmsTCBDGLg4BWAiB9wY/vvPSPZpz6nfOymv
 8VGPvLc222XZ9Afx6wzriuUt97llxTL8jxKQuOR26+iGrq4nhQvCDgQ5h+drRZ2sC/l8eP3Cp21
 RnAA=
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

When the PLL fails to lock after a rate change, meson_clk_pll_set_rate()
tries to restore the old rate by calling itself. If the PLL cannot lock
on the old rate either, this recurses indefinitely, as noted by the
existing FIXME.

Remove the part of the FIXME about infinite recursion

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 drivers/clk/meson/clk-pll.c | 34 +++++++++++++++++++++++-----------
 1 file changed, 23 insertions(+), 11 deletions(-)

diff --git a/drivers/clk/meson/clk-pll.c b/drivers/clk/meson/clk-pll.c
index 2caca36f7105..27baf9d23fed 100644
--- a/drivers/clk/meson/clk-pll.c
+++ b/drivers/clk/meson/clk-pll.c
@@ -463,8 +463,9 @@ static void meson_clk_pll_disable(struct clk_hw *hw)
 		meson_parm_write(clk->map, &pll->current_en, 0);
 }
 
-static int meson_clk_pll_set_rate(struct clk_hw *hw, unsigned long rate,
-				  unsigned long parent_rate)
+static int __meson_clk_pll_set_rate(struct clk_hw *hw, unsigned long rate,
+				    unsigned long parent_rate,
+				    bool try_rollback)
 {
 	struct clk_regmap *clk = to_clk_regmap(hw);
 	struct meson_clk_pll_data *pll = meson_clk_pll_data(clk);
@@ -501,20 +502,31 @@ static int meson_clk_pll_set_rate(struct clk_hw *hw, unsigned long rate,
 
 	ret = meson_clk_pll_enable(hw);
 	if (ret) {
-		pr_warn("%s: pll %s didn't lock, trying to set old rate %lu\n",
-			__func__, clk_hw_get_name(hw), old_rate);
-		/*
-		 * FIXME: Do we really need/want this HACK ?
-		 * It looks unsafe. what happens if the clock gets into a
-		 * broken state and we can't lock back on the old_rate ? Looks
-		 * like an infinite recursion is possible
-		 */
-		meson_clk_pll_set_rate(hw, old_rate, parent_rate);
+		if (try_rollback)
+			pr_warn("%s: pll %s didn't lock with rate %lu\n",
+				__func__, clk_hw_get_name(hw), rate);
+		else
+			pr_err("%s: pll %s didn't lock with rate %lu\n",
+				__func__, clk_hw_get_name(hw), rate);
+
+		/* FIXME: Do we really need/want this HACK ? */
+		if (try_rollback && old_rate) {
+			pr_warn("%s: trying to restore old rate %lu\n",
+				__func__, old_rate);
+			__meson_clk_pll_set_rate(hw, old_rate, parent_rate,
+						 false);
+		}
 	}
 
 	return ret;
 }
 
+static int meson_clk_pll_set_rate(struct clk_hw *hw, unsigned long rate,
+				  unsigned long parent_rate)
+{
+	return __meson_clk_pll_set_rate(hw, rate, parent_rate, true);
+}
+
 /*
  * The Meson G12A PCIE PLL is fined tuned to deliver a very precise
  * 100MHz reference clock for the PCIe Analog PHY, and thus requires

-- 
2.56.1



