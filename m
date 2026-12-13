Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 309A1606A69F
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 10:05:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ONtZj0rT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bLGqYXZOFq9r/e24FNusQ8MBSOlAbQk0PI7XPMyRJqA=; b=ONtZj0rT8h5aST
	z5FOTXSfJaRx8JLNVQ+/xvGbVNbzJr55gnG44eAaw6A5CL3jEQhmZeRQkzA3LMCCdUdi0OCS58EF0
	eaXTQ65qEvSgCrCRIrlktfNUy1Ky6w4WleuUfH2BYvJe5NrLPHS9dn02QL/RRZrVgppAa+KNwxDPg
	KNMfZ587233TEW57JCyk57lWc8qUIkr8Dj7t1f2I0Xn3OU5+S3gg/YBO69oWm6Xo9UQl/5NoLs3kF
	LjHLECXJSeX21Pla+uQac2vgDMmUymkhg+8829YR+RduS1Iaa0rasFfyxdb5TXIuQlgGvCI6tEll7
	+pdn8CQBojqoCTt2vArg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRi-00000004Vdt-10R3;
	Sun, 13 Dec 2026 10:04:46 +0000
Received: from mail-wm1-f50.google.com ([209.85.128.50])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRU-00000004VEP-1kNl
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 10:04:34 +0000
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc36c77d2cso5764505e9.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 02:04:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156271; x=1797761071;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bLGqYXZOFq9r/e24FNusQ8MBSOlAbQk0PI7XPMyRJqA=;
        b=C3WGA+GhI+Yi7Djry0wCi4GwD+z78m8gdA/YEeNPAlK3sjljq5HYx+SZIpCQhWLw3M
         2MfmuGefcx16e7ynodmFGTiizsMqVvNzjldCNr+Tjpt0bGpJsgO3idM12vNBe+dmEHen
         Er0HBaJ/+o3FNUdcAmPV5k/62b9mfsXqwljCkJ8eDJvD1HnvJ9q2FFpB5gEZb7N3nqMv
         GG1EYbaUZ4VD7GYcKX7T8FCcqCq7vt1ush2RRJvfB9MHTTEzsuU4r8IpJLd2InO4U9r7
         BM/2NI0SU6nCgI3oFEtlCYotKtnNVoKTSIbFJL82JWxg6NHptBUtJv9s11N11569QRu1
         lnTA==
X-Forwarded-Encrypted: i=1; AL+hErG7OsoU5mhhDL6P7nX02bbiLgI2n/UaIQdtsgte5v+VUTwe0Fvx5usBNz1g5ppCqZLB1I19ygmMPjXFOQpdEoTx@lists.infradead.org
X-Gm-Message-State: APuU4Z/hrkh8ofUJdtLiuPGL4K0XvYCixudSjXr9gpa5QU9koCP5WPQd
	XkOEyZsyD7lo8MihVvnkI4BWR6FrCx7fmxDhR3wxWE52fTCyp0HBEEXO
X-Gm-Gg: AZFdTZc/IfyqCvw7OHsEVwdVaEXE7eeOWY5WuMvefZ/b+S3yamDpTz2XyyL+k4bQDzf
	3p25mV+ABAGgUN246obhSCYCTUImJH+NyJr5peSTbc2mxVluWjJmUNHFjD/5b+C1TCri9sJnfKg
	t+SPsa5kyiFipEkV2b6dIHorIQoRM9JQJf9dH7RWZ/0p6TWcYdv/1Rp5dToSmYBruxNzSUgyGzd
	GmXajCNb3FddLGOyEA6MqBX6csKf4xEUWbm3bgmTm/S3cYe1gqB3lxTy5vYSYaDfXARS27ubmjK
	AdJ8G2z8PwOVkh/oWLcYYFEo8x+8GjGLWK/qBjaxKJg6BgxaKFk2fqE9Jiz+niSRgqyuq6DiQSX
	R42k3Qezm0AuvhXWAsFH2/wi7vL7dGsTzMpa7r7rhuvnBrviJCeRMcMfBSMRzwRgSk6w1Mxe5ZT
	IlPgJd2cCTjPwUr78aeyk4d3p/nXuhp+7tI3TuyH6w5cc9dbllABRBdyGE9BSThiAQbYDME95nV
	sz6DK3BN02hv2jIw+3HlrPGlAskdkOQBDAETdSnnFAVEsJVl/Bx8q/MNF2gyCliNmjFU5L2oQSc
	r1ajzD4QsIJB+Bs0clmCCnCwlTszAb+dmm3cPDi3vEiK+TQBU8QXekIoyNqiV07PPU5RivRlLrc
	dee5Cq1pWunx5pwJ8VIryITTV
X-Received: by 2002:a05:600c:8b85:b0:4ba:493b:3401 with SMTP id 5b1f17b1804b1-4bc34d1a582mr61042955e9.9.1797156270714;
        Sun, 13 Dec 2026 02:04:30 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:30 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 05/22] dt-bindings: phy: add the Amlogic T7 HDMI TX PHY
Date: Sun, 13 Dec 2026 10:04:04 +0000
Message-ID: <20261213100421.907799-6-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_020432_527847_EA74EBE4 
X-CRM114-Status: GOOD (  14.18  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The analog transmitter of the T7 HDMI output has no binding. Its
registers are in the analog control block, next to the HDMI PLL, which
has its own clock driver. Without a node of its own, the display driver
has to map that block and write registers that the clock driver also
owns.

Describe the PHY as a separate device.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../bindings/phy/amlogic,t7-hdmi-tx-phy.yaml  | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/phy/amlogic,t7-hdmi-tx-phy.yaml

diff --git a/Documentation/devicetree/bindings/phy/amlogic,t7-hdmi-tx-phy.yaml b/Documentation/devicetree/bindings/phy/amlogic,t7-hdmi-tx-phy.yaml
new file mode 100644
index 000000000000..8fe27b1b31d9
--- /dev/null
+++ b/Documentation/devicetree/bindings/phy/amlogic,t7-hdmi-tx-phy.yaml
@@ -0,0 +1,39 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/phy/amlogic,t7-hdmi-tx-phy.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Amlogic T7 HDMI TX PHY
+
+maintainers:
+  - Lucas Tanure <tanure@linux.com>
+
+description:
+  The analog transmitter of the T7 HDMI output. Its registers are in the
+  analog control block, next to the HDMI PLL.
+
+properties:
+  compatible:
+    const: amlogic,t7-hdmi-tx-phy
+
+  reg:
+    maxItems: 1
+
+  "#phy-cells":
+    const: 0
+
+required:
+  - compatible
+  - reg
+  - "#phy-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    phy@fe008200 {
+        compatible = "amlogic,t7-hdmi-tx-phy";
+        reg = <0xfe008200 0x18>;
+        #phy-cells = <0>;
+    };
-- 
2.56.1


