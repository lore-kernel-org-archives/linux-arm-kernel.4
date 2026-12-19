Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ADE4606A333
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 10:50:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YNOZydmF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DCWO4vA4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=k9xMiUye6fzKU4uHsQ0GQihYKM217ue5O7NpKsF+Vl0=; b=YNOZydmFn69fJf44Xn7IKj1toj
	zy+WxDpI9M5wL0aB8kYImF9BKg4tLb+hIL9WYckkSuwoYDaLoAhv6vBWLppyL6P46b8VI0GjFJY/9
	dEtce0A5Ybo+4T9TrUjQZKLHHBFiSl0Tqo5lpkCf0GmjJRPhNXgbVL428WFMsxvbOzWd8xAKUOG1T
	ZOOzc1eHGGZpf2ap9f60oApkt25CKR1TpRmsMBR3h7P60edlajO5Fhr5S1ajyA8hiFClsSqIxaBH3
	WAFWdmJIHznpLYmjmkaDJMD62vPy9QN2TZZXipGtd2X/Vaulao7EveYUZT0uVNvp8d8M3ohTjNdXo
	9S+A/vOw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xes1H-00000004cQC-1Khc;
	Sat, 19 Dec 2026 10:50:31 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xes1D-00000004cPF-2yUg;
	Sat, 19 Dec 2026 10:50:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0F06B4520E;
	Sat, 19 Dec 2026 10:50:27 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797677426;
	b=alrheDZUFxfw02YiAlhVmp1LYtcu7xcirG098VJPH9VeLfRBSWzvjVA8uthrkmlavVMQ
	 vH8XgcuOSZ2I8M6rF012bcY3cF6hfzNKwFq6I8zQ6EY7CDDJ2nTj5dJGMh6Wb/94Zg5CQ
	 SUFa1ji/pwmb/BMFnf/m8EOcqSex3su4ZQ01/AxmoU8K9vPWR7LeCs2qbe5cT2jsL5PpP
	 B0I+ZFRcAlC1ChE9HSqPgwT2M6aeuNZ9KPsYsvHv3v5gNtv4hjdkvNX7lZz1KVrcoyLz+
	 /AzthB0LatJwcP0zdWkuIPwl2CrZ6ZSIGwlkFOANpsAi9g8mQIkS8QF28rE6l7eT/dA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797677426;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=k9xMiUye6fzKU4uHsQ0GQihYKM217ue5O7NpKsF+Vl0=;
	b=A5NctVN/IINJGw1OhJxbyvXsonJ6rRxShE+tQhrLgKKL60tecvvh8lubaH+fRsjERAVR
	 gFFDJgSepOIIzxOKjhdrqAY2U/Y6oZjS5xki0nZc9k7ft4f8jpPfHWtkI6KBxOXknetL4
	 a19GJ2RVxMTHp3gBkri6PpM0QxW+cQuUquLZNS1kYWBOoZtg5voa8+tXk6B/1FHnLK1wb
	 kkBuyg2sOw7MEZ+CjZc1z9qwfA53goscCMWr4kVBYqIc9qSqCp/qaaKmTK/lyeqo67IOi
	 tj7KNdSWhORZfJ5lXXTnICRP5+dSs7y17lKCjx7FLfCNgo4kdEs/0Wl78B8NMHf0ICA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4EC271F000DA;
	Sat, 19 Dec 2026 10:50:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797677426;
	bh=k9xMiUye6fzKU4uHsQ0GQihYKM217ue5O7NpKsF+Vl0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DCWO4vA4KRFn+PZf44UT/UTjXT67GQ7std7yghPu36SxcHcMMEPIOcT2eRMERqGWt
	 zHa0ZRJzKvQQx0gpuf2R0PsprOoZq98/VQSVl/pZc2Z92k7gRFhb1KtJ5XPFD269+k
	 +Z6lfHkUm5qCaF/CQZFAmgkAj8Ajb8zO3F5oyO6tafkQHwG4Vwvy1wSXDd2bEPadya
	 WwJ359o4yik7rTqAraXudvyMyTlmLJk0LJEPQe9JoS6XMgcs86PNeoF71SYvbjqAPu
	 2Aa3nRxWP4L8MwxyrZAMb3DaF5oIU6GRg16Z8lK2jvDGVQmc8R3stc7Ndyx3yeRqPv
	 4Rrf1Wmb6o1WA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CB7705581D;
	Sat, 19 Dec 2026 10:50:25 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 10:50:07 +0000
Subject: [PATCH 1/2] dt-bindings: interrupt-controller:
 amlogic,meson-gpio-intc: Add SC2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-sc2-irqchip-v1-1-597cbd5e5f05@gmail.com>
References: <20261219-sc2-irqchip-v1-0-597cbd5e5f05@gmail.com>
In-Reply-To: <20261219-sc2-irqchip-v1-0-597cbd5e5f05@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797677426; l=1049;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=EvdLo5vcDF87uKgWz7NhNXsyu7nZDiPXbOLeQhhKqgY=;
 b=0shOAHEiYXw8GgDzZIA0h/AJu2K47HE7XpwXyj7a5xVckW/Uu8HeLy4G+Lr+aKxCwTE2DUOZC
 tKRT5OICi5vADYsNts2KUBJVR4MRonuwHN643wExyXH0qnOKE98TDSB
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

Add a compatible for the GPIO interrupt controller of the Amlogic SC2
(S905X4) SoC. It is S4-like with 87 GPIO lines.

Signed-off-by: Mayank Raut <msingh2127@gmail.com>
---
 .../bindings/interrupt-controller/amlogic,meson-gpio-intc.yaml           | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/amlogic,meson-gpio-intc.yaml b/Documentation/devicetree/bindings/interrupt-controller/amlogic,meson-gpio-intc.yaml
index d26671913e89..744fed16ba92 100644
--- a/Documentation/devicetree/bindings/interrupt-controller/amlogic,meson-gpio-intc.yaml
+++ b/Documentation/devicetree/bindings/interrupt-controller/amlogic,meson-gpio-intc.yaml
@@ -35,6 +35,7 @@ properties:
               - amlogic,meson-sm1-gpio-intc
               - amlogic,meson-a1-gpio-intc
               - amlogic,meson-s4-gpio-intc
+              - amlogic,meson-sc2-gpio-intc
               - amlogic,a4-gpio-intc
               - amlogic,a4-gpio-ao-intc
               - amlogic,a5-gpio-intc

-- 
2.43.0



