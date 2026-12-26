Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9FE5606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 08:47:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=s75yYr20;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jhQTvj9J
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FjWXZ6nsc+ePzkjcss8H17/3m4FJGNe3P1q+HV3GEi8=; b=s75yYr20+xVDgr
	O8Dzr0tf+OydYutmkCtHB/S1zXNmNjHqLXaK1ZZfahQyf/g1vfzB8Oy7/XIDaItz8qrNj4J2/QrFj
	GWjqUCIlz6Al3UpB7yTodKtByULsbveRIjO6yBH0ek+dWNP1mRxf73lwKPnvSqpBSUmjJwsW7FmRd
	ZBEHYe+3A6/cxPCDVCpxlDUSv7tvelkxxOsBGPYmKCIaaZ96YACnU0zqVdrgjVWGEh9/GoCxc/1zg
	mM5lAnfYZNt3RYFEon/h1AoGnhiJxo4B1h9AH5Ap/Ne5G0F1A9hj5pTHCI3y609ex3yfqYH+34bZb
	9k7oZsSkt2vnjVZR22Kg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhNQj-0000000HEU9-3QWy;
	Sat, 26 Dec 2026 08:47:09 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhNQP-0000000HENB-0fIQ
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 08:46:51 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4f10ba7c9beso2939774f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 00:46:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798274807; x=1798879607; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FjWXZ6nsc+ePzkjcss8H17/3m4FJGNe3P1q+HV3GEi8=;
        b=jhQTvj9Jm9mNdnFOnWwJVmLAmFyqWEHP93ggc0NKtUuDQHElCZT7KWDPAMC+7ZRNmB
         DkQYQIxtj8QLbcpDvUubqT1j7E2atCgBhjg7QuSS5atXkrvxm/Zy2PaRDNY3gHI0IkMS
         QVfeNxTTbk73vDOaD8hBmkIYo9v5vk/R8kJUco8C16lAseLb21HJvKUfrAnsebBXt+ox
         lTZFW7m2UlRaPe/iZb6nvfSGFxxfS4bIQdZ98N0uwjc1kndvM4ks7ufS2e6OsZ/ADalG
         uIAcsGeK5a1GWt8MlTqAGX7NfbU2hizPHtQH7ZpJiwSCnrlOJmcWgP/uPB2SnCoYi1Ry
         sFyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798274807; x=1798879607;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FjWXZ6nsc+ePzkjcss8H17/3m4FJGNe3P1q+HV3GEi8=;
        b=qXSnYVzICoYzqVpQuZGmzO0geEoL/UZCTN+jGR8UzG+pBk3wz53uS80YQAxM1luNFU
         QNBuH+MoOnHgaVKpMGMVJxKxmDF5UnmlZj1aW1gI2XO4X+3dmUF0JrE3eWO3zjGEKALP
         TZyjN7ockITDU/VMqHXw4jiIIMzwy9KdsuaW7eyA7m2sVKY8a62NYo0v5Z25PPpZoYhd
         sYpC8nkooDEclyU2W1fnASxLUt3R4djxyXMojNtGcQWAw6aPF9HDEU8xoR/6cfuYc/G3
         RRs06WE7Cz0dDyHGmrzj9JpslNG+AmAnizGrg1LLS7qwa5VrJ89nW+PwtL1qV14D1yrT
         YmXw==
X-Forwarded-Encrypted: i=1; AL+hErH5Disq0u9lh7g/Nuj6hxryfkJSN+10YQ3RNMgmL3MmgRQ1kVD4x9QemL/5AOLj3z8yL2I/yPHLyg00NQsOJFSd@lists.infradead.org
X-Gm-Message-State: AB4q+uHF2OzE3ktqgNqHFGimXMGV7tbvYsaFXifJo0W1q0AkPRIDHdSW
	K0xJpMSHTc8VxvkswcYR3Qe9zW8gNRyzFiV+5RQEzbfQqoKb4Fh/uJHX
X-Gm-Gg: AZFdTZfqeLA/rl9lGrKCaduBfFfbTuSxw2b7NA2uN/keTGBSc7O3p0dZ6636oA64eZC
	iqCVakuwz7yZ+LymHGT3o6tAV41XwHcj6IV32RxBM113pQwBYTagDg6xzcDN9Rgb40N560LgwkP
	ON43A18Aa7lr+h5YWE6cA+zTb8SpbdLqNS65y1Yayw/9q4Qxlwvy+PRGn5cB5MgucM51aSws0tA
	pNlA1/S9ApvLqvZdrWOT2H1f0AKFge/eRIvvMhN/dK/8egphHM7xxJqOGRkdH/pC8NoBjMIgT/V
	/aI4QRKRfkLlH7UlmCq9gVGS8B4vGjU2e1aZchWnOsEOUWT2ExCsBiOIfyTx6Vr6h5Vmqjh/0uT
	XfmpIQ25tIH8rtxFDIrDUFfU9+SEyiKbbtNdcOmQFxIMSPNQE/wICPh2vfKNynkIVTmlGUpRKoM
	HIXwqGY19XNo8Ya8FwzrmbqH3+E+jInA3hLCbBcK+7wsu10Mc40WJYtkyWf4NmKA+aARoCP9FYN
	Iu+p9MxANVxoqcOIrPcAhbXwr2VQBQ92++E2kaK1EOZB0hujP6VuufuXXbUYLkzTxKSXoTR50pJ
	WL0ipDXJhQd5bb58HUSqF1nx1B4gQesxcetW8prI8KAVVBcgL36R+3pFm+MIKyj3cnUUo7F5
X-Received: by 2002:a05:6000:4308:b0:4f0:29a4:e36f with SMTP id ffacd0b85a97d-4f029a4e3e4mr24853879f8f.1.1798274807152;
        Sat, 26 Dec 2026 00:46:47 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm43877926f8f.58.2026.12.26.00.46.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:46:46 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Michal Piekos <michal.piekos@mmpsystems.pl>,
	Alex Studer <alex@studer.dev>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v3 2/2] ARM: dts: allwinner: t113s: Add CPU OPP table
Date: Sat, 26 Dec 2026 09:46:39 +0100
Message-ID: <20261226084639.784618-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226084639.784618-1-angelo.compagnucci@gmail.com>
References: <20261226084639.784618-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_004649_940034_BE5FD3B5 
X-CRM114-Status: GOOD (  13.34  )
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

The T113-S3 dtsi has CPU cooling maps but no OPP table. So cpufreq
does not run, and the thermal zone has nothing to throttle.

Add an OPP table from 480 MHz to 1104 MHz.

The table stops at 1104 MHz:

- The datasheet gives no maximum CPU frequency.
- U-Boot already runs the CPU at 1008 MHz on all T113 boards.
- 1104 MHz is the highest frequency tested: 1 hour of load on
  both cores at a fixed 0.9 V, with no errors.
- 1200 MHz is not stable at 0.9 V: the same test gives data
  errors.

VDD-CORE also supplies the rest of the SoC. The datasheet gives
0.85 V to 0.99 V for it, 0.95 V typical. The T113-S3 boards in mainline
use a fixed 0.88 V regulator. So each OPP asks for the typical 0.95 V,
but accepts the whole datasheet range.

Only the 1104 MHz OPP needs at least 0.9 V, the lowest voltage tested
at that frequency. The boards at 0.88 V stop at 1008 MHz.

Tested on a T113-S3 board only.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 arch/arm/boot/dts/allwinner/sun8i-t113s.dtsi | 37 ++++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/arch/arm/boot/dts/allwinner/sun8i-t113s.dtsi b/arch/arm/boot/dts/allwinner/sun8i-t113s.dtsi
index 3ca0897353bec..766c1b4557dd9 100644
--- a/arch/arm/boot/dts/allwinner/sun8i-t113s.dtsi
+++ b/arch/arm/boot/dts/allwinner/sun8i-t113s.dtsi
@@ -21,6 +21,7 @@ cpu0: cpu@0 {
 			reg = <0>;
 			clocks = <&ccu CLK_CPUX>;
 			clock-names = "cpu";
+			operating-points-v2 = <&cpu_opp_table>;
 			#cooling-cells = <2>;
 		};
 
@@ -30,10 +31,46 @@ cpu1: cpu@1 {
 			reg = <1>;
 			clocks = <&ccu CLK_CPUX>;
 			clock-names = "cpu";
+			operating-points-v2 = <&cpu_opp_table>;
 			#cooling-cells = <2>;
 		};
 	};
 
+	cpu_opp_table: opp-table-cpu {
+		compatible = "operating-points-v2";
+		opp-shared;
+
+		opp-480000000 {
+			opp-hz = /bits/ 64 <480000000>;
+			opp-microvolt = <950000 850000 990000>;
+			clock-latency-ns = <244144>; /* 8 32k periods */
+		};
+
+		opp-720000000 {
+			opp-hz = /bits/ 64 <720000000>;
+			opp-microvolt = <950000 850000 990000>;
+			clock-latency-ns = <244144>; /* 8 32k periods */
+		};
+
+		opp-912000000 {
+			opp-hz = /bits/ 64 <912000000>;
+			opp-microvolt = <950000 850000 990000>;
+			clock-latency-ns = <244144>; /* 8 32k periods */
+		};
+
+		opp-1008000000 {
+			opp-hz = /bits/ 64 <1008000000>;
+			opp-microvolt = <950000 850000 990000>;
+			clock-latency-ns = <244144>; /* 8 32k periods */
+		};
+
+		opp-1104000000 {
+			opp-hz = /bits/ 64 <1104000000>;
+			opp-microvolt = <950000 900000 990000>;
+			clock-latency-ns = <244144>; /* 8 32k periods */
+		};
+	};
+
 	gic: interrupt-controller@1c81000 {
 		compatible = "arm,gic-400";
 		reg = <0x03021000 0x1000>,
-- 
2.53.0


