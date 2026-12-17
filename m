Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74809606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 00:30:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rDmDXrcE;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lxFeD7ul
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=qu1MWWJ4v6RAh72XSQstLL0G/VDXiBYuzWLe50r/nVw=; b=rDmDXrcEqWgoX8iLZ51JknE4rb
	ER4juTN0SpC4fdFqWn6DLEN/cRyBVVd3BhKzo9AKbTEHnbDIUN+n0Yh4vhKtDqQqmLFzzpEynag6F
	B2HosWd8Uxzk7lYvapc44jAhc+7JTjaNBdDVc23L0aFrDGrD9SdG9BW9Dl7EOUBrSJbb12AB19MGg
	xcJpNDYpum84LqVmeSs3kZLgShpC9BJl0+phElSJQwqC7T3hVnya5jiU5NlFKEyfqnzIDgNuMAxyf
	gzTqBUtBC6CmIgBf2DR2rAZQGx1D+cHfNrt624rY2dKm3Vbvi6dv98/WxQWAjS2wS4k58LCkdEi2D
	pRLh5f8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzNo-0000000FQ2D-0kcL;
	Thu, 17 Dec 2026 00:30:08 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzNl-0000000FQ1Q-0L0t
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 00:30:06 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so910935e9.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 16:30:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797467401; x=1798072201; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qu1MWWJ4v6RAh72XSQstLL0G/VDXiBYuzWLe50r/nVw=;
        b=lxFeD7ulVso5MpOctQ72hhMPg5DzdFOpLBtVolNdVorDs/VZ1s7c/94da2EjxSjHvP
         WMjtFGHcvmHQ8dvkcHLxQe3IUetQgwahMf1D/ZmNwp2X9s1th+utUM2LFc/OxHiFwfoS
         XD74qrpSa3/Psa7y2T21ZTMHjrxEkDRHVbfMOXjfd6Uz2L3bc9Gu5DiPBf1jK7R5uKkQ
         p+P2i73u0p3vukp3VyRBnde2HJqIPJ7z7S0Kvm7i7Ny6XYKoBIvi67Do+QMBA5eZMSwl
         Qo9QroSoGOf5tWdMdI72SpxJ7HeYsWuOGyVY3hSvLYfSGHjk7GOikprhHdUYfRTzSyW1
         BtlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797467401; x=1798072201;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qu1MWWJ4v6RAh72XSQstLL0G/VDXiBYuzWLe50r/nVw=;
        b=StZdt+TZezIcrCKQ2OKm2ffD1W3gjIiNObmNEB8bGbIT9/Ns0kSP9C8CTgs8J00Mtk
         S7FP1jECwlQl0ahxMqmKR4GSsX2kMY5BM9p/SAXuw/Ei3seXifVBd4+vb5Bw3sIllfEE
         0azEbY8Gi38wQJKRAtBLaCnrZWDIuqsnqHiZZRCDGG5HUjYQXFGsbg6QwEMPjOYLFJFb
         WWLf+CLOEr23/wzEEA7nBMf52se0QZVWvzjmfboAi/6z0CdAkp4RSblstiCe94sRP/iU
         zRaX55x8OaY3nUf/ezwZtmsm3zWtJTTUCI8PbynAbIvGZ9rm5JPqgPtUf0SgzYeAGCCA
         kZHw==
X-Forwarded-Encrypted: i=1; AL+hErFU6SuZvBgj9O/8GT3ixnRJa55ncq1ykkEEfeETRCcDH+io1EUttNs/RkuUnEYNH86jWx5CMP6fQc+HOiA3S1BV@lists.infradead.org
X-Gm-Message-State: AB4q+uGU0cZV3zlUCeIoPscykcUTftjtxbuWqctiRSVzU8AjFJOktLjD
	HD8PSjj0lrGkQDbmftU4lpYaSgPuEuUCJ28xJ1/YenD7XFpaXWfrfRdo
X-Gm-Gg: AZFdTZfJ6HOyMjrs+XmjugeChzP/Q7TD8/oJMBUTBhjghAgO4Tp71/5E5Nc0a2epOOy
	c72rQURs7ekCJutFnMLcov9TuFFtbZRBF2OPjO0QzsFfJ+eQY6ZUKL1voqnUim6IrEK0xXWj2sC
	Yp+G09pZBmoDcqHmsNjEfRx/nLTyGuLLmCDGTmd9fbZTFYYMO9OH3NMxyuybSXLqtgyBtZ+zGon
	LDY4RnRP5Rdpxuym2WJLRRmRJDMKjA4AC1Yy6yMCC5H9afp7Cl4J0wJ5DkihyCZfSV4QKmbV5m0
	tWX1QWBbfVRApONlO5hsy/jMxVJ6l4w27u8uEXkFwdvwlQ8xw7zk34fba2RzRySgUWJo6uGvHNH
	s/O7mFc4R+WWnBKy+4snhYPumNzuCfBY1krNfBaL8ptUaXaFVH3/TH7UaWfO0HqyJyP3u0sV7E9
	8LjH4LJijq1xKtCCepQ9GQGmqX7sEDLQfN/WNQKneJas7h+ICro5OhgtA4LboDN3hFCPuHGhF4Q
	3N24w29IcNLB+keutdx1/WmWVSebaR8ihLpXyzo1AMGROEF2BEKPtgjSe9jGdXLY7WEEvt3LyXi
	1Jbeg20ii2QtSW/cJlVTywOikamr/jj0WwXSlAbrADi4j2ZTnONfPkcyRSX0Se2qTDw4p7MpIyd
	DHU36Wl4vBtlABPWHlpHozRT5RsJqSWYyO7FslWnMQzfJDQFMKcNYCD5v
X-Received: by 2002:a05:600c:4f4d:b0:4bd:9129:6750 with SMTP id 5b1f17b1804b1-4bd9e0dbf05mr2570655e9.23.1797467401494;
        Wed, 16 Dec 2026 16:30:01 -0800 (PST)
Received: from DavidArch.internal (catv-78-139-0-46.catv.fixed.one.hu. [78.139.0.46])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c8d4sm234991625e9.4.2026.12.16.16.30.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:30:01 -0800 (PST)
From: David Virag <virag.david003@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>
Cc: David Virag <virag.david003@gmail.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Umer Uddin <umer.uddin@mentallysanemainliners.org>,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org
Subject: [PATCH v5] dt-bindings: usb: samsung,exynos-dwc3: Add Exynos7885 support
Date: Thu, 17 Dec 2026 01:29:41 +0100
Message-ID: <20261217002944.2283070-1-virag.david003@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_163005_138630_D551D892 
X-CRM114-Status: GOOD (  13.32  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Exynos7885 SoC has a DWC3 compatible USB controller, so it can reuse the
existing Exynos glue layer. It is also compatible with the Exynos850
variant. Document Exynos7885 compatible.

Signed-off-by: David Virag <virag.david003@gmail.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
---
This patch is split from a set consisting of DWC3, PHY, and DT patches
to support USB on the Exynos7885 SoC [1].

[1] https://lore.kernel.org/linux-samsung-soc/20261125145458.2594179-1-virag.david003@gmail.com/T/

Changes in v2:
 - Use samsung,exynos850-dwusb3 fallback compatible

Changes in v3:
 - Use an enum with the exynos990 entry to keep the exynos850-compatible
   entries together and keep code clean.

Changes in v4:
 - Split DWC3 patch out of the set
 - Add Reviewed-by tag

Changes in v5:
 - Fix the accidental reversion of v3 change

 Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml b/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml
index 8af0143c3e47..25536859e5dd 100644
--- a/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml
+++ b/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml
@@ -25,7 +25,9 @@ properties:
           - const: samsung,exynos8890-dwusb3
           - const: samsung,exynos7-dwusb3
       - items:
-          - const: samsung,exynos990-dwusb3
+          - enum:
+              - samsung,exynos7885-dwusb3
+              - samsung,exynos990-dwusb3
           - const: samsung,exynos850-dwusb3
 
   '#address-cells':
-- 
2.56.1


