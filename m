Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BAB2606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 09:53:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XmnG8PYF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x6YfVKn6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Nk5BdolngGMVQi0ofNoAQB2Fu3Eax6M/P+8hB+TjPvE=; b=XmnG8PYFTTezqB
	WZowQSKYeHK+cacChbK0+9hIUz8PBylMf8PamwHt0FTVvZcGWJbuJ7ffBXuvcWPcZi2l/ByOQb6p+
	234DX9Dw86u/T4twsEq1KXnQuEa3LNUhTvYvye9c4RPsOZNCAj17/qEXKAUiw+vxs4mRZYn0cTzgK
	7Hh57wZSqHpDOuNBO+q8wZYouGddwOB1+vGKIgKufLWppE+SfPBaw03g4dXjm7eoSTh99HdAwbNJD
	HWDZBuI/8ehFUKuj+bgNolh4kZXtuok3myPfEdeRAsVvkYrbsf/mP9cQ+1VMiwpi5KR+9q9VPxRLn
	c+DnenHt5hzjI2cT8RXg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjvo3-00000002Itc-0GFK;
	Sat, 02 Jan 2027 09:53:47 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjvnz-00000002IpF-1ShJ
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 09:53:45 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-4f10ba7c8e8so6020441f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 02 Jan 2027 01:53:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798883621; x=1799488421; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nk5BdolngGMVQi0ofNoAQB2Fu3Eax6M/P+8hB+TjPvE=;
        b=x6YfVKn6FVQzHNNL1/w2ecBJfWjLcFvGsSO4PTHoRHjq2FPVWHQi80yucFCAx447XC
         CYCHKJ8ho7L8PS4MOA2ueDmfmMXHfnZxN1t88vJCy3DdG6w4yc+gekPmjf4K+QWHugdG
         /io8YkVnSl/TSeA5MphfdHawf6LGfD5P9UAd3GvmOjJzUSSJDmrWvfpuShIBHkvjnyo1
         QMFDbmu+PSbqhGw6mA6EQ8LhQxvY0ALGHR9nZfeyWNcBydyMyUf7bfNrXZ4Td1WpR1Pj
         Wfe07Tyq4L3olASg5rgRpnJX5oiuH2NI7wmvgi1GlhUo4kuZPhImp4jiOo6h2Vd8RubQ
         Sx8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798883621; x=1799488421;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nk5BdolngGMVQi0ofNoAQB2Fu3Eax6M/P+8hB+TjPvE=;
        b=rvkSyhcfBkk2gc5ThtmfHLRf2y0dvT+pEfXp7hYwElroHfH/N54UIc09pAibpBiW/k
         7W9823E0wijFh3xPC3QN+lZmme6/CSlrgMLCaKEyJIoptQ0EbBw2iQpU1Z5+HqxctrHG
         k8pI+V3Hf28SGFL+vWS/3O+3BM4UY+GTLxQvP5pTLTbSAS4oKfnAJEsRv0cIGn9mm2D7
         a0YHVx1OEFqPz32zIdAO/rlc7E7V8Yyv7bAkyAD+sEl7iDnme1khMKMLp1MmycdU81Rk
         e+rveJXznHTUqUTUR2XfHxaVTR074fez33OS0/EkXPfv4tG2BEMLYVSgHVmwaqSLbamw
         BUsA==
X-Gm-Message-State: AB4q+uG1LUnhqSvkm7A6Mmp8tKqUL7BeQdapEI8SIjZLiVYmgd18BxTA
	QE2/N6xldvQMTyF/0lmTd2hIDk7+EaSvdDO1j//BjqCOahTkYT1ABjSB
X-Gm-Gg: AZFdTZfCMH+bweYZnMLWKoedJ1wQ9MrqkIWcquKj/uSZY32iEDqiYsIXAGZHyLR8nAK
	PAQe7nZI+rWT2z3ETJTjgbskaPBAoinov292PkaZkxz99NwAuvK9Xcjdr+jDLHizevn+v/+I2QV
	5mIUEo9SpHZ0JRETkhB5Nh+ySLWqdaIRGTkyZQfhFRScpXvtL/3G3TlpA8JaGaqebIcWy+A2ikK
	kSE+kfOeCyVtvG3E3AY2JWHZn8rKpHLDwfj7f0wGGTguMge0XCaxQoCJextgnBghCYBuplehV6+
	6GrWQ38q7PEPNnnWrM/forTDPENrgDkmXzD65xnm6lG/1mytCpWCZQzjSJeWVre2Huy+lU9FLg6
	iNegvMbBFdC7h275A/8zZAei5jGtZvC72UBOLTzRMePFkWsIQlSACE9+KpEgMy2E/1GG2moe/pp
	aIY2yWfYu5CMJVeyJiJ/NFiiwCWN/20/aMCkpD2VknjgaKyVVetYfbUfRC9pc3IGNSdLRi1DfS8
	r4HEGYZxtSdyDjQRXKjQm72fR9EKv5aBWfbWPTuy2suXq0p5x5je593shdl8NnPbMuTBghBdJrc
	v9wkzN2rMeXtV8EcYpPmwJqtFmXiDb7ZKZwHBb8GygkUk2VwE8oRsKXnJKWk
X-Received: by 2002:a05:6000:2502:b0:4ef:debc:4051 with SMTP id ffacd0b85a97d-4f00dbfcfe1mr55369862f8f.25.1798883621226;
        Sat, 02 Jan 2027 01:53:41 -0800 (PST)
Received: from [192.168.0.2] ([197.250.82.197])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm84163133f8f.58.2027.01.02.01.53.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 01:53:39 -0800 (PST)
From: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Date: Sat, 02 Jan 2027 12:51:31 +0300
Subject: [PATCH v3 5/6] ARM: dts: zte: Declare nodes to enable the board's
 dwc2 controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270102-zx29usb-v3-5-2faf7ef5fd8f@gmail.com>
References: <20270102-zx29usb-v3-0-2faf7ef5fd8f@gmail.com>
In-Reply-To: <20270102-zx29usb-v3-0-2faf7ef5fd8f@gmail.com>
To: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>, 
 Navid Ghahremani <ghahramani.navid@gmail.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, linux-pm@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-usb@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3053;
 i=stefandoesinger@gmail.com; h=from:subject:message-id;
 bh=LK6lQreQEUcrJfKobXWcTnDq4XEKDQ9mVp/i/hW5zBY=;
 b=owEBiQJ2/ZANAwAIAT0TvMhUTxoiAcsmYgBrOMi1X2iT8Cfk5lkN8h2FMmyxQjg4KSzvvbZqK
 jUp9uVkMfiJAk8EAAEIADkWIQRDFvS2qgVbJ5UyXWw9E7zIVE8aIgUCazjItRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQPRO8yFRPGiILqg//QXV+zeOwd4mchF8l7p0kzP8SlXV+wKc
 MdbGoxhwKWfkvetfcV8nJ0/non2HpqPIcaRitJzWSNJgpgZgEeGuTbIvOzSvHgIpuEtma4YI+gy
 YcC1xClQsGJnAetgZH4LhySzfZdr9YpcCNoggott9P2BS84stiYkSNgJosfME7Md8W4Ty6e/RvK
 5cNNo5C1rP0BX4w8WKpMmEVxdr/QUAfRSroHZ5akYyNq9k0hcEod3D0R5Qm4vPJyvFC6Yp65S89
 8U8cwPLsuFtgJlqj1DrgTEkWg5c0H+KHqoM+tFNSrjauGnKT8pmD4TrhlsdK5LvgSd85kpyvp1c
 isgIsJjd7H1c9XTd+o3Kdmo/4yaHYZ+mlDtrea20GHCQ5XWsIbn3p3PEuLAPLQ2ssMjqEtw+67x
 980PgnagtUa99Mi20230DiLuBals0cS8tFWU7tioZpkryguJSfBgbx8f6t8jDaqnTtcIqm/mxO0
 /QYbzP1uiHBktyIDBltLPGTUPhz0+LwqXGwfZnBeNd7Lk71pQ9bSfqCBhebGCb+i/K25PQksAP1
 xoJz2pGkTymvuhCwl9THmPFyU6v4xuZ43iSaqI3ARgGqHQqhCeKPp4gyhR1LysOM9XROGKC+IxT
 4UuiFnsfmeqjY3TLZvK9KoanGJPg78c+AK3fMWUlUzbbeoP3PrVo=
X-Developer-Key: i=stefandoesinger@gmail.com; a=openpgp;
 fpr=4F9C2C8728019633893EBBB98CB81F9A72BBA155
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_015343_476750_1D0C8CB7 
X-CRM114-Status: GOOD (  17.11  )
X-Spam-Score: 1.2 (+)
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This adds the socsys syscon that provides the power control for the
controller and the dwc2 controller itself.

On all boards I have seen so far the USB connector can only operate in
peripheral mode - including one device that actually has a USB A
connector. DWC2 and the PHY can be programmed into host mode, but there
is no VBUS power supply.

Signed-off-by: Stefan Dösinger <stefandoesinger@gmail.com>

---

Changes v3 (All Sashiko):

* Add a zte,zx297520v3-usb .compatible for possible future quirks in
line with the writing bindings guidelines. Since no quirks are known at
this time no driver changes are needed, the fallback .compatible will
match and work properly.

* Enable USB per board. This is on the account of better understanding
of HSIC's role (see next patch). I haven't seen it in actual hardware,
but it is possible that there are versions of this board that are
attached to a larger board and use HSIC instead of normal USB2.
---
 arch/arm/boot/dts/zte/zx297520v3-dlink-dwr932m.dts |  4 ++++
 arch/arm/boot/dts/zte/zx297520v3.dtsi              | 25 ++++++++++++++++++++++
 2 files changed, 29 insertions(+)

diff --git a/arch/arm/boot/dts/zte/zx297520v3-dlink-dwr932m.dts b/arch/arm/boot/dts/zte/zx297520v3-dlink-dwr932m.dts
index 1700f46aba86..5e9516ad3d0b 100644
--- a/arch/arm/boot/dts/zte/zx297520v3-dlink-dwr932m.dts
+++ b/arch/arm/boot/dts/zte/zx297520v3-dlink-dwr932m.dts
@@ -20,3 +20,7 @@ memory@20000000 {
 &uart1 {
 	status = "okay";
 };
+
+&usb {
+	status = "okay";
+};
diff --git a/arch/arm/boot/dts/zte/zx297520v3.dtsi b/arch/arm/boot/dts/zte/zx297520v3.dtsi
index ebac3cd137df..16c6e0dfb062 100644
--- a/arch/arm/boot/dts/zte/zx297520v3.dtsi
+++ b/arch/arm/boot/dts/zte/zx297520v3.dtsi
@@ -5,6 +5,8 @@
 
 #include <dt-bindings/clock/zte,zx297520v3-clk.h>
 #include <dt-bindings/interrupt-controller/arm-gic.h>
+#include <dt-bindings/phy/zte,zx297520v3-topcrm.h>
+#include <dt-bindings/power/zte,zx297520v3-socsys.h>
 #include <dt-bindings/reset/zte,zx297520v3-reset.h>
 
 / {
@@ -111,6 +113,13 @@ reboot {
 			};
 		};
 
+		socsys: syscon@140000 {
+			compatible = "zte,zx297520v3-socsys", "syscon";
+			reg = <0x00140000 0x400>;
+			#power-domain-cells = <1>;
+			#reset-cells = <1>;
+		};
+
 		matrixcrm: clock-controller@1306000 {
 			compatible = "zte,zx297520v3-matrixcrm";
 			reg = <0x01306000 0x400>;
@@ -176,5 +185,21 @@ uart2: serial@140d000 {
 
 			status = "disabled";
 		};
+
+		usb: usb@1500000 {
+			compatible = "zte,zx297520v3-usb", "snps,dwc2";
+			reg = <0x01500000 0x40000>;
+			interrupts = <GIC_SPI 41 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&topcrm ZX297520V3_USB_WCLK>, <&topcrm ZX297520V3_USB_PCLK>;
+			clock-names = "otg", "utmi";
+			dr_mode = "peripheral";
+			resets = <&topcrm ZX297520V3_USB_RESET>;
+			reset-names = "dwc2";
+			power-domains = <&socsys ZX297520V3_PD_USB>;
+			phys = <&topcrm ZX297520V3_USB_PHY>;
+			phy-names = "usb2-phy";
+
+			status = "disabled";
+		};
 	};
 };

-- 
2.56.1


