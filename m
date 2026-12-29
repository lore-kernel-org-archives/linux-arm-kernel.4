Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57421606A6B0
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 20:26:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r/2WS+Pv;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nBowfNVg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=FsfgXvh9e2+CuCyilqicBSXIR83muAnINM/bvjKFBsI=; b=r/2WS+PvJa+UI/HhMlJv5Gis3c
	FXqx0WZngWMscrnYuzwI85zgKDrDfeUny6z2yxPz08Y0lHpJ1Akx04hi6qE4Sid6X0aAGN26fgD/3
	svIbPZt0SFzuRE+qOcoTOLjswqwc93v9rGCYVir/qLiJaQw5cTqvEyt85coJ4A9dxal5CdREYpiVO
	qYArKs4aa24wRriH/Vvboh7lalCjbuLQZp9YnmUzp0s3lpRVV46GvtJzbeNcgpXHdIrvH3PTa6JZP
	zan1VACXmZpqiNub7GRYJPh+sIGaCiBmKocFBljSrkGFgPw3+O6ZlKiK1Zif/F245ad6L8mohgiaY
	qeDdZLKg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xidmE-00000004YSv-3wI3;
	Tue, 29 Dec 2026 20:26:34 +0000
Received: from mail-qk1-x72b.google.com ([2607:f8b0:4864:20::72b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xidmC-00000004YS9-0BLH
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 20:26:33 +0000
Received: by mail-qk1-x72b.google.com with SMTP id af79cd13be357-94c71ef500aso533198185a.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 12:26:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575990; x=1799180790; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FsfgXvh9e2+CuCyilqicBSXIR83muAnINM/bvjKFBsI=;
        b=nBowfNVgPRN1hH2J3MfWHFKrBkBbAFi4Eq9f/qkSoZbmaudABZKCI03IMHEAOQpaEN
         lYLUeVosV41ayYxxqjKoyIK9ty8EVCd9nSQR5BWFFG6mAU8H7xS3NP1nZcxznhcrfrV9
         qs6Bt35BTlOT9zA2VMUgLKtlwgcsZ7qdeFiBNfYz2OnWg1DXS/EA3rvbiI1jBApA49i8
         j0i8Pqh7nlRLdR5kWa6qTmQBgn+91kO9QZFBiuqeRgKyxP0jf5gE9sfDK8hVM9UhMX8q
         QrSyOV8nF2x25Xra32sPQHwNzMkjuD9OANzlSsFBxgZxBfyPNIiUHKJS5TCIrP8f9GE7
         5V4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575990; x=1799180790;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FsfgXvh9e2+CuCyilqicBSXIR83muAnINM/bvjKFBsI=;
        b=bcJo7AqwSlzc9DsC83mbn28pOyBGwFtJyuiWtwafz1QTqqR3VkjL3Ipu38zgJQEy2a
         BtOL88Iq0sSQybmL/RUgO4hi4lKyJI7gdppQ/reFzWrMx4WrrQUjmd9rldz43yulYjcY
         6SQe6ojpVUo3qmpUtg9kki9e1osBsfyrsa6teeZVZvp7yYA4dQiy1fOgpVLAj4WGUInS
         F+VxuFLn7beoK3hRYzbF1bM50JpXgdOr0NGajCqXV+B8NSTE0v830BOfxeH3NRvUmNx+
         BGExoMtAwlrck2nOJrL/NCc8liO0cZ4cNRwPF2udWv07F1hecaEUzhgGi6rb4dhadvyS
         cBUg==
X-Forwarded-Encrypted: i=1; AL+hErHBhtanM7c3BtO6khu6X/WfXmDsR40OTm3V45LvwjlhB/CQ9F7omU7+PAa/IM2XSFRHtInz5mDyHSuWv1TMR8IZ@lists.infradead.org
X-Gm-Message-State: AB4q+uGi8TmXwXlLvwzAmqVRn4cCctUCoKywRo2ulKfJKFiCWwcRW3EW
	giVstN742xT2dhAUiXRBtI7ccTaqB4RsgHLO2iBgTMyGB6NJ8RUPYvZY
X-Gm-Gg: AZFdTZeVbt1wYKxo4rnK3zhVMKRQCG9q8A1V+rG02ztZNYeTwv7NXKwLnAciS0vX6BC
	F6L6qtdMVzmgtOVjUxqBYLALa6MS76ZIg2st9dQlvPgTd+Ax1kTStVBPgNqJlmpgMBR8optiCxl
	vS7GtjCleZ0J1talp2U3XIl6sW06+3y19utS/wU4PIx5PyfUlJJRwa7VsYJIdvyWu3w1edn63W6
	B9JeTSG2CB9TqM3UQKkxfO1I6hH/HoDz0Gn//6UtaOV3umSDDIPrYYDdzxBzqpstc8z5fFKo2wl
	5OrF5zQEzS5GC5WwBBEnN/xzc0U2SWP3ZyQ4TP92iwYWJhDJAe4ry784/mc0p367DjM3pHPNzqS
	nMPn3Bcn0kW4IJcfvCvlq+rfDynmZRpjcdS5tlkiS0Rhil8oK6v5sYGlbrYM8fSKkfpDEsEm79I
	fpm7hg1m2kWqmFWWjQ1OKL5T4EJoJ8BrCT1kYdWoWunHfboVWBg8dzcjlCKNskn6/zxkCrmnS7D
	SAvhud8LXnBKE7277qME3hWDDfnI04EUqIWcxl4eaooF4Ns7ButcPpRwxkW6J2+4cGcH8dfXFPY
	TtmTai6ynS3L7eG6Ulhut96TqUq37OM4rU3ic+/na/hsUMQmich1uS/bRHDwaYnNAZr6EzQBlDR
	2i1AtmJtQTMFOaYkgnxfQCyfm4u8ESMuCvLEEnruOTjiLfKZ8e16fHPeUaqHT
X-Received: by 2002:a05:620a:471e:b0:94c:92fd:38c8 with SMTP id af79cd13be357-9562ec8fb0cmr4923313785a.82.1798575990484;
        Tue, 29 Dec 2026 12:26:30 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef15f87sm268036966d6.8.2026.12.29.12.26.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:26:30 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Tomasz Figa <tomasz.figa@gmail.com>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/6] pinctrl: samsung: Add gs301 and gs401 SoC support
Date: Tue, 29 Dec 2026 15:26:21 -0500
Message-ID: <20261229202627.735341-1-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_122632_087627_3FB38C92 
X-CRM114-Status: GOOD (  11.63  )
X-Spam-Score: -1.9 (-)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds the pin controllers of Google Tensor G3 (GS301) and G4
(GS401), which have the same banks. The three controllers in gs401.dtsi
need the PMU support in patch 9 of the SoC series [1] to probe.

Testing: booted on a Pixel 9 Pro XL together with [1]. With my development
tree, which has the same callbacks, suspend-to-idle and suspend-to-RAM both
work.

Based on for-next of the Samsung pin controller tree.

Changes in v2:
- Rename zuma and zumapro to gs301 and gs401 (Krzysztof).
- Make gs301 the fallback of gs401, not the other way around.
- Store the wakeup interrupt numbers of gs101 in the bank data too, and
  remove the counter.
- Move the system core callbacks to their own patch, and skip saving and
  restoring the banks in the device callbacks when they are used.

[1] https://lore.kernel.org/all/20261229201955.731569-1-trijalsaha2012@gmail.com/

v1: https://lore.kernel.org/all/20261226165841.95848-1-trijalsaha2012@gmail.com/

Trijal Saha (6):
  dt-bindings: pinctrl: samsung: Add gs301 and gs401 pinctrl compatibles
  dt-bindings: pinctrl: samsung: Add gs301 and gs401 wakeup-eint
  pinctrl: samsung: Store the wakeup interrupt numbers in the bank data
  pinctrl: samsung: Bound the gs101 wakeup mask index
  pinctrl: samsung: Support system sleep in the system core callbacks
  pinctrl: samsung: Add gs301 and gs401 SoC pinctrl configuration

 .../samsung,pinctrl-wakeup-interrupt.yaml     |   6 +
 .../bindings/pinctrl/samsung,pinctrl.yaml     |  64 ++---
 .../pinctrl/samsung/pinctrl-exynos-arm64.c    | 221 +++++++++++++++++-
 drivers/pinctrl/samsung/pinctrl-exynos.c      |  34 ++-
 drivers/pinctrl/samsung/pinctrl-exynos.h      |   6 +-
 drivers/pinctrl/samsung/pinctrl-samsung.c     |  57 ++++-
 drivers/pinctrl/samsung/pinctrl-samsung.h     |  15 +-
 7 files changed, 352 insertions(+), 51 deletions(-)


base-commit: d795f062a8d693600b8bda45ad820ac39ef2b9e9
-- 
2.98.0


