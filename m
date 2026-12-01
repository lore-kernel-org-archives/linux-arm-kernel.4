Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 353D9606A332
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 03:34:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bxsEbLjE;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BvOrA703
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=peq2f4rlB6kGg7uUMQOjSSuSv/7y68UhWvdxkoOOjvE=; b=bxsEbLjE2AMAkN1vz+YhTPnsN5
	k8ysVAmsbKDU1qcckootk9aseuzwLxoCFlaW2LgxE4eh9ACkGluXTveNF7NXKcwU1pwy/fhTXQ+XM
	F4WA47+fRcZjbEpn5S4R+zaCT4v79hB3CVmIE+kBX0dH7E/b/aDVibCz7czqGye1iEoNPdZJPImBH
	QNYKE7qnD75a6T1EC1sMR7Mqabwz0/s2Gc+JA9LW6pxUtmC073a3XhuAa+mYoTBZbG2NWzzNvsxKZ
	JWqlZ5FcfqGBIM+itMpcondXcA7EnvTW2fzdCT/de0qe0hTEGvpH2Pmi9++4EHEHw6wipAJMpc/fg
	17fnZLUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYEdK-00000006Si5-0Tiz;
	Tue, 01 Dec 2026 03:34:22 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYEdH-00000006ShD-3qtg;
	Tue, 01 Dec 2026 03:34:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5B7F7400C5;
	Tue,  1 Dec 2026 03:34:19 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796096059;
	b=zf/1uGE98FxrZwB0Azt3hvc7O1zMYrL+MfGcPJ7LnAbT+GO5T28GbMYh2a0ClD/ka6iB
	 +McZxp1up/FQaxyDYGI6kOwoMGg6197fssuQO3YdptLl4ZNVkTImL645/kUz/e3+n+0RX
	 G9UrvbEk80dhjDrbtDfBh0FRAEwajUqKa4/8m5mC6MRMCP0MGwLe0TA8VblJHrvLmaixt
	 xPWwyDG/CPSPjHrTon4FToxm8mSfwS2u8nzymsRchc8hu3DewGudm0Nxk/AG049tC65QX
	 dd6wv9XTqpRmfYyBidP8NOlyyQEOhLufMN9Dg3knHew0ptH4ftW/QeRBinwCCn7HIFw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796096059;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=peq2f4rlB6kGg7uUMQOjSSuSv/7y68UhWvdxkoOOjvE=;
	b=XS7uSm9aKjjqTDR0/RnyhYeus595ye8fK22mDCzEnc9UVuGKBgQOaLj5z1Oe/ITWLcmB
	 iU1SJ/guu/8rcOHANdLOLgd8l5bMr4EvGcfdvXetFWlPaSzzSiC7KhVaNhEzOUefaEra0
	 nuQGz21GGzui46EVK9i5qrXQ8mB+1xA/KIxeekk2yuryThwxmcTMP2sKk1g5StQqpaYev
	 lWPCixZ/fq1GBvgQ5t/ICeZCE5StwnK/rUnSCZg3h29KZBQ9hEuodRkO9vakS7rynutd0
	 UlLeSTqQ2wb1WklkLenLaZT/lMTY/N5DlYYxY/T2hPDY6d6IbzktwicNXLakYoUvbcw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3D5B91F00897;
	Tue,  1 Dec 2026 03:34:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796096059;
	bh=peq2f4rlB6kGg7uUMQOjSSuSv/7y68UhWvdxkoOOjvE=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=BvOrA703Zwd6m7Z9awBWJj7dEbFeOf1DYtbUXTtCADtjY5RfEmrJVpZ0TfqaT1hCu
	 LxRwq2TMxcbzfKySCLQlCgwYhip3geUI3anm2hs2buuGax8eB6CB6Dxgh+GMar4X4j
	 0nPRCTwcnfqBlvpyU51OWwJnSBW7QabW3wIM/da+XezliMmiaNAD85XpyNYc1TCy+r
	 8cxmnDi0EVh1bFlGVVosRM1VyC+UCTgjwOsv96Mrc9GFEXJQhYy23tnJFDxky+aV0z
	 TLWe0pddcst0cqbJCNKFuekt5yQcyh1iKWM66zrIIGYWIiYAIbatQsg0DVTkQnAirB
	 11cNOsMmyjDLw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8E64A4EB84;
	Tue,  1 Dec 2026 03:34:17 +0000 (UTC)
From: Xianwei Zhao via B4 Relay <devnull+xianwei.zhao.amlogic.com@kernel.org>
Subject: [PATCH v6 0/3] Add PWM support Amlogic S7 S7D S6
Date: Tue, 01 Dec 2026 03:34:11 +0000
Message-Id: <20261201-s6-s7-pwm-v6-0-703cc13d4da5@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIADNADmsC/2XMTW7DIBCG4atErEsFg4eBrHqPqAvzlyDVcWQqp
 1XkuxdHao3q5QfzvA9W4pRjYcfDg01xziWP1zr0y4H5S389R55D3QwEaKEAedG8EL/dBw5GajT
 OGFKa1fvbFFP+erZO73Vfcvkcp+9nepbr629FN5VZcsE1RUgEzhrn3/rhYzxn/+rHga2dGTbbC
 WgtrBYp+Fh/LOq9VZtFkK1V1SI5QSq5PsW0t91mDVBru2oDmB6EREkU9hb/rJRKtBarVVZbhQG
 s+W+XZfkBWhqyzZQBAAA=
X-Change-ID: 20260325-s6-s7-pwm-281658b88736
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, Xianwei Zhao <xianwei.zhao@amlogic.com>, 
 Junyi Zhao <junyi.zhao@amlogic.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Alexandre Mergnat <amergnat@baylibre.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796096055; l=1976;
 i=xianwei.zhao@amlogic.com; s=20251216; h=from:subject:message-id;
 bh=HQ0AGzKzoeE71+wMjYr4uaWTlu42cDvicfg8ba6tSGM=;
 b=mc2qvqsjlfMTUrICKrsZVdCfBYLYhw+fS7wMR6OOdW1JxXAC+cz9kTWZYNuDUE2r7n+ZeCAy2
 K8ah+6+XqEBAUr8IPp4KOw5/zq7JszW9UpNKsSCdlasjOzW5Q+biNGB
X-Developer-Key: i=xianwei.zhao@amlogic.com; a=ed25519;
 pk=dWwxtWCxC6FHRurOmxEtr34SuBYU+WJowV/ZmRJ7H+k=
X-Endpoint-Received: by B4 Relay for xianwei.zhao@amlogic.com/20251216 with
 auth_id=578
X-Original-From: Xianwei Zhao <xianwei.zhao@amlogic.com>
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

Add bindings and driver support Amlogic S7/S7D/S6 SoCs.

Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
---
Changes in v6:
- Drop the subject of [1/3] redundant characters "bindings".
- A maximum limit of 2 for npwm in func probe [2/3] and update the commit message.
- Link to v5: https://lore.kernel.org/r/20261130-s6-s7-pwm-v5-0-396935d2987d@amlogic.com

Changes in v5:
- Since [3/4] has already been merged, drop it from the series.
- Update the commit message of [2/4] to better match the actual change.
- In [4/4], add the missing space in the commit message and move private_data to a more appropriate location.
- Link to v4: https://lore.kernel.org/r/20260827-s6-s7-pwm-v4-0-d28a2015177d@amlogic.com

Changes in v4:
- It is divided into three submissions based on the function-driven part.
- Merge and modify functions for init clocks, According to Alexandre's suggestion.
- Link to v3: https://lore.kernel.org/r/20260521-s6-s7-pwm-v3-0-57b073fbafef@amlogic.com

Changes in v3:
- Use npwm instead of single_pwm in priv_data and format adjustments.
- Link to v2: https://lore.kernel.org/r/20260402-s6-s7-pwm-v2-0-657dce040956@amlogic.com

Changes in v2:
- Simpler s7 clock desc, and drop the example in bindings.
- Make minor changes to probe based on Martin's suggestion.
- Link to v1: https://lore.kernel.org/r/20260326-s6-s7-pwm-v1-0-67e2f72b98bc@amlogic.com

---
Junyi Zhao (1):
      dt-bindings: pwm: amlogic: Add S6, S7 and S7D PWM

Xianwei Zhao (2):
      pwm: meson: add the PWM count driver data
      pwm: meson: Add support for Amlogic S7

 .../devicetree/bindings/pwm/pwm-amlogic.yaml       | 19 ++++++++++++++
 drivers/pwm/pwm-meson.c                            | 30 +++++++++++++++++++---
 2 files changed, 46 insertions(+), 3 deletions(-)
---
base-commit: ed17ca6b91b8258eb5fe023992875cbb54d04614
change-id: 20260325-s6-s7-pwm-281658b88736

Best regards,
-- 
Xianwei Zhao <xianwei.zhao@amlogic.com>



