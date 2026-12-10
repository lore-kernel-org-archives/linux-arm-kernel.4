Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4CBF606A33A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 12:50:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Vsi1W6wn;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=YdTLWzJU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=o+tZXUQrEib7UWGYFJNMp7YT8+cW6ExZbiP7qZlfdSM=; b=Vsi1W6wnsyNunO
	4q9CAllEiGg3Fe9JLYeyJ3KWiHJHHrWcNWMg9g32OOZqC8CRAn9vtPFHygTGRZ/IXdk6t5lJRcS/J
	CK3FrJIGf2LCcwoxEvI3YpFbTbL4E047WGGBySjgpUrF8GyZLJ1H+BQq2+Cepqkd07DomIXHnWy+e
	RgpBbsasu4f4CdhLqz4Sg//JgwJhJwATrrljss7XgtE8RE8qrrSbu+AR/zFGeF6jQ55bo7wAJsrT9
	tCUnIfy2l3KnCBAZysVlARCdBkiQdtHlAi+NqLIgOuW5NKWDNZni/oFRaG0YWhUeqy1QaSE5b1RpB
	7WZCLJ6aF8jwZk/Fwxtg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdbo-0000000F6Zx-1l09;
	Thu, 10 Dec 2026 12:50:52 +0000
Received: from stravinsky.debian.org ([2001:41b8:202:deb::311:108])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdbk-0000000F6WO-27zM
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 12:50:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=o+tZXUQrEib7UWGYFJNMp7YT8+cW6ExZbiP7qZlfdSM=; b=YdTLWzJUfz41afiKr1n1ZcZW4j
	ghtLVFt4J0BXOHYpvtUJ2BBd0xVqBmBdaOUNe7HMmu0X4ePAwxrdsIpdC/RZf/LOJp30L6Of3Mx4Z
	98Yly//xCAkJwLLfsKtClGC/yI3rE9SZmOTW8nxbzTkU19YKVPbME+oxF4PgnkFmP58m5PqSvohTa
	pBgQmrw7nGrnMsnJIkv0BT3zqondHv/KQ7Ur4XJ22e7O6bcjCWReS0I6eNrNIaiaRrOX2XbHIqe+A
	I6V/tvqTUiFteJP6axpxfC/Y7XjnPthJSE1u3LEJEK7IYTX+rfs/6P2BvWwQlSPZeomIOnfcI/gWz
	FyE8m5fw==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xbdbg-000Xdq-0J;
	Thu, 10 Dec 2026 12:50:44 +0000
From: Emfox Zhou <emfox@debian.org>
To: Daniel Palmer <daniel@thingy.jp>
Cc: Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 4/4] arm64: dts: mstar: add the FFALCON 65S535D Pro
Date: Thu, 10 Dec 2026 20:50:00 +0800
Message-ID: <20261210125000.7-5-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210125000.7-1-emfox@debian.org>
References: <20261210125000.7-1-emfox@debian.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Debian-User: emfox
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_045048_544741_5660FE8E 
X-CRM114-Status: GOOD (  13.83  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A 65 inch 4K television from FFALCON, the TCL FFALCON brand, sold in
2022. The retail box names it TCL FFALCON He6.

The bootloader does not pass a memory description, and the three memory
windows are discontiguous, so they are listed here.

Signed-off-by: Emfox Zhou <emfox@debian.org>
---
 arch/arm64/boot/dts/mstar/Makefile            |  1 +
 .../dts/mstar/m7642-ffalcon-65s535d-pro.dts   | 45 +++++++++++++++++++
 2 files changed, 46 insertions(+)
 create mode 100644 arch/arm64/boot/dts/mstar/m7642-ffalcon-65s535d-pro.dts

diff --git a/arch/arm64/boot/dts/mstar/Makefile b/arch/arm64/boot/dts/mstar/Makefile
index f66554cd5c45..ecf49c66a45c 100644
--- a/arch/arm64/boot/dts/mstar/Makefile
+++ b/arch/arm64/boot/dts/mstar/Makefile
@@ -1 +1,2 @@
 # SPDX-License-Identifier: GPL-2.0
+dtb-$(CONFIG_ARCH_MSTAR) += m7642-ffalcon-65s535d-pro.dtb
diff --git a/arch/arm64/boot/dts/mstar/m7642-ffalcon-65s535d-pro.dts b/arch/arm64/boot/dts/mstar/m7642-ffalcon-65s535d-pro.dts
new file mode 100644
index 000000000000..866d9db24c33
--- /dev/null
+++ b/arch/arm64/boot/dts/mstar/m7642-ffalcon-65s535d-pro.dts
@@ -0,0 +1,45 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * FFALCON 65S535D Pro, a 4K television built on the MStar m7642.
+ *
+ * The bootloader does not pass a memory description, and the three windows are
+ * discontiguous, so they are spelled out here.  They match the vendor command
+ * line: total_memory=3G LX_MEM=0x21600000, LX_MEM2=0x54400000,0x49600000 and
+ * LX_MEM3=0x180000000,0x40000000.
+ */
+
+/dts-v1/;
+
+#include "m7642.dtsi"
+
+/ {
+	model = "FFALCON 65S535D Pro";
+	compatible = "ffalcon,65s535d-pro", "mstar,m7642";
+
+	aliases {
+		serial0 = &uart0;
+	};
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+	};
+
+	memory@20200000 {
+		device_type = "memory";
+		reg = <0x0 0x20200000 0x0 0x21600000>;
+	};
+
+	memory@54400000 {
+		device_type = "memory";
+		reg = <0x0 0x54400000 0x0 0x49600000>;
+	};
+
+	memory@180000000 {
+		device_type = "memory";
+		reg = <0x1 0x80000000 0x0 0x40000000>;
+	};
+};
+
+&uart0 {
+	status = "okay";
+};

