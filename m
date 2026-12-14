Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFB8C606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 19:59:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TwiTjhzm;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PGESTlOP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=CVZFIWdLz9/DDS1ZxYNfWD7gKoRNpEWNG/pi9U8rVx8=; b=TwiTjhzm1BJC6qfQpWiFWSXvBJ
	ZBzLvxgV6FaiuzkY8i6bvWq6xYTj+xSsM+iH63AtEi20dFjZmZTOuqzwSBdxkUZxtiHh6XDrB2hlh
	aEljDWiF4+B2wWY6hgz0hv99nuupyuN7vpUQWKbJBurDNGmlsceRToEI8C6aMj5pRcgaWaZLZgWW5
	2qXJh7+CHLXa+2gMZ97Nm90l4H+Ak0KRtDDdfzkN8uhx8qL+p5TWQilu5cc6c04i0XBlCfelOxy7q
	TTqPQQdeBfvGVSbZzDWtdxe3ofQ8XRvs48/iNQCdYqPXr421zg4ZF8+z68Dbj9bhzj1rakg4elJkn
	uBG2755Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCCl-00000008mJn-10M4;
	Mon, 14 Dec 2026 19:59:27 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCCj-00000008mJK-2r2h;
	Mon, 14 Dec 2026 19:59:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1F9C742D81;
	Mon, 14 Dec 2026 19:59:25 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797278365;
	b=bu5AK4CVg5tFqzaZmULPkV23gu1X5bGQDO/LiCNREbzOVOOUGOKvHwZmxH8luqIdw/+t
	 pHendNSEEr5wzxs12d1eVLerXMwSd2k/0gK1dCqjTy2nsZrgPo26TPay6epHUOCWbeMiq
	 KlX3I96R+mEeTW6XnKJBIC1q8QeBpTYdgjMwxfH8qH1P0erNu02qaLLno2JM8Qt/AX4lF
	 GA17k19VjaewgzMOdrS7Nd69kBYd+XlhIl1XFCuVBmsLqGSlHff+H6IGghHGJC5mxxIt5
	 s3E8fR5VH7/5eJjcUIdFnrc4qGfsL2c1/Nq2TLpwNVKxVZpyFOdrNrM4LieNJvDgA/A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797278365;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=CVZFIWdLz9/DDS1ZxYNfWD7gKoRNpEWNG/pi9U8rVx8=;
	b=0xBQ3FD7gTHx2KVyd2yBVvTkpduTksdxupkCaF60k4+aBOQRrlmQnopMejaUWKo2zxyh
	 uKcGatPAP5mH3ISsUnUas1nYa7OopugBAGB4HSjtnBosWPfSLonLwjqbe//2TPfvr2f9+
	 QV2Kxpd9RrngTX+wLlBILKdKPna8O2vaipUHsStT5JgyoE46pjRFgbN8I4tCMjCYWjdBA
	 7swCQw+Yn/iP+3T9vkqm4tA0HyIDXAx91lN5NAFaDoft+DOJIhNIE80eJBNakJR6RXk2c
	 5rRncBFuCwYJ0ZlQDv+LZezkEWuV8KbSXETYDWxuMsiPe5TyYm4+SScjnqOI7sD1ZeQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 51E061F00936;
	Mon, 14 Dec 2026 19:59:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797278364;
	bh=CVZFIWdLz9/DDS1ZxYNfWD7gKoRNpEWNG/pi9U8rVx8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=PGESTlOP8yJQvH1pJUsWryL2YvdXPEV4DEpDrnbFBrpgyK1IcJhqUgAWrG+nhCSHJ
	 itEaPtFzC3BofAX34ANAOdHh1k4Z8MFMg0mmIxVuSAoEDJZkRrdt4HTYGpe2dHYnXJ
	 uI1nhsN+O9EnNtO93Rzuiz4jy+BhoB9ucbsdAckd5iayCCFvSv7Wc0tJVJjuNwr8kt
	 b+OclaHYuE8fgnBlq+8QylNNIizoqJpOn70Raq7/4pe2ziZjN0lXLpPYyWZ3HQxskc
	 ptvfiu9JkcY/MFC6O41Hfuv4cnseX8Vin4T1KclaWN2SALM9UOHHUz/d4YL9MAeT2y
	 B3ibCpGGmE8sA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C5DBE53D01;
	Mon, 14 Dec 2026 19:59:23 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Subject: [PATCH v5 0/3] Add T7 PWM bus clock support
Date: Mon, 14 Dec 2026 20:59:13 +0100
Message-Id: <20261214-add-t7-sys-pwm-clk-v5-0-72108de3dd4e@aliel.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAJFKIGsC/33NTQrCMBCG4atI1o7MTP9deQ9xkTQTDdYqiVRFe
 nejCylSXL4fzDNPFSV4iWq9eKogg4/+3KcolgvVHnS/F/A2tWLkEhvOQVsL1wriI8LldoK2O4J
 Dca4mI8Kk0uEliPP3D7rdpT74eD2Hx+fHQO/1LzcQIGBhGpK6cqibje68dCsX1FsbeCoUswInw
 XGmmU1Fumh/hGwqVLNClgSqbVlqIzq39CPkX4EQaVbIk1CLZUOCrXUyEcZxfAGtoPgYeQEAAA=
 =
X-Change-ID: 20260924-add-t7-sys-pwm-clk-f0eff81bee21
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 Ronald Claveau <linux-kernel-dev@aliel.fr>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3419;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=KGwWJrCmYADMqVO0hZMRbbV5m33notU5r1CbA0x1CQk=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7aC19QnO6Md5XLlQ12nJ3TyvU25cO/1FL2NkkdkQ74uP
 nX3xCOtjlIWBjEuBlkxRZb+uZYn3l0+eubrHvUUmDmsTCBDGLg4BWAiZ8UYGT5eZ5DxiJoinNsX
 GBrmn6HH/P/dKdVt7x/oGj2Yv2udozQjwx3jaRFRs7cc+7fKpneFHnPSW/YF/86afJO1nf17oVv
 OeWYA
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The PWM controllers on the Amlogic S4 SoC have a system clock that
controls access to the controller, in addition to the two input
clocks of channels A and B. The A1,C3,T7 which fallback to S4 have
this third clock too.

It is currently not described in the device tree, so it is neither
referenced nor enabled by the driver.

This series adds support for it:

  - patch 1 extends the binding with a third "bus" clock for
    amlogic,meson-s4-pwm, and makes clock-names required for it;
  - patch 2 makes the driver get and enable the optional "bus"
    clock, leaving existing DTS' unaffected;
  - patch 3 describes the system clock in the A1-C3-S4-T7
    device tree for all the PWM controllers.

`dt_binding_check DT_SCHEMA_FILES=pwm-amlogic.yaml` test is ok

W=1 dt_binding_check DT_SCHEMA_FILES=pwm-amlogic.yaml
  SCHEMA  Documentation/devicetree/bindings/processed-schema.json
  CHKDT   /home/rony/CLionProjects/linux-khadas/Documentation/devicetree/bindings
  LINT    /home/rony/CLionProjects/linux-khadas/Documentation/devicetree/bindings
  STYLE   /home/rony/CLionProjects/linux-khadas/Documentation/devicetree/bindings
  DTEX    Documentation/devicetree/bindings/pwm/pwm-amlogic.example.dts
  DTC [C] Documentation/devicetree/bindings/pwm/pwm-amlogic.example.dtb

Process finished with exit code 0

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>

---
Changes in v5:
- Rebase onto next-20261201
- Patch 2: Manage "bus" clk retrieval with recently added
  devm_clk_bulk_get_all(). Uwe's feedback.
- Link to v4: https://patch.msgid.link/20261001-add-t7-sys-pwm-clk-v4-0-8ed2b1e0cdfe@aliel.fr

Changes in v4:
- PATCH 1-2-3: Replace clock name "core" to "bus". Thanks to Chuan's feedback.
- PATCH 1: Remove unnecessary duplicated example. Thanks to Conor's feedback.
- Link to v3: https://lore.kernel.org/r/20260927-add-t7-sys-pwm-clk-v3-0-18d66abea4d1@aliel.fr

Changes in v3:
- PATCH 1: Require the third clock for S4 and all SoC which fallback to it.
- PATCH 3: Add the third clock to A1, C3 and S4.
- Link to v2: https://lore.kernel.org/r/20260925-add-t7-sys-pwm-clk-v2-0-f23a22b71a5c@aliel.fr

Changes in v2:
- PATCH 1: Permits to use "core" clock on S4 SoC and all the ones that fallback to it.
           Rename "clk_a" and "clk_b" to "channel-a" and "channel-b". Thx to Conor's feedback.
- PATCH 3: Rename channel clock-names as done on patch 1.
- Link to v1: https://lore.kernel.org/r/20260924-add-t7-sys-pwm-clk-v1-0-05b91e87f0a9@aliel.fr

---
Ronald Claveau (3):
      dt-bindings: pwm: amlogic: Add bus clock for S4 like
      pwm: meson: Add optional bus clock for S4 PWM
      arm64: dts: amlogic: a1-c3-s4-t7: Add bus clock to PWM controller nodes

 .../devicetree/bindings/pwm/pwm-amlogic.yaml       | 13 +++++++---
 arch/arm64/boot/dts/amlogic/amlogic-c3.dtsi        | 28 ++++++++++++++++------
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi        | 28 ++++++++++++++++------
 arch/arm64/boot/dts/amlogic/meson-a1.dtsi          | 12 +++++++---
 arch/arm64/boot/dts/amlogic/meson-s4.dtsi          | 20 ++++++++++++----
 drivers/pwm/pwm-meson.c                            | 15 +++++++++---
 6 files changed, 88 insertions(+), 28 deletions(-)
---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20260924-add-t7-sys-pwm-clk-f0eff81bee21

Best regards,
--  
Ronald Claveau <linux-kernel-dev@aliel.fr>



