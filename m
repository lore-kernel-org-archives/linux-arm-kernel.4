Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08CFE606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 12:58:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=s+ocGx2F;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IE5iv/Yv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2AeUFcXYrImS3JAh6u4+S3fRMieFKu+UdP5qMjVmEE4=; b=s+ocGx2FIH3IYLo5rgzApz2z7p
	1tAXOfKk8D8v3EDFcOuNc4ymyV7CV/kb40kAmLheWp4Rli18GY3jW0rYRu5ywx2XRBDl+AZ2/TVKx
	TtPTuGw+dxuaA7cz79DvRQNLadfpkXcrC9v8LWgTJXqyZ1mwEERx8u7xMIab95U9VwmD3c9vC3YZ3
	3nsa1g553HhNdM3UNpeAqr/cITn6k1ZHzLMZxA3RDIOgdqDimceMAmJCFUa6fs7+Wm/xdvIe4+Cyw
	hljXStYjMwVJG9PyD8Kq6kQ4q/10WYtxuVZLuTmQCjnN6UDk0u6sH70I+sUBQtE9mNDCFvpIUZo/M
	Z1n54siQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSrA-00000000LA7-3xzB;
	Fri, 04 Dec 2026 12:57:44 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSrA-00000000L9I-00f4
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 12:57:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 70E9D62C19;
	Fri,  4 Dec 2026 12:57:43 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796389063;
	b=Kw9JSEoR6IHU+4hHjx80q2mMnUJhRsuG2EYyUkaabg9zOjGZEAHtosfV4pco51b4d0TS
	 xgS2ihSTXi3wE1T2AmvX5vKC3YeNQK78SKFIY9SP4XBNck6Ausj0X4PjjURQXVH4T+d03
	 Gp6BiQ2bPblNTnhEXgBzp0BZDN+vbjvAKkbqS3R2uj3cF+NwNpZwBGAyt8WLsUl6xaMtz
	 ejq3RUjYiGtQwR2q7GH3jWeZQhMxQZb+gQ73gnj45rO2a47Zuuuf40mT67mEdm/aFXx6Z
	 u7pCfZtBb+aj74pH+q3GneLMdLd9RB2ORT8fkVXSWJY6byIHq8DyNnab+rZTAfwQNMw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796389063;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2AeUFcXYrImS3JAh6u4+S3fRMieFKu+UdP5qMjVmEE4=;
	b=jcRnk6d1jFSoavfDzdIZJ1Crp4vtQqlnURyntf36bbUdUO/tcIcDckpfzZZayz4farzX
	 a8xvmTGURvaU/+jtNRLBu/Xat4F/vQhxR1ib+76UtnEss83BJpJ81K5dAy+Q3abQd71TT
	 hemD2/cyz0IxvUOK6hwcIy3O5iF3boR3Kcca6ASLo00TcwRtFSQK98WnInOlBdSIFnb5o
	 hRCUAe3J4HpI6O63wJnpElRX77ifj1Kq7g9hcogHnzLH2fz8j4jR4oHFjNgAB54i0jgPT
	 AG5D5DTzsJuuI5VfOUozlkuHV1ZRiXCLF5wyhL7khE8RWfoOtFop5PcNWuai1EvtgjA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BC2631F00931;
	Fri,  4 Dec 2026 12:57:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796389063;
	bh=2AeUFcXYrImS3JAh6u4+S3fRMieFKu+UdP5qMjVmEE4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=IE5iv/YvgK3rx4khmppi181rwUrF8kdyajXHsWCBYqtK0BBN1z7dRQA7XIOMSo9Gi
	 3cfLpSEbwNcIPgwN1B6pNirdLeQRQa/2pSkwYVlSFPlzf1Bh3PYFup/vjbRsf9VYM6
	 iN+19cCQoYxDm/SvG7EU0iZLY88iLnLOA5oUZ+MuLtCaSh02OBlAzld1tMks7RjQG7
	 Dtb+UsR+3649UfOnyi11D1NbZO71FupwfWgxt8ugazO8+MMolP238eqVhMvQPRvRbK
	 MwarIhqXT4eU8Oomh2rRHrh0/Vp07wF5GJ1ssK+OlZ+TvBlYS4DiTCJOsH0SMVuUFy
	 6ha1noeiuvCTg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4A2CF4DADB;
	Fri,  4 Dec 2026 12:57:31 +0000 (UTC)
From: Ghennadi Procopciuc via B4 Relay <devnull+ghennadi.procopciuc.oss.nxp.com@kernel.org>
Date: Fri, 04 Dec 2026 14:56:49 +0200
Subject: [PATCH 4/6] arm64: dts: s32n79: add MRU MSI controller node
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261204-b4-s32n79-mru-msi-v1-4-e66f9b0dfa79@oss.nxp.com>
References: <20261204-b4-s32n79-mru-msi-v1-0-e66f9b0dfa79@oss.nxp.com>
In-Reply-To: <20261204-b4-s32n79-mru-msi-v1-0-e66f9b0dfa79@oss.nxp.com>
To: Thomas Gleixner <tglx@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Sascha Hauer <s.hauer@pengutronix.de>, Rob Herring <robh@kernel.org>, 
 Frank Li <Frank.Li@nxp.com>, Conor Dooley <conor+dt@kernel.org>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>, imx@lists.linux.dev, 
 devicetree@vger.kernel.org, NXP S32 Linux Team <s32@nxp.com>, 
 linux-kernel@vger.kernel.org, Fabio Estevam <festevam@gmail.com>, 
 Radu Rendec <radu@rendec.net>, linux-arm-kernel@lists.infradead.org, 
 echanude@redhat.com, clizzi@redhat.com, aruizrui@redhat.com, 
 ghennadi.procopciuc@oss.nxp.com, eballetb@redhat.com
X-Mailer: b4 0.15.1
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796389049; l=1758;
 i=ghennadi.procopciuc@oss.nxp.com; s=20261113; h=from:subject:message-id;
 bh=W4AFi7trjhwrAMBQ8oezcSpDY/o6/goTRmXr43m8JQ4=;
 b=0xb6L4FWvzY8ikB50Qh+SQcYb2Jrp3zQmkkrSgO0G2tvbKSYRcH8muHTwN1zMR3h0DicFfM02
 mVBeUOvAbbzC027Ch5lXLRf9ZjwMuktqheQfobJY9xNH2T2eO1kHIV9
X-Developer-Key: i=ghennadi.procopciuc@oss.nxp.com; a=ed25519;
 pk=hNLk4ZpONFOVJg3NdDWRU2LtaL+HBg4W2I1KU0+XBmo=
X-Endpoint-Received: by B4 Relay for
 ghennadi.procopciuc@oss.nxp.com/20261113 with auth_id=1509
X-Original-From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: ghennadi.procopciuc@oss.nxp.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>

Add the MRU MSI controller node, made of eight MRU instances and their
SPIs. The remaining MRU instances stay available for other software.

The node is disabled by default.

Signed-off-by: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
---
 arch/arm64/boot/dts/freescale/s32n79.dtsi | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/s32n79.dtsi b/arch/arm64/boot/dts/freescale/s32n79.dtsi
index 65cf65e82832..7a26688d3538 100644
--- a/arch/arm64/boot/dts/freescale/s32n79.dtsi
+++ b/arch/arm64/boot/dts/freescale/s32n79.dtsi
@@ -12,6 +12,36 @@ / {
 	#address-cells = <2>;
 	#size-cells = <2>;
 
+	aps-bus {
+		compatible = "simple-bus";
+		ranges = <0x40a00000 0x0 0x40a00000 0x2000000>;
+		#address-cells = <1>;
+		#size-cells = <1>;
+
+		mru_msi_controller: msi-controller@40a40000 {
+			compatible = "nxp,s32n79-mru-msi";
+			reg = <0x40a40000 0x40000>,
+			      <0x40a80000 0x40000>,
+			      <0x40ac0000 0x40000>,
+			      <0x40b00000 0x40000>,
+			      <0x41a40000 0x40000>,
+			      <0x41a80000 0x40000>,
+			      <0x41ac0000 0x40000>,
+			      <0x41b00000 0x40000>;
+			interrupts = <GIC_SPI 705 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 706 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 707 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 708 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 735 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 736 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 737 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 738 IRQ_TYPE_LEVEL_HIGH>;
+			msi-controller;
+			#msi-cells = <0>;
+			status = "disabled";
+		};
+	};
+
 	cis-bus {
 		compatible = "simple-bus";
 		ranges = <0x4f200000 0x0 0x4f200000 0xc00000>;

-- 
2.43.0



