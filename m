Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D96B8606A332
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 13:26:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bEkuFBrz;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iB7925LT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=z7tH4sKcqhK8vg6S6bHtJ0LJOGLOkp65TW62q6XaIyo=; b=bEkuFBrzThRyAEoi80b2+yxgpU
	4rvbJ/DB/X9BVDeSGBu+J3UUqYrDCzda4olB+DL77x8X3IT6tIVX8cE+vsYmg9Sn76EhH/XGswoNo
	Xo4+nmNSj/Td1VLaDhC3wA0quvbxXByQ9O+1Oofr5QoiPIL4P57yVH/AFDCvfBZm96org6PI2blK9
	HA3AyMQ5Yt/wrNe6cOdK4h9X5EkUIZF0shuKHQvhmIIee+m0GlMrflKmOstg4gNQ69PGGT+1WVhFk
	Wp5s2zQ7ceUMGj3d+fnhHcGg3fiE4OozQ5Nb39X/KaVn1sO/qU6FhghjpyPLMYpqq4iIU5xyQnMBB
	PD2PCZ+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfGvV-00000006EnR-3V8i;
	Sun, 20 Dec 2026 13:26:13 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfGvU-00000006Emf-435Q;
	Sun, 20 Dec 2026 13:26:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8DAC941345;
	Sun, 20 Dec 2026 13:26:12 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797773172;
	b=z2EnD01/jUG09qeTpsfRbqJo5NFb8EEzwy6+31X/VnVb1buWxj8T0qUxC/pKcMqtRTaX
	 Mp+GEO2Kw4pFT2VH3sSx5LtCEwHTtNCmjHJEeqxAVJhpe09AGATKAcydyRMvwSXWaXuhy
	 dnuTDMg/mrHXi05Xj3ySmiJanEyWmOqPtiM2kRCfzRM4hwH/13owaWcsjcJWTpes7Lmgg
	 nchhlDGHWVHzVn5poxC8+RvMh4HZZ6inSju/i8muo6C5+6FzV+o7W4qoI7paM50CuewAh
	 fI6QFUddvgb81A7BR7dDJIe7yW9JzU5KClheLDL7IJ6mF5juCMNIxB+LY48rbuX5v6Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797773172;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=z7tH4sKcqhK8vg6S6bHtJ0LJOGLOkp65TW62q6XaIyo=;
	b=lopMMnDgOxXVVm3gtkU0trsZcb7ysGAqEbTtUQktlsKacdjlkbrGUQpJd7QK0vD5HXes
	 kcPGG14dyTQN4ZypAS/6dTIEP+Uc7ZJetiAL5/KN7dpZUh4tEVs2iJNqHPZM4xFqu/xrO
	 HFCFUZGREDS+hk/joJVYypdDtebJf1f97hf3zw8AbW35MCbw7F49NpocAxYlL1gFS9pzJ
	 VEhrgBjyQ30cBHgiy69sG6ipjjLiQEbJERyf0YKD2gyTn64SldeM2TKUGyBq0fvFJwDvM
	 ZwN3oafiyhHgE7mkptnoQuHXdRuAZQClgTAnzcclJro2mEy/R1qWzpOl6EFVWzljI+Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EBF551F000D9;
	Sun, 20 Dec 2026 13:26:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797773172;
	bh=z7tH4sKcqhK8vg6S6bHtJ0LJOGLOkp65TW62q6XaIyo=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=iB7925LT0Ojj+D4To/Zp45gh32enyLFNjeDa8RcfiQIlN+NsXTpyr4hHEWxQ0oTMb
	 Z9bOGgORvRAvNU3kWicfEnEoKIMlCp8K8sL/AC0O0E7T+i1JF8sEfOe+0EajfUNahs
	 p6rZ/Ft+9QpSaCQnQBAONhoNkwaFC8laG1/84p6rO5Yuuir5CD5m4bqxsgkEwXu6yu
	 J6j2ZSwIYVvnL4ibERozLWGEZVb3Ru9RTbfzI8R9D+atxjPylTFuz0BHxoo3rkhd2R
	 v1En8HOUU/ZXihwZv9Xq/O+t4/MhBWdhjvmiAkcwm0HByZKzWGse2qRA1GQr2pYxHP
	 LekQnEHbmXtfQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4C2DF55CB7;
	Sun, 20 Dec 2026 13:26:11 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Subject: [PATCH 0/2] phy: amlogic: meson-g12a-usb2: Add SC2 support
Date: Sun, 20 Dec 2026 13:26:08 +0000
Message-Id: <20261220-sc2-phy-v1-0-302c33ba949c@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAHDXJ2sC/yWMQQ6CMBBFr0Jm7SRtQwC9inExLYMdF5V00GAId
 7eF5ft5/22gnIUVbs0Gmb+i8k4F7KWBECk9GWUsDM64zjpnUIPDOf7Qd60drob6iQYo9px5kvU
 o3R8n68e/OCz1Xg1PyugzpRDrVEO+xcTrgmfd9rDvf0darQeSAAAA
X-Change-ID: 20261220-sc2-phy-b641890a7fa8
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797773170; l=1294;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=eIL6BLOYQI1Lmi7loZ8MUT44R4L2TN+cQr6/zjfbbIU=;
 b=fZ6bXxmNgOrl4XEenilS7Khllh3i2CLJZ6KDl/l2lZR4Ket+wewWq41PvNeV4U8hsm8ZRve4w
 WPqJO2Hx4EWBRT9ZKdKrU//SZI1pspuLLslGG56VHr6pwrcNBOxRLu+
X-Developer-Key: i=msingh2127@gmail.com; a=ed25519;
 pk=ovdfAebwOSneWpC4XMCc7d3WfD6+yQ/WxX4HXjHzoWc=
X-Endpoint-Received: by B4 Relay for msingh2127@gmail.com/20261216 with
 auth_id=1898
X-Original-From: Mayank Raut <msingh2127@gmail.com>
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Amlogic SC2 (S905X4) is a sibling of the S4 (S905Y4/S805X2) with the
same peripheral register map for most blocks. Mainline has no SC2
support yet; this is part of a set of small series adding it, ending
with the SC2 SoC and Jio JMSC200A board device trees.

Add the SC2 USB2 PHY next to the S4 entry. The SC2 keeps the G12A
calibration and analog settings, with the DCO clock select bit of A1/S4.

Testing: Built on next-20261217 with the combined SC2 series.
The revised device tree has not yet been booted on the board.
On an earlier build with the same PHY driver, USB gadget Ethernet
carried SSH traffic on a Jio JMSC200A. Host mode was not tested.

Tool use: Claude (Anthropic) and GPT (OpenAI) assisted with porting,
builds, hardware tests and drafting these notes.

---
Mayank Raut (2):
      dt-bindings: phy: amlogic,g12a-usb2-phy: Add SC2
      phy: amlogic: phy-meson-g12a-usb2: Add SC2 support

 .../devicetree/bindings/phy/amlogic,g12a-usb2-phy.yaml    |  1 +
 drivers/phy/amlogic/phy-meson-g12a-usb2.c                 | 15 +++++++++++----
 2 files changed, 12 insertions(+), 4 deletions(-)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261220-sc2-phy-b641890a7fa8

Best regards,
--  
Mayank Raut <msingh2127@gmail.com>



