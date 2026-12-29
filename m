Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 069BF606A335
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 13:04:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eB487YLl;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qjAoJZ6a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ap7sv7ELWJC5CESmBpdPhGLHRWMooda8O6LARISFzmg=; b=eB487YLlI9Rmiv
	ecUhkUmlY65JtgScY7hOwQCXzktcnjTj/4cpUaxRrmhrKvlbPIGv8+gxnJJe7OEsGdU7ECC7Fsxpp
	oZQyeP0ke/xigFO47GSEu7aHge98GaC9MylvCbtWw4jnE8RRoMEv4r3e47G39AhS9ZByhe33H+RFT
	MGRmfUNGK3g1VSr7HyAos3neDtQhy8UoC1BL7fmIwq4+kH3ILfbSIQ5k1RZNsPLBadjv2jGS9HmnY
	9qM9EkZLxdS7JZUHpYcZZdMQqyGYAcDMMaxQncnztUfDnEZPL5DeVCvHHd9MSNjBKwO7xR5hI/OrC
	QgEFzJCjr4wtWXsmGtcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiWrz-00000003zBt-44X6;
	Tue, 29 Dec 2026 13:04:03 +0000
Received: from mail-pj1-x1036.google.com ([2607:f8b0:4864:20::1036])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiWrr-00000003z7s-3H9J
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 13:03:56 +0000
Received: by mail-pj1-x1036.google.com with SMTP id 98e67ed59e1d1-3bba3c1e0ccso2577064a91.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 05:03:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1798549435; x=1799154235; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ap7sv7ELWJC5CESmBpdPhGLHRWMooda8O6LARISFzmg=;
        b=qjAoJZ6arb8y/ZWuVZtTO9CBkObWcapJEjJM9PIA9dLUOY6O20laLabfQ0kazC1L8/
         n3pkvf/el5oJMgXqioTlUMCBWjw8xo3C+XvziOIdILOvIQULCGP3lDIH16shUv4SRaOh
         ZDA8eItcVCYd0BuqRTbrgcBoTVf638ovfX4S7sOO2XjZGQYoiYMBDUdp4OKkj0OyVXIU
         OTtclkKYEGuxdY3R7CgZexZD6u5/AGg2Yb3P/llklAggngmNfO+Cl2vMAwEuFzUMa0fb
         cwOCUAh915jmTtgVfRRF6TUPfRW0zlHjjXhvVIABM5rSq8Jf4X4Y+MfNvM+RfMsL7Aqk
         o4sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798549435; x=1799154235;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ap7sv7ELWJC5CESmBpdPhGLHRWMooda8O6LARISFzmg=;
        b=Zzw1eJI1d73QGiZHS2NU+aYBoB6Xc272OSWxZ+qX/HW8+RWVGrP81NsBecQ83E3l5O
         1OvsTpnQTVcjcnh2FHOXWhRlk9hl8xRRGxmtaFMm/WyDwvimMzQu2E7yiXs3MxrTCdav
         HUFOo6Zn/8z2o/mN5h2jHrd9a2v6eRzSxKuYJvlMnR+BjbwNdXdQjAsnMAa/IdSwbRk6
         KGd41usodC3ICwSKEBcNPYfYf7PNAr70ub75uIznfmaNVfF5CM8hPeQsy3LNkMCBQMYK
         rv9qtsfRVPEtK2ehFE/D0xzxuA2JVx/WWcwnz3Y1Z1QghIkUKUfBuOfTa3Lpuh/Szvyi
         1/ug==
X-Forwarded-Encrypted: i=1; AL+hErFPWFp/GqkHMp4ZYBS4MBiO8GmHF/sG5i0kMy3Mr1uyc4S+RMCrobPFNwoOxjO1TJiXSHkCeDx4sKA9d+14GJui@lists.infradead.org
X-Gm-Message-State: AB4q+uGCnC9DrkXZ/WlpNZN61oG5eesdjoBD4JQksu+tJpP0/wVzmiDV
	mm079Z6whZQhc0vpCgswbMixQWAA0J3bLgK6Q2Wy6a0zTaua7S9fn9//8ujknJeldRw=
X-Gm-Gg: AZFdTZdcqHc50NcTdi+X+6nC6tiBiOSwQy/5ZduquJMHv0kAklFQlhneAGwDdAGSiNL
	GExmmgBw3L9mbly5nm1KKkzrZDTjkmq+fycSNWeFrDaf+VAAuaquu99DTKc0JPVFRwBV0B2kM8D
	/A/S/uS7cc7VWrYgsB743rRBV1UlZktxiyHkZdw9oVSYlgGngtvdB7KuRXVqFDFSb+M5XdA2t4Q
	UdJ9VikzEsACRRRxdkuh4LfzonhFsQKEVJoeAKX8tigk216UEm95sLeR+b5X3AurAa7rpBfaPCZ
	5Zxd4Zzu+hPSgWzcWYJbgcZn/hbIp3gWwTmy7uIxScrZnDn2TOiV6kejHJ67Gb1bxZN7SOLHWsg
	vChjbjLc2J0RTFcOGnhlmFM5Gt9IT0KqJg7KPUKF7hZ52OzBqz2jbgFz+j4arMQVulaAx7Ir+BB
	HAkep+3CHrEFJTt0PIhX3tPphtLDHzFhsRMoqnrJA75svPLo3k5UsBi2DxV22qiU28jBaEmQN7w
	bQnD6BJFpr5k8hqExv6XcJ3WJmCdpq9ZmzpTulOOHroQs028hbE4gYCgW6h7huowxKRoh1Dgd3f
	1OhPjYloZ720FiS3+1bX/A/6xbMUl0jXR0VcDU9gr4wsqeGDjU7iyIXW1kZYUwEVq0OvduiTPqb
	28mXvLtPzAU4Casg9ZCryfe8Hfg==
X-Received: by 2002:a17:90b:3ec7:b0:3bc:188f:d875 with SMTP id 98e67ed59e1d1-3bc188fdbdfmr12647087a91.66.1798549434946;
        Tue, 29 Dec 2026 05:03:54 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm26176353a91.15.2026.12.29.05.03.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:03:54 -0800 (PST)
From: Andrew Gaylard <ag@ffroot.co.za>
To: Qin Jian <qinjian@cqplus1.com>,
	Qin Jian <qinjian@sunmedia.com.cn>,
	soc@kernel.org
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	Andrew Gaylard <ag@ffroot.co.za>
Subject: [PATCH v7 4/6] ARM: sunplus: enable SMP via PSCI on SP7021
Date: Tue, 29 Dec 2026 15:03:09 +0200
Message-ID: <20261229130311.189856-5-ag@ffroot.co.za>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229130311.189856-1-ag@ffroot.co.za>
References: <20261229130311.189856-1-ag@ffroot.co.za>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_050355_827635_A3A8CD9E 
X-CRM114-Status: GOOD (  10.71  )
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

The SP7021 firmware implements PSCI 0.2 via SMC. Add the psci node
and enable-method = "psci" on each CPU node to allow the kernel to
bring up all four Cortex-A7 cores.

Verified by boot log: "psci: SMC Calling Convention v1.0" and
"smp: Brought up 1 node, 4 CPUs".

Acked-by: Qin Jian <qinjian@cqplus1.com>
Signed-off-by: Andrew Gaylard <ag@ffroot.co.za>
---
 arch/arm/boot/dts/sunplus/sunplus-sp7021-achip.dtsi | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/arch/arm/boot/dts/sunplus/sunplus-sp7021-achip.dtsi b/arch/arm/boot/dts/sunplus/sunplus-sp7021-achip.dtsi
index 493d32357e4e..b73cfde7ace4 100644
--- a/arch/arm/boot/dts/sunplus/sunplus-sp7021-achip.dtsi
+++ b/arch/arm/boot/dts/sunplus/sunplus-sp7021-achip.dtsi
@@ -24,27 +24,36 @@ cpu0: cpu@0 {
 			device_type = "cpu";
 			reg = <0>;
 			clock-frequency = <931000000>;
+			enable-method = "psci";
 		};
 		cpu1: cpu@1 {
 			compatible = "arm,cortex-a7";
 			device_type = "cpu";
 			reg = <1>;
 			clock-frequency = <931000000>;
+			enable-method = "psci";
 		};
 		cpu2: cpu@2 {
 			compatible = "arm,cortex-a7";
 			device_type = "cpu";
 			reg = <2>;
 			clock-frequency = <931000000>;
+			enable-method = "psci";
 		};
 		cpu3: cpu@3 {
 			compatible = "arm,cortex-a7";
 			device_type = "cpu";
 			reg = <3>;
 			clock-frequency = <931000000>;
+			enable-method = "psci";
 		};
 	};
 
+	psci {
+		compatible = "arm,psci-0.2";
+		method = "smc";
+	};
+
 	gic: interrupt-controller@9f101000 {
 		compatible = "arm,cortex-a7-gic";
 		interrupt-controller;
-- 
2.53.0


