Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2077A606A33F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 08:59:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WZ6kEalA;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Rg+h5FaL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ap7sv7ELWJC5CESmBpdPhGLHRWMooda8O6LARISFzmg=; b=WZ6kEalAn5Q4/3
	45GKYc1rcWCBU40GyYGhz8EtHiFu/PtKa5inGolpyMjXMBBI61VAAGZVFbUXgHba+47rP9HVdzLml
	NmQGvfL7UyJDXyDsjpJMDwMPFEahq3tknxy09/8xzAkmkK29wve9cDE+V+jPKNd7amkTt2EYDvn1m
	peHzd0JfqZA44S/6yDQN/In5Y+mwJiUjoaJ8gUN7K0jXtenRCdkex7h0a/iFKWp9OwpVOe6hEiW2N
	BL/b6h1wjs/V5BBNeD41f2YvIWkdRwmmjBLCndkYNwiM6A6e9iI1wTjAjYa6HzraFKIF6lcban26J
	8QncT04P9SWuMQOW+DwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUZA-000000051Re-0YHQ;
	Mon, 07 Dec 2026 08:59:24 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUZ6-000000051OJ-3HQi
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 08:59:21 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4a358881793so1731517f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 00:59:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1796633959; x=1797238759; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ap7sv7ELWJC5CESmBpdPhGLHRWMooda8O6LARISFzmg=;
        b=Rg+h5FaL0VI+q4fEBDPDq/hEhKui4hotlVMP3Pi8MvmV5nvKojO9Mh6slZmBcGAaHr
         HZg0aEPpn5/Rl8SyAd96jQ3rLb7uDwKnxe50nagbJ1tOJmu1UI80NmGal69lBHDYFizv
         FVIlerCLcdN2qeiI+ScLnBAa6g1j1hu0NGyqxpv0gomJscKZlGSeloM3vk+feb/8p6Kr
         3mxWo71Qb4M9t1sJoMJtNiGYQAywS7k/Z2dcFrQnVTLGSUfIpxeDWCIhCEBq90AEt+Fj
         Ysi1smU+Ogzbhmu3aSOr4u5GcpPnesNJa0K8KL7ISSnpIdGhY6V1mjeUoWSMu9U8kP/Z
         IchQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633959; x=1797238759;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ap7sv7ELWJC5CESmBpdPhGLHRWMooda8O6LARISFzmg=;
        b=SRGS25FB9kjf+Jxu1nsel/F4RzhFbG5i68Lv+WYIzxwloLuKh2TL5IV7Dl3GBEOQnB
         LiaRTH5YyfqlpFb1TjxQrmosq5d9hAn8kvIyUp/z48hZ9v0HFLGQN+apK9TGFbXhM8nB
         mEbYtKDlpnjE72dzWxdYZGene+Mknl/ZpfuvBTLjWgAVeEtR0JepgUwsxa4ygF4m0KW/
         728UWEQR5gtrxiQbU7/EY/KyxYDuX2ciks1oKzpIT85WqXgbqcuEdcveipbVkHTnHa3b
         NEgPIuAPMVndA/HUEWqtZu0eexzjsmuU6plbn/lfkmym2tyF/EcStjBS1AIPKHnf/lD+
         Tx/w==
X-Forwarded-Encrypted: i=1; AL+hErHX9VGFYiJHyQr+fTKnAN94pxVQQ70cpMaSZRT0WIJoFV6en5fX8wXT5TEV7zHUMKVwtGRE1fw/vXScJgUhrzIZ@lists.infradead.org
X-Gm-Message-State: AB4q+uFPHe+fb8slvb9FV7pVI+qxW1K+PrSlpIU0NW4zCYhlWqLv932J
	qegee9wReQmZD1kn+Sv4F0XMdENeVzD3i8ebq66ID9oUb7/UEEjsGeXHcKs94DNzpXY=
X-Gm-Gg: AZFdTZfUng6L+GcSoHoYMCUKEEF8ggYNQhglLXDMftsTsLfgxu2D6WBscNElg/I7lDY
	a1zGkJGoMivqHx3wRTesEDFdxzg1uGahP0vD4/0QG/LcgGUPUG7zU2TBjmXEz7jPP85fPkhZTCo
	xDD42k+W4NCaCJQrX/NrtmwF789t5CgV9hm8oXIVI7WUPlou9OwccPP8m1TsYqwPJJQZWBC5BeT
	3zSN9IULMLOweVwAchsZ2ztAvcNkG37a5//Aoq0nUqJJ370YpykUbTsheUOCdcycNx2FPqpvlM2
	6WZaFHpJuH0ntUNwSQSbYE0V/eBIMQ8rXa5PR0J4ji1IzJ6Al6Jsugwh6Rmr1se2x8YwGePR6Bb
	Wqy0Sm80RrK2XOW7TxrAcGTLVDj7rGYReqhUpQNwUvvPzQth2A2oVSCtutJTdGSQDX1zB/8Ukpa
	TjYXyjSwGlNf9rotOKQJ5VhGbatqD6vPtkipM6msZxN+zY2dtuG0v0JbhMFs3tMLBv+YE2OzmJu
	3zv8kwd3mtBA8KXp8Sa9lUqg9W6nhL0vSo7raR710iDnYEoR881Bd6qXUE7FIuX2QJG2WkUMALu
	NQcoD5dDsJq5UeIc8UhOTqZfWarZmFN3QAPDr6x3PuXqZTAnprck/7Eje3zt
X-Received: by 2002:a05:6000:25c6:b0:4ab:f0ca:853e with SMTP id ffacd0b85a97d-4d1e8dbd238mr20046534f8f.10.1796633959061;
        Mon, 07 Dec 2026 00:59:19 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174c08b17sm22505161f8f.54.2026.12.07.00.59.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:59:18 -0800 (PST)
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
Subject: [PATCH v6 4/6] ARM: sunplus: enable SMP via PSCI on SP7021
Date: Mon,  7 Dec 2026 10:58:46 +0200
Message-ID: <20261207085848.397481-5-ag@ffroot.co.za>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207085848.397481-1-ag@ffroot.co.za>
References: <20261207085848.397481-1-ag@ffroot.co.za>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_005920_839206_6F625825 
X-CRM114-Status: GOOD (  10.86  )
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


