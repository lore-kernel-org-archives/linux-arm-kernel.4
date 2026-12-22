Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE361606A338
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 09:08:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Dtk5aITw;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M/buT4eH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ULHx7jatuDb+S75yCNKxPdwBP7S+rN+MW/GsOdVrAo4=; b=Dtk5aITwAAYzG+BdS7STzSlQgd
	0tqjfv7D2KVeDIvrfWkgyIeRs2PqjxEZFFnMA/IxGQJ8giK0rNLiak6r8y62+ATj0I8+CSQiIY9D3
	/TX/MN2/oRai2jVt3dxgkjA+xZtiNpsLpbzN1p9vpO2b+wrotAJwHcn4HYhcvisnXjZT4B5QK0T1y
	umR6T0b77bOYLRr6veVJsNPIlbtJeJKVaCyFZVqsmc616ndHB500Lo6ex6QtXPXqFQ1YdX9ahQFNM
	DaAoXyU6CsPNM0CsSzeIbBEEGL8QKS+ZG5QE6LOK2ThbTNnYejkFAxaweZVq8JnmoFU97Chdd7WgD
	7SxYaVDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvql-0000000AByr-12O8;
	Tue, 22 Dec 2026 09:08:03 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvqP-0000000ABnN-2o0O;
	Tue, 22 Dec 2026 09:07:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EBB43611A7;
	Tue, 22 Dec 2026 09:07:40 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797930460;
	b=hRiHDKXdfRS8/MpwV9Ko8m4qC6EgdFEfPwQKR5ZjtxAOYAeBzMlhUFjdxgLLJDTXwySp
	 vqIGd/QyM/MrXcT9dXmbyjREVi79MvvzUKLxAcmCEl4SIpjYLbutEiPPlzN4mPTsAocfQ
	 ux/EY7TQYYDk9SemA3dat0UKfauxhZ9RMXGLHYfU2h6sczwdJccwhE+v8T5vc/PUDV2sr
	 xCCMbYAZssJ2P2Ij268FLvxTS/ugvLfHMbvAqf6pnB2WHGxnIVx8M9O3lOY39Fj6EGZJ2
	 TbxW5qm6My1lLR5EUuOHFuChREVJZRqpiGJ7Nj5ktNfZZh85WOihjOibxgmwAqjtY3Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797930460;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ULHx7jatuDb+S75yCNKxPdwBP7S+rN+MW/GsOdVrAo4=;
	b=dFs8pNdTnANK3q2vNkvgDq8h2KnGhkm5NYsHmKGa4bBIFdQMuTBPZtMex2pkJ4/sky7Q
	 FAUhl0Igym00fTvhg5VFBvUm2X2sRzNDT1IFO5yvaWsM6zWmEwzYKaKcodfFxPUxeve3R
	 pdXBrMd9Qe7bFsg6zhUMHQaPYk5Cq+4e2l25CW2hYdQoGnr8pFWyJd+rLFJGpMdr8WsNe
	 EXG97dpKsXWTv2QxSUMDUwRVPlt7+GuMVQIXmlmgydYKJhB+sU3WeELN/jc+0zOqTWsD7
	 BiUV1aadKMTqc2Gmo+rjopVSPJuyH8OZmii7nkta4Tu+rZnxjrJoJNBd22hkLHvuTQw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 269B01F000E8;
	Tue, 22 Dec 2026 09:07:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797930460;
	bh=ULHx7jatuDb+S75yCNKxPdwBP7S+rN+MW/GsOdVrAo4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=M/buT4eH+oj6gA8vpqYFt7LWrQLE6C8lQZ1iXIzyxyFOvtBETMqwbkR6yU3McRG9K
	 jQq7Dg0HUPeXZGKytBmDUo+W/ck8BMREjWyJZHSdY6M9Dp9ZCaNU8i9VXFIK3zHQdD
	 qTk9IXoOGjIUDL+XWLjsXK7zi3sc4/Ouc+exhytxhxP0c5NNaTx9RcOXVfZ6+LwzsT
	 +96ny5ZmjvdR4+zZEcxsQ86vEOFGLz4fPJXlSkLW0nxMKyEdJkMuaabBTryfjBJ+D3
	 RSUoX8iUSRllKMacLHVQq0zPJXno8FPL68BFsDNu3ETQT+U2T4oyP9OTLlFLvsEFLh
	 781lFrqZfxz4w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A2A9A566D8;
	Tue, 22 Dec 2026 09:07:39 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Date: Tue, 22 Dec 2026 09:07:39 +0000
Subject: [PATCH v2 2/2] irqchip/meson-gpio: Add support for Amlogic SC2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261222-sc2-irqchip-v2-2-7e272c4024ac@gmail.com>
References: <20261222-sc2-irqchip-v2-0-7e272c4024ac@gmail.com>
In-Reply-To: <20261222-sc2-irqchip-v2-0-7e272c4024ac@gmail.com>
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Heiner Kallweit <hkallweit1@gmail.com>, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797930459; l=1306;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=Rmhx9xkKHLLdNt9yOjxPaYp+R0jkUiniWlEx8/m6pJE=;
 b=kUm2hYl9iuO+MEBWpx2Xh36pPDCVkPAQSbjLqaRo1dp7FwU2QioFWoiDOLrb1ZiaiEE/wEPaa
 0Bhy1MBAaknA9ODgYAQGxJa+TD8MmonptG3K9c2uupHOzoKmricsTeM
X-Developer-Key: i=msingh2127@gmail.com; a=ed25519;
 pk=ovdfAebwOSneWpC4XMCc7d3WfD6+yQ/WxX4HXjHzoWc=
X-Endpoint-Received: by B4 Relay for msingh2127@gmail.com/20261216 with
 auth_id=1898
X-Original-From: Mayank Raut <msingh2127@gmail.com>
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
Reply-To: msingh2127@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mayank Raut <msingh2127@gmail.com>

The SC2 (S905X4) GPIO interrupt controller uses the S4 register layout
with 87 GPIO lines (S4: 82), matching the SC2 pin controller.

Signed-off-by: Mayank Raut <msingh2127@gmail.com>
---
 drivers/irqchip/irq-meson-gpio.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/irqchip/irq-meson-gpio.c b/drivers/irqchip/irq-meson-gpio.c
index e0329ef5e4a2..0c48e58a1dda 100644
--- a/drivers/irqchip/irq-meson-gpio.c
+++ b/drivers/irqchip/irq-meson-gpio.c
@@ -200,6 +200,10 @@ static const struct meson_gpio_irq_params s4_params = {
 	INIT_MESON_S4_COMMON_DATA(82)
 };
 
+static const struct meson_gpio_irq_params sc2_params = {
+	INIT_MESON_S4_COMMON_DATA(87)
+};
+
 static const struct meson_gpio_irq_params s6_params = {
 	INIT_MESON_S4_COMMON_DATA(100)
 };
@@ -234,6 +238,7 @@ static const struct of_device_id meson_irq_gpio_matches[] __maybe_unused = {
 	{ .compatible = "amlogic,s6-gpio-intc", .data = &s6_params },
 	{ .compatible = "amlogic,s7-gpio-intc", .data = &s7_params },
 	{ .compatible = "amlogic,s7d-gpio-intc", .data = &s7_params },
+	{ .compatible = "amlogic,sc2-gpio-intc", .data = &sc2_params },
 	{ .compatible = "amlogic,c3-gpio-intc", .data = &c3_params },
 	{ .compatible = "amlogic,t7-gpio-intc", .data = &t7_params },
 	{ }

-- 
2.43.0



