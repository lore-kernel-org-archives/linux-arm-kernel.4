Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEACB606A333
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 15:14:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NKSSi1Me;
	dkim=pass (2048-bit key, unprotected) header.d=mieulab.com header.i=@mieulab.com header.a=rsa-sha256 header.s=key1 header.b=nhHcpM1V
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RBeE9UMxKMC++e97dgSqLGgvMJOCcgaj4OKNm+W825E=; b=NKSSi1MeXZMJwd
	+b9SIK6KREoVLRuBHnd6SbzBN7t2H8gKznzSIrZKqoZOP7KLNQ1i1ympwI/eYopMCxsIvCfUn0TsJ
	oxQUEsKR/JJ+WN1mOHi4CvkqmfpPvd9M5XSByNJZS26w6W4FF7nhPpd20c2/xmvys0qelSq5XmPmJ
	L0mxWvupsYgXtcUGt8KHRTCinPO/oLP8u0NbQK0wME1m8biPU+ynRywCwHAoiCTRRJlzi87ow83AD
	07y53txupUx5XE8UrxlV0+gwpjt65G125GluJXVb9OVmj7fPwWqwq7NlATQvMNebjs4ZBQH1DRy2B
	6pE+YJeSm6hvjbDIt6IA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZrSb-00000002Zp5-2csu;
	Sat, 05 Dec 2026 15:14:01 +0000
Received: from out-250.mta1.migadu.com ([2001:41d0:203:375::fa] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZrSY-00000002Zmm-2qJA
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 15:14:00 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=zxKqz8KOPjXKobxYzQXb9XRJKLcNk8nAn1pazlRChZs=;
 c=simple/simple; d=mieulab.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796483636; v=1; x=1797088436;
 b=nhHcpM1Votmh+3wfRbE1mbhSlhCmD8KDnU2gxHVARB6ZHpL5k+UTLSpX5w0JzqwGcOSl6zbh
 CcD5sHXfjfGNnhfIcLb5zF5IupUJyzJ0PjdJbt1sCqGnngVFpbUPW3G7gtxDuFFggsXZH/Sv8Qb
 LuybieLSKJU62M1gTHMCT8WWvQ8b4oXaJfFlqnu26pJrhFkXj1oLesZYVFbO+Ggc4qJUmGGaQtc
 rR6yUlQ5ekn+mcgk5JZOlpTzhBAsvhyZvgC7+EgldNqgLtNoLe9A371YTIEi12FcxoUc/qU8lkG
 kUGmAGvESeShUa3PGHxSbg5yEJQdjNzdk8FLSsEEX7v5g==
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 7f1d02e6f7eb86e0;
	Sat, 05 Dec 2026 15:13:56 +0000
X-Mizu-Trace-ID: 7f1d02e6f7eb86e0
X-Migadu-Flow: FLOW_OUT
From: Zinan Zhou <zinan@mieulab.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Zinan Zhou <zinan@mieulab.com>,
	Ronald Claveau <linux-kernel-dev@aliel.fr>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Vinod Koul <vkoul@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	dri-devel@lists.freedesktop.org,
	linux-amlogic@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-phy@lists.infradead.org
Subject: [RFC PATCH v2 1/3] dt-bindings: display: amlogic: describe GXLX2 HDMI TX and HHI
Date: Sun,  6 Dec 2026 00:13:15 +0900
Message-ID: <20261205151317.4017910-2-zinan@mieulab.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205151317.4017910-1-zinan@mieulab.com>
References: <20261205151317.4017910-1-zinan@mieulab.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_071358_880728_A39DA651 
X-CRM114-Status: UNSURE (   9.78  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

GXLX2 uses direct register access for its HDMI controller and TOP block.
Its HHI system controller supplies the HDMI TX PHY. Describe both
compatibles so a board can select the controller and reference its PHY.

Assisted-by: Codex:gpt-5.6-sol
Assisted-by: Codex:gpt-6
Signed-off-by: Zinan Zhou <zinan@mieulab.com>
---
 .../bindings/display/amlogic,meson-dw-hdmi.yaml    |    7 +++++--
 .../soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml  |    2 ++
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/display/amlogic,meson-dw-hdmi.yaml b/Documentation/devicetree/bindings/display/amlogic,meson-dw-hdmi.yaml
index 7ece4ea262bdbef7eaffee787e6a73b3177f7e64..3666a4bdd23ac71a1cb65a8b1ff5be5b1aff81b5 100644
--- a/Documentation/devicetree/bindings/display/amlogic,meson-dw-hdmi.yaml
+++ b/Documentation/devicetree/bindings/display/amlogic,meson-dw-hdmi.yaml
@@ -29,8 +29,10 @@ description: |
   The HDMI TOP block only supports HPD sensing.
   The Synopsys HDMI Controller interrupt is routed through the
   TOP Block interrupt.
-  Communication to the TOP Block and the Synopsys HDMI Controller is done
-  via a pair of dedicated addr+read/write registers.
+  Communication with the TOP Block and the Synopsys HDMI Controller uses a pair
+  of dedicated address/data registers on GXBB, GXL and GXM. GXLX2 and G12A
+  instead expose byte-addressed controller registers and a directly mapped TOP
+  window.
   The HDMI PHY is configured by registers in the HHI register block.
 
   Pixel data arrives in "4:4:4" format from the VENC block and the VPU HDMI mux
@@ -54,6 +56,7 @@ properties:
               - amlogic,meson-gxm-dw-hdmi # GXM (S912)
           - const: amlogic,meson-gx-dw-hdmi
       - enum:
+          - amlogic,meson-gxlx2-dw-hdmi # GXLX2 (S905L3)
           - amlogic,meson-g12a-dw-hdmi # G12A (S905X2, S905Y2, S905D2)
 
   reg:
diff --git a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml b/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
index f277e22a98ffedfe50a82034ce59c9e9b6be4783..f4dfd4897eb30c0f0d22ef3c72d7876029bf4d3a 100644
--- a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
+++ b/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
@@ -16,6 +16,7 @@ properties:
           - amlogic,meson-hhi-sysctrl
           - amlogic,meson-g12a-hhi-sysctrl
           - amlogic,meson-gxl-hhi-sysctrl
+          - amlogic,meson-gxlx2-hhi-sysctrl
           - amlogic,meson-gxbb-hhi-sysctrl
           - amlogic,meson-gx-hhi-sysctrl
           - amlogic,meson-gx-ao-sysctrl
@@ -68,6 +69,7 @@ allOf:
             enum:
               - amlogic,meson-g12a-hhi-sysctrl
               - amlogic,meson-gxl-hhi-sysctrl
+              - amlogic,meson-gxlx2-hhi-sysctrl
               - amlogic,meson-gxbb-hhi-sysctrl
               - amlogic,meson-gx-hhi-sysctrl
               - amlogic,meson-axg-hhi-sysctrl


