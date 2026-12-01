Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 198D2606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 08:29:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ag20RerQ;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Wpg32+R3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZEurzUDELZZGg5ciJzOXR7aMBt5XeShFJMeWWJ7iaSY=; b=ag20RerQ7+JFqB
	lSXmEC2zhG6vb55nmPv79bPMw3FrXOrm0mC79AG7Mce3cUmcBJmtVBloi+wbj6ziGO++JAwcEWHxV
	cmWhVrGk8OsXSQoGx96sK54L7agOHlL+xhaoLgvsikuD8CcmkBXHKU/SG5D65FQOcaedfghfhrmJ7
	2K1NWK6W5RBMPF3x6YN38NcAUUxGXbJsQS8peR2/rp9g3qXAMQ50ME0TTsbCslfCwgWIZJNgrtpWv
	rJsq03ZcpQOn4R3aj3c+mNSXDdaheirPLVp/tNjHXaq9LnAB19mjygbEzclaxhyO+OsUcBAKk/Yr/
	PTQ0ctmPZYtItdPPHghg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJF3-000000070kJ-2PFT;
	Tue, 01 Dec 2026 08:29:37 +0000
Received: from mail-pg1-x535.google.com ([2607:f8b0:4864:20::535])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJF1-000000070jH-2UQQ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 08:29:37 +0000
Received: by mail-pg1-x535.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso4582145a12.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 00:29:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796113775; x=1796718575; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZEurzUDELZZGg5ciJzOXR7aMBt5XeShFJMeWWJ7iaSY=;
        b=Wpg32+R3oiz2R+F8S93x+fGXGU/Wc39kZy7pEW61lpOK+D46yOiPcIDDpyJz7qcsDb
         r+qopSu7Kf4BD4oKq6V22snW6UGey7aaD1u2LiZCjpuau45H7alGmCuqhP0+nRD/FjTI
         4rEcL9rIG8SRlqJCnim+EWSwXHVzdbZmsoqqbqtS0ACiYaosVoM0w0fy62STHNZI3reY
         rPIDolvfy9AvpD1EiY31/Zih0DNO9nnRfugRnugO9m6c/cmD98so+acJXQ8g8OgZ/obU
         tXXLZzdfcR539a5xV1wL5qmdahriSQ8QAzSx8CitCJ2+lDV/eABbEoND82BivMEfmMLB
         aqCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796113775; x=1796718575;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZEurzUDELZZGg5ciJzOXR7aMBt5XeShFJMeWWJ7iaSY=;
        b=1H2cC5YF3af9e2ZwhvF56daiJu+ZLqZWb7nNjNi+/tUOWLKq+LqeJbRZvnWrNP8lNq
         Ug2WG5mEsIEV6PLv1A+IGOZDjLAn52w6K70Ijou+8WwFXV+GQwpf67e3F1hML3/67Otq
         98gnvdckY1g5ngOcP23TSuw+b4qZzn1yxjNnbhpTAi3JZ9a1siExCplC+Ddx72k3I/oZ
         4IN9QK+8mT/voBxPgA/vbaLjybrkLrehtthmNydwyhqPAopu0xsfzSggJQ9v4ZiUW6i3
         KBQitdTNaploi5cbRf9Xnuz7/33VTmP6nBZBxzE7zRAv1rp7I4FAg4MUYiMeOlT3Q+AN
         Tz1A==
X-Forwarded-Encrypted: i=1; AL+hErEsgDBIowR17ZzyfCyqqjyyYVKDQ7ZLYQU3WWpDjyEvd73nRwcEoPjFbkntTvVToI7yiJTPAAWvqltM3yCz6g2B@lists.infradead.org
X-Gm-Message-State: APuU4Z8ZyOhYllYB8QhwAoAYaqtqcdiYpiHjRjOp6CD7bzWnOLS6Ot4Y
	5LnbOX1PrNeYMocwbNO+qQoiF1QOh0xKNN09WxCbnpV2+AqJjLBXYJGF4BWoToR9IQ==
X-Gm-Gg: AZFdTZd9YNuHcmwca/eQR66lr5a5Ufzn3HNY9FPS6s1rm4fuoAsnjw7oeI3kEvmJOT0
	FBs2Rnhq2oGggD65Mzw93GGGtnArr85lWmCbeobtawdnjoXL0sJq8yvVSMx+JpfHfs7ouCfk/vc
	iLId9n02tR+lF034ur0vf36PgS2xqhpD10vJxgoYtgz8bfpetRynlM3OBMVXcVzhGcjBdeMcA8E
	42RFppoTY59D7w5vZ51tdQXIWCKBRFLyOPM/YY0R6PNzBvjDWC0scy8fMoyANNyj2esWcLyEpF7
	BE8miyXiJYYo+wNsEb6qKFy0Ct8dmarv+qgl435KNg3TpCAFuZNQ42uZHVEcmJF7Z4e75qfmVmV
	w27U80nwRFI7WAKtKmlBE9pJDvPsKxANuBiSvqwRo+YV4ezYzEUgMpQbbKLJJbuvmjfLBrVgLtc
	NAbKdh01OSaqaMBCU/kOXYyL+rDUc4xp01jZmmAhq66USJtKjHcnD2sBlBj1u9+OUCQn/TZMQyK
	u2hcenXj58rI19GD7A3rdm0bx7MBjNP4pHZPnRdvNMp3VqecIw/covHD500W5wW3UfoYBmSMi1o
	MOxaOOMLoGd74DB+KAJjznez/yumYNqR1gtC0uKaO5vHaLQ14xJEoybQjynbG+tTKo608Ztpftk
	jge7x+qP1FMARM/5fpA==
X-Received: by 2002:a17:90b:4d10:b0:3ac:9176:e836 with SMTP id 98e67ed59e1d1-3b41c8d4860mr34692633a91.21.1796113774679;
        Tue, 01 Dec 2026 00:29:34 -0800 (PST)
Received: from cantal.lan ([58.136.75.118])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4b3c71192sm41081844a91.5.2026.12.01.00.29.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:29:34 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Richard Cochran <richardcochran@gmail.com>
Cc: netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net-next 1/2] dt-bindings: net: altr,socfpga-stmmac: add altr,f2h-ptp-aux-trig
Date: Tue,  1 Dec 2026 15:29:22 +0700
Message-ID: <4acd4753fcf66dac0f9e7a0ce4e4aeb804d64f64.1796106489.git.jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796106489.git.jjc@jclark.com>
References: <cover.1796106489.git.jjc@jclark.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_002935_633093_BE38D29D 
X-CRM114-Status: GOOD (  12.89  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Agilex 5, the trigger input that an EMAC uses for external
timestamps, auxiliary snapshot trigger input 1, comes either from an
HPS pin or from the FPGA fabric. The ppstrig_sel bit of the EMAC's tsn
register in the System Manager selects which. Which one is right
depends on the board's FPGA design. On the Terasic DE25-Nano, the
trigger can only come from the FPGA.

Add a boolean property for an EMAC whose trigger input 1 is driven by
the FPGA design. As the FPGA design is often loaded at run time, the
property will usually be set by the overlay that goes with the design,
which has to be applied before the EMAC is probed.

Signed-off-by: James Clark <jjc@jclark.com>
---
 .../devicetree/bindings/net/altr,socfpga-stmmac.yaml   | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/altr,socfpga-stmmac.yaml b/Documentation/devicetree/bindings/net/altr,socfpga-stmmac.yaml
index ce1bd5f2c470..d634920469e4 100644
--- a/Documentation/devicetree/bindings/net/altr,socfpga-stmmac.yaml
+++ b/Documentation/devicetree/bindings/net/altr,socfpga-stmmac.yaml
@@ -130,6 +130,14 @@ properties:
       Should be the phandle to the emac splitter soft IP node if DWMAC
       controller is connected an emac splitter.
 
+  altr,f2h-ptp-aux-trig:
+    type: boolean
+    description:
+      If present, indicates that the FPGA design drives auxiliary snapshot
+      trigger input 1 of the EMAC (ptp_aux_ts_trig_i[1], used for external
+      timestamps). Otherwise, the input is taken from the HPS I/O pin
+      multiplexer.
+
   altr,f2h_ptp_ref_clk:
     $ref: /schemas/types.yaml#/definitions/phandle
     description:
@@ -196,6 +204,8 @@ allOf:
         interrupt-names:
           maxItems: 1
 
+        altr,f2h-ptp-aux-trig: false
+
         dma-coherent: false
 
 unevaluatedProperties: false
-- 
2.56.1


