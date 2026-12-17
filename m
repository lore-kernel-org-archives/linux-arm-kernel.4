Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D502D60A382E
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 00:09:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gjqtY1Z0;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KnknwPip
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ZiSOOPLRHw8NjAZZDeWt/nNumt68ndiWHh9Byfh8PaQ=; b=gjqtY1Z0kkY1dksLzw1H0hrYj5
	F6njT9UnvVTat/CaTW8OZ2SxtHfVsptXfxfEPmYsMfnCzZhrMbrJc+BxC2NqxPB72iJWnjC/1sBg6
	F5/9rgdJCbuF9+ulvSmFJLwbGF/8UlsEWL1Cz6kwshhyefhEKL7pJNCIFjnI81hBYW1/ntk44T9Q7
	UKZPz8i/DhIc8u+SQPjDj+y+6tkaRNOMTZBXLFzDhqOaQ0TEN82J6ZWa+QnVAmnfxGemissBo+75B
	Pw7aX+agebqxtJFDwPRsM4o6fejEQklSOZuiPB4WMWQS2vOR+YbX5lxrwjcgOSI8bvk8Xij9WGbqf
	byX/v9sA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdz48-0000000FMcR-3B0c;
	Thu, 17 Dec 2026 00:09:48 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdz45-0000000FMba-26wU
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 00:09:47 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4bc28257948so1603715e9.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 16:09:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466183; x=1798070983; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZiSOOPLRHw8NjAZZDeWt/nNumt68ndiWHh9Byfh8PaQ=;
        b=KnknwPiphgGZ/eX2PVYoSJlcYCYULE4XHCaU5yPz5D/Mp3oLMOSs26kAi+q3iiOnSC
         wzFf1tW/El77tRrKseSAGHskDOZIFc1o2cAC0uSjEkc+JAqXztJ/lkV//98wi/NNt+3D
         M94JtoDCwsTSOREU4L0tavkpJQiid05KNhEtEP4VvWyTQIY1mxArZzO2SBMz0MXg9PeF
         TZfms2aV7dNYL3N8mBEXii1b8N/f4GAdqPDlsSN6SZe8P9leHlngjmoQ7ZRyhHnlp/dg
         EDx0iKGGez3GIklyoQ+riQejSlYvyjekKIWKnSfwC5Z5QRgAzp8bdlPooeyPY/OTwoIX
         sbRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466183; x=1798070983;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZiSOOPLRHw8NjAZZDeWt/nNumt68ndiWHh9Byfh8PaQ=;
        b=qrh9dAOBQlIF2S+ZFhBHUvbhrGJPTVv/3fUvyoQCuv2zyVZ9zI065qyaJ06BcH2p1b
         UDrOuSDRaPJwL1hIEwg3Yqc53ncozuGADXI3p+iRM/QyGeXQfUmtxIhkceNgFKVRLiiQ
         a7iD0qx2NLo9w3LPDBKgYoDBkUyf8s8PGnP3Mxyhb9tb8dTJyZblkArDKk0vp+VS9cmu
         Vh6bnO4SHt6eHJs+JbA+OuFaUh1NLlcFqNF8PwgXbErKxausib6ib09r1FRiomplnx8H
         m9tf70mx9raudpI5eTwhYvOaxYa/UgB/hQiHyevkyjNju/7wOCrV/PCVgGp6bq4zur2V
         3bXg==
X-Forwarded-Encrypted: i=1; AL+hErE/LbZPGf9NDg59PD9Xq5w1AckXHTPnCAB9+WfZC/VUjF8NJgDDDj+U7ujyoCvJhMa08LF4jOIeA0imTx1DpHgT@lists.infradead.org
X-Gm-Message-State: AB4q+uEx9znvdzIKy2ndQSDGRYRx5Om3AhWZ8vNAnxxSWWGdzKhZIn4e
	n3v2ayRycQ8gflJr9FqVfMoEAKurDiKEcvSlYj8MpmDiirAU2XLWiKwc
X-Gm-Gg: AZFdTZeRaefoy7DgLcFKBsnyM4Xw7miRaTJP8u0NpCErs2h3tbPG3AAnOAZWJueYjHa
	zBRmyo5Jxo3bnKzcDfCD/5FCBj1++5JeY0dAhHQQvJYW9vMGwM5ydaGR20DkL5hfBkqVYc9T0xn
	x9w4o/7eRMN3mLhOAhWh0I6c8/ALJiMNvdA+zQ/rhR+56cozRTYhGy+4kDyhieuo6D/JffVaWq4
	Dyrp6JHCv5kaPCOf4eoGcW5z80KLbUF3eh8QXeY+Io9kCq6Nt0piIuAMeh5TFvXs73iDZ05rxDl
	hw+lW4QvlNQaV9B0bEsIpT/KZQ5XFOr6cliIr+2dTpRiyDSQ9MXxY29Z1XIsWZ9x/6HWLDlTQgQ
	3SMyaNvumLp5kIwlIchS0IDIv/9OG2ZD76u8CNg8PDnZroRzCMJGxQGbAiCx9bLATPT858zaGjK
	ZSCtOOLj6DcjORAQ+pKQ9YZVkFucAvoznhcssEZD4tkoASmXUpRKAbz9ZmsaC+3u8vtDBJgd8F7
	ntryIIRuebpId2a/xK36tkPuAAOsZTO1eqaSSn+dYyVweoJqYG7mGn6BCOv+ctarvfiep8Brb/E
	jjlt/2dTF7lHc0xs8hRMxcrU2rggCDW7r3mrEDxFD/uMTCzgbrjU9gRQ+PWm+7XYo+Nr9/M3uX8
	o3ccJwB2VnqN9k8NQSvOPUoYebf2yYG+SsdQssHbx7PnDRZag3x69GCk=
X-Received: by 2002:a05:600c:4f0f:b0:4bd:92fa:2589 with SMTP id 5b1f17b1804b1-4bd9df4daa8mr2623555e9.3.1797466182747;
        Wed, 16 Dec 2026 16:09:42 -0800 (PST)
Received: from DavidArch.internal (catv-78-139-0-46.catv.fixed.one.hu. [78.139.0.46])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd928130efsm69272545e9.0.2026.12.16.16.09.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:09:42 -0800 (PST)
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
Subject: [PATCH v4] dt-bindings: usb: samsung,exynos-dwc3: Add Exynos7885 support
Date: Thu, 17 Dec 2026 01:09:24 +0100
Message-ID: <20261217000926.2255516-1-virag.david003@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_160945_555973_0D56A570 
X-CRM114-Status: GOOD (  12.84  )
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

 Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml b/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml
index 8af0143c3e47..f62e3ed82257 100644
--- a/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml
+++ b/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml
@@ -24,6 +24,9 @@ properties:
       - items:
           - const: samsung,exynos8890-dwusb3
           - const: samsung,exynos7-dwusb3
+      - items:
+          - const: samsung,exynos7885-dwusb3
+          - const: samsung,exynos850-dwusb3
       - items:
           - const: samsung,exynos990-dwusb3
           - const: samsung,exynos850-dwusb3
-- 
2.56.1


