Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BBD1606A332
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 10:58:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PQKTSezD;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GvAuQzyo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Gt9rgIroiAw2uD9+gRYey4wg6nizpGuDlVSNINYSIEA=; b=PQKTSezDnLJsJZEEQWzoYgSAyD
	tQVju9dtgNYmBVenyucEYpJnoIFQK/5Gsj+zPTj1uaGMZ7d5kVyzQ1WYlquQzPcL5dJUzQ2jMq1ff
	6s1qs/0HIpbPJs/IyZCevR9aHbLwUPhgf9WDHcsa5T53FOUgSBBUN5spB2NMGDD6oeNUBS6QHnsO+
	qbzV7l2Iq89lvqiK0YH8okRdkXGddHcQM6xgz0pvUBv2G1OyNL+aHADNc3so8K1XlbGOqqEKSKV4i
	cotvFwYz5Nkcp0009N4wp1RvZrl01S7CBrThDCPX8ohDaQ4u7Oi0KGzWQkHgcT1Z87C/Lu0ulVArd
	O2YHt5wQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfb6A-00000007nEz-2rJJ;
	Mon, 21 Dec 2026 10:58:34 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfb5i-00000007mvb-0OIq;
	Mon, 21 Dec 2026 10:58:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0FB6E61D9D;
	Mon, 21 Dec 2026 10:58:05 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797850684;
	b=z1cyG+ERRS7mD83IN1xZzIXPBW6ozrCeMYah/tebFYvFxP/0GXV5FMHqzV9s+H9uofCH
	 PirK7KxQIhdVaWAAY/LEldMM7cJ5Fs3PO0QVqbBDT0CFB3FIfzAbbq9WOGVAUn2d7sGPA
	 eANRwjP+nuCKjku7LsYpB3L8R1v/rTk/FROiKvvoRawosZkotJV/1glZsJmYSuLC1GtQK
	 LNFcWKDx5/KC6yJewU6t/fNyu60vKViwYgl5bsTcpEX/uZan4XqShjENWa6vzA00ayGrK
	 UKVzy7Y7I1rslgb32/tZrI6HTPxPmzEJLugfdrrODDZ2TEvL9+mdYCrTlnz6YGx1hJA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797850684;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Gt9rgIroiAw2uD9+gRYey4wg6nizpGuDlVSNINYSIEA=;
	b=HUAqNFGbx70JB+XG3F5du6goTWr7fqjCWs4IVyIo4t9z2FJBokAH88XIff2gmeVx23qD
	 AdI4the72O9mizENQs0ncPpwuRd3a13x3LsDVaWDU+rFkKlwTI+HV1h/7WHXXHmdmCU3j
	 PMwh58Rg9YSdLu0Gre4/DhnF/34DhIjiqW+lw+5wZlRFkid5UUMDmjV+T+T8BdElqg5Df
	 ZBiTc2wtZiYQXdK/hWqkEwouZYVIwt11gsdZz2kXoSYrHc82kBkIVeV2oScDOuqJCS/YM
	 /YTHvrZCDtFmOtaiM09cWX+QL1CurxbYiC+Y7u/ikPShBg0iaDztv/Q3mp5HJOzazlw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D183D1F000DC;
	Mon, 21 Dec 2026 10:58:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797850684;
	bh=Gt9rgIroiAw2uD9+gRYey4wg6nizpGuDlVSNINYSIEA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GvAuQzyoYiWreVi37RpGO/2mrWX9qNTcmUBFVPDDmmWpLxncefkWPq4BGnJ2KvsHm
	 R0msDz6JnpyUlspELKtcqBmR7OX0WA5lB3vIqIPQmvHoGEGnKe/ohH0tCSi5Yhk+RS
	 qLET8VC4yA+Uk3t9Y22AVt3GzgDvT46saN4hzuYx7t620xbOLzgASKSISHwMpzKMuA
	 mW/9ocWSwRjYuBHUbmD9t2UH1jCu7XBPOYfU6i0GNV3q0Kw/Urbg/a48mn03nowYoH
	 wXK8gU21IfYGyW6Dg4FdbRVSrzCd2NnxmNsgqk7Vn7cL8LILAjys0Iq2AjKjJhrJsx
	 bDs4S0GUbNY2A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 61BDF561CF;
	Mon, 21 Dec 2026 10:58:03 +0000 (UTC)
From: Xianwei Zhao via B4 Relay <devnull+xianwei.zhao.amlogic.com@kernel.org>
Date: Mon, 21 Dec 2026 10:58:01 +0000
Subject: [PATCH v7 3/3] pwm: meson: Add support for Amlogic S7
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-s6-s7-pwm-v7-3-44a0e167d1a0@amlogic.com>
References: <20261221-s6-s7-pwm-v7-0-44a0e167d1a0@amlogic.com>
In-Reply-To: <20261221-s6-s7-pwm-v7-0-44a0e167d1a0@amlogic.com>
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, Xianwei Zhao <xianwei.zhao@amlogic.com>, 
 Alexandre Mergnat <amergnat@baylibre.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797850680; l=1238;
 i=xianwei.zhao@amlogic.com; s=20251216; h=from:subject:message-id;
 bh=JMZHu85I0dDWxvM9g7Xamu0mOhX7eh+EBuLSvwHPuPs=;
 b=bb4yLRGjUp+WPppyLE5if207MVf+tWfyzeC16lajmgtgFZWl5eAy5B6UbGqqdW1dJ0RgLGnlR
 RjvKLM/M4GPCqeGpbY9Add84n2arFLTz7D6i9cmybYL3w9YwHSAes84
X-Developer-Key: i=xianwei.zhao@amlogic.com; a=ed25519;
 pk=dWwxtWCxC6FHRurOmxEtr34SuBYU+WJowV/ZmRJ7H+k=
X-Endpoint-Received: by B4 Relay for xianwei.zhao@amlogic.com/20251216 with
 auth_id=578
X-Original-From: Xianwei Zhao <xianwei.zhao@amlogic.com>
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
Reply-To: xianwei.zhao@amlogic.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Xianwei Zhao <xianwei.zhao@amlogic.com>

Add support for Amlogic S7 PWM. Amlogic S7 different from the previous
SoCs, a controller includes one pwm, at the same time, the controller has
only one input clock source.

Reviewed-by: Alexandre Mergnat <amergnat@baylibre.com>
Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
---
 drivers/pwm/pwm-meson.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/pwm/pwm-meson.c b/drivers/pwm/pwm-meson.c
index 2f098fb9d4c6..8bdfa128cee3 100644
--- a/drivers/pwm/pwm-meson.c
+++ b/drivers/pwm/pwm-meson.c
@@ -653,6 +653,13 @@ static const struct meson_pwm_data pwm_s4_data = {
 	.npwm = 2,
 };
 
+static const struct meson_pwm_data pwm_s7_data = {
+	.channels_init = meson_pwm_init_channels_per_channel_clk,
+	.has_constant = true,
+	.has_polarity = true,
+	.npwm = 1,
+};
+
 static const struct of_device_id meson_pwm_matches[] = {
 	{
 		.compatible = "amlogic,meson8-pwm-v2",
@@ -663,6 +670,9 @@ static const struct of_device_id meson_pwm_matches[] = {
 	}, {
 		.compatible = "amlogic,meson-g12-pwm-v2",
 		.data = &pwm_meson_axg_v2_data
+	}, {
+		.compatible = "amlogic,s7-pwm",
+		.data = &pwm_s7_data
 	},
 
 	/* The following compatibles are obsolete */

-- 
2.52.0



