Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73380606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 21:19:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BEBbG6uo;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZCms+DIX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Lrg2V5KWU7W0q+qKfw96Hytgsu90ya9lZ0yDodc1vPo=; b=BEBbG6uomZysyF
	amfQHxTmzmzNNc7y5ZqKShrWc+VQcvG0AQVyV3CgURKcaupK9NE4sCgDuWFtnMbSEZnfyR5hD7RuD
	y4NORW+RUnf6f3ykE+1eDSP63OsdFF4DCrTSvzBXyA2fC106VbaZQr0NdL3H7RU9tyyZfGOAsRtRn
	JaFVSBPEx/nlPcM6+7jWnTL12DlWYfi0LFopBuTozGHyYzODMNlmBQy3qwKGzeg8AZXkS6OYGQrY1
	ijemvvfrepmeTLNSWJ2FZaYRj2mVjFrFs8Og4nOdBX7RHeqeTh05TMWW5f55rI6VxS4vd8hZxAzyQ
	nau5YV553QIqb8DrxExA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfkn7-00000009EEY-2GcX;
	Mon, 21 Dec 2026 21:19:33 +0000
Received: from mgamail.intel.com ([192.198.163.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfkms-00000009E7y-33nN
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 21:19:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797887959; x=1829423959;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Lrg2V5KWU7W0q+qKfw96Hytgsu90ya9lZ0yDodc1vPo=;
  b=ZCms+DIXeY8cZb992lC4r0Q0ar3yVXABVUXF+7QKme+gJXFeDk2aokvG
   LSdPwDiYZO9nrvIcdW3KhIKJycwxVUhvGb9WTcQPj/Q+XhxSVzmCzHwLW
   aNgptzx2Gf6lK9rQ6RUhPp62Ykq1n5/4elwBpLEkXs/5J3/q8Y5wq+9cI
   yQ0ULOjoa5JIB2oHDsXdNjk8NKSARs7jlMZ0am62VrqUL9nosoRuLtd4c
   Vj1Mc74R32ESk8789nyq3pZYlQMlNgj0MeAJzOR7c874VhJq663J76/mq
   s4ucLC35BbGX/vwC0+Obsz8IQR4QqHabY5cQo77w+S6+mLUnnmOP1T3F4
   Q==;
X-CSE-ConnectionGUID: 0OEOWFx4TOmwRiUs7E7Rxg==
X-CSE-MsgGUID: I+4irdLmQIq4f0qirKkwxw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6982461"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6982461"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 13:19:18 -0800
X-CSE-ConnectionGUID: sJ/AS4BhQRCBl1U0jk7bVg==
X-CSE-MsgGUID: wZo+bJSdTeuohvtCHSA2Eg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="20808686"
Received: from gklab-103a-129.igk.intel.com ([10.91.103.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 13:19:16 -0800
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
Subject: [PATCH 3/3] ARM: dts: aspeed: jncrp: Add host BIOS SPI flash
Date: Mon, 21 Dec 2026 23:09:28 +0100
Message-ID: <ecd44fd4b62a07bb0d34b5c580cb1820fd4f50b8.1797890769.git.dawid.glazik@linux.intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797890769.git.dawid.glazik@linux.intel.com>
References: <cover.1797890769.git.dawid.glazik@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Organization: Intel Technology Poland sp. z o.o. - ul. Slowackiego 173, 80-298 Gdansk - KRS 101882 - NIP 957-07-52-316
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_131918_781307_A79E9D33 
X-CRM114-Status: UNSURE (   8.46  )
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

Describe the host BIOS SPI flash connected to the SPI1 controller, so
the BMC can update the host firmware.

Signed-off-by: Dawid Glazik <dawid.glazik@linux.intel.com>
---
 .../dts/aspeed/aspeed-bmc-intel-jncrp.dts     | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts b/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts
index 8eae2b91feac..3cdb90ff999a 100644
--- a/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts
+++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts
@@ -300,6 +300,25 @@ &sgpiom0 {
 	status = "okay";
 };
 
+&spi1 {
+	pinctrl-0 = <&pinctrl_spi1_default>, <&pinctrl_spi1cs1_default>,
+		    <&pinctrl_qspi1_default>;
+	pinctrl-names = "default";
+
+	status = "okay";
+
+	flash@0 {
+		compatible = "jedec,spi-nor";
+		reg = <0>;
+		label = "bios";
+		spi-max-frequency = <25000000>;
+		spi-rx-bus-width = <2>;
+		spi-tx-bus-width = <2>;
+
+		status = "okay";
+	};
+};
+
 &uart1 {
 	status = "okay";
 };
-- 
2.43.0


