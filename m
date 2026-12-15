Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81245606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 14:46:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QF+84Uih;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RKoYwwBd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AVHWrSwjpx5xYHMU8VgNS3alFUrw7Ud1DtrUnCu83r4=; b=QF+84UihPp2fzzrA7VqmA55f5w
	DR81eVgDnSYt5oXIKh6hywH529/oUQ0npONDYNxCMucCBT/bmH51VddVLIzyKn57XF3yDpDn6mEu/
	/x86/VjN5Wz3ls/1JGQtv05mXkdoiEqCGrUsO8xTnIfsQT17fPt/dQ69ONBBA9Id86nzwEIoulKxk
	donSxjKcN1es3a2n/Ig+Mhan4r6zmTsti/cNYGb8Wl5rEsVJOIBc5Mm3fWyWvsx8YSRD/pbYPApws
	KBa3Sa22IhnTG7p/gfwPETbBsUjIGpwFMWE4Cuam2Z8hZMyU4MVWMhbLlsLLEYLQQinsfA0gW6W92
	OcYhCDiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTnJ-0000000Asds-1x1y;
	Tue, 15 Dec 2026 14:46:21 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTn6-0000000AsYP-2nYg;
	Tue, 15 Dec 2026 14:46:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BC2EB624FC;
	Tue, 15 Dec 2026 14:46:07 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797345967;
	b=F5BcpMQW3FNk8Bdir4iDMlo3gIv+eKWT4B4QZOprHK7+AWVt46f4+ESFA246v7MX8EXK
	 /hpmyimH6oODtBRgBg7w5ZXxov2hpUFIyI6pu29BU377F/GhdZNW4+p6p9WBiuHU8F3S0
	 P7zJNtLWhzYte10uESu0G+KTd32RWavjFFiH5hV558Dx1ak2qmTR+bwXOgEPMN2CQTpJb
	 eswIGis+3ItBPmKxe6eOYxHpSmEwLlShb+JrGEqCU1a/25QwhFvZYEQZf9b634q6Ykarb
	 calCArrexBmYkf6L6rySBagLcGdHH80zq+V/4t5Z41MzvLodNdWtmTvoWrnsVg0Rziw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797345967;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AVHWrSwjpx5xYHMU8VgNS3alFUrw7Ud1DtrUnCu83r4=;
	b=ye2ITR1q62gRtOmsOKlf521xwSsrFm4A5GkV+oE/NhTwdSDSgZJIV1tsQrDmALnmkb51
	 YPLqeYObTE1syzgnvErQHZjzBFLuuvuUy3s/a0TsC956nycbcTxMN2rPFi2iEpAXdS8PH
	 ODyq8gQeqCosTSJ7S/KXXPvqhpyDx//hBxE8yCyqEvfpEJpuy595Z9TO8tYtL1guJFSdf
	 CPk86mAZaWIbbK3rPQQ5uTCng2f4B/YZ/lP6IZihb8gzJFqG/b+bu8/2aFlODfWEDKx0l
	 u4sh8tLNNaWfHn6Z4gkLUQ+uQED0XLNCafyOOW6ekVqN0zbBcrRx146vmGPe0iZLJNQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id ED6D61F01564;
	Tue, 15 Dec 2026 14:46:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797345967;
	bh=AVHWrSwjpx5xYHMU8VgNS3alFUrw7Ud1DtrUnCu83r4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=RKoYwwBdb4TVMAXfFbKnm7tcGB2KnPsClLN6rkKBJcZW376uwP+m4T1OVOGingW9t
	 MclIs1Rx9/FqZdp5trRJJgB8PSawF3YYXomIWWhMh8weg9HBJAb1BMJ/pJqpb7A+v+
	 qYiSG/DoL5TVT8B54lurYd2jBP2STAqU9LaZbnJVHxJ3vgo61TWtowaxd99LeJyXTj
	 GNfmIrxwtyS8l4MnWoe4ZRWAb6HWNUt1+RUsPmUylxB3W3v/UIPPlOOSeGhK61zyn9
	 6voa32F8I46k2z5BtkNbd2iIHPIGARN1R58NQga5DUM7C4qveuHEn7KSeVmkFuv7vL
	 Wg6d/XKWh2O+A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7AA84541DA;
	Tue, 15 Dec 2026 14:46:06 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Tue, 15 Dec 2026 15:45:46 +0100
Subject: [PATCH v6 2/3] pwm: meson: Add optional bus clock for S4 PWM
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-add-t7-sys-pwm-clk-v6-2-1424cd414ba5@aliel.fr>
References: <20261215-add-t7-sys-pwm-clk-v6-0-1424cd414ba5@aliel.fr>
In-Reply-To: <20261215-add-t7-sys-pwm-clk-v6-0-1424cd414ba5@aliel.fr>
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 Ronald Claveau <linux-kernel-dev@aliel.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2627;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=jqG/58ca2zlqbmOY2RYbvV6xQ9l9/+EjdsxweQhACc8=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7Zi0OqfOaJ5+c8XGNQvWC4ca//5n7GJl7nfkwBV8bqd3
 H6dmbwdpSwMYlwMsmKKLP1zLU+8u3z0zNc96ikwc1iZQIYwcHEKwETUChkZ/pzIb9U7ZyxlW7nD
 4vaZuMnp01fsV1/64Vjcrd0vOk8LPWH4H63bd2rTUflrj2Kmhp7btmCbRmWey93Pn2W3vT1XkLZ
 FngUA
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

On some SoCs (e.g. T7), the PWM controller has a system clock that must
be enabled to access its registers, in addition to the per-channel
input clocks.

Look up the "bus" clock by name in the clocks returned by
devm_clk_bulk_get_all(), so it works regardless of its position in
clock-names, and enable it with a devm cleanup action. The clock is
optional: existing SoCs and device trees that do not provide it keep
working unchanged.

Only the remaining clocks are assigned to the PWM channels, and
probe fails if their number does not match the number of channels.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 drivers/pwm/pwm-meson.c | 40 ++++++++++++++++++++++++++++++++--------
 1 file changed, 32 insertions(+), 8 deletions(-)

diff --git a/drivers/pwm/pwm-meson.c b/drivers/pwm/pwm-meson.c
index 3a28c853089f..b544fa0ea384 100644
--- a/drivers/pwm/pwm-meson.c
+++ b/drivers/pwm/pwm-meson.c
@@ -554,25 +554,49 @@ static int meson_pwm_init_channels_meson8b_v2(struct pwm_chip *chip)
 	return meson_pwm_init_clocks_meson8b(chip, mux_parent_data);
 }
 
+static void meson_pwm_disable_clk(void *data)
+{
+	struct clk *clk = data;
+
+	clk_disable_unprepare(clk);
+}
+
 static int meson_pwm_init_channels_per_channel_clk(struct pwm_chip *chip)
 {
 	struct device *dev = pwmchip_parent(chip);
 	struct meson_pwm *meson = to_meson_pwm(chip);
 	struct clk_bulk_data *clks;
-	unsigned int i;
-	int num;
+	unsigned int i, ch = 0;
+	int num, ret;
 
 	num = devm_clk_bulk_get_all(dev, &clks);
 	if (num < 0)
 		return dev_err_probe(dev, num, "Failed to get clocks\n");
 
-	if (num != chip->npwm)
-		return dev_err_probe(dev, -EINVAL,
-				     "expected %u clocks, got %d\n",
-				     chip->npwm, num);
+	for (i = 0; i < num; i++) {
+		if (clks[i].id && !strcmp(clks[i].id, "bus")) {
+			ret = clk_prepare_enable(clks[i].clk);
+			if (ret)
+				return dev_err_probe(dev, ret,
+						     "Failed to enable bus clock\n");
+			ret = devm_add_action_or_reset(dev, meson_pwm_disable_clk,
+						       clks[i].clk);
+			if (ret)
+				return dev_err_probe(dev, ret,
+						     "Failed to add clk_disable action\n");
+			continue;
+		}
 
-	for (i = 0; i < chip->npwm; i++)
-		meson->channels[i].clk = clks[i].clk;
+		if (ch >= chip->npwm)
+			return dev_err_probe(dev, -EINVAL,
+					     "too many channel clocks\n");
+		meson->channels[ch++].clk = clks[i].clk;
+	}
+
+	if (ch != chip->npwm)
+		return dev_err_probe(dev, -EINVAL,
+				     "expected %u channel clocks, got %u\n",
+				     chip->npwm, ch);
 
 	return 0;
 }

-- 
2.56.1



