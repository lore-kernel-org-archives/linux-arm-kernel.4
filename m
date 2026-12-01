Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 054DD606A322
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 14:45:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MIa3wN5c;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=RbHADoFh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PZ7OU0SSM1vq5zb26wqA+OBKsjIXy29scSBZ1L4KqSc=; b=MIa3wN5cR/Tvv+
	6zoFHfpx7B8V7+SOpkb8AEglRCybB3nDlSHuKtErro1qrbk6EzDoMxhN9pjh8sBTAD6O2T3NqFpJy
	aHbabiU9/C7/viQrYvSR8NhiVfu002cwl2fMg4+DzKi1nYErK80+lRm5Soffm/LOHyWUiARVTuJOm
	NJC3QR55V4VvGQGBHaCII3AFADK37YVHqbR2kpJ/m+vvSHJ0pnJNE+Qb43qIQHAIqaATxQGQNbjSi
	odCB6hFIFeCxMp1nYpqgMpOF+v1e2UD1j8nuf8sCKcTqi2P8/CJ3S7beluiiR3Rwb9EBsp3B+nTRp
	IInBiiUMmU7y2eNHs9nw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYP6l-00000008Q6j-25ce;
	Tue, 01 Dec 2026 14:45:27 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYP6e-00000008Q2l-47Dh
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 14:45:23 +0000
Received: from dude05.red.stw.pengutronix.de (dude05.red.stw.4.pengutronix.de [10.17.1.19])
	(Authenticated sender: relay-from-dude05.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 9827D2029FF;
	Tue, 01 Dec 2026 15:45:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796136318;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PZ7OU0SSM1vq5zb26wqA+OBKsjIXy29scSBZ1L4KqSc=;
	b=RbHADoFhWUMycp6oTb8ktW4yfIVXz1NGjlUZVtICxn6fk0P2BdB72m8uLbMVyf2BrXMnfW
	RAEwH3npsTPjeUcxevOMX9J9Z+CRkbUsFlSp0fQq6XoRcQZQf22JzC+lQQry3bZkRVtERZ
	rsXW6xP9Q16JBmyasCioUAFxBBMC/jg15VouV3mwTsjU+Okd/FT9T2hjlJ8RP95CHG9hs9
	swabZG3TU8My+xurn94BMzOc4w7r7CBjXhUT7zJsaI4RohOJNNa3gX4GZ0zisNXxixFkj1
	N0Kj/uvhgOPK55JjCwXpM+qh/dOhcLU4ZA10UuTdzQep+n8pRJFYQ6NIvreN3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796136318;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PZ7OU0SSM1vq5zb26wqA+OBKsjIXy29scSBZ1L4KqSc=;
	b=BV2SMrHMo6uI6GNaNoQYZ9H+91Vsb2KxCY72RpLoNHJwkuDaqaVGBPUCjbiV0i9pyh8jPY
	JYp1UtYTzrXTGIP849BRtohN69sl3WVRahPpz2WM3c2r6kLTUusPqVriYNbEahCjUT+jXk
	PJ73fmTm3UWxtivBKGNNSSkqGtRMMB9K9bHV8wo/LVC5vscUJFlmqRxpHfxRX5XuJtWQiS
	iUZ0+Ojzi/ZtXvnQIcOlVW2yHsgjbihyanPXXjUfhmOBLLcwsmj2RDD7UcnkKxqSTARl6m
	Ii0qpuOi7t2FjNVnnN+22zqnjXUI/ah3cYYchbRJJ9XsdmFslDzu4e1hY2WqMw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude05.red.stw.pengutronix.de smtp.mailfrom=a.fatoum@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796136318; a=rsa-sha256;
	cv=none;
	b=aaiWRr2cuz3a8gJs1jDIpR+4KQtOHNw1Z4r/k9GdrydQ1mTtpkiYGe42Fw2G8wzUZZyhoG
	801r1401wYh/j41nxTVpFNRsGGwHbRzrfcfxP4vIWFX7yN3VQT7a5sin8hQiLrf8OHqlMO
	7qtEfDw+3wHbGoKgcI0JL0F04CjoJ2vTish3Pq8Ea54Q7JEBNabu7ONBY9AqLNIHTAG0Ls
	QiBtQ/4LZEQXs/u6aV6QU9Ckel+DXQHJoi7N9XBaYwMkvxIULxS/bGra4qzd4bzCr05gcP
	hpmiY3yflUvcF4Bb9DoS9VbnXLxvU6skoerwiLcsPAPa0hdqUMtbdpK4up17PQ==
Received: from dude05.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude05.red.stw.pengutronix.de (Postfix) with ESMTP id 746AB74176F;
	Tue, 01 Dec 2026 15:45:18 +0100 (CET)
From: Ahmad Fatoum <a.fatoum@pengutronix.de>
Date: Tue, 01 Dec 2026 15:45:20 +0100
Subject: [PATCH 3/3] arm64: dts: ti: k3-am62l-wakeup: describe DEVSTAT as
 syscon
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-am62x-devstat-v1-3-f4ad99454fa2@pengutronix.de>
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
X-CRM114-CacheID: sfid-20261201_064521_177644_D07024BB 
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

The mask ROM code of the AM62L reads the boot mode from the DEVSTAT
register at 0x43010030 on every reset. It can be rewritten by software
prior to warm reboot to change the next boot's medium, e.g. to SD or DFU.

Let's describe the register as syscon, so a syscon-reboot-mode node can
be placed below it. The reboot modes themselves are left out:
Board device trees can describe their own or the bootloader can fix them
up as barebox already does if it finds the parent syscon in the kernel
device tree.

Signed-off-by: Ahmad Fatoum <a.fatoum@pengutronix.de>
---
 arch/arm64/boot/dts/ti/k3-am62l-wakeup.dtsi | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/boot/dts/ti/k3-am62l-wakeup.dtsi b/arch/arm64/boot/dts/ti/k3-am62l-wakeup.dtsi
index b5b70e71a0b7..d37395c9b886 100644
--- a/arch/arm64/boot/dts/ti/k3-am62l-wakeup.dtsi
+++ b/arch/arm64/boot/dts/ti/k3-am62l-wakeup.dtsi
@@ -137,6 +137,11 @@ cpsw_mac_syscon: ethernet-mac-syscon@2000 {
 			reg = <0x2000 0x8>;
 		};
 
+		devstat: syscon@10030 {
+			compatible = "ti,am62l-devstat", "syscon", "simple-mfd";
+			reg = <0x10030 0x4>;
+		};
+
 		usb_phy_ctrl: syscon@45000 {
 			compatible = "ti,am62-usb-phy-ctrl", "syscon";
 			reg = <0x45000 0x1000>;

-- 
2.47.3


