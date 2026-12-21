Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10649606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 21:19:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B3JPu+sy;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DjjxODW8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eaO9WJtQwWa+rwWicG5zuECQSAsRAM/zN6SIDv5saRU=; b=B3JPu+sywCq5US
	YYiuyqpTvrMWo9Uk1HnIWPmgNkHEzR4T4s3n65hv5OC3jUMKA4PqqlPyxXlnSD6D9Fjm9Nkd+t6E6
	19X2Ru7owR3oFNPDynAtjFiz4TGUx2ebrv9kxdM0Du6NraW4oE6fHOiaC3wxoaGFUmkjqlKmO//Ie
	bwcXJBNzAtf9D493QpLzoX60LfCZoszAMYkoLIBEAZkpy4WlcqT8O7CNbpaE752W6CtcoQoxRxJ29
	i3GY+On/iWls8T4MuIvoMhBbtbOkEaXdti1KbNmnLaOCTxcY4zSLTwcgqoIqgJu/+OEk4qtN+IfnE
	pqLOFBWZqjAclocIjDPQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfkmu-00000009EAB-14IS;
	Mon, 21 Dec 2026 21:19:20 +0000
Received: from mgamail.intel.com ([192.198.163.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfkmm-00000009E7y-1iHu
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 21:19:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797887952; x=1829423952;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=eaO9WJtQwWa+rwWicG5zuECQSAsRAM/zN6SIDv5saRU=;
  b=DjjxODW8P8oSgrMGU2EeVao8qlVihE/UrRgq6C02GLIkASKPhgtZxUw6
   KkUlhcle+RNnOSimZo3UW1E1ORvNXA6dXtH3QCNocJNeimLBfAb9qUHBD
   fPGxNfxeAVvxl6/jx/lM9G9KXosQNlajzwiJC0XknA8swPkDwWyBC2dQx
   4xpdQrMPnW4BgX36E1/3Hxjqvl2HJauIwdUHKijAVKTdX2TvFdFy50wLa
   LrQ4ixdq3Uq8iypDjitFHt5+YznvjoN9tu01nEol8lA4JLRCOJmb3z8Vc
   DRGTgkanq3bcw2bY9IldbQ/fHkBgqMZNiPPKXd0BWCLMGSOpxs+PixkGk
   w==;
X-CSE-ConnectionGUID: WmqZm54PTL20phlfNelerQ==
X-CSE-MsgGUID: LGAok38CQ72tm+AYQ9RADg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6982446"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6982446"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 13:19:12 -0800
X-CSE-ConnectionGUID: GxEua86LQRuq0+Jyr6Vn/w==
X-CSE-MsgGUID: hPNaWCuXRaypl83O9NvB4w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="20808634"
Received: from gklab-103a-129.igk.intel.com ([10.91.103.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 13:19:10 -0800
From: Dawid Glazik <dawid.glazik@linux.intel.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	maciej.lawniczak@intel.com,
	Dawid Glazik <dawid.glazik@linux.intel.com>
Subject: [PATCH 1/3] ARM: dts: aspeed: jncrp: Add front panel LEDs
Date: Mon, 21 Dec 2026 23:09:26 +0100
Message-ID: <609bd8e1fb9a6d07fa8e20363652ecdd61600598.1797890769.git.dawid.glazik@linux.intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797890769.git.dawid.glazik@linux.intel.com>
References: <cover.1797890769.git.dawid.glazik@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Organization: Intel Technology Poland sp. z o.o. - ul. Slowackiego 173, 80-298 Gdansk - KRS 101882 - NIP 957-07-52-316
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_131912_456286_EF0DDB7A 
X-CRM114-Status: UNSURE (   7.57  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -5.1 (-----)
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Describe the identify and the green and amber status LEDs on the front
panel, driven by active-low BMC GPIOs.

Signed-off-by: Dawid Glazik <dawid.glazik@linux.intel.com>
---
 .../dts/aspeed/aspeed-bmc-intel-jncrp.dts     | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts b/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts
index 1a8b7f4660ac..1e85a22c2a33 100644
--- a/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts
+++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts
@@ -18,6 +18,25 @@ chosen {
 		stdout-path = &uart5;
 	};
 
+	leds {
+		compatible = "gpio-leds";
+
+		led-identify {
+			default-state = "off";
+			gpios = <&gpio0 ASPEED_GPIO(B, 7) GPIO_ACTIVE_LOW>;
+		};
+
+		led-status-amber {
+			default-state = "off";
+			gpios = <&gpio0 ASPEED_GPIO(F, 7) GPIO_ACTIVE_LOW>;
+		};
+
+		led-status-green {
+			default-state = "keep";
+			gpios = <&gpio0 ASPEED_GPIO(F, 6) GPIO_ACTIVE_LOW>;
+		};
+	};
+
 	memory@80000000 {
 		device_type = "memory";
 		reg = <0x80000000 0x40000000>;
-- 
2.43.0


