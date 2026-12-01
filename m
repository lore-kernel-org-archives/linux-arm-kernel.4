Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03389606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 14:45:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W424zkjY;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=ZkEuKf9N
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tdCvgEKdafYXKchlhcACzt7PPi3+ce/HBqmtTvWnWOY=; b=W424zkjY90t6et
	WGm4xdcyfhIY29ZhUf/NPCYU6KO2P2HWcuabMmyKPAyPGyEY/uBkPlXV+KgI7gRCaHGp5OKgxLDWO
	UaoTbqrSjbuUXSmf/xeQ5VD3yRxZZoFg/qS6FwZ0p4HkzCUaSR4ejFcsS8LwXsA835W3OcLgsFZgp
	L/eSYrbt0LrR1CPyflRGuSng5iJq99/jni5ZlAbrMv83d6e6uGSZfRkPtID8FZHJNxHqF0SVohTcj
	oPo501J/FGt6oYXP8Mh3647p7aNe/F3pg+8x32I27C7sP3krVngDC2ADfR3ZmHKZVDfu9Z1Rk3f/u
	TLIwe2ngf6sc12VQU9eA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYP6l-00000008Q6t-2Ued;
	Tue, 01 Dec 2026 14:45:27 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYP6i-00000008Q48-13jE
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 14:45:26 +0000
Received: from dude05.red.stw.pengutronix.de (dude05.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::54])
	(Authenticated sender: relay-from-dude05.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 8E4EB202860;
	Tue, 01 Dec 2026 15:45:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796136318;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tdCvgEKdafYXKchlhcACzt7PPi3+ce/HBqmtTvWnWOY=;
	b=ZkEuKf9NZzSw9cEzyBmURJu+i6OD4KmIrQzs9e3u1v9Ji5x/oxft7edYWoNW7eSCwlGx2t
	RFSDFVT5NWWxoAMNNC5Sqc60w2RSXNFIr79n268iRRXwYHD3gNuJVFgvut3CCexdY1deYl
	pi4tVl16SwIvdpVZtl4RG7rvinTivoj9QYe6Q30IkmdUS2FQ46UWvDYLUS6wZP43MTEGMd
	wDe2tOKRQjcMDM1wFSshjqAmUM1lcB+U/vibosTJA+dQ4DtQbl+sTp5nkGj7azdkfCbFVe
	38CNQbwvC1uiyORvMS0ao7bkK70kUt/5oojtqwlmqxNp0jSwNtK3Z5bVPqsWiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796136318;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tdCvgEKdafYXKchlhcACzt7PPi3+ce/HBqmtTvWnWOY=;
	b=hDS0BG3vFckd+qeJX0oneOxwFHhsflwloscJXMzDvUIH5XE2/UObsWwLbQBxAb5I61iIZe
	yphJRUAEu0sZaroAGY7i0FsYhgCustKi23JdJAV0Fo67aoziC2pbxRq5ecPrYWz+L3m5Bh
	FokDncIdWwwpaSoJ/EDwH6JkjT2cv+2wdRDGGfVvfE89NIoZKKx96jdIh6notu3tNklUnH
	IJsMSQxgj4Aue0vZ6rRjzEs/rMp4cCLMPWXBUWKdijKZONm1N4xe+857Y/T6x4wD5gpOxl
	jjUHPy3PSsK4omvSvjx/NnJDWfDjQSK4KQlrB1+jHnv9xvBxRvPDdIJec2TpUg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude05.red.stw.pengutronix.de smtp.mailfrom=a.fatoum@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796136318; a=rsa-sha256;
	cv=none;
	b=QFHb5E6pwTAgaZlHErKHu6jNedkATlML6z5a2tTWWlmJ4sCAFknD54KCOf0M5apW3/STx6
	MLy8CTHm3Px0wnk4+KSa8IdtoGfaxCE2P8QMxYryT2YzgjkwmmLwjaGkvW8ZM7VIpaSlgX
	ukKRp8V1YPcdF+wJ2X7vciF7hHnCgbpPgosd/vUAUtA7aVwIGC2wURvd4djVgfeGD11Wj1
	pOmEPBrS8hu6isqzDODAUPOPmmnzw2ozDEiP7xonZn9bhtKJohR6j66mO/NfWMTo4QmiuS
	qwHukJ8MqZRnXYshome9BBMFJecNHeJc+Mt99iwhQjaRlxzAho/B+OhXwRlVbA==
Received: from dude05.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude05.red.stw.pengutronix.de (Postfix) with ESMTP id 740AA740E2B;
	Tue, 01 Dec 2026 15:45:18 +0100 (CET)
From: Ahmad Fatoum <a.fatoum@pengutronix.de>
Date: Tue, 01 Dec 2026 15:45:19 +0100
Subject: [PATCH 2/3] arm64: dts: ti: k3-am62-wakeup: describe DEVSTAT as
 syscon
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-am62x-devstat-v1-2-f4ad99454fa2@pengutronix.de>
References: <20261201-am62x-devstat-v1-0-f4ad99454fa2@pengutronix.de>
In-Reply-To: <20261201-am62x-devstat-v1-0-f4ad99454fa2@pengutronix.de>
To: Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Ahmad Fatoum <a.fatoum@pengutronix.de>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 kernel@pengutronix.de, f.diener@pengutronix.de, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_064525_444077_5F538AB8 
X-CRM114-Status: GOOD (  10.92  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The mask ROM code of the AM62x reads the boot mode from the DEVSTAT
register at 0x43000030 on every reset. It can be rewritten by software
prior to warm reboot to change the next boot's medium, e.g. to SD or DFU.

Let's describe the register as syscon, so a syscon-reboot-mode node can
be placed below it. The reboot modes themselves are left out:
Board device trees can describe their own or the bootloader can fix them
up as barebox already does if it finds the parent syscon in the kernel
device tree.

Signed-off-by: Ahmad Fatoum <a.fatoum@pengutronix.de>
---
 arch/arm64/boot/dts/ti/k3-am62-wakeup.dtsi | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/boot/dts/ti/k3-am62-wakeup.dtsi b/arch/arm64/boot/dts/ti/k3-am62-wakeup.dtsi
index 75aed3a88284..d7eaba599d03 100644
--- a/arch/arm64/boot/dts/ti/k3-am62-wakeup.dtsi
+++ b/arch/arm64/boot/dts/ti/k3-am62-wakeup.dtsi
@@ -27,6 +27,11 @@ opp_efuse_table: syscon@18 {
 			reg = <0x18 0x4>;
 		};
 
+		devstat: syscon@30 {
+			compatible = "ti,am62-devstat", "syscon", "simple-mfd";
+			reg = <0x30 0x4>;
+		};
+
 		cpsw_mac_syscon: ethernet-mac-syscon@200 {
 			compatible = "ti,am62p-cpsw-mac-efuse", "syscon";
 			reg = <0x200 0x8>;

-- 
2.47.3


