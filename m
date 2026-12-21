Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 707E3606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 21:19:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t/ftgQG7;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gXyQzuFX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TZNNPaIN+1Y7mrDOps2jvDqiq+61l7/CORzB7PJ5HFU=; b=t/ftgQG7YzbIKn
	ezRh4bdR4vAHzOxMIT8L79HvUgLFwPqrnNDp4W5oGTLdAfoopIC1MmJ69BiyIN0ObcIgsp+fytRRg
	MqDT9jUUYp1qJUKITzQUEDtLhPZlOEANYQKIfvOHJV1wRwP5TEf3JojDBJi/22jawrRK6KqHZqWWJ
	JeS4KBShErATj1+8Lu4GYw4tHVWETk2EDwHM7XhJywskUOYjRjuw4mYbNr1NPuQBz3WMnZO1J+QW3
	eIHDbRywEOjqd3adCdgJXklgevGIFRLTkiwQPo3aAJkcS8IUPZouUdTAWqnmijTl1zm4ljC5jxgXd
	8ev47eDd9hivKkwRkZ7g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfkmu-00000009EAL-1QmF;
	Mon, 21 Dec 2026 21:19:20 +0000
Received: from mgamail.intel.com ([192.198.163.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfkmp-00000009E7y-2bYC
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 21:19:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797887955; x=1829423955;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=TZNNPaIN+1Y7mrDOps2jvDqiq+61l7/CORzB7PJ5HFU=;
  b=gXyQzuFX5uj8bq6oyGv4aswY/YDKS+KeYu1ZbCgDx8wo+JlZi+dmQxwe
   BiCCxKajXfpjcAgw+iQoC4hJpYridAFzttd5RoowiopnhkfX+GcLm2WJX
   JAoh/tMcHl3nY00aFKIHwVEGQfL+PNw6HMW91YyB0YhjQe4e8H9s+ggKl
   v0BeEOkXirSfZDm6E6aSzq4MtmF9R40oX0EUFydhLPRTJ2tWGBEhWAwFH
   kTD3hhsjuTacAwLQPeBAdaQSKuVYaHrM9IMWpXYK2zmOpgobDge0+mrm4
   YQjRszSYqVQ7hiTBxDoeXjobwsFM47FY63pTloLnoYs825eZwvBR+DmWG
   w==;
X-CSE-ConnectionGUID: W/PqtpqcS2i5pSPDrpeUUA==
X-CSE-MsgGUID: 3saY5FdJROS9UOA7i+QnCg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6982454"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6982454"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 13:19:15 -0800
X-CSE-ConnectionGUID: ofgMDlvKQNWbnpPsjZGjUQ==
X-CSE-MsgGUID: KBaDzfOQRqGfmBjIDTkpVw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="20808659"
Received: from gklab-103a-129.igk.intel.com ([10.91.103.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 13:19:13 -0800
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
Subject: [PATCH 2/3] ARM: dts: aspeed: jncrp: Enable video engine and USB virtual hub
Date: Mon, 21 Dec 2026 23:09:27 +0100
Message-ID: <81e0bb10a1db226ab0b0f08d24c249b8ed14835c.1797890769.git.dawid.glazik@linux.intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797890769.git.dawid.glazik@linux.intel.com>
References: <cover.1797890769.git.dawid.glazik@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Organization: Intel Technology Poland sp. z o.o. - ul. Slowackiego 173, 80-298 Gdansk - KRS 101882 - NIP 957-07-52-316
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_131915_679191_96A5369E 
X-CRM114-Status: UNSURE (   9.48  )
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

Reserve 32 MiB of CMA memory for the video engine and enable the video
engine and the USB virtual hub, used for KVM over IP.

Signed-off-by: Dawid Glazik <dawid.glazik@linux.intel.com>
---
 .../dts/aspeed/aspeed-bmc-intel-jncrp.dts     | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts b/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts
index 1e85a22c2a33..8eae2b91feac 100644
--- a/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts
+++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts
@@ -41,6 +41,19 @@ memory@80000000 {
 		device_type = "memory";
 		reg = <0x80000000 0x40000000>;
 	};
+
+	reserved-memory {
+		ranges;
+		#address-cells = <1>;
+		#size-cells = <1>;
+
+		video_engine_memory: jpegbuffer {
+			compatible = "shared-dma-pool";
+			alignment = <0x01000000>;
+			reusable;
+			size = <0x02000000>; /* 32M */
+		};
+	};
 };
 
 &fmc {
@@ -312,3 +325,13 @@ &uart5 {
 &uart_routing {
 	status = "okay";
 };
+
+&vhub {
+	status = "okay";
+};
+
+&video {
+	memory-region = <&video_engine_memory>;
+
+	status = "okay";
+};
-- 
2.43.0


