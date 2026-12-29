Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14C11606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 13:51:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=onUVL/U7;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=i53WMYws
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Aw9AWYdyzqhFdkMYFsdZm21SFP0/AfTe/74ijrRPYhs=; b=onUVL/U7FuNBSE
	yA6VdfosNy9BAol7nZ+8PJnabiY/EDo1uvuHl6g4Ea0BdlsbRh2ka9ooH5GtxG/PhsZdaB/ju/aor
	ldXHKvRn7BXRVAYf+47Go4TjJNNSbIM8sHVp2k2JCTGBF9aDNhXhN4YqUWigkJ7l9byVboUovdJ+/
	DwVfrONMWllutrPm+ZNQ6JfbN/TUlhSdlIaMR4YHRuBKTEj4EPQgduexlWhooNc/FgD+kO4PbMzL7
	sbe7//eGjNy4ZMBDwVoORMxP+cOsRpuTJDrTOKy4VvdRTvqE0JvGO3ikUHCJOfMYrBCXiyiM3g8Cx
	qpyS/JSLowS5gDo5gePQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiXc8-0000000429d-48gZ;
	Tue, 29 Dec 2026 13:51:44 +0000
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiXc2-0000000427O-0t5M
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 13:51:39 +0000
Received: by mail-dy1-x132e.google.com with SMTP id 5a478bee46e88-38abd922fc3so9804490eec.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 05:51:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1798552297; x=1799157097; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Aw9AWYdyzqhFdkMYFsdZm21SFP0/AfTe/74ijrRPYhs=;
        b=i53WMYwsu7B37J6mqmdtzoJDvfuIAhx9WCUQ9D5ewwjffgYaHd2OChe5CcTB5Oiy+o
         R3HoZwjC2RccxgCgPF4DlaOgW9xKloVhq1tKn7l61ZXcuvhMTkMKDTkMm1J6X0psYt10
         nvvB7tvJUc7C1q7i7E5FXayJl1NADX/cC0cEZXaRFUthZo+leFysZATDSdzFI9BkArNk
         y0uUUvp5pVq9kPSgqlvHg0N8gzYLwD810LlA6GEVAobSLL/u0nxX0UqlRPT88agodcUn
         s2vN/xH5klBe4NSwJ7OvpKAcFveL2oEaNymWZBcYM63+BZAinOE5P3ouT3PnFvaUQ44G
         EpvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798552297; x=1799157097;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Aw9AWYdyzqhFdkMYFsdZm21SFP0/AfTe/74ijrRPYhs=;
        b=p7CQPHANEyVjW9qLcM6PraXbDWcKEbZy5pe0p8IjWJSuLv/5SMG3TeRr7JVuq2MliM
         bd9spWcAY74nvr5J3yPNTrnoTCS5h7sLaLHnkSObx8n+QsiCCM465M3/pxTnYn08uxS8
         6C2NBJnz2L4F8uIT0xgjMK2MmU0VGyY81Un8eVz8k6qMjvV/YgaTsVdXxuvj5cSih5tM
         xGxX6VrKLQKaphxdCIUDFsai4tlnIMESkMT0RjzVJ+BzfHRZAImBtw35ytgBi0kfQy8I
         wj7TDuGmR54SavhRYDm700UKJ6R2CA+/uhl9xb1zQK1cVYYckQWpDVXVpot3tC28B72s
         rbZg==
X-Forwarded-Encrypted: i=1; AL+hErEbkgeZ1MiPkU3/T5IxQflk1BkSQkYYFO4wN+gCJCpX7os1D1kMAQFQUHyr9hJZ2bUiWUCISdOWDZ2XHBBC16nx@lists.infradead.org
X-Gm-Message-State: AB4q+uE9UEZu5J0VKaklmxDBY1JLNm0MoQgLdTwjWj42Cue2XruQrI03
	7Jv422eaJBr4Mu35ZgUYwN87wWWllvB+VkzzNB1C35swnygv7G1UmuY84TBW1FpwEvE=
X-Gm-Gg: AZFdTZejJEHt6AKPhhozPMM5bwsdeOIpJqpytn3gWbBDb0CLWpk6XBFFFasxvP/iEPA
	3yLtNixxG4g+vXq2Dv5lXT2xzr6on+/8rI6T+7e4vUKUmI3rnjraLVLncdbsSkGqYrBAFZYU3g1
	LwZrQYaMLwnEcQsacnPknM0cL69QbbZZEQoAoxDMr2gkrBpfxFD4mcUcQ48UBuC52itxV9ttw8Y
	IT0Kk3FqzMQ7yn3g0QiSK81RFLRCErb11gtVCST6qHOdN0WO2oZZOiqOmBaiXjGx7S942so5rpp
	6q3gH7fnGQBDshAdkIv1N6bDktqlp9ENXTYhTsKQ8RGFbgn3wtcu5H727pSQVBZHTX5cc+lo9JP
	Y91fpLrwSa/K6uF7VVWgRG6aFt9GaAX5Kc01OuhxIda6hRYFnEa4L4ZKwxRt21YGjoQHUbBXi5h
	FyvHhEKhhqpHlC8XQ3a20rzH4yJVbrJht1h/qwSkIBjqwaZ+oavmrn5N0/j02FJvi/6GCKyuAQX
	ImRviKJ3eOYCkyAFw17t9M5s0/yGuyUcMS3OggdJHmC9FqhujUNkou/UohfNic5Y1DRUbeDvyEN
	IAYxRt5KMJrFur8zRD2QbRXAJDGjnxVPlC5zi5ko0azmDY1EsFpE5/d4cBDM2cUP34kAIvFmvnY
	4wtGk
X-Received: by 2002:a05:7300:4349:b0:389:9662:df38 with SMTP id 5a478bee46e88-38b27839c6bmr34816761eec.5.1798552297254;
        Tue, 29 Dec 2026 05:51:37 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm63428700eec.28.2026.12.29.05.51.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:51:36 -0800 (PST)
From: Andrew Gaylard <ag@ffroot.co.za>
To: Qin Jian <qinjian@cqplus1.com>,
	Qin Jian <qinjian@sunmedia.com.cn>,
	soc@kernel.org
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	Andrew Gaylard <ag@ffroot.co.za>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v8 2/6] dt-bindings: arm: sunplus: add Tibbo LTPP3G2 board compatible string
Date: Tue, 29 Dec 2026 15:51:03 +0200
Message-ID: <20261229135107.209293-3-ag@ffroot.co.za>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229135107.209293-1-ag@ffroot.co.za>
References: <20261229135107.209293-1-ag@ffroot.co.za>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_055138_247543_709CC437 
X-CRM114-Status: UNSURE (   9.14  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add tibbo,ltpp3g2 to the list of compatible boards for the Sunplus
SP7021 SoC binding.

Also add myself as a maintainer of this binding, as I maintain the
LTPP3G2 board and its DTS.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Andrew Gaylard <ag@ffroot.co.za>
---
 Documentation/devicetree/bindings/arm/sunplus,sp7021.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/sunplus,sp7021.yaml b/Documentation/devicetree/bindings/arm/sunplus,sp7021.yaml
index def7d0cfeb31..8ec006576f74 100644
--- a/Documentation/devicetree/bindings/arm/sunplus,sp7021.yaml
+++ b/Documentation/devicetree/bindings/arm/sunplus,sp7021.yaml
@@ -9,6 +9,7 @@ title: Sunplus SP7021 Boards
 
 maintainers:
   - qinjian <qinjian@cqplus1.com>
+  - Andrew Gaylard <ag@ffroot.co.za>
 
 description: |
   ARM platforms using Sunplus SP7021, an ARM Cortex A7 (4-cores) based SoC.
@@ -22,6 +23,7 @@ properties:
       - enum:
           - sunplus,sp7021-achip
           - sunplus,sp7021-demo-v3
+          - tibbo,ltpp3g2
       - const: sunplus,sp7021
 
 additionalProperties: true
-- 
2.53.0


