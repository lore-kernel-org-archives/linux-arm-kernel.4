Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28E5E606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 10:50:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BOCWIOhe;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eSfj5mps
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GBHsFgD2MbWGPVsut96jzVuEhpvUfEE1l4a4oZHgSMM=; b=BOCWIOheeMhr1GmUhvp2kC+qR+
	VmtrZWt/oRuFv7585tbudcNFlJ2pMUOHat7xm668W3CRx00Jqk86E/VbfeEdcs3VQZgqtu32sK32L
	DUkN3ViF+CZGth+mfdnRJgLNGn3iAgUCpOvfd1nKSvQ06M7824EFoETj+lfOCamBeJfJ+y12tf7ov
	KfFKtUg23mPpD8id+f1Ew1Sofy7teW2ykH/b5AZrUO709GB+7UI7wHbADS+GXPjnUa1uLd0saKMC+
	Bbb5PhAPl+61gvmg4t3SiQep7ZhuspAFWX/36H4SOk4NzM0jjjZrAySm1BqZWFaHppfRYH5erf0pB
	Tnbgc/JA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xes1H-00000004cQ7-08Vp;
	Sat, 19 Dec 2026 10:50:31 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xes1D-00000004cPH-421n;
	Sat, 19 Dec 2026 10:50:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4306240C1B;
	Sat, 19 Dec 2026 10:50:27 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797677427;
	b=e8w3f9Vv2k8FBetYPTSDUudc2qTWSuIazF6A5pSNsCXypH4MdsyPhCXVMhnI7m5jyfGn
	 yzgENzTtyUO+NTE87Y8GTR+OedXQ5bN2TOaQVkpCaJQFTW+I6T3BKuYdeJIo8DG/fRgEp
	 SyZXZUa/GOwh1jQmxF9wohLWPcwOIV1fLYDQdHjvho7W+Fz22gmSfaDKnHxsH7Ea68f6A
	 HWGdBLw9qBMRarEMSMWI71K1fhwjZNljQF9oGDhKBKCznSKlLb8YM94OpOH2aDfVuB4ne
	 +OS53uhwKnVNwzjCOxjO5/ntANGMW+urYW6XfaaJ5JYQPHou+K7C0UoW0wdotdSFFYw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797677427;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GBHsFgD2MbWGPVsut96jzVuEhpvUfEE1l4a4oZHgSMM=;
	b=M7Ot80YaET2OwLQ4w/AbR0tN8BAForHFykLj6BMyrjc3PFftK1D+MdTXt3f4xjXTDF0B
	 g5DdUqa9ipdkM65P08PXKRLSZji/RFCcB8K8yFD4p2dTdBaqbrsVhwcesw6pJSKKEujMe
	 BpO8RCFTr8PvttYqjU7kiV5/XV9bQtZcE71+3k/QZLLqjq3f3Gc0SM7mTcmyCYH+Kdqpy
	 TszMxN28il7S/3Qi8xN2s6Ggr8vtT2C7usArWFFqF9iRrifhyWYKE+DSm1FkfjPq25n7V
	 DsYr4tqyRKsL4fmc3+TyBNiugTsPhgUMrCc+fPakQaO/MNI417YKS0bT3C9dKxo9HaQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 845E91F000DB;
	Sat, 19 Dec 2026 10:50:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797677427;
	bh=GBHsFgD2MbWGPVsut96jzVuEhpvUfEE1l4a4oZHgSMM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=eSfj5mps18PIyvTOnxUFJfB8fmQoO8dtvVSS5vi9vwYmmeo1hADyQTsxT5ecv+KCk
	 9sHjFJYwk6AhB82lZru26GBCzqzqZ1/Rv0gJ73SoPzj9leZgNs1jAN7y6ETZ6o+8e4
	 2PJp3heBrP7uc9w1CumxOFiJF4pB0ZesPvRnp7U8ddeuFzTQecyNarJoTdyxotKhqi
	 w1PlEIoUyqHHupIK1Niaj0kOFUcpjMHYAd+OemwJvFFDoCxDXCrEmg0aIStTV2OzCv
	 +2QW0hLq0zqSI3DvY2QGrkEhW+k6rax2L2uCBCWACpsnTPFTi2i15c9EDLv+Tu25r0
	 G4hFP0o2XItrA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0CE835581E;
	Sat, 19 Dec 2026 10:50:26 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 10:50:08 +0000
Subject: [PATCH 2/2] irqchip/meson-gpio: Add support for Amlogic SC2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-sc2-irqchip-v1-2-597cbd5e5f05@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797677426; l=1395;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=ihDelxdaC7JLcMHTOYzb+YQ3/EzJg7tTHzXXZ1dIVF0=;
 b=lvr9rm7GW9EQA0k/SB6+dfA8SMsOv0sAa34Hf9bPTJGGyGdoiuvh9KgGIEOadLQ5HfJa+X5Ii
 ebKhStj9sH5CYyw+ZJNYIVNR45+F0cRMNs+Fft+M6WCQjTFr3U+DLaF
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
index e0329ef5e4a2..bad609a2aff3 100644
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
@@ -226,6 +230,7 @@ static const struct of_device_id meson_irq_gpio_matches[] __maybe_unused = {
 	{ .compatible = "amlogic,meson-sm1-gpio-intc", .data = &sm1_params },
 	{ .compatible = "amlogic,meson-a1-gpio-intc", .data = &a1_params },
 	{ .compatible = "amlogic,meson-s4-gpio-intc", .data = &s4_params },
+	{ .compatible = "amlogic,meson-sc2-gpio-intc", .data = &sc2_params },
 	{ .compatible = "amlogic,a4-gpio-ao-intc", .data = &a4_ao_params },
 	{ .compatible = "amlogic,a4-gpio-intc", .data = &a4_params },
 	{ .compatible = "amlogic,a5-gpio-intc", .data = &a5_params },

-- 
2.43.0



