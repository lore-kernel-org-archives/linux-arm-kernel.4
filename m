Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F869606A333
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 14:08:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OKlvV/jo;
	dkim=temperror header.d=mobileye.com header.i=@mobileye.com header.a=rsa-sha256 header.s=MoEyIP header.b=mGrD9tnP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RQ2zwB+aj+uH7bhc73spA6Pa3mS8UjJOX06BJwtDsbk=; b=OKlvV/joacM8oo
	l2JeVDiQhzxW+y8CK8f79M60R/Wh7J7ZK59dEFcPi03vEeUbu1AeS/Wgw+y7Uc9SQVjtA8E4g4dNA
	r22ZWR4PD5BUQtu9CnyQM09YmvIyIkFm4tECAqpYlnoImeJUERJCnHuepQ3IYHK95VWJ6tdu8aBQY
	R6PsTVRiz+iXLcRwcuHR/+8ji2FcNyqg8hw8Sew0HxW6TTuC8FsjTZZSQ2gXfJJtTkcotBhDjbuQe
	cmLVAGNoPgiCByodC4jv8MW7u13J9gqyWZB2Ezc8UpHTtgjvhZU1t4Oqmi/yWWii6K2UzMyoQi+Ju
	akhyGUIT2MmxcMtmljrw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0rW-00000004Xtx-2R7J;
	Mon, 30 Nov 2026 12:52:06 +0000
Received: from esa1.hc555-34.eu.iphmx.com ([23.90.104.144])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0r5-00000004Xm1-2vnz
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 12:51:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=mobileye.com; i=@mobileye.com; q=dns/txt; s=MoEyIP;
  t=1796043099; x=1827579099;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=YuUpOaIPqPoyHCsBvad2OpSgMWMdnfx6SiWMy34hEgA=;
  b=mGrD9tnPAUV+ehjwix0HMzpQNf/ncHmQ/WtBRzfv8rOvI0qgygxijhF0
   Jjr7He84gQ8oyoSmP7a8x+V2DYAmMda5ez9TjLhyVXtxIlBgeSOzxpVl+
   E4/IK6/NF0O3R0GOjEws0UrGbl9avV6Mcsev4JP9iWmYhr043Jgvb49RC
   g4JGtYBjEFVHr+bJs/uh8U4MX2pyA36GsnXUQwZtc2rZ7XuM1xxJPQ5Ea
   wvbKMjMyQ5o38PU3cAg3uPnm9HPXTD7Q1GWFzAiZSu2ch6pzrjVxqbJ9g
   rzGCT3akZg47JmafgvD+vGNIlhw/piBfFAWfRerge4b4utLtkHwVNKD5/
   w==;
X-CSE-ConnectionGUID: hR02asKpRZ2TGZKAoywGFw==
X-CSE-MsgGUID: u3dim0O6RSiTArvIoVigPw==
X-Amp-Result: SKIPPED(no attachment in message)
X-Amp-File-Uploaded: False
Received: from unknown (HELO ces02_data.me-corp.lan) ([146.255.191.134])
  by esa1.hc555-34.eu.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 14:51:38 +0200
X-CSE-ConnectionGUID: 7OJiireUShSOD/i6sUPZ7Q==
X-CSE-MsgGUID: KwdGbyMQT2eAYPQfyGbxXQ==
Received: from unknown (HELO epgd071.me-corp.lan) ([10.154.54.2])
  by ces02_data.me-corp.lan with SMTP; 30 Nov 2026 15:00:06 +0200
Received: by epgd071.me-corp.lan (sSMTP sendmail emulation); Mon, 30 Nov 2026 14:51:36 +0200
From: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
Date: Mon, 30 Nov 2026 14:51:13 +0200
Subject: [PATCH 5/6] mips: dts: eyeq6h: Add FlexNoC interconnects
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-flexnoc-pmu-v1-5-76c1ecf6f188@mobileye.com>
References: <20261130-flexnoc-pmu-v1-0-76c1ecf6f188@mobileye.com>
In-Reply-To: <20261130-flexnoc-pmu-v1-0-76c1ecf6f188@mobileye.com>
To: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
 Gregory CLEMENT <gregory.clement@bootlin.com>, 
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-mips@vger.kernel.org, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_045140_099078_58095D53 
X-CRM114-Status: GOOD (  12.86  )
X-Spam-Score: -4.0 (----)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add FlexNoC interconnect nodes for the Mobileye EyeQ6H SoC so the perf
PMU driver can discover packet probes. Set "label" on each node to give
its PMUs predictable names (such as flexnoc_ccti_0 and
flexnoc_interleaver_0)

Signed-off-by: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
---
 arch/mips/boot/dts/mobileye/eyeq6h.dtsi | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/mips/boot/dts/mobileye/eyeq6h.dtsi b/arch/mips/boot/dts/mobileye/eyeq6h.dtsi
index 5ae939d25ea8..fe01612e4f9d 100644
--- a/arch/mips/boot/dts/mobileye/eyeq6h.dtsi
+++ b/arch/mips/boot/dts/mobileye/eyeq6h.dtsi
@@ -48,6 +48,12 @@ soc: soc {
 		#size-cells = <2>;
 		ranges;
 
+		noc_ncore_ccti: interconnect@d1d00000 {
+			compatible = "mobileye,eyeq6h-flexnoc", "arteris,flexnoc";
+			reg = <0 0xd1d00000 0 0x1000>;
+			label = "flexnoc_ccti";
+		};
+
 		olb_acc: system-controller@d2003000 {
 			compatible = "mobileye,eyeq6h-acc-olb", "syscon";
 			reg = <0x0 0xd2003000 0x0 0x1000>;
@@ -57,6 +63,12 @@ olb_acc: system-controller@d2003000 {
 			clock-names = "ref";
 		};
 
+		noc_interleaver: interconnect@d2010000 {
+			compatible = "mobileye,eyeq6h-flexnoc", "arteris,flexnoc";
+			reg = <0 0xd2010000 0 0x1000>;
+			label = "flexnoc_interleaver";
+		};
+
 		olb_central: system-controller@d3100000 {
 			compatible = "mobileye,eyeq6h-central-olb", "syscon";
 			reg = <0x0 0xd3100000 0x0 0x1000>;

-- 
2.43.0


