Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1449606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 13:52:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VnRulqTh;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=o8UJj0S2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ap7sv7ELWJC5CESmBpdPhGLHRWMooda8O6LARISFzmg=; b=VnRulqThzZTzFA
	dlyYhj58GX3ka+Ir4/Cot00sAE+p6aFm13wTJeNRVvyUu6nxNW37mPP2G1d+h7WY+ZXlRc5mRlbdD
	kE7OwfKLwAeIjYnUj0o3aie3tU8KeKdUDQaJREZcZw6yqGBKD18myjEa6kivi0caPw+u2hCiX51t2
	nJK8k2vAqGpfokr/zj3xXV2IixXyPI3hQcgaJFfVDIC1TU38wXF1AiHj0IaUtPSt2hTTz66yGjHPk
	Wm2esRP5Cea/8lWyHr92jr7gSmeXaJo9u5Gsf+J2Ud0NBcjoH1I5whQkWSz6tvpPbUcvG9pg05rUq
	+CmelgNiNni3U7RMTxpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiXcY-000000042Px-2SgY;
	Tue, 29 Dec 2026 13:52:10 +0000
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiXcG-000000042FI-0muM
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 13:51:56 +0000
Received: by mail-dy1-x132f.google.com with SMTP id 5a478bee46e88-38a3a7cb097so11745085eec.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 05:51:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1798552311; x=1799157111; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ap7sv7ELWJC5CESmBpdPhGLHRWMooda8O6LARISFzmg=;
        b=o8UJj0S28pYel+/FEj3DHygd1UZbWdvNXHq/UYX0vo2fXoKtsvquA4mIAiyyMSUkLa
         4pwAxWoDPeyOpzKBaEw00N35z5fe7OU8eIFyjh04ToYuIdQOVZ7SoiMfVaiotipnULrY
         LllG1NedJKli+iE0AS1TXy2DZMYq1cuMyIdwK7Kxf5neJRMFF9mDS4aNN/2vAxdo9YuH
         bKRxd1fdngVm4wIuEXTuSvsva4l4Pfof0MgkpJgPQpneynViHaJ5K98dmgVCk2iIreyF
         VrmgR+MR/UkmqbvRhxL0V5t/FZPPsDX9RVaIDI59joVZLi135DbItIfxLbk1BsFOMfsW
         EyXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798552311; x=1799157111;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ap7sv7ELWJC5CESmBpdPhGLHRWMooda8O6LARISFzmg=;
        b=POg3iOLJXpdHEVGP38KKBnHKQN7ruCsIQsVU6k8Wo15qUO3Z7ri9FqCAcQ3cy+3JT1
         UCnKcFFqlh+9GGy8JsNQBxzjA+UFOL1yAvpUi1mF6nn4y2SgvyqX1+ZX0oI2UJVjHx3i
         +C+RK0phnFLSn3iv+zPy39sH+qaHnwy5ZQ2rLqfZTJ4vv3lupSJfPkp8+pli0UaQjd9J
         +C0BvwVrULJRfF8kwwyGMu6JHOEVdSZyW2oa/P9w6wCtP6pumMcvbI3JOvUC1McMlzA1
         AalNZKdoTktqS/bPwLGyeZGXw6K8MOFRJDhnAMxnbOhNCPERyEduazwcmXjW9mFYnB+c
         FJlw==
X-Forwarded-Encrypted: i=1; AL+hErEao21CK5MhnVK8fbGpOktJffK12DY1uWJdBbORMPXe37zzOny1EPwVmtn7M+VNCSqF0ijMhNdR8GufaCEzmymC@lists.infradead.org
X-Gm-Message-State: AB4q+uH+05IEbXHu5hK8zxZwD2J7OFD0jqv9FhNXp07anDoRtDIX27dL
	/u0QqTsi1xN3+fGw0HdqZ0/FzzyUbtvFHNOaUyezQks3mL0kDt8qoGHbCSADz86bvg8=
X-Gm-Gg: AZFdTZf1EjUZ8nW7FJjNzuaMYOG0E3AD6cnN85AS9cXUPaB9KTnEXCPyAMEKAcllwNC
	Oj91Vm/0HTO4vH6/DRwrrjd+7jzsgE7HaNSabRu1Vlw3lyE940i+aoEmL5HzGNUiLdT3cqWcWAX
	YKpl5VqxKp69OdpCJ59vMiWrikuyENWoRBXGvmryZ3/r710nCq7DZvAtQrV0f8kwpdLNu1XUMwc
	8qE3bJStkwgh59HIBaq9p6y6O6Z5+mjd9UuAg0U/WTPzluARah/crk/RRlPEvrY+t7mywihXUmY
	6mghQFEs1rmrMzyE7jCLbCzmePRx/dJ5kxkQLPo5gHy4c0efTAfiMxjW7MI8rHSGwzBj0lJYgIF
	KWzO7UEHVAoBQuIkGvrVaUDmaRWCL0KTX/2EaSPoGhFeMIDvP1zTG/Wxx030HLdm3n+FfkSpQYH
	o2kcY1cKqkvCjaXEr0PflKP7AdqccNoIUjwzyD8swhwyznbIZexJXNeI/fhzM8iBSDmEOQnmG/A
	AKXq03VOzudnzLXnxkxTZW8z+IKKR6W3SXjVtnlwmzjeIVKHKwd6yywI+uBDkV6cGmxuGj8OTHW
	XEi8DQy4dsVJdFIRhlnuKJFx3cFdyyX/Q1OgLloBCBBTWesNz6DsyiqpBYGxXlJp9SFR+oCUdW/
	zwZMTeALTjO4mLp+InYZrkW8g+Q==
X-Received: by 2002:a05:7300:80d5:b0:376:19bd:2af9 with SMTP id 5a478bee46e88-38b2787ba68mr35060827eec.5.1798552311237;
        Tue, 29 Dec 2026 05:51:51 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm63428700eec.28.2026.12.29.05.51.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:51:50 -0800 (PST)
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
Subject: [PATCH v8 4/6] ARM: sunplus: enable SMP via PSCI on SP7021
Date: Tue, 29 Dec 2026 15:51:05 +0200
Message-ID: <20261229135107.209293-5-ag@ffroot.co.za>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229135107.209293-1-ag@ffroot.co.za>
References: <20261229135107.209293-1-ag@ffroot.co.za>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_055152_226631_DCAA722D 
X-CRM114-Status: GOOD (  11.00  )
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


