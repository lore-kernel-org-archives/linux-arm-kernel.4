Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70519606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 23:01:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r1BjN97A
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=M7lyGFl8L2I5Nlzw0vBZoi0BKSD/7fxqP1R48aifxwU=; b=r1BjN97AkKN3J+
	3yFCXO5CD5TKxzwWJ+XKdRPweK0G6ilAxNuu1NEi4NIBpW07jtHy9oeAdsFV5KWypR9Wrx9Jzs78F
	In2F3l6BPNxd0Iabe+paoMZiooCCSrCSbtmO754woHxbKiA/1Gzcoiqe6XTqqvSy7ho29F5fDIEw0
	VV8guemXQUlzKM2/LiGfWxUIEln+QPdIUfCsKdWRIaolw3vIZoR754Oy3H9/olx5/SwIbHPvmw4u4
	ZdlMLVE8b6iH5StNc4y5ahLI8zUmb4QAsUci5qG6C2vsNVKCCPWMZcYLmStZux41CZxovm5LMwuHw
	uUJIxr5OT+sp2N0XtR7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbWE-0000000BnUh-33XK;
	Tue, 15 Dec 2026 23:01:14 +0000
Received: from mail-wm1-f41.google.com ([209.85.128.41])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbVo-0000000Bn0b-1AHH
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 23:00:50 +0000
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so10820505e9.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 15:00:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375646; x=1797980446;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M7lyGFl8L2I5Nlzw0vBZoi0BKSD/7fxqP1R48aifxwU=;
        b=ibup3Z42Vw3xWgEz+/QoTS5HjKu85WMueR/shvlO96BQlIbGQ2qs6uy+y/VNPMFd8J
         mHo8F3myngAmINn0q/JefI0o65wm5hujPt9CSvNmmnLrfqJxopQPAtXzs0BjgjeFTwkI
         CJ3S8LC4TMvo7j8QUos9hefXKqjd0rXeNWNHARy6TbeV1rStqn9R7VMcu0hS2CSc2sOB
         7SHQ3r3Yz+597FCymmLwpkXr9I8RC2CREtXbry8NgQblC6F45BoTYiLNGtTLGm7ux3FM
         Lmp3baP8p6Z4m53ylpMryuuideZGsFgANeFMXQQmJ3cVwcGhaYBpc7fQChdJ+YCSFfm1
         59wg==
X-Forwarded-Encrypted: i=1; AL+hErEdYh+O4al5eRw91PXktuLUbvpQhKCR6f4H9wRZLZfHB1atm+vO/oXBTKBDt0GIrgbtXAEshEzdFMPM0Rh0Gwf9@lists.infradead.org
X-Gm-Message-State: AB4q+uFYwjoyPl3k+vgUINBMFlOyWwj4EuKhoM6cNFn9Fyd4B8jsIaRn
	oFzPROEyVaFGvJncCWB5w5DKDJlkSV9Vb32IsYjaqEKD1QKzSIZ7NgtP
X-Gm-Gg: AZFdTZclkBYQJJt/KJeAGGEOIrMVUM3PLE0GiTI2dgJI5g07SujJ71l6lS6xLxjpXvo
	GgbfkM0Q4i3wH7eEG4cK3RMeabdEnepnZOWIGHpg7AgSVxwMnx70M68NxSbHTcg9JRNA2SVagI+
	IcfImPDyERWksn4XdPBPqRUFj0yfG3ugJfLLonp079hkT/eNTbIvusfFaWbR/PKnxptmjr4AcZm
	mATsTm7b2YE0LybOeAEIC2IKK10HFL7TX3GbMydOikbC8OA2+H/tuiRY++r2MHm7GulfgoxcDzH
	IUolwD9kcmc2BHfU0bypxG4PeCaf/c3l0Noln+m5Wy9gjpdXSr2NG/fTb6iGmBAd5xweViGuQmT
	GxbCJVZP4myOpvUrLI09HCxE81ERpvQrYYwKE4ogDC7G3n1m6fDaW/EtoYzAzSkD1cx09X5amCV
	wdzhlHsBTeKPdUDiW51z836r4YXEcTODgOq8yBhx+Ya+zZYvLqW/YZsbbyhGjGnkMA3dnpn7ogf
	xxIB7SXygB5TaxJWRWnphgpdiEnn908YYN/bmfCXtAbTu87ON7Cao7twrwxTlewQzgH2JHe+FGL
	CUz//OW2pWbkB6reOvoWdzeJh9EZztLhIEGnDjiMaFUXIdLO3zOFTuGyXFXDwnMIUsHVcfuUle/
	CWtC8gZsziJ1Jp+Po7iq5jZ3+Wg==
X-Received: by 2002:a05:600c:3496:b0:4bd:8c0a:316c with SMTP id 5b1f17b1804b1-4bd936aa38cmr7370055e9.7.1797375646306;
        Tue, 15 Dec 2026 15:00:46 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm8638465e9.4.2026.12.15.15.00.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:00:45 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Yue Wang <yue.wang@Amlogic.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Igor Velkov <iav@iav.lv>,
	linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org
Subject: [PATCH 4/7] dt-bindings: PCI: amlogic,axg-pcie: add T7
Date: Tue, 15 Dec 2026 23:00:34 +0000
Message-ID: <20261215230037.460215-5-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215230037.460215-1-tanure@linux.com>
References: <20261215230037.460215-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_150048_979376_99C7C870 
X-CRM114-Status: UNSURE (   9.27  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On T7 the memory controller blocks DMA from the PCIe controller,
except into one region that the secure firmware opens for it. All
device DMA must be bounced through that region, so a T7 node needs a
restricted DMA pool in memory-region.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../bindings/pci/amlogic,axg-pcie.yaml        | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/Documentation/devicetree/bindings/pci/amlogic,axg-pcie.yaml b/Documentation/devicetree/bindings/pci/amlogic,axg-pcie.yaml
index d67cb7a850a3..7565371cb83d 100644
--- a/Documentation/devicetree/bindings/pci/amlogic,axg-pcie.yaml
+++ b/Documentation/devicetree/bindings/pci/amlogic,axg-pcie.yaml
@@ -15,6 +15,17 @@ description:
 allOf:
   - $ref: /schemas/pci/pci-host-bridge.yaml#
   - $ref: /schemas/pci/snps,dw-pcie-common.yaml#
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: amlogic,t7-pcie
+    then:
+      required:
+        - memory-region
+    else:
+      properties:
+        memory-region: false
 
 # We need a select here so we don't match all nodes with 'snps,dw-pcie'
 select:
@@ -24,6 +35,7 @@ select:
         enum:
           - amlogic,axg-pcie
           - amlogic,g12a-pcie
+          - amlogic,t7-pcie
   required:
     - compatible
 
@@ -33,6 +45,7 @@ properties:
       - enum:
           - amlogic,axg-pcie
           - amlogic,g12a-pcie
+          - amlogic,t7-pcie
       - const: snps,dw-pcie
 
   reg:
@@ -84,6 +97,12 @@ properties:
   power-domains:
     maxItems: 1
 
+  memory-region:
+    maxItems: 1
+    description:
+      restricted-dma-pool region that all device DMA is bounced through. The
+      memory controller blocks PCIe DMA everywhere else.
+
 required:
   - compatible
   - reg
-- 
2.56.1


