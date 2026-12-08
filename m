Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B5A3606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 09:47:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CZ2RMlLr;
	dkim=pass (2048-bit key) header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ZAccImWh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IX9gP+J/Qgq/b5/dfGki5zRPkEejnVECK8v48yYCkKk=; b=CZ2RMlLrpsxRTs
	k0/3O6NAg/9/2USgpE7qItgs2K/OlZNKEr+X+j8VDtujX6VH2zoDOqTwPn4/Xq/qZIT+lAoH09Inw
	cctfnefbbOC34jeykoFfr9nSIDl9dUiwiG65DId9SZ9zvqbllSysrIZpUgQl1hq84/44aWIDxdbqf
	6UQAIsD17mNOXoCTyxIOCnty9ifXIF8zpkDmv4LoVo++J6kHZxob3jwrkJuuNWRacqL7JHAIUl38r
	X/Jd73AHrFjhO2A/OEFXINco7rsbKsxGzXckwYS1sCeuRt8wDFdJ0LHUP7PK6wtbMrZ/4vdFdpKhO
	Ck8rCE9WW4vIQi1bALfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarnA-00000008f40-3LPU;
	Tue, 08 Dec 2026 09:47:24 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarmu-00000008ezn-28qj
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 09:47:17 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso36373935e9.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 01:47:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytesatwork-ch.20260707.gappssmtp.com; s=20260707; t=1796723226; x=1797328026; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IX9gP+J/Qgq/b5/dfGki5zRPkEejnVECK8v48yYCkKk=;
        b=ZAccImWhoCfUSkU603nTbzHJnibyGERwbiqsGGYpAevgL0BNxd9ZoCl1hF/UpfbFlj
         p3i/WxWZ3EQvwbstfaf0IXXKjMw/oUIoPjaxfIyMxqSUfCwRpSLo5Ft+hCCy/hUB8k1+
         ZF9YzXa97ezxepk1bsTH8b8AIYE8vQPi8E4OP7LzmVSjFyOhXQzFyMGCHOqtCvqs3QVq
         MDmUzJvgHMVGRLqmALESTUjoGwjtw0aAp6rYCFxYTW4d6o6Xfyp+Hy8jm2fIcxwH1bF6
         P/QJnJwzdwagEZIeoWS9Vc9h8PkjZ2iK2V+JUe+3Xz89jKi6XLl/2GFhWpzo8VkZqjBA
         dLMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796723226; x=1797328026;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IX9gP+J/Qgq/b5/dfGki5zRPkEejnVECK8v48yYCkKk=;
        b=VWk3Y69epvUvQbr1sJGMrpmeZB60EZRMvDYa9IzfTuGSk4icRZOE481LQkF+tTHNgS
         qyIT1N1W2HGijiPFe4lnx6eC4/ReFLEWqUH9SCCVcxaB1/9mS0pmaFnlXyRA9iFcJb97
         +kaZHVDYALyl790lm8zMQlbqRsPt9EO5RLDXsvxQuILAwqHFwH85CSI02Hy0gf72YXGf
         fRK6iNHw09iQ5TCnnDBJQe4Zaq066jReRewcu8rKpDzlffmrn9ZJc6Vbg/yaIMYzlUlg
         wIv3Nnwi7lv292uc1ybusbdDeMakE9pLygRCRuPN36IA1FG/JwRvGnOUvBGL+s+eIZgl
         23bw==
X-Gm-Message-State: APuU4Z+JZgdGWF8kVoeIBiONs9eIGGm2KgAS3L1t6MnPgZdDX6KNqSYM
	7bz0ECziTwe7fno31+QYtBEYNLKjUeLuUQQApj2BlG0uFkMStNCkOPLJ8eA8UA2qrpE=
X-Gm-Gg: AZFdTZeDO7C8uFUCLwIzOgrPhp6isM+xxww53kYYRYfZjrPOeKxGW4PwEDZeIy+Yluq
	4zdEF/Q2ziuhNGoUcFKJ5QJxWZb8aAfEABfwlsLGxzIV1N++dv1qeoIw2QD08R6hBdFkZaljLH8
	zZn06PqOVyMIiw7P7fltElfpj/mksS423jrUIvJjajQSq/UoGxsfRbk/c8e9d03kELREsfIltr9
	mqxt1Qz3x3m8DUamtrjQSMn3hTvsUEK0vHIwiwi8DgdmsDo7gcHvnU8zE1OuoWfdTUDDaa3GFJy
	e8snkhZ25qmeX6IphBHP2knDHEivqwaHoJFartV+cBouFKZTIGt50ieCUqqfjL+XOGPKxPh1lCZ
	kq2ROpyuJF/BVn7j6i0+tl1kDMyTWVnmuSidBt/58B9KRzeERJFoUYzERRDYdExXwQTLXWxeXsn
	ZF4nrT/mpOdQBtBLmlzUV4FWJ6c58+7FiJ6RjkT7JC3cDjnOO7/0TF75En8sn12kW9k9E0ZltT+
	w28HGTYVfcDnugCKiIa6FxjQVgKYK8ToQpzTnj19xPET3GMB/6fgM2MBvhXWI6gAFTN/vrUu7Jc
	zTDiCN/hJfSPV4LioxLtirDCF4DovoWfjMygZq29ibJ6WXt1YAlXTx2om6FCMz0STFC9C9erBLj
	GHhbfezB2sQ==
X-Received: by 2002:a05:600c:8b01:b0:4a2:a6e:80f5 with SMTP id 5b1f17b1804b1-4bbeb8bcf62mr283652485e9.11.1796723226679;
        Tue, 08 Dec 2026 01:47:06 -0800 (PST)
Received: from frobdeb.bytesatwork.ch (162.40.150.83.ftth.as8758.net. [83.150.40.162])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07bf4d26sm22726205e9.1.2026.12.08.01.47.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:47:06 -0800 (PST)
From: Frank Obergfell <frank.obergfell@bytesatwork.ch>
To: Vignesh Raghavendra <vigneshr@ti.com>,
	Nishanth Menon <nm@ti.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alexander Forsch <alexander.forsch@bytesatwork.ch>,
	Frank Obergfell <frank.obergfell@bytesatwork.ch>
Subject: [PATCH 1/2] dt-bindings: arm: ti: Add byteENGINE K3 am625
Date: Tue,  8 Dec 2026 10:46:51 +0100
Message-ID: <20261208094652.524712-2-frank.obergfell@bytesatwork.ch>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208094652.524712-1-frank.obergfell@bytesatwork.ch>
References: <20261208094652.524712-1-frank.obergfell@bytesatwork.ch>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_014708_562289_AF136CE9 
X-CRM114-Status: UNSURE (   9.31  )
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

Document the vendor prefix for bytesatwork AG and add the compatible
strings for the byteENGINE-am625 System on Module (SoM) on the
byteDEVKIT-am625 carrier board.

Signed-off-by: Frank Obergfell <frank.obergfell@bytesatwork.ch>
---
 Documentation/devicetree/bindings/arm/ti/k3.yaml       | 7 +++++++
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 2 files changed, 9 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/ti/k3.yaml b/Documentation/devicetree/bindings/arm/ti/k3.yaml
index 9a0d62234058..1ad83660225e 100644
--- a/Documentation/devicetree/bindings/arm/ti/k3.yaml
+++ b/Documentation/devicetree/bindings/arm/ti/k3.yaml
@@ -50,6 +50,13 @@ properties:
               - ti,am62p5-sk
           - const: ti,am62p5
 
+      - description: K3 boards with bytesatwork byteENGINE and byteDEVKIT
+        items:
+          - enum:
+              - bytesatwork,bytedevkit-am625
+          - const: bytesatwork,byteengine-am625
+          - const: ti,am625
+
       - description: K3 AM625 SoC PHYTEC phyBOARD-Lyra
         items:
           - const: phytec,am625-phyboard-lyra-rdk
diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..b88083c1b0ad 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -285,6 +285,8 @@ patternProperties:
     description: B&R Industrial Automation GmbH
   "^bytedance,.*":
     description: ByteDance Ltd.
+  "^bytesatwork,.*":
+    description: bytesatwork AG
   "^calamp,.*":
     description: CalAmp Corp.
   "^calao,.*":
-- 
2.47.3


