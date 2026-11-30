Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47326606A333
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 12:00:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pTv/V/MD;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UMXaIrlq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=F2G6UCl/ysX3ajustcefIkepgCRAvgz8n/vJyEPgYhQ=; b=pTv/V/MDUH/pom7yKEv7+ydvXy
	4dDPynXVk86vwqGKveBZaEwbiGTWdOpzkHPUufq8ejBk/T+gQ5C4Am8UW0LDxY1QAuLx3MqgXoTS+
	q87ObGPHSZz3XCAXTbqWoDGsWK52DPqRuBqnG9JEUb9auZHCC0E+mdK3k0cnW+HujzC4fpOrhooV1
	wX3uSP5vTqk7teMZE8BTZ/bzp2birWQ1w6Z0iTsA/2PgO6ubm8Z7iDnK1J0CNC1Pqbat3sE5TZKBi
	nula7pAjXErvTz9YvqJNxF8nw1YHDGOC7/9uWYy1MEsxB9COtYtMDm/VRw2ahPJ32z0TXLXxZdQ8q
	WJv0dXXQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY035-00000004RR0-1NIF;
	Mon, 30 Nov 2026 11:59:59 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY02y-00000004RMP-0b27;
	Mon, 30 Nov 2026 11:59:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 765C6444B6;
	Mon, 30 Nov 2026 11:59:51 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796039991;
	b=eCkkgH/Nkrx9NaOIbyzQS5bnRM2y0c0HaToZkzH/UsCfO397TXGuSYG0hEGAbi9cfgcL
	 NsYSH5mXaGbwXo9moQ77DODxBl7OFLW2HweUw7tUnqHYaq7WKfiSUQsEHd9XqD9DgWWuh
	 ce6shE2YPzl+kzkGsmEdewu9reZsLOg+xpKV1ft/TVdRGs+CZFBm+2WEo0qZQ5cliolzg
	 NpLMEC+zlbm5ivtkbNAs76X4pbuMLF8GJWfC3pHzXzncMObHVR16uxZHpjSjob6iXMX0M
	 Jfd1a8NjHEppT+wAxoqQstPt2uGU5/pSETKwA/4E3JuejS6JUalWquO6tqCfZmhmP9w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796039991;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=F2G6UCl/ysX3ajustcefIkepgCRAvgz8n/vJyEPgYhQ=;
	b=SAQ95FdoJdoOnWWGJ15x6lyEy5znyWZ6qBBhywDSXD6o9xuluOfiejYBKuCYPFc1hsdw
	 CkspRDMI1mQt1wPhR8WhkaW37pEeAnn1Pqr5U4Bn65B78LB7m7jZCc6QKNrN7aAbFm7xf
	 quU8QyUKzaaxhbp5VoeAUQJdHTG6vphHoF12jnKTyPQY50g/KnfsW5JfSqs1ETpbpN0uw
	 s3FCsRKByomIEEuGBF7kBQQn2dPOfuqHMDkU3mGgUfJeGJnzV/ISCgSemLed1wciw5+6M
	 5b97aln0k/RtUMXo6l1k2yoA4e26gvE7mHpd3BFuObCCTOLecrnbbDTzfU9PIj2C3aw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 79EC01F0089A;
	Mon, 30 Nov 2026 11:59:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796039991;
	bh=F2G6UCl/ysX3ajustcefIkepgCRAvgz8n/vJyEPgYhQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=UMXaIrlqfupKfX8p2T4VSj30IRAk2Fyx2hP61aUyVPPrfN6CsPOX2XfRbqABaTFqk
	 xX0gfuSr+KmlwqNm0Srgy8+XKYVq0rrq/7d5XvsZHoVCs+w4D6a6gd+t98sn26DTLA
	 Laloy00G6JfR7orwTsHymTRWEc9I0anN5pHGsFbHbbwTl7pf1RZnJc66KkaSFoQoSq
	 YtB/SbgYnY1mbD2GYgzz24eUEoLyHXMWNxUB4eONbduutwB9YnMa1uNY+5li0jQ7qp
	 PEsFbQJzpHz3bsv9X9MDjtbw8Vggwd4c/jw7e0wFrj1TEzYq2JmeTeRQ55oPgNOXEd
	 dIJHB96k0MMIQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 038A54E81D;
	Mon, 30 Nov 2026 11:59:41 +0000 (UTC)
From: Xianwei Zhao via B4 Relay <devnull+xianwei.zhao.amlogic.com@kernel.org>
Date: Mon, 30 Nov 2026 11:59:23 +0000
Subject: [PATCH v5 3/3] pwm: meson: Add support for Amlogic S7
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261130-s6-s7-pwm-v5-3-396935d2987d@amlogic.com>
References: <20261130-s6-s7-pwm-v5-0-396935d2987d@amlogic.com>
In-Reply-To: <20261130-s6-s7-pwm-v5-0-396935d2987d@amlogic.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796039979; l=1238;
 i=xianwei.zhao@amlogic.com; s=20251216; h=from:subject:message-id;
 bh=k3dqvYtapvbHWNWwj66SVyBBh9g0gfCVAgFBWge8jqE=;
 b=5KzLbMuS2sPGMEC8br3hGb7KzT+Ni/aGik2IussEy6BT68pw/nEwClz99kFmaSj+fm4lptXb2
 HusZf5AVzRgBbT6sGECuDhhJt6g+oQBzFL2TUXUvO6p0kOpOCfWZw2/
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index 422aa8bb20b4..e13206c40984 100644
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



