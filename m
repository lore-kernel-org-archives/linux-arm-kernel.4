Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A0E8606A33A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 08:06:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hE+emXta
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rVRc+wOVZMO5lhdixssXoY2BWueTaTlGKmuqmHVMCVM=; b=hE+emXtaEgbR1p
	ELTJdF4dyMZpwb61zcxFHRAfuw8Ei24bsLZO/vv6ck+edKD5RI+fCrPe8h+crvwUbRURM+ECkBHfs
	uhWf9ZWXC3xis9wubPE2GLKi7rs0ROfGHh4t5LKFqSpAUDCiSjyDddKsWGwsd1ZT5Fzm1/Kyc5qwa
	uwjhekuQEEVHCyRTZN0ZYgLxzoSRhGsPyqcVXJg99TfUDsTgSSfeALtFUPiuosdYUhEF1N7ED3kjU
	mhMaXYY84YZ6E9Ic6A5orKZz1QiA0Hx69TSWpTUIejuViKKqNlczgYOredSHIMEF7D/7PQA9RbRj7
	JzDhGCreFamQWPt9waAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeSyh-00000001XFn-33Fv;
	Fri, 18 Dec 2026 08:06:11 +0000
Received: from [64.106.246.77] (helo=mailsc.amlogic.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeSya-00000001XBi-1rny;
	Fri, 18 Dec 2026 08:06:05 +0000
Received: from [127.0.1.1] (10.18.11.241) by mailsc.amlogic.com (10.8.11.35)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 00:06:00 -0800
From: Ao Xu <ao.xu@amlogic.com>
Date: Fri, 18 Dec 2026 08:05:52 +0000
Subject: [PATCH 1/5] dt-bindings: display: meson-vpu: allow RDMA interrupt
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261218-meson-rdma-v1-1-012a28c1b3fd@amlogic.com>
References: <20261218-meson-rdma-v1-0-012a28c1b3fd@amlogic.com>
In-Reply-To: <20261218-meson-rdma-v1-0-012a28c1b3fd@amlogic.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, David Airlie
	<airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst
	<maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>
CC: <dri-devel@lists.freedesktop.org>, <linux-amlogic@lists.infradead.org>,
	<devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>, Ao Xu
	<ao.xu@amlogic.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797581156; l=1465;
 i=ao.xu@amlogic.com; s=20261218; h=from:subject:message-id;
 bh=+2LoB5LUnbi4MzZhRHp8I0NprjD9eIoOnf1aLW0y+PA=;
 b=TqqcnXc2PcR+BRVvzohz4TBGBk+KOBsBVfDm1T6jEN6MKcuTdO6iPJiaQKCVzJ1TiDtl9m8gb
 3QzIEKb5a20Bi8mi3yE+JyRH7xOtCbfvCQcf7GquhejJyrbe8SC6GFv
X-Developer-Key: i=ao.xu@amlogic.com; a=ed25519;
 pk=duGfCOpxaKU6Z7ie8DKxuMHm87VSiFTXpNSxnh6xZbQ=
X-ClientProxiedBy: mailsh.amlogic.com (10.18.11.5) To mailsc.amlogic.com
 (10.8.11.35)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_000604_486844_B17A3498 
X-CRM114-Status: UNSURE (   9.00  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Amlogic VPU embeds a Register DMA (RDMA) that can replay register
writes on VSYNC events. On GX and G12 SoCs, the RDMA completion
interrupt is a separate GIC SPI (SPI 89) in addition to the existing
VENC VSYNC interrupt (SPI 3).

The current binding restricts the VPU node to a single interrupt.
Relax the constraint to allow one or two interrupts, with the second
being the RDMA interrupt, and add interrupt-names so thedriver can
look up the RDMA interrupt by name. Existing DTS files that only
specify the VSYNC interrupt remain valid.

Signed-off-by: Ao Xu <ao.xu@amlogic.com>
---
 .../devicetree/bindings/display/amlogic,meson-vpu.yaml        | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/display/amlogic,meson-vpu.yaml b/Documentation/devicetree/bindings/display/amlogic,meson-vpu.yaml
index 3ae45db85ea7..808b00dbe226 100644
--- a/Documentation/devicetree/bindings/display/amlogic,meson-vpu.yaml
+++ b/Documentation/devicetree/bindings/display/amlogic,meson-vpu.yaml
@@ -75,7 +75,16 @@ properties:
       - const: hhi
 
   interrupts:
-    maxItems: 1
+    minItems: 1
+    items:
+      - description: VENC VSYNC interrupt
+      - description: RDMA interrupt
+
+  interrupt-names:
+    minItems: 1
+    items:
+      - const: vsync
+      - const: rdma
 
   amlogic,canvas:
     description: should point to a canvas provider node

-- 
2.53.0


