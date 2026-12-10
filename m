Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 581A6606A68C
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:21:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ytUvvDD2;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wx5xs4ij
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ylB7xIjnFsLAWUDNNkiS4wDmm06FGlu2+txrxGo3ZBI=; b=ytUvvDD2YmYXJrM1avlc1wXK40
	AaI/sUIGIPHgdG2V5QyeFKsrTcvKDHivp71ZEReRJpww/mEypFRY5uRrjsb+t+DjN3rhOhk2KJgf1
	vp60cW3p/VXBKa8GjFdWV25Rvm2ZArFqcQI/DIIIIao7A1W2yZbhmsP60v9S/5l9c7NfocMvsJ8UH
	NKx5kFlzBfA1QjPTmCAkiscqySKBSamM8elOLwZ8eyiAjG6W+8Tehw+wa9y3CfPSKXQBYIQU+BJaf
	K2shtC3fdzX2yzofYNHWNgfI7vO9BTRHsUtHFwooFvw8jNQGRQwuv1RU83XwO7BAyIvlG/rtzmKv6
	Er/Hlg7g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf1M-0000000FSgn-17Yk;
	Thu, 10 Dec 2026 14:21:20 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf1I-0000000FSdm-2eKm
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:21:19 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so15016215e9.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 06:21:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912474; x=1797517274; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ylB7xIjnFsLAWUDNNkiS4wDmm06FGlu2+txrxGo3ZBI=;
        b=wx5xs4ijT6bGnsXZergWMwnXm23YdIcJ0MieXLEAwWzokFVVo8dJLQaHskf5nHXmzo
         LaTKFW98cSF4UiYjFRpOPu29ilCxoCb+cjLl1oDCE9BgNYZZwAdFFJ65S+0/hY8/owBa
         QPxX/VpTPzxDJttqSD7V0usU3bCVrk8IvAr5VqAED2DLhgszsmYmbX/Qk7W8UDBsPZ6X
         259iYrqUohBK5cfJlgy65U11tgBuIz8SLs4dx5iapPAWSdvKaWEDq+Mzu6MM2LRYILYC
         q6f7fWlpAgOQ8XhDnMkpd4zRFHQsE+o6U/xkiIEmtDlfCas5xuoL68yBF1XUSIR4sBsI
         9RzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912474; x=1797517274;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ylB7xIjnFsLAWUDNNkiS4wDmm06FGlu2+txrxGo3ZBI=;
        b=fpwFajZKchAantj4kVV1j6bW61k83ryheecbsPSBWdT62K6QUUCt8Ls+k7kLYnl3NN
         eJ2+ZZzz2AGT9Q4052WDNhXivbZACXWp4DqqD8M9Y/0r+ES1MK3wHF/BhjvSvusiokWX
         7oX0liBofuGoE0PLx4D1SZszQNj7wWQuHqpFrLdMGd4fPniONoLQT77srIhtaHvSSjIt
         4ho/uHYCBRZS+HUWk4GlpbIOXG1C+YjX/6iO3qpKgFaefxm+2SRUFxsxty52KwProFcj
         8HYYpDayDBF3bvPDF3/UjfJMqsDh0LMfi6tFxRslrKqOEmlSAasKC7eeSRPJfQvheLKA
         bK9g==
X-Forwarded-Encrypted: i=1; AL+hErET+Yj87XernFl34LB0YHK8NQemp0oAmaCCQXqy3TGilLxjJfvfyGeNqwFnQDMQIh+2aab0Egt+qc+b0EwqU9WK@lists.infradead.org
X-Gm-Message-State: APuU4Z8R9z83zfQeTTB094XOnJm8e/AHBnuzID9RyUlknyauxM2Cst/x
	hWuCnnDqZgqb5CgHzfCn003lEXmN2G+IfxSE6AYTW5pZimMkNImhlI9u
X-Gm-Gg: AZFdTZe+zthtkYT86lceV+1lMNmcUzUGs2UPPf5T5kUYeK8LXjIzP5QKymbRBRuDiI5
	86QY1E+5sA3vpVgBjXomzhqiHtzV0/hWxjdTjc+FF5gynmIfX+lO1iXOB/5trxE4aT2rRSDCYb4
	hfuYgTm+VR/55RSqgPgLqLsfBKII/z8K5sH9Mb6ILknWRckixMly5IjkNXYKlnzMlE7LDcLMmAq
	Gs1Xk4i/nLA2HuHw6JaT49x4wmIJch5hML0sl0hcFajDQBXa+6yhOXKqTEJ4T7fDv4A0NY3jqNp
	O7ltfwtKAePxXJpe9JEntvoSwNT/2A2mseelvaDOqWw5tIl6FwgbAGjjXTvp4DzSGRZjvq/9kd1
	FnHC+D7xKfI+3Ll23hQ2NtACtIUOhqGvw/WWTOpXmqnIn4BMFal2JEiZmzCbfv+soj5iyxQCX1P
	9gmfmlC65eWXUV8mWkkGdtZK1z3sjp1hoapdNAtgq+e4A/57Gr5xdz//uFeCOqyyLaC4yt+viLk
	7eAcKCfTSpJuCDXU+jM+DyTZye5RS6siPckrnjnpyQBKEAIED2C889GzTA3isP2MEWHoQnmlPMU
	9ArN5W1VoICAkqZ121WrDHC2omQsDMK+VzYwkUZ6Ft2hbazQ0X187yld5eWfOSBMoa6BsHX4Qjq
	L
X-Received: by 2002:a05:600c:1f91:b0:4bb:52d8:73ef with SMTP id 5b1f17b1804b1-4bc0ed3e643mr118507315e9.34.1796912474351;
        Thu, 10 Dec 2026 06:21:14 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:13 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Subject: [PATCH v5 00/10] Add initial support for Qualcomm Halliday and
 Samsung Galaxy XR
Date: Thu, 10 Dec 2026 14:20:40 +0000
Message-Id: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIADm1GmsC/13OTW7DIBAF4KtErEvEAMbQVe4RZcHPJKZy4gYcq
 1HkuxcnreqyfGi+93iQjCliJu+bB0k4xRyHSwnN24b4zl5OSGMomXDGFQDTtLN9H4O90zBmigq
 DsNw1PjBSyGfCY/x61u0Pr5xv7gP9uHT8XCS83srO+HfWxTwO6f78xATL6++e+b83AWWUawMgr
 dNg2t3pbGO/9cOZLEUTX2FQFeYL9oZLob3yUtVYrDBvKiwKbrwWAJ65lrkayxUWrMKyYO2CUHj
 UxrVyjed5/gblaaJFhgEAAA==
X-Change-ID: 20261108-halliday-dts-e6ed3a2b5cd0
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-crypto@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=5258;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=oez903krqDSPaiYhkPPcMd8CqD087Liqm9mrwLLmhn8=;
 b=NjZDnBwkjyyZsUtS5jXMHI12LZv5YQ6B0i+BnWhNgt++2Hi7sihDonkkCTXRyCGYpYT3peja9
 BX3j51FiAiuB9RSwhx6OE7Ob6rJ0PFLRsmEqyShJ0mpUKQ9ZJkPCyKX
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_062116_714290_D582EF20 
X-CRM114-Status: GOOD (  18.27  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series introduces initial Devicetree support for the Qualcomm Halliday
(SXR2250P / Snapdragon XR2+ Gen 2) and the Samsung Galaxy XR headset
(board compatibles "samsung,xrvst2-rev22" and "samsung,xrvst2-rev25").

With this DT and the driver series, the headset boots to an initramfs
with a shell over USB NCM.

UFS, cpufreq and the thermal zones work too. PCIe with Wi-Fi and more
will follow.

The series is based on next-20261209, where all dependencies are already
present.

This work was made together with Claude, ChatGPT and Gemini.
Reviewed and tested on my Galaxy XR.

Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
Changes in v5:
- Rebase onto next-20261209, which has all the prerequisites
- Drop the tsens and SCM bindings, they are applied (Daniel, Bjorn)
- Rebase the ICE binding, it conflicted with the Glymur one in cryptodev
- Board: move model into the two .dts and add the revision to it
  (Konrad)
- Board: add Konrad's Reviewed-by
- Link to v4: https://patch.msgid.link/20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com

Changes in v4:
- Split the board DTS into halliday-samsung-xrvst2.dtsi and one .dts
  per revision, rev22 and rev25, and add their compatibles to the
  binding, as discussed with Konrad:
  https://lore.kernel.org/r/34fd1f24-0bc8-4b72-9544-ec4d74312232@oss.qualcomm.com
  Drop Krzysztof's Acked-by from the binding and Konrad's Reviewed-by
  from the board DTS, because both patches changed.
- Drop the rpmpd and UFS bindings, they are applied (Ulf, Martin)
- Add the Reviewed-by tags (Krzysztof, Konrad)
- Link to v3: https://patch.msgid.link/20261125-halliday-dts-v3-0-5c8311c0b70b@gmail.com

Changes in v3:
- Drop the TCSR binding, it is applied (Lee)
- Replace the qcom,ids.h and socinfo patches with one that adds the ID
  to include/linux/soc/qcom/socinfo.h, on top of "soc: qcom: socinfo:
  Drop DT bindings with IDs" (Krzysztof). Remove Konrad's Reviewed-by,
  because it was for a different patch.
- Rebase onto qcom/for-next, where that series applies
- The cpufreq series is applied and is no longer listed as a prerequisite
- Add the Reviewed-by and Acked-by tags (Krzysztof)
- Link to v2: https://patch.msgid.link/20261116-halliday-dts-v2-0-2c92438c6c46@gmail.com

Changes in v2:
- Order the patches by subsystem, with the SoC ones last (Krzysztof)
- Squash the "halliday" codename patch into the board binding
  (Krzysztof)
- Add the SoC ID patches, which were a separate series in v1
  (Krzysztof):
  https://patch.msgid.link/20261108-sxr2250p-socinfo-v1-0-06244862f5c6@gmail.com
- Move the OSM L3 binding to the interconnect series (Krzysztof) and
  the cpufreq-hw binding to the cpufreq series, so that each subsystem
  gets its patches in one series
- dtsi: Keep the Linaro copyright of sm8550.dtsi, which the layout
  comes from (Krzysztof)
- dtsi: Drop the empty chosen node (Krzysztof)
- dtsi: Sort the thermal trips by temperature (Krzysztof)
- dtsi: Put idle-states before domain-idle-states and
  arm,psci-suspend-param before the latencies, like glymur.dtsi
  (Konrad)
- dtsi: Use 0x0 for zeroes in reg, ranges, dma-ranges and
  redistributor-stride (Konrad)
- dtsi: Break the reg-names, interrupt-names, clocks and clock-names
  lists into one entry per line (Konrad)
- Cc Ulf Hansson for the rpmpd binding
- Link to v1: https://patch.msgid.link/20261109-halliday-dts-v1-0-289114ab8197@gmail.com

---
Stanislav Aleksandrov (10):
      dt-bindings: interrupt-controller: qcom,pdc: Document Halliday PDC
      dt-bindings: arm-smmu: Add Halliday SMMU
      dt-bindings: usb: qcom,snps-dwc3: Add Halliday
      dt-bindings: phy: qcom,usb-snps-femto-v2: Add Halliday HS PHY
      dt-bindings: phy: qcom,sc8280xp-qmp-ufs-phy: Add Halliday
      dt-bindings: crypto: qcom,inline-crypto-engine: Add Halliday
      dt-bindings: arm: qcom: Add Samsung Galaxy XR
      soc: qcom: socinfo: Add SXR2250P SoC ID
      arm64: dts: qcom: Add initial Halliday dtsi
      arm64: dts: qcom: Add Samsung Galaxy XR

 .../devicetree/bindings/arm/qcom-soc.yaml          |    4 +-
 Documentation/devicetree/bindings/arm/qcom.yaml    |    7 +
 .../bindings/crypto/qcom,inline-crypto-engine.yaml |    1 +
 .../bindings/interrupt-controller/qcom,pdc.yaml    |    1 +
 .../devicetree/bindings/iommu/arm,smmu.yaml        |    2 +
 .../bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml    |    4 +
 .../bindings/phy/qcom,usb-snps-femto-v2.yaml       |    1 +
 .../devicetree/bindings/usb/qcom,snps-dwc3.yaml    |    3 +
 arch/arm64/boot/dts/qcom/Makefile                  |    2 +
 .../dts/qcom/halliday-samsung-xrvst2-rev22.dts     |   13 +
 .../dts/qcom/halliday-samsung-xrvst2-rev25.dts     |   13 +
 .../boot/dts/qcom/halliday-samsung-xrvst2.dtsi     |  214 +++
 arch/arm64/boot/dts/qcom/halliday.dtsi             | 1871 ++++++++++++++++++++
 drivers/soc/qcom/socinfo.c                         |    1 +
 include/linux/soc/qcom/socinfo.h                   |    1 +
 15 files changed, 2136 insertions(+), 2 deletions(-)
---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261108-halliday-dts-e6ed3a2b5cd0

Best regards,
--  
Stanislav Aleksandrov <lightofmysoul@gmail.com>


