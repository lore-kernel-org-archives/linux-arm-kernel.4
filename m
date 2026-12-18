Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47EBF606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 19:49:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1CEytOZP;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zqdmqaR+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=swwTy2S9zexZNVfNqQpLJIi8e08WXcGvD0JSNLQjeRE=; b=1CEytOZPdLZ+MF+YOoKBNYNT8n
	bX70mWw2Hb+CF1Chqr9Y5jElh7u/0/kPNx9xXAsP/J36Zs+v5wly2Asp4hsyPoILFMA4YNocolxOO
	RMp9UNXEyqyL48h0oM2OCFXLa9ZgwKj31OwCQUVH9auPUNtSwr6zp2pelTk6lMZcrZIo+dRRJjRJF
	9xCGfh2U/ApPnaUKev0nVUzNUgmU573YddXPdTELKzIAnCLWQukyTTg++jy+qUV4bcfhUB77Gw0nt
	f6a4g6A6zG6Egz6JLRCVsuu3mg7mu/DsIe4Zj2aWC0ap+ZzrIj2DDsp0G9cWyYWq6rpPi+b1nfbb3
	4AK4L4rA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedxK-00000003Ze5-3VTI;
	Fri, 18 Dec 2026 19:49:30 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedxI-00000003Zdb-3Qhf
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 19:49:29 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so9889045e9.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 11:49:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797623366; x=1798228166; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=swwTy2S9zexZNVfNqQpLJIi8e08WXcGvD0JSNLQjeRE=;
        b=zqdmqaR+6myspmHEXilahziRFNTVrr2wagkwgk1t5WAPZlIs1n91kSPsRW8GzEVt/i
         1KUYZsLqNiwj4alQ/S6lZPpmkQqx9zPxhK0oWCQeYgZZuQexwhZD7CktVXzSFl0Loai8
         FJS7yAFq+UMmUAvThB8uJRWJvZAIRWWNlRzUBM6t9nPfAB6mKyOEgygnkp+qxNpZY1o1
         IKP3hOwmWh8Gld+BVozw3heN+YCfy8MSaRZzWfgseHFo7pGcbHjfcHHHD9d7aKpjPVbl
         sB604m1vyiN1GRJG2ZzTiYqJeMqQ4LfJVEGZtSX0siY1b9+Zkj+LpKbf9sccYd1bLioc
         w6Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797623366; x=1798228166;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=swwTy2S9zexZNVfNqQpLJIi8e08WXcGvD0JSNLQjeRE=;
        b=uyL9hTukbh383tqOAlmyMz7mZqXziOaan25c8ZzgNhKFzhDHKGhcOCcMqUDM9aKV5I
         fErlA0YP3na0/OeaVb9o8PHuAsQTNN6q7OlzcVS3viVzrl1BYPgbOLm4T0Fux+Zpjf2v
         08yGn3ArjYKRYOkMwv0v+uqvt/KqkfUU3l5Y6MPnaHUyAceXh26aw9097TC/lO3XTPIS
         oXg5e3SYplMIpXMoVS9ztb5Oruv0HQaH7R2TjLzHQY3zCOVFz6esvTi+nFPF9Lo/UWYr
         eNsR9nOK+ePRI3isnhNb3gDaXmPhhNYqcxoFwDJL2lL5TJxc0U7ZYu5sU3t/6LXZxKSE
         AEew==
X-Forwarded-Encrypted: i=1; AL+hErHrRt3w8Wh9+oSKCtLMWXIX2GVXGZtLlrUd6ND+0KPCK1bJJryWeToXwhCepguaHW7Op5dBAQM0quxlIX/fznDA@lists.infradead.org
X-Gm-Message-State: AB4q+uENSVkl1EfAxYXQPn42o+Nh1K1tZMqtkO/QkXDVO0u4xjbDBzJ/
	8kh+o5MekDWUcnBTIEOCzBCHzlI0BRA1k3UiLgkfKCG3on06gP+UGK2Q
X-Gm-Gg: AZFdTZdKRaBSRCicSWIiTgDJ/b5hNYUDug40BwZ8aP3Depgm3R7O7xR93R0eqjAfuw/
	B0Al1EPMbAONaIiX0P/ozyFyn2WFel+FG9hOubN0h+BJ60At0+M7I5n9cldpAQbJbXHgrMhv79v
	hSa7KICANAxauZ2YNV7wwzYW6n+UiBuqUdr4ZKtpNZap5QYzdAjUh2Lw9jLcu9OpbaftojX013V
	QGZ6mCGFDIEtNs9AjUw1UNYGt0IHIIw/+lOxQeaXp6a9FXYKWhqmntdoqRZ4faOzkRSUXJNfXou
	WBBPTzuXghp6AG/mdJkTKJa69NFfsxi5R/GQhNzgAPj3tPJCGUdW5ZD2bQFQP7LQFIEN4bQNU3t
	1Qvpx6sLq9l86g/Et2JZJsOJ0/Zxklwg3es6s3mBcseDrkIzBIaA15fD8epzFmnSNHOdsMw911/
	Qy27H+IPiDkeL7WHVb/bPa5dkMDpSiymcfphfwACnB5tDZyWt10tM/z3Eu/wu/ZjfdwO0R9rrM7
	dD+NRnDnsAgOIwh7KlON9CgPjW0GQ8fcgD2uGgLKOQFcxLappQ1+zbTVEPITWjpzwvXN25QWv4g
	B8ISN6qea+ACwydK6IDUdu9D9f52LyCTrZW0XD/xIqIXFIhYcMzbFQVWNxHTwkMndV/0RN5L
X-Received: by 2002:a05:600c:45c3:b0:4bb:9457:3c93 with SMTP id 5b1f17b1804b1-4bdaddcd571mr21678215e9.2.1797623366312;
        Fri, 18 Dec 2026 11:49:26 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdadf61d5esm17418485e9.0.2026.12.18.11.49.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:49:25 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Lukas Schmid <lukas.schmid@netcube.li>,
	Michal Piekos <michal.piekos@mmpsystems.pl>,
	Alex Studer <alex@studer.dev>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH] ARM: dts: allwinner: t113s: Add CPU OPP table
Date: Fri, 18 Dec 2026 20:49:23 +0100
Message-ID: <20261218194924.2943690-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_114928_891109_FBCFE1FF 
X-CRM114-Status: GOOD (  12.61  )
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
0.85 V to 0.99 V for it, 0.95 V typical. Boards in mainline use a
fixed 0.88 V or 0.9 V regulator. So each OPP asks for the typical
0.95 V, but accepts the whole datasheet range. Only the 1104 MHz OPP
needs at least 0.9 V, the lowest voltage tested at that frequency.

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


