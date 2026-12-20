Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8C4C606A325
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 13:22:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RM4Qr9TK;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hALVibdq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=sS62+OYUil/mkt/pqdpSF3aQAvnN81yPuGMlXxG3doY=; b=RM4Qr9TKWgKFu/2YomGepQyKlJ
	OP56/l2hTdKBnCu7xpdsDWTEIXDLeQv778tgYQeWTFz0cLKsO8u//B9HQFjsm/qqoyPb1ubEwfjZb
	7BqspftNyk/GSNnCt4yGI89Ny9wKussohvKJ6p5oa1ZIWDrInZZOwJViyemHyYixkF3e5q6ZLhkYH
	Y0wxHcT84ahj7q6PKdwmRcRTiuxLmfZE1tbsDxKFI2TldKPIVoMXHIzvMamCUMu3KtRRhwsmDC0NF
	7au9wfIwkQGyirXvwikMK3YHpIfM4pJitBWHhhUMtQiOm6/UtSZGAZu2CwQNCniajQmBUr4qZm7Mg
	Y1deqmTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfGs9-00000006E2L-3FYv;
	Sun, 20 Dec 2026 13:22:45 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfGs7-00000006E1D-3riR;
	Sun, 20 Dec 2026 13:22:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 13FA460DD5;
	Sun, 20 Dec 2026 13:22:43 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797772962;
	b=heGTlMNZqZKlFOQmkBbEX0L6ul5pYCnuSvjp7jySKKuqCtz8lyOaLre0jPLJDQ6G6hrK
	 F1pPq4tm416ENIUBUeUxj2qcnQwAYm7YlSAjJYz4jxh+MjSyQft9wPm8sZZRfL52fPDtH
	 5LAZ9N+4iyl0ZrXjWt0V3lahShV9/NNpNsl52ACxKgXcL2TJAyDIl853IBwKbo8n0O3VN
	 cErCiT5sSmenV+cWb2RdBWBWh5MtBLL7pxyDzQndUU0fLDWifD1KHmZY5M2DD5DDU6WpD
	 Ztz8oLMqazGC/DABky5tt9DnouO6soUy7M7TpnBzP++9A7+GkzAsQrhw8bSEWKhHKjA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797772962;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=sS62+OYUil/mkt/pqdpSF3aQAvnN81yPuGMlXxG3doY=;
	b=UDcwDJfGqf/YdBlNik4YJyK+hKfiuirykZod6iBYAE9hw9vQbrEZ0z4fx4VkdrdZHryj
	 L9SXI8T9bTSL03EUvFmb5uurLxKHm0VaZjpF7P5PQkvO9eLUeZ0tdIoPBxv2p6P9LdRLz
	 AafyYrYC1nUxrMXtywFtcQPdX9lfxCzDqmic3FgUA1hpV4cas5U0gwTDodMUajUiFVTXd
	 oDuftccCqo5FyFNt1ma4gs2hns4rnqpRNTqBH1Wy/aq1b2oVCJKF+O4vYh3x7uAhIAu2A
	 0nwdGJYeLR99r94TKt7L+J5Os3tgTXMjwRbKBgWoWif5flTwcJdYCEdYjHl+YDzBZSA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4C8E71F000D9;
	Sun, 20 Dec 2026 13:22:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797772962;
	bh=sS62+OYUil/mkt/pqdpSF3aQAvnN81yPuGMlXxG3doY=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=hALVibdqEZjn3GXD1ezD805bZaXH4n3PoqV4vtHnP0JcbeCd0evJHnD18pOcWRbeI
	 02hGwPfuuX6WnrTUMD2TRRpi9GXemVZtDrKV30YwS5lGyrLE3WUTdsQaAGBPfucrHz
	 xjm12Me3MU2a8+2jG57jlNKhUtdncFk9Oy6x1PwywP4Yln4LGN9V/qamthQxIAHK6s
	 AyPsPQ44q/d/9M0bV8u4HL0FjtGG9b3wU/fE/fgERs6Ktfr/MSf3x+8zDP397ASB87
	 OAX3EE+dHZqJuGrFKQhH8puJYyulEouv2dIf2Nts+KyThLzJlqcV91e4laCiMFCx+U
	 8smTd8dkQY/uw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A17D755CB7;
	Sun, 20 Dec 2026 13:22:41 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Subject: [PATCH 0/2] soc: amlogic: Add Amlogic SC2 identification
Date: Sun, 20 Dec 2026 13:22:38 +0000
Message-Id: <20261220-sc2-soc-v1-0-0aa7688ec65a@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAJ7WJ2sC/yWMQQ6CMBBFr0Jm7STtUCF6FeOiUwcpi2I6YEgId
 7eV5ft5/+2gkqMo3JsdsnyjxjkVsJcGwujTWzC+CgMZ6iyRQQ2EOgfszdVR6288tA6K/ckyxO1
 fejxP1pUnCUu9V4O9CnL2KYx1qiF2mGRb8KzbHo7jB3d6s1uSAAAA
X-Change-ID: 20261220-sc2-soc-705423a9bf34
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>
Cc: Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797772960; l=1270;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=qJrfqrn7besRW5ha5C/KH2jtxkRVKXwB5THMiH8HS8U=;
 b=zzrDI86TIJSC6uf9K2cx1r4bqHxk5T7+sbT3n5eTOvhjIwTaTl+6s6RJVeRz7fnuoKFuNjPer
 E9YKa23Xf1rD59jJohu44DDWiZwgqzz9k1ONQNbitCkv5zh0UsrPkI8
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

Identify the SC2 family and S905X4 package in socinfo and document
the SC2 AO secure syscon with the existing Meson GX fallback.

Testing: Built on next-20261217 with the combined SC2 series.
The revised device tree has not yet been booted on the board.
On an earlier build with these socinfo changes, a Jio JMSC200A
reported SC2 (S905X4), revision 32:d - 2:a.

Tool use: Claude (Anthropic) and GPT (OpenAI) assisted with porting,
builds, hardware tests and drafting these notes.

---
Mayank Raut (2):
      soc: amlogic: meson-gx-socinfo: Add SC2 and S905X4
      dt-bindings: arm: amlogic: meson-gx-ao-secure: Add Amlogic SC2

 .../devicetree/bindings/arm/amlogic/amlogic,meson-gx-ao-secure.yaml     | 1 +
 drivers/soc/amlogic/meson-gx-socinfo.c                                  | 2 ++
 2 files changed, 3 insertions(+)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261220-sc2-soc-705423a9bf34

Best regards,
--  
Mayank Raut <msingh2127@gmail.com>



