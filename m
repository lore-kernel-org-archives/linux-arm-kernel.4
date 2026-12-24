Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F532606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 21:02:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pxkav3dI;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vn4sR9eu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Lrm9rDGhIoOuMvZxBkLzf5aDiLGwNHjiPD+Xc5FMGHo=; b=pxkav3dIMs/A2bPmpcGEXdK8E6
	Jc0p0UskJhLUfVZJtDxziWuPl1y2Xz7suOyZ+j3CYE7vm6RIGDwfaWpoENPnrgDJIxtyg6ormoJZV
	b3CINj7hX6IK/S9gKW0V1JgXJgs63m2vDh0BJrMD269vGOV57FDYvOS+/Rz8nkhqJsVp7dZTE9X/1
	s4o+aGXbcW7bhyohizlZHpO1nIk8K4jhm9ZqwVo8et84FIAZomijHbVfL0x33NOEhGILMojRsfQlD
	n1jB+XaWj5oKUcRI5fp8CWkF3h6k3sSomoTifLail9XttPFET8mis4D6YyTILbtrAWmSajv62yQrH
	8zCrcPog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgpxG-0000000FiCf-1fqh;
	Thu, 24 Dec 2026 21:02:30 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgpx8-0000000FiAj-0pqi;
	Thu, 24 Dec 2026 21:02:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5A3E543DB5;
	Thu, 24 Dec 2026 21:02:21 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798146141;
	b=SULt7XYUNK5hMiDevHzcA93nAbjyGcztF4xJuImwgcwYhV0hhi2T7DY8N8xHjr8J2cUa
	 n8h1kiCrXV3eSsRNezxBi+lKLpxLK/3PIC5rhAUN4wWWZ+J6qvxI8WB8hcU1qyAST1Egt
	 vR42G8cyEXp+AQ3p3+6q2GwkiBcNSwwv+O8JCvVdf1NUOublUWRSCDe2tUMLEG9Tsc6rk
	 ggMNYSTCDcrp2D2RIkWGOT0dK932s9wmsD++Ysd/gHzDyLOzfHhsxH/S0ZOPY8jmYhgu9
	 VZbXInCXQodZu/80OGIq160oGLrOtw8QS5EIVf+vDXNENIruV+IHbLUmB6ZdggaQo0w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798146141;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Lrm9rDGhIoOuMvZxBkLzf5aDiLGwNHjiPD+Xc5FMGHo=;
	b=Mtff90If+mIYz4Edc7dtCr98Ox+9ygxMcr3QS4t8lxNV473T7O0swfW1g6fNQEXzikpc
	 wl5POeYugZjTtOV8MPjcu2B3qEtZClJ++2c6hM18ExnqJ8n1zSGa720iuoskoEvOvMg0g
	 546YCQ82ARnk5vxvmL8sWcKzoiJ34AQ4DPuTjSm0r/6TqIM9YIB+teJExMjYG+QGgM/k2
	 wk262XbVtX48bowOlwQBGwac89ofJT1eyySy8W14ggENN91JKWKKuMXjmC4i6Spa9o4+g
	 XV0DFlIdNBSjRmjRtmqTPYRduU/FmcYteRmW1JMEvp+CWWmexUxAW4S2VRfL/C7/F9g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 906DB1F000DA;
	Thu, 24 Dec 2026 21:02:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798146141;
	bh=Lrm9rDGhIoOuMvZxBkLzf5aDiLGwNHjiPD+Xc5FMGHo=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Vn4sR9eu159oHHFRzckWE7cRqAvkukTEReYtp/QXq63A+RA0M9ileZrW0zFap9nxT
	 9HGFBRgbvbWxiWE4XWMWfG1hBtHPZEI2ee/esm1CvParTb2gG8N3j6y9mQRGJecSIs
	 /v3lu+ggc4bB9e9cJT/CV+RDc6nEfXmtdUDFlxXw6GKOyr0zy1aGbD5GxSPFBc5/Ec
	 6GOTbGmpnrq8Q98owLmGf6hvPoPe37p2lfrMKOwAkY08XxpYDXh7ZZyZcXGiu2rr6l
	 fhdCYY+tzSRgq91TkYfhI1swW93K9hsvA/UVVIzrNywxDA7r2lRn8Yo656LpCxoJKx
	 QqKGaUktuczbQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 208D6576A7;
	Thu, 24 Dec 2026 21:02:20 +0000 (UTC)
From: Ruiqi Liu via B4 Relay <devnull+Pnut.vip.qq.com@kernel.org>
Date: Fri, 25 Dec 2026 05:02:19 +0800
Subject: [PATCH] regulator: rk808: Use write-masked is_enabled for RK806
 LDOs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261225-b4-rk806-ldo-is-enabled-v1-1-87e33e2ce3be@vip.qq.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yWM0QrCMAxFf2Xk2UBX1iH+iviQtpmLzk6SKcLYv
 7vq47ncc1YwVmGDU7OC8ltM5rJDe2ggjVSujJJ3Bu9833ofMHao96PrccoziiEXihNn5C65RC6
 FkAfY7afyIJ9f+Xz5s73ijdNSc/URyRijUkljnR5kCyts2xcDLmQGlAAAAA==
X-Change-ID: 20261225-b4-rk806-ldo-is-enabled-e4c0ca0c55df
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Shengfei Xu <xsf@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>, 
 linux-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org, 
 Ruiqi Liu <Pnut@vip.qq.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798146139; l=4037;
 i=Pnut@vip.qq.com; s=20261224; h=from:subject:message-id;
 bh=k942xcHDGKzido7eW6jPyvphRNmGo0LjfWodZZjbk68=;
 b=+ooppXBkeiE+2pkyIoYvtm7fh9zI2v0F/W45K76YN4RcxMPDfhL2BjcQEpzTSWFV1MqEswKS3
 JTop9HQ6tgKBEhJs4v+Gn07ta1GOPgpAUGpDHqwTjAsQDHIBgLeaokF
X-Developer-Key: i=Pnut@vip.qq.com; a=ed25519;
 pk=CdIoF9l3A1vHgPJXQ58zcWntxB44bGqWSczMOfSm8Xk=
X-Endpoint-Received: by B4 Relay for Pnut@vip.qq.com/20261224 with
 auth_id=1990
X-Original-From: Ruiqi Liu <Pnut@vip.qq.com>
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
Reply-To: Pnut@vip.qq.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ruiqi Liu <Pnut@vip.qq.com>

All RK806 regulators (DCDC1-10, NLDO1-5, and PLDO1-6) use write-masked
enable registers (RK806_POWER_EN0..5), where bits [7:4] are
self-clearing write-enable mask bits that always read back as zero and
bits [3:0] hold the enable state. Because RK806_POWER_EN0..5 are marked
volatile in the RK806 regmap and RK806_REGULATOR() sets both
enable_mask and enable_val to BIT(ctrl_bit) | BIT(4 + ctrl_bit),
regulator_is_enabled_regmap() compares (val & enable_mask) against
enable_val and unconditionally returns 0.

While rk806_ops_dcdc already uses rk8xx_is_enabled_wmsk_regmap(), both
rk806_ops_nldo and rk806_ops_pldo were wired to
regulator_is_enabled_regmap(). As a result, all RK806 NLDO and PLDO
regulators always report disabled, which also causes the regulator core
to skip voltage ramp settling delays in _regulator_do_set_voltage(),
bypass unused-regulator cleanup in regulator_late_cleanup(), and return
0 from regulator_is_enabled().

Switch rk806_ops_nldo and rk806_ops_pldo to
rk8xx_is_enabled_wmsk_regmap() to match rk806_ops_dcdc.

Fixes: f991a220a447 ("regulator: rk808: add rk806 support")
Cc: stable@vger.kernel.org
Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>
---
Testing (Cool Pi CM5 GenBook RK3588, 7.3.10-edge-reg23 carrying this
patch and the orthogonal suspend_*_state sysfs fix, 2 boots:
initial boot + warm reboot, sampled past 30s regulator_late_cleanup):
- Static / compile:
  * make ARCH=arm64 W=1 drivers/regulator/rk808-regulator.o: 0 warnings.
  * scripts/checkpatch.pl --strict: 0 errors, 0 warnings, 0 checks.
- RED (unpatched 7.3.10-edge, stock DTB):
  * All 10/10 RK806 DCDCs (dcdc-reg1..10) report state=enabled.
  * All 11/11 RK806 LDOs (nldo-reg1..5, pldo-reg1..6) erroneously
    report state=disabled despite regulator-always-on and active users.
- GREEN (patched 7.3.10-edge-reg23, Boot 1 + Warm Reboot 2):
  * All 11/11 RK806 LDOs (nldo-reg1..5: vdd_0v75_s3, vdd_ddr_pll_s0,
    avdd_0v75_s0, vdd_0v85_s0, vdd_0v75_s0; pldo-reg1..6: avcc_1v8_s0,
    vcc_1v8_s0, avdd_1v2_s0, vcc_3v3_s0, vccio_sd_s0, pldo6_s3) flip
    disabled -> enabled on both boots; all 10/10 DCDCs remain enabled.
  * Zero unexpected regulator_late_cleanup() disables (all 11 RK806
    LDOs declare regulator-always-on in rk3588-coolpi-cm5.dtsi).
  * Full subsystem non-regression sweep across both boots (Wi-Fi,
    Bluetooth, NVMe, eMMC, eDP/backlight PWM, Panthor GPU/panvk,
    ES8316 audio, i2c-hid touchpad, cw2015 battery, dc-charger, lid
    GPIO, USB hubs): 0 regressions, 0 failed units, 0 Oops/BUG/SError.

Tool-assisted development disclosure (per
Documentation/process/generated-content.rst):
- Root-cause audit, patch authoring, static/compile validation, and
  live RK3588 hardware-in-the-loop verification: Antigravity CLI
  (Gemini Neon).
- Independent adversarial bit-mask, code, and raw HIL log audit:
  Antigravity CLI (Gemini Carbon, High).
---
 drivers/regulator/rk808-regulator.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/regulator/rk808-regulator.c b/drivers/regulator/rk808-regulator.c
index 3e51a758c..f4a7b0415 100644
--- a/drivers/regulator/rk808-regulator.c
+++ b/drivers/regulator/rk808-regulator.c
@@ -975,7 +975,7 @@ static const struct regulator_ops rk806_ops_nldo = {
 
 	.enable			= regulator_enable_regmap,
 	.disable		= regulator_disable_regmap,
-	.is_enabled		= regulator_is_enabled_regmap,
+	.is_enabled		= rk8xx_is_enabled_wmsk_regmap,
 
 	.set_ramp_delay		= regulator_set_ramp_delay_regmap,
 
@@ -994,7 +994,7 @@ static const struct regulator_ops rk806_ops_pldo = {
 
 	.enable			= regulator_enable_regmap,
 	.disable		= regulator_disable_regmap,
-	.is_enabled		= regulator_is_enabled_regmap,
+	.is_enabled		= rk8xx_is_enabled_wmsk_regmap,
 
 	.set_ramp_delay		= regulator_set_ramp_delay_regmap,
 

---
base-commit: f0457033b41dc8e59db6532666f1f9024c1b4418
change-id: 20261225-b4-rk806-ldo-is-enabled-e4c0ca0c55df

Best regards,
--  
Ruiqi Liu <Pnut@vip.qq.com>



