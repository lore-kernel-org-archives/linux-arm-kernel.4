Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2921606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 08:50:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d3WXEshK;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lOCVzvbe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZEurzUDELZZGg5ciJzOXR7aMBt5XeShFJMeWWJ7iaSY=; b=d3WXEshK8pOsA3
	D1DbVxBjbIEcnovwueutkbszv3ZXv42dipOU/ANDWakbpZKaxtGLhGr14gZ5I2YWxLKGlEMgzH7Ty
	8CqfsHTSZTojZxaAguGqUqypneDBODF54V1aNQ/u2csG2ZW/5B8r7CqfS7ut429xsHK4AVR5ofaNa
	sk44/OQ08MxzbY04Yb/rbeYelwtmIJ3B8stdN6F9FbZpBk8jlSznLFsW356EmzkUrQYEHvn5MNjkk
	AJXUj0uXjAMcj9JquPQntr/yTCcFd4B8ZFs8UAb113CiQd2eh319mW7bsinCjUA3L+OFB5vJjbAdN
	TiClCyWo8yZqrWZsiyDQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZlTj-00000002Clt-3ty6;
	Sat, 05 Dec 2026 08:50:47 +0000
Received: from mail-pl1-x62e.google.com ([2607:f8b0:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZlTh-00000002Ckm-0wkr
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 08:50:46 +0000
Received: by mail-pl1-x62e.google.com with SMTP id d9443c01a7336-2f045b921caso12211275ad.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 00:50:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796460644; x=1797065444; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZEurzUDELZZGg5ciJzOXR7aMBt5XeShFJMeWWJ7iaSY=;
        b=lOCVzvbeOkJxBLCvEFFIe9uTW7Zl7DC+ZkOuEi/jQga5kkByxqbDzmHDiPCt44CMLM
         mzrESC3MIV/2Plfa5qQgkWS9Kg0mbqXXm9k2c5QhxU+hCZFi4eFBqz6iL74QgCNbqJ4W
         SiGxKkcLaMzoeChf3Nwal9lZUl/wIoanrkK96RF1tDPMH92qVSXvoO/BWn8AQe7TGGVg
         MuApbS44guRKGtS26e1xi6ddsrd767NVnYhVVsTpXYTiOKjxv963vNNdgeVUbB07zHcp
         64VsRttg9Hr27M36vFXdr6JL4PIY33wBTBE3mdcrUSCv59n3kNfc6lqTTgxx326UiqaI
         73vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796460644; x=1797065444;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZEurzUDELZZGg5ciJzOXR7aMBt5XeShFJMeWWJ7iaSY=;
        b=o5Sg2uO0KRfgiDnNM2b3xbIwhWc9wCfkSH9ayh6avIJmtmQpUe0FKqYOKolpB07xBn
         93PirjYPiiQS9bgnxV1+UGk3/Ih1qO7m6P336yFCbIp7LbRxmtf6Ytc9b6zS7LIVmsfy
         4yVeX5ckG0vB5XfvfAeE6exUUKb4HES+WLZYYyhFLxe/Sg72P7fbI9erVHIWIpCtMVS1
         4GX3Q4bh+QTB2fQTK8HB/K1v7+7aAVUmAWwzDyscWpPKJ4nBqExh9O8uWEnp7NH6D5hI
         gClgd1GDFaE/BGzHMQeqL/Lr8wav/mrfvue8uUVZ4SA5U4zOCl9C5ETFujMVVFzb/SVP
         /bhQ==
X-Forwarded-Encrypted: i=1; AL+hErFJXoIZoMOx0887MtDpz4VJVXPpb0er3p8/ZAu79K4txnxHKb1boEnjcSjmv2KF4bA1v141i/pQ3844DPpSPho3@lists.infradead.org
X-Gm-Message-State: AB4q+uFBuzPoKW/TgGChOiehR3FAKVI3QzVQDRwh8WDcYIQU043BSgbg
	JXKG9NVNYsoIY40WtQjp02kHfaQ/tS/v+HMGJ2N3CV8qDRM86IgewyrMXvlCHEiyGQ==
X-Gm-Gg: AZFdTZfiQ518K8FO+bUtwuvqGRsx2fjdufCL4EXa7DU90UKEqwOBjrDWHXUxgM7/b29
	12EccQKKRnCqAFmvLTAIDE5ENngKXy913hyj4+q2jPZ/uFvelNQWa1CS/wSlECsoEN1z2adGaYk
	50GRJllm4scPAcqHDLnMYUuOaj1TAfzDAX2BFrVjQYWiQyCViggZ+9IPaAj08Em2xb78VhuyuNd
	ASjIMsLIYanIG/Yhl9aV/sTb0CiTBnPfcGHvDQXBcJQkFTdbggxK3z7v5C7UerAx1YUJP5HQScI
	UQS7Dv4xsFS5NU6jXRZvNG4WjHN5HA9nYhbTy3auYFxOhT2v0W9cQ+4T3v66v3odkzmK6703lAp
	fEPqbOA9oxy2+Hr2w5PLPeR+9/G27q0+YZSERnxbjOQ+NB8D9ad3BEH8BOi/te4maLf8a7kfwyR
	0be37GkSOd4wGs0lbmCEBW7XT5NyEV1DO87MI1L1xsStphccr2hCHXzM80NAqQMyhbhwATNpJcf
	gdifrKagn+uGnZj9bWxh1m2m29b9TnPmGTbU6oBz5MH81NDEQ2ZmPzdXSpRffVQ1TUR6cCwRv79
	Dvz5EX/LLsqEafb1rWCLkK2UZnVsC6fe8fzRpzy3Jak8AIgB7g6Xmm0h3GAPiKcnrm20Pwhi/+m
	RNeT33kdWtOZlc0evVZk=
X-Received: by 2002:a17:902:e542:b0:2e9:3dd2:a8fe with SMTP id d9443c01a7336-2f1ba12c5aemr45530145ad.21.1796460644272;
        Sat, 05 Dec 2026 00:50:44 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791d62bsm24884125ad.39.2026.12.05.00.50.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:50:43 -0800 (PST)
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
Subject: [PATCH net-next v2 1/2] dt-bindings: net: altr,socfpga-stmmac: add altr,f2h-ptp-aux-trig
Date: Sat,  5 Dec 2026 15:50:31 +0700
Message-ID: <85ca7cc115d8eb9f17535707275f7163e1f236a9.1796460469.git.jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796460469.git.jjc@jclark.com>
References: <cover.1796460469.git.jjc@jclark.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_005045_301868_A84CF811 
X-CRM114-Status: GOOD (  12.17  )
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


