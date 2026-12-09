Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E791606A334
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 10:41:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G7V+SYbJ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uRhKjEYY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Z81jA77xPq1Ncv3zScLSgyUFv8GlhtvZ3vIi4d+LEMs=; b=G7V+SYbJLUAlk6
	bLAlt0BFhYePwFnzvBQhwzXfnOKEF7Tl93ioqOvyOKa3xnMNu8cDeXfBCmkz8It2VrnXUME86+KeI
	JDQliLS3H5zonM/ze/fXe7EPFgshvAdXanK9uHc1FYrdOjuysxlDxhtuOa/9wQNpSWj9FOw4gKVcM
	k42y7MthAUKEbWTeBO8O/OLFdEItWFmpLlWQ/PRcJZxsD+Vv2Nj+NZHV78UZV5v4a3A9oVm0hlVYq
	TpTrdBsvELiyTnMOHQtcWHzEasxBQeSUIcknDFlSCSvP1JnnN+Oe9CaxqpockeyJKch18ucYNZRu9
	XVd7gtDsc6pLgdeAkJxQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbF6q-0000000Bc5S-2EvP;
	Wed, 09 Dec 2026 10:41:16 +0000
Received: from mail-dl1-x1235.google.com ([2607:f8b0:4864:20::1235])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbF6m-0000000Bc26-2NO7
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 10:41:14 +0000
Received: by mail-dl1-x1235.google.com with SMTP id a92af1059eb24-1aefd1bf74aso562943c88.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 02:41:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796812871; x=1797417671; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z81jA77xPq1Ncv3zScLSgyUFv8GlhtvZ3vIi4d+LEMs=;
        b=uRhKjEYYintMGjp0ZPwy82kM4PHuDo22wdWhcAIrqXFvXt5U7dAre8jsgaEOw7ABxF
         C8XnuKkNFGhyVPaG9mWn3gwCOaY60I9Aas7jj1q3uOHJ1dkaf7XJI6mYSUPDLIXky2HU
         wXBzlLEfcrl/INRxUx86/hp15PcidyTjU1nMiRCSSnvcow4HCYnBH8ExxohWCW62xup3
         i8Mec/4CWEdZELGVd+z9clAoT7glXc3NRLvBK7L5L85UD9LR4QdYIWpIeqr6VFE2rGjY
         tbvEMqU8jMahvCMTxYMykvxBnMPAg96xY7V/CwoW2eJnWVeh9OT4VcY+R2rbKNrTEKvi
         P8TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796812871; x=1797417671;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z81jA77xPq1Ncv3zScLSgyUFv8GlhtvZ3vIi4d+LEMs=;
        b=uu+6LnjsCQz2BCiWBnUaInL/4c+LrIDvvZFpOYzbq4eRDWHH5D/CpQPmXXA9PQvozF
         ZpppqAEXHY+u6J+3rqQgO2RhlSvpEZZNBwPEKqKPqNsSd7w02+UhO13EtoFT2pYLAnjc
         TdSFYeIEqMVc+0EhlFwz8sWuTaF5j7v0rx/Ve95vg0t9m9kpK447MRAcO+tO4Rg1tBkw
         d6rOy/qrzIKeWW5/5Pld14+0V5QTpRb7iBOYyLeXVZusE85TBUZxPHal+ijWsCT+Hsd2
         LRB/UEV2pCktithEOynUyQzUtzs9ZOUc3KlxupLk1HSlNSutB0NwBhTjOrER08MfLDdF
         NSqA==
X-Forwarded-Encrypted: i=1; AL+hErELx69KQktIrbWR/BTxLJDnRrytcYwz4yM7hxNYuTesvWWRkhr3pSFG1SbON0OnOUqkgHS/S3xkNzjjjB3OESLL@lists.infradead.org
X-Gm-Message-State: APuU4Z/itAtzv5f1HuQ+bNaImrd3Ihg8w60UPHOqOb+APxS6uixPaQXd
	yMjODVdHG/Ba9QddvVhJCfuzfuDDJvPGyAPo/F5f5iK73rjW6BauSrVo
X-Gm-Gg: AZFdTZcOZexd62TfYGaKVRvnmyIwMgyWOpAQek8Z93MtV+B+vOxtIVG+Z92mZHmY+sf
	EGen7YKdoctzVxIeUBDq+4D46Lq95oE1kWsi3VUqIjKhDqq4o/VTx+DNCjjm9YSMvJVtSU2Qqqw
	Ltn68S8Z5w00ezwtH0pe4/x9O/Mu863mqix65xUiYXmF30PBmApPWXC544IcgMO3/9edJ+onXHq
	AP2adEoSOF9xfqOdLRRx92ddiDWgIUxjcp/v00ke7BsVr0D6QO1ZKc9YMGyRJbozVCll83ucbr6
	ZReOBX9ZWhTjmAPu0ymirhKYZEY/rcDvyMAQk83O8EYZyOag+y25gwtEj5qC6dTqcgjfwuM3xTM
	U+6sHIYW9Ld1g63EATkmyp2HjirJdfgULtpZ85dtCkntgfjCH6aSdAsBco5qVBalRReBXRB4h+u
	ruftrLs4YjePunrlDz2OAVZgiiMzZN89hjxLRhyft9J8gn4z7qIGyaKwyBxTx7tAL2X8QiPQcjl
	xrHU8Y+5TFp12hF5q6/HCmEBAGbuS/R9rI7i4P1d+X3+r8XxmHwMPZ7SSF9LSWh0mqWiYwxQWai
	jMyzKwMAizCOCSFjIpb3Tj011+GyUUzvs7W2B9VqdTDIP4SBq4p6csOfV1F2bAF3RF8S31p4PBA
	ixMdwioBwofkp7Dwdxzbk/ejftOu+L8uW4PX+5YakFFhPqj4BV4sbNpLtgXm/984KxqEU
X-Received: by 2002:a05:701b:4246:10b0:1b4:4284:8258 with SMTP id a92af1059eb24-1b5f3840602mr4662696c88.15.1796812871434;
        Wed, 09 Dec 2026 02:41:11 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:423a:731:7698:85bf])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6b4e7bsm6933158c88.15.2026.12.09.02.41.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:41:11 -0800 (PST)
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
Subject: [PATCH v3 1/3] dt-bindings: phy: document Allwinner A733 USB-2.0 PHY
Date: Wed,  9 Dec 2026 07:40:23 -0300
Message-ID: <20261209104025.84201-2-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209104025.84201-1-vinicius.eduardo.pedrosa@gmail.com>
References: <20261209104025.84201-1-vinicius.eduardo.pedrosa@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_024113_042203_4C93B2EF 
X-CRM114-Status: GOOD (  10.06  )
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

The Allwinner A733 USB 2.0 PHY uses the same configuration as the D1,
so add its compatible with the D1 fallback. The A733-specific
compatible lets the driver clear SIDDQ before releasing the PHY reset,
without changing the PHY configuration.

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
index 580c3296a18d..d9e4484c2a3b 100644
--- a/Documentation/devicetree/bindings/phy/allwinner,sun50i-a64-usb-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/allwinner,sun50i-a64-usb-phy.yaml
@@ -23,6 +23,7 @@ properties:
           - enum:
               - allwinner,sun50i-a100-usb-phy
               - allwinner,sun55i-a523-usb-phy
+              - allwinner,sun60i-a733-usb-phy
           - const: allwinner,sun20i-d1-usb-phy
 
   reg:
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

base-commit: 6bdfbe223ed4735073c299a6645ebd3faac3f51f
-- 
2.43.0


