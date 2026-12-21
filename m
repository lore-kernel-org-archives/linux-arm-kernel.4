Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8284606A332
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 11:54:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nlTC9+Jo;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XPayQEXW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=MPpwUS68WeZiVUDwcdK1oDXECjyqmPxPPOqrpe1S+xI=; b=nlTC9+JoufTj+oxPHBJn4yL9bR
	rMYy4kNAp4fVL4ovkxkOShwjeWgXtyV8Hyx3J3YaWO5/KpmTXP2xcGBhsJx+8SZy9j8c/NK7KmMW9
	4eQLQyYr43Wtw6l3QDkeGCk/j27m+nOnZjBDbxtJOlN+bs6rI4xwkzBo2Q9jXN2njLN9UOVd/R/bA
	22vR7vf4nj/9RD50beYk/RHWiqu57UaM5IAJySZm3F4evezS08JnHTmm3fiGif+u84fLKq2ziaSpy
	7/6u3FCNXpYt9WOU2kAChfs5k+LG6wi28llmyxQWFg9TAqpdHGtZFIxba+deVvNpQ9ZJA/GDi+HYQ
	fgQnx/BQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfbxw-00000007sVs-2TDF;
	Mon, 21 Dec 2026 11:54:08 +0000
Received: from mail-ed1-x531.google.com ([2a00:1450:4864:20::531])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfbxt-00000007sVJ-3T5I
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 11:54:07 +0000
Received: by mail-ed1-x531.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso4756149a12.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 03:54:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797854044; x=1798458844; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MPpwUS68WeZiVUDwcdK1oDXECjyqmPxPPOqrpe1S+xI=;
        b=XPayQEXWjxI0XA4KsTTKJlvp0ETjitNYG//JZVD1OkHbsEt98BWD1atvin69gE0O6j
         xGeAnZciho2a0ltDe9NhRfqAsDcmoVh5XyA0AebON5x6E1m3MgS9R3NPhdXEU86DZKMG
         zDW4X+wrKfYprHrQqOTZs0zW9dg/ECmM5/O+AdGQ9F8Hu3DvdWOXuCLRXxAxtacjHOd1
         VpAIriQJT/Bu80PmXvX9FBy/WNeqoRizVp+98dXpGP3n6OZ6eEMvhfc1WgdIWF40og1u
         2NrfhYc5h1HEmaH5HIYa3eaTO+wcRhNwAYvpzrk1aFyx1N4molmSZbpOO59wRJWwalyn
         fkLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854044; x=1798458844;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=MPpwUS68WeZiVUDwcdK1oDXECjyqmPxPPOqrpe1S+xI=;
        b=ABbtT7zR4oXgp7t9xTcI/w6vi4DzY1GmSfmHbOWQaObCQIozszCyme2bi1ZyMLV9hY
         yYg+kn6vxJHxF9pfiJErwsmCg3Wqc+79g/l9w2ovPrkFqgSn51cF6G6u/0otvYeVP06p
         k3HG391ZkFnpI1A5Qnbun0N3uYCdXakPqo7U2Ox5AjIrrUje8B9IdoLYrldjgJPLg5bM
         2odOdOz6B2gn6hGawC6YO22g4p9UVaWUC6SJF0Ml9CWlbbCfJb1nDjzfgmF32zqn+Byv
         lfYb9Edl+RJ36Z/Xoj+//jTIbQhHaY6b8feQP7OQv81TM48BKzmzoTEh0y/URotW7lal
         9opg==
X-Forwarded-Encrypted: i=1; AL+hErEQrr20ht/ASbeTzZZJDLn5CWLsxUGYF8i1l3kviMMW03VnJUM5IfYlbC+cVJCXx9zBUXUcEPGEwG0iixQVbibN@lists.infradead.org
X-Gm-Message-State: AB4q+uGwPnFvt5Su2tBDqeFcYaZi/Eq6FF4FAEU1bA+D518N0uKW5gwi
	RkMYlpDMsDGXXBQZmIrTKHXus/ibI5JZtVKoNhL6BLsGp8HpP1uIUv+LduLGcOFTKwk=
X-Gm-Gg: AZFdTZfYQJbuIKbXLTT+15gQlotb0e8llkr0xWOU3XAmeigyhghii+MaVcVl4y7mxpi
	QfB48+2r2BVmTLWs5/YXfg9f+6wXbTqy/MKreCq4rHOdM45Ygy2ExZudBIQj+wGk7lsC22+jHP7
	zmOuNP/ALNtJfvEwQi3tvWLyk9l7uRQN0eFdN8MgRpSxEpbO3GQpWKs1R5o0vRWKd9REiYtJlSq
	xvYoIOVAqI0n/YsbmBREs1eouAbr0w0bPqApCLRZs17dAqoGZ0nfFW4mpWS8gjOi67cd4VgIJWU
	4P6WlAsAGTvU/WE95nBcmf4svb4WlHo+Ku1RHy7uztALGcMFHwneFSW+1kxJp/fjSEKOEF8rbn5
	1oWoQ1jtPpCysF5OlwILfq8Vh4LoHv+BiVJnV0A2H4d48ZFo2ivPBlaLI+aC+vR19Vcyc9iKEYv
	hv0O7sM60k6KzP2XmAKvQRcc3odsZ9/yN5VDfY4K0itcYiERRStpAtw/RbVS8GxqjBLmpuTsfe2
	QdmH+Vkl2kBcAqRKlUFQm4+C9MSC+d3GAPo20bFp6jDXjGLSmDTRA/dM0L55nE+jSFi05cuzyyo
	c+Qb7CjIWBV2clXi3gSi1qfWQklrVLWqtIFaPlMFO7p75maX6QPx84GUDZinQ0OQyLdHTcwGAh2
	JAUt0UYRDqhEDOUlt8pNtP0UImw9YTNdVusKyvHODjuJ6SN4FQAv3JDoeRuxTyVc=
X-Received: by 2002:a05:6402:4613:b0:6cf:673b:a590 with SMTP id 4fb4d7f45d1cf-6cf673baa6amr2315021a12.31.1797854043886;
        Mon, 21 Dec 2026 03:54:03 -0800 (PST)
Received: from petegriffin.c.googlers.com (131.44.147.34.bc.googleusercontent.com. [34.147.44.131])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce43f60b09sm1813773a12.8.2026.12.21.03.54.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:54:03 -0800 (PST)
From: Peter Griffin <peter.griffin@linaro.org>
Date: Mon, 21 Dec 2026 11:53:47 +0000
Subject: [PATCH] MAINTAINERS: Split Google Tensor SoC entry for Exynos and
 Google silicon
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261221-tensor-maintainers-split-v1-1-c54132ed14a1@linaro.org>
X-B4-Tracking: v=1; b=H4sIAEoTKWsC/yXMQQ6CQAyF4auQrm3C1CDEqxgXA3SkRgfSDoaEc
 HcGWbzFt3j/CsYqbHAvVlD+ickYM9ylgG7w8cUofTZQSTdH5DBxtFHx6yWmPFZDmz6SsA5VE6h
 py766Qr5PykGWf/rxPG1z++YuHT3Yth2TLUs+fAAAAA==
X-Change-ID: 20261221-tensor-maintainers-split-7f58f28b0d53
To: Krzysztof Kozlowski <krzk@kernel.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>
Cc: Brian Norris <briannorris@chromium.org>, 
 Douglas Anderson <dianders@chromium.org>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, google-soc@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Peter Griffin <peter.griffin@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4145;
 i=peter.griffin@linaro.org; h=from:subject:message-id;
 bh=wyP7l0/5sI2D5HNERlTse4ymbIkPVJGcYyLyVcOQOXw=;
 b=owEBbQKS/ZANAwAKAc7ouNYCNHK6AcsmYgBrKRNax/mUWSVHF5oyYy9aFjE32zTIAjuD18Rxp
 0WSQRcM8GCJAjMEAAEKAB0WIQQO/I5vVXh1DVa1SfzO6LjWAjRyugUCaykTWgAKCRDO6LjWAjRy
 ulNbEACSTeupmzE+yZ1MADTbEvBEhCrNK7Uhf6vrYwKt7iLF6COec972CrZ+y9KsrMX1qzKm055
 wuVffYUfHwkTBp3bMXUOPlODuhxZn3b+P07DHbnmNgNTdPyBpiLfvtNtrmX8jBoMgL9F7u9fxq/
 bO8geqE+z40eN6T9ikCjAA4FTRnMU/AFUdc0561cxvzd0DN7I/51Y/41ZK92xO4XPaBc6jmIlmk
 EwPM1rtCLTrzc96tk4vGjnwh2nkzyFNbojejbw5bjkDzSiSKvxC61KCsULAXInNzupYwR7HARzo
 O8HFIJFdZQ0eCx+6MyrZsNd0impu8GuLF6dZNVPYlAURhATTjVUjnn4Gb1oSMBOyT20KfYkdRSg
 BkbHXgotiW3qqn4kSkZ5qUzC7/pAV5qrQJcYXG/RWsskQnYkGjpKx2dNz2hkxdmHibGAvBh/Zi1
 NWYz2cqtSjbZXhLUHI62Lv/vvzCILJOasQsKNHIMVgCT1VRh1u0Nr8Cu49FZx6RxlNu2pw9w97c
 m4owjpH7FQCd7F88hEAzW4y9H6DGL6MkmST7PztI5p6V1n/53IDdxGHLzaoybC8Y6lBKcz4nr4I
 IHwMkAu78qRxqOikrIraBPYm+sTa5Lxl6faubo3XnWMcUgywnYvkm1lH8OlwWvzu5jsE2jXGJRN
 JLFES4BW1Pi4Udw==
X-Developer-Key: i=peter.griffin@linaro.org; a=openpgp;
 fpr=0EFC8E6F5578750D56B549FCCEE8B8D6023472BA
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_035405_908057_DE410F0E 
X-CRM114-Status: GOOD (  12.28  )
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The first four Google Tensor SoC generations (G1-G4, such as gs101) are
derivatives of Samsung Exynos SoCs enabled via ARCH_EXYNOS, with device
trees under arch/arm64/boot/dts/exynos/google/ and patches reviewed on
linux-samsung-soc@vger.kernel.org.

Starting with Tensor G5 (Laguna / lga), Google Tensor SoCs are
Google-designed under ARCH_GOOGLE with no Samsung Exynos commonality.
Keeping both families under a single entry causes Laguna patches to be
CC'd to linux-samsung-soc@vger.kernel.org unnecessarily.

Split the entry into two sections:
- GOOGLE TENSOR (EXYNOS) SoC SUPPORT for gs101 and Exynos-based Tensor
  SoCs, keeping linux-samsung-soc@vger.kernel.org, the Pixel 6 IRC
  channel, and narrowing its keyword match to (?i:gs101).
- GOOGLE TENSOR SoC SUPPORT for Google-designed Tensor SoCs (G5+ /
  Laguna), routing patches to google-soc@lists.linux.dev instead of
  linux-samsung-soc@vger.kernel.org and adding a google,lga keyword
  match alongside [gG]oogle.?[tT]ensor.

While at it, add the previously unlisted arm/google.yaml binding to
both entries, add nvmem/google,gs101-otp.yaml to the Exynos entry, and
fix the C:/P: and F: entry ordering.

Signed-off-by: Peter Griffin <peter.griffin@linaro.org>
---
Hi folks,

Now that we have a dedicated google-soc mailing list, split out the
entries for Tensor SoCs into Exynos-based and Google-based. This is a
follow up to André's patch [1].

@Krzysztof Can you take this patch via the Samsung SoC tree?

[1] https://lore.kernel.org/lkml/20261218-google-soc-list-v1-1-1f8ecc79dc45@linaro.org/
---
 MAINTAINERS | 30 ++++++++++++++++++++++--------
 1 file changed, 22 insertions(+), 8 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 006c0f8075d1..edf82c16944c 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -11594,28 +11594,42 @@ S:	Maintained
 F:	Documentation/networking/device_drivers/ethernet/google/gve.rst
 F:	drivers/net/ethernet/google
 
-GOOGLE TENSOR SoC SUPPORT
+GOOGLE TENSOR (EXYNOS) SoC SUPPORT
 M:	Peter Griffin <peter.griffin@linaro.org>
 R:	André Draszik <andre.draszik@linaro.org>
 R:	Tudor Ambarus <tudor.ambarus@linaro.org>
 L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
 L:	linux-samsung-soc@vger.kernel.org
 S:	Maintained
-P:	Documentation/process/maintainer-soc-clean-dts.rst
 C:	irc://irc.oftc.net/pixel6-kernel-dev
+P:	Documentation/process/maintainer-soc-clean-dts.rst
+F:	Documentation/devicetree/bindings/arm/google.yaml
 F:	Documentation/devicetree/bindings/clock/google,gs101-clock.yaml
-F:	Documentation/devicetree/bindings/phy/google,lga-usb-phy.yaml
+F:	Documentation/devicetree/bindings/nvmem/google,gs101-otp.yaml
 F:	Documentation/devicetree/bindings/soc/google/google,gs101-pmu-intr-gen.yaml
-F:	Documentation/devicetree/bindings/usb/google,lga-dwc3.yaml
 F:	arch/arm64/boot/dts/exynos/google/
-F:	arch/arm64/boot/dts/google/
 F:	drivers/clk/samsung/clk-gs101.c
-F:	drivers/phy/phy-google-usb.c
-F:	drivers/soc/samsung/gs101-pmu.c
 F:	drivers/phy/samsung/phy-gs101-ufs.c
-F:	drivers/usb/dwc3/dwc3-google.c
+F:	drivers/soc/samsung/gs101-pmu.c
 F:	include/dt-bindings/clock/google,gs101*
+K:	(?i:gs101)
+
+GOOGLE TENSOR SoC SUPPORT
+M:	Peter Griffin <peter.griffin@linaro.org>
+R:	André Draszik <andre.draszik@linaro.org>
+R:	Tudor Ambarus <tudor.ambarus@linaro.org>
+L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
+L:	google-soc@lists.linux.dev
+S:	Maintained
+P:	Documentation/process/maintainer-soc-clean-dts.rst
+F:	Documentation/devicetree/bindings/arm/google.yaml
+F:	Documentation/devicetree/bindings/phy/google,lga-usb-phy.yaml
+F:	Documentation/devicetree/bindings/usb/google,lga-dwc3.yaml
+F:	arch/arm64/boot/dts/google/
+F:	drivers/phy/phy-google-usb.c
+F:	drivers/usb/dwc3/dwc3-google.c
 K:	[gG]oogle.?[tT]ensor
+K:	google,lga
 
 GPD FAN DRIVER
 M:	Cryolitia PukNgae <cryolitia@uniontech.com>

---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
change-id: 20261221-tensor-maintainers-split-7f58f28b0d53

Best regards,
--  
Peter Griffin <peter.griffin@linaro.org>


