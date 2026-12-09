Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A259606A330
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 09:15:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Lysm1tD8;
	dkim=pass (2048-bit key) header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=I0u+t3TZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lIOSQT8iEYrL5JRLLFM4YsF7wsb/NzzaXo7Ve+OtTSE=; b=Lysm1tD8Wrm6Ht
	RS1m3VlLmjrAyPzp/jbxtotrbh84S1raiVGPqLFLKprJkn7i2AZt8PFUNMd57RxA25QrQ6LT1C5dw
	Mq6mG/dyCDOXKpu5Km13k33WQ9aTmFSv1cKWkxMc4kjzlw8L+4XuSv1dMk8GswLLAJzDWr6wn/7i7
	Yy2k+sVoqvaSd23kCBEX3wV+AXYoGQTQbEW5oU2nJYgq04fuITnyW9LvNDa1K8owQQJfdhoMicjCK
	GWVIgqhWWRAmkUTs0xRaRAAqyrpSkMkFDVpv81hcty+dgfLtnN0PnU/J5qEtXKd+d8JLGAe56vIkv
	+lFzIUzWkPmVwH6xX3tw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDli-0000000BLG0-121H;
	Wed, 09 Dec 2026 09:15:22 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDiv-0000000BKqr-0nH7
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 09:13:26 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so3138425e9.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 01:12:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytesatwork-ch.20260707.gappssmtp.com; s=20260707; t=1796807547; x=1797412347; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lIOSQT8iEYrL5JRLLFM4YsF7wsb/NzzaXo7Ve+OtTSE=;
        b=I0u+t3TZscV8pdu+gcB8mH9/r63BdsDcbxwBgQX95rI4p7qYnPkcfYrAQBi43Oy5hW
         InZvN1THEYzqTL2hdp/zONHIAfJtA/iHE3Gr5WsrWuA2CH/bWoCI+YE5wXz2KVokHb6D
         pllfw/EogbNz/3llMhYOYwpmM/tVl2xigKhW73IqMbkKVsBp2uTpgyLz9zDR4UcZtRnz
         jGzZ/NdfiaxoB7Kl+I7K+Mo74pbd25zIt1gGog/4Um/A1YNc3bK5Qh3zDV0RDh7ymwHO
         a93br6Yv2YO1W/DJTKWZDqphnPt2CvWYtveXpyJeo92GqyoQ0oWBBc6NmDsD40eFzhVe
         0F1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807547; x=1797412347;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lIOSQT8iEYrL5JRLLFM4YsF7wsb/NzzaXo7Ve+OtTSE=;
        b=11N7Rjaw8H94Re1mzbK99Jn+hjiQ6cNISFZe6cAuse2WXfLTrG42JXrNC1k2EyTZEM
         ZK7/B+xkZJ3Nf3aTs9/d+hskZfeqMJbKcQNSba6z1M2XUJju/i+DBSOb8XiO5OLF0y+6
         JLzGT0kpwNLI+O58I5sJpdAlZ/+FgPRxPM3zBXLEO6Xbv5e6Pw76XAVpQoQMClPFCuyF
         T/aMmT3obL5P0LLVST2/b6iaLJ9Zj4H4sfmFXwaHScztC/3L6M6Q4O9SFTWjFDVDvWhD
         0NifA4YlZAzxvR7qxGxoSaV51v1bn8T93gnjZSAplaRcEYhEuZOVvTOI2FyJX7m4UY1o
         yuxg==
X-Gm-Message-State: APuU4Z/sDHtGlR4+9YrDWC6zf3bIFbg3spJxZ7G24N0r+pHiO8OeU80b
	0jItBRgiLJWUCbrXI4jEhliPS9zHRoGLx/Tzq+tJBHnNSrHcwvj4isCZoipiXHBFE/4=
X-Gm-Gg: AZFdTZdOt0h5tOip40tQOfVzQRd0L2pLiePXog2APLEk7EvHuMUSFUplwFb1CK4t3sm
	3cCOOwZKSErmD58zcCoSlmEvhD+fV26Uf/2bfi0y2A59S7WL/R8f8H8zoMMpo/KtmdlIp/pwiq1
	cTwk8t0vNOdyqxteCHbw78Rk4HU2Y1DO/5Mb3tx4IuxEM5dzIDeLWXuEESA7McXiOwbUPvv3f3T
	4v1HoNZBvIqdiDC2PKIl9k+k4U57ih4y3jYwSK89HhUBvM6BtRlSdCiFCemHiTyT8xuur3ruBOc
	PptZ2ARuQnkES2XBOxIvdI2hrnd23Dmtp6NnI7Gy+NRGpk/GAEgHg6+LUA6jc1+dkQr54OD01vs
	Mn3PmnRw0ejz89cVq+E9Ntyy/zkUhfiPZKk4iGVp6A1i3yMpmFidX2T7KqBX7mIKlMBwfwmMoSU
	gXqgRjzlB2ACX+6o8KyYGJc2I0Bt4yJcfrhl6h6MUpr8Ps+GvVv5pJZvJvnROGTTEM/U2HwG+T2
	voczWOIyYDwa5EWG32RSnRa6/TfeS+c4SVseVtL+iL+XFbQDLlJ4ezSrsKVft5tvtatyOKSvRLv
	nr7vz9lrOoxuq9jIKQ3RIhIi6I1Ky6NFv1sRbkNQI4W7IacW8vEpKwbRzUDU7vMxR53eg1JCk+o
	EzaID/ZVZNA==
X-Received: by 2002:a05:600c:4e14:b0:4bc:5e8:80ed with SMTP id 5b1f17b1804b1-4bc0ed341b4mr38115245e9.25.1796807547596;
        Wed, 09 Dec 2026 01:12:27 -0800 (PST)
Received: from frobdeb.bytesatwork.ch (162.40.150.83.ftth.as8758.net. [83.150.40.162])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11c83ca8sm20606485e9.1.2026.12.09.01.12.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:12:26 -0800 (PST)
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
	Frank Obergfell <frank.obergfell@bytesatwork.ch>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v4 1/2] dt-bindings: arm: ti: Add byteENGINE K3-am625
Date: Wed,  9 Dec 2026 10:12:13 +0100
Message-ID: <20261209091214.674690-2-frank.obergfell@bytesatwork.ch>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209091214.674690-1-frank.obergfell@bytesatwork.ch>
References: <20261209091214.674690-1-frank.obergfell@bytesatwork.ch>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_011241_476627_531C253F 
X-CRM114-Status: UNSURE (   8.99  )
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
Acked-by: Conor Dooley <conor.dooley@microchip.com>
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


