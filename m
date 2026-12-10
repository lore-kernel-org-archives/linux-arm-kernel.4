Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48EBF606A680
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 11:27:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p4eltEG6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=KZadvjAp;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eYhGXTfb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+VKYGlmLx/K8vz5j0qK1iLhM9N7Rfs2yDLGtGIhLM/U=; b=p4eltEG6qYWWu1
	pkbbzgoiCu0/Wv44hs+sFQ0HSVO+K3Z+FCrvTmfFrmmD+1w2yvkiSM3Cy0kV8hwOOwLhshhVEnEob
	HRirM47mSkcbTZAVbiLzdtLrQ/+YuiEc2mJlJkxifG0Apn46okiwcIi9co1mX5E+QY7OShnDDSu4y
	1zG19uVb8uFUCe09DKp5iVfdHxgy5C1cUFANArfosC4jWc3eiBzu5K3mKuxElQSOkttSKG3xx6KIM
	Ek9soqKzxAVH7XLUnZZ21x1ucddVr22A2GGofNFUbYZkOYmVH4dAq8ATuqCeHFR5acbNVLiVcBKmY
	0TC10YGb4PSfDqiIClFA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcId-0000000ElB4-0PmF;
	Thu, 10 Dec 2026 11:26:59 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcID-0000000Ek9t-2Oum
	for linux-arm-kernel@bombadil.infradead.org;
	Thu, 10 Dec 2026 11:26:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=+VKYGlmLx/K8vz5j0qK1iLhM9N7Rfs2yDLGtGIhLM/U=; b=KZadvjApPDjRnkeXJOmPOOurEj
	oqTjJp5O0hKAdkMFNrce6qioFdhf/Me5HQCXf606cJI6gxlZOS2GR8HXJ2sZ96uXc8TZ6JW503WKS
	XKZ67pKtVeWM+YQlKQG7FAwX6Z0DG5S73YdHkRWMguEM0LuMbN4PO8FVLHB6VbyLsuJu1LpMTz5jN
	pKs/Yu058dItUddvqN68VFzCaQkD5aejaT5bgml8DxxWbhX3ZLwcuXthGjUdZlXsBksGofFDJaFKr
	Ixh2XDf9c9czNgf0xrUP3QdNflFhm8N6bIhC9ceob3rpoJZ1b1elabvPwMXHHBitCciIG50K9cqHq
	hoYDlL6A==;
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcI9-00000001Zln-1nPv
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 11:26:31 +0000
Received: by mail-dy1-x132b.google.com with SMTP id 5a478bee46e88-3874cf7625cso607325eec.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 03:26:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796901983; x=1797506783; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+VKYGlmLx/K8vz5j0qK1iLhM9N7Rfs2yDLGtGIhLM/U=;
        b=eYhGXTfbvHj1/paVq21ijjQKXebNG4lkSFbHhqgXfe8AuKKfmnlWo8t2IjtX3AgmLe
         l4o1QTjMmkBSStLWRvDx1Yna5EtnTXOQi6Rr8QBCo7qee5uYQ7xcfYJNbVSM1liCyrFy
         t+WUXVQUmvDHd2YuXNvwSV5EjY14mQaCTpiQ6HsPqZjGhLsv5SbNijzL64qZH/51/fw2
         PB0QxzSDEIth/YR0ba1ZJ1z8ryDnkbapUY9TN3Mq/t4AmqUywRVF8IF42dZ572o0FqW4
         BrOrbf1oxUTDgD35MzazaeMMm4O8Lo+wY0BmrKaOeggd3D5wrDKkHXtmxwJPjSOFB5LS
         55iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901983; x=1797506783;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+VKYGlmLx/K8vz5j0qK1iLhM9N7Rfs2yDLGtGIhLM/U=;
        b=mUjL+rCfOlKy/bHovjIkP/kV+rj+mbkttic509e3ue70oBYYZdTROdee66l/ZS84iT
         YJihSrWeX03NNeEX9uFJ5oJP3X7hxhcGpkOmefn9o3jBPhFSQJ9oNQ0cIwljfgRSMfoX
         mKePgZK4Dn7QntXnCddNGLreLbNzuANuOEai/CcfwnNBn9o/nLE1ehdcUDXk7lW2Xaof
         8HjMjpu3BurHIoi5dkc3FZ/Nh2+TlVq3UeWumHjDrJs/sIxCbonP5ISE6GZUqTDfpYBe
         2TvsNNbzqtZzCLr86Z5qkAxieiEW270oA3Trf0eKJwwg/U07r7sccXS3Q5MSl8Yn96ye
         mjyQ==
X-Forwarded-Encrypted: i=1; AL+hErFoPfI0X8bhAdTBwzoCkdSVJE1excl0o8Gnm4ABKvwLf/1H53SKi4k2B5FUysc7X4nX/OGgj/zlb3yRsW6tfw/g@lists.infradead.org
X-Gm-Message-State: AB4q+uG1c2r/CsKU7XMVSctcKgnHJpsc9UBcxK3EK8Eh0VeXDkYlKi4J
	84St6QfcU78kXbXbXGTuzSMQ5nNXHSOOUBgM4dbyD7qd2jgZiTcbqLuR
X-Gm-Gg: AZFdTZcJq1qyxcwxywINs2BjiuDBPhzL+7Tf26CgLafaD2rPqrF91TQZltWGgIIN1V4
	SlMDf3YMcvw4SuPVL3Ji5wRxDLAbRduQvUtYSEZ1yXEFxfTSHE0X4inlLxlqvTPjgLkkiztoG3K
	SJPzjrNM7P5vTaFrW4WJb8deEDrd9tpz1NEqxjAXD6qe7xGwDfX9UTO3F2q9ov+gJs1seFRBqdq
	YH8zL+YtUVNoGSj4vVy3NFoBbFUNAIQyMX2NUA1GNZ/dDrioaT9nlpu5huQ2re0Icsl11ibhjTG
	diNLIevcUBP19K0R0H7+5gG6IQFdTWwnkMV7qfny4zgVAdX2G1iwPtjXtDVCB6lB+b313VpDqpi
	aNk/ljiV2wgiPw6zkFXBmHiPLeXncWS6ROFVLmSLu0M/uRjFZIbugQS5EBx64bv8N7FCJ5Kj4DD
	+WeUQm94Yn/FSHhn8XwFVQFTH0cPAFamqz15M18CBt1mszPQrnBxYsIvnJBj/r7VL+47IHSfR0l
	j+DvYlaEppMyOyZDYKqM3Hw85MoJZ1/G5ZyZht07vsNliD89sjri+rOXswgqOFwNIexzZfwpzZv
	HAXZ91o7pCyOrrBZ9FXjAxgQ5hQV962Mcakx0pj2LwurSMElRzZ2W9fJSHzR1As81fr/VtF7x1c
	rVOn+FYon7uZT0ZMekW8Ff9qPX+wAEeZDT2bzlXm16+0T47P+
X-Received: by 2002:a05:7301:1623:b0:387:422c:fe14 with SMTP id 5a478bee46e88-389bc5ec474mr6093456eec.40.1796901983516;
        Thu, 10 Dec 2026 03:26:23 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:61d0:b481:740e:d1ea])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389be5382fcsm16600683eec.0.2026.12.10.03.26.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:26:23 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Alastair D'Silva <alastair@d-silva.org>,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 1/3] dt-bindings: phy: document Allwinner A733 USB-2.0 PHY
Date: Thu, 10 Dec 2026 08:25:55 -0300
Message-ID: <20261210112557.36960-2-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210112557.36960-1-vinicius.eduardo.pedrosa@gmail.com>
References: <20261210112557.36960-1-vinicius.eduardo.pedrosa@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_112629_937378_B5C95A86 
X-CRM114-Status: GOOD (  10.60  )
X-Spam-Score: -0.2 (/)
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

The Allwinner A733 USB 2.0 PHY shares the register layout of the D1
PHY, but intermittent USB1 enumeration failures were observed on a
Cubie A7Z with the D1 SIDDQ/reset ordering. The A733 also requires
the OTG bus gate to be enabled for PHY0 register accesses.

Use an A733-specific compatible without a D1 fallback.

The PHY control registers (phy_ctrl) are in the USB0 (OTG) register
block. With the OTG bus gate off they read as zero and writes are
dropped. Add that gate as a third, "bus" clock, required on the A733.
The other SoCs keep their two clocks.

Co-developed-by: Alastair D'Silva <alastair@d-silva.org>
Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
---
 .../phy/allwinner,sun50i-a64-usb-phy.yaml     | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/allwinner,sun50i-a64-usb-phy.yaml b/Documentation/devicetree/bindings/phy/allwinner,sun50i-a64-usb-phy.yaml
index 580c3296a18d..fcc0c15451ac 100644
--- a/Documentation/devicetree/bindings/phy/allwinner,sun50i-a64-usb-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/allwinner,sun50i-a64-usb-phy.yaml
@@ -19,6 +19,7 @@ properties:
       - enum:
           - allwinner,sun20i-d1-usb-phy
           - allwinner,sun50i-a64-usb-phy
+          - allwinner,sun60i-a733-usb-phy
       - items:
           - enum:
               - allwinner,sun50i-a100-usb-phy
@@ -38,14 +39,18 @@ properties:
       - const: pmu1
 
   clocks:
+    minItems: 2
     items:
       - description: USB OTG PHY bus clock
       - description: USB Host 0 PHY bus clock
+      - description: USB OTG register bus clock, gating the PHY control registers
 
   clock-names:
+    minItems: 2
     items:
       - const: usb0_phy
       - const: usb1_phy
+      - const: bus
 
   resets:
     items:
@@ -84,6 +89,25 @@ required:
   - resets
   - reset-names
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: allwinner,sun60i-a733-usb-phy
+    then:
+      properties:
+        clocks:
+          minItems: 3
+        clock-names:
+          minItems: 3
+    else:
+      properties:
+        clocks:
+          maxItems: 2
+        clock-names:
+          maxItems: 2
+
 additionalProperties: false
 
 examples:
-- 
2.43.0


