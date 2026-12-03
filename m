Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 186A6606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 20:51:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xN4dNqsI;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NZitMuTo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VYwq90CDajqzPhT6x+lLMy9MFF4c5ScUYo1l39bTh/Y=; b=xN4dNqsIjeUtoGwS29aH238Inc
	Ppy3xTLUnpv6ErIKNvXA6Khm9ythTMChxsPNhG1UUElHhLsJb/XwEhDwRUqRBahIw9rMmweZh6a4Y
	8BmcRFzV7G4ostWzm2lfRFMUUFn0uzVWvB0ZokDK9f0Gyh7E8xMwgIIjV1hZy8OsN2vQGDPYXBoyU
	uNdlVZeO5nE57ryWLM5cE8rf1onSbeVVTUmORTJky99JORgKtd5U/MgeJ6Bw2cysMldf1+XaIaM/x
	pCY6Q2yMII4VDUQ6q4jGzR45CzJQFMgfiQwiXRSRVYjcid90PFjlkMbJ+Anu/Sn67KBpju/yQzmDs
	/rHhfQkQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZDlu-0000000FxUS-01SS;
	Thu, 03 Dec 2026 20:51:18 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZDlh-0000000FxLQ-25eq;
	Thu, 03 Dec 2026 20:51:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8C38C6122E;
	Thu,  3 Dec 2026 20:51:04 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796331064;
	b=oW1xYXSH8e0vdkynQ5Zs1cMeRnBITwW4ZlxX1uKj6cQNYDN+FztwOjw1r+J78GfqRdJJ
	 Ff2ZLzAkq1fWCL876E/Lux+IXOU+wGh/hc1U987wu0D1HOMDVkkFPtdxdrIF+/cSU29Ws
	 IoeiY2veqHqzvX6D3dxRdLyKULm2plRP9P4eIkfj4H3vVK2AKEThvWuaI3ehjhgsEh226
	 qofSKWiSQR9g1L77iWHaBZUQIk9Fs3mYNPLHEGse9czH5YrD/9N9e9P+ZpyDs6/nGtIHM
	 3z2ksMNy3eVljj00aMuBqAY55Obt4yBebHHniR3LhoJAJM1Q/cWlHm6vhpDH41cNZTw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796331064;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VYwq90CDajqzPhT6x+lLMy9MFF4c5ScUYo1l39bTh/Y=;
	b=uwM5BLBE4nt+1xZk6wKqjqME6l1ZwuzlEnAP4hmvhtmd+9K45YLvwawBBHjpqULSfDd2
	 9/Au/RUM9AeDogcnRQVcffvuByL3ZZa1B35ANQTiQ2UvVrW+BpioeUyEHowK2b8i8+4Pw
	 1euyH3tpEaYRiKmhLVLCMwd85JJ1HCuZNGOQQGb4MbkzhHF79v04pkHc5AS14ACgnjDQj
	 mU6TFrGZ/Ju8zDrre4vYMDjLLL0FqARyTKCcai4g2MijmoX3FqoWnulGYWJsU6s2RyCEu
	 03EMvMheoIh0gIXRCUU56Vo1466owQZhoB6LV/L3ZxY3EjeHsWmmFB3hH/c1mc1qqAw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AD77F1F0092C;
	Thu,  3 Dec 2026 20:51:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796331064;
	bh=VYwq90CDajqzPhT6x+lLMy9MFF4c5ScUYo1l39bTh/Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NZitMuTocWy9C2a6thCifHIFVb9GfaqN98KbIozFAGOV2LhKK7Wom+CgJINvkqYz/
	 xxDI9ZXUy9rlU0FVAvo6Oxz9BkACRwl8MbbHcZ8iRxuUwDIK4tOz4Xjh5oWFiw+J0l
	 6gOYtDWv70j1uxV0Mh5voBc77atMeyQJ8IymC+tKDs3Wisv1mU/s1b8rwuDUGRaIYn
	 8NHS2w3b1OfOJaH2pTwPHxVME8F1rJX4rUMLJpxCuu5LOlYNqjE2ZUraRRLD8cKA1c
	 0QeZqvc+UrkWFDtr7/U2KQ7gXv8rKHIeh2zBxnqa7f1UmnCw+wkbvFVtHZ8ZbGUues
	 +fEIDeScqDhvg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3D1504FB06;
	Thu,  3 Dec 2026 20:51:03 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Thu, 03 Dec 2026 20:51:02 +0000
Subject: [PATCH 4/4] arm64: dts: rockchip: Make the fault LED the panic
 indicator on Kobol Helios64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261203-h64-usb-fault-leds-v1-4-8d2ff6b6c742@iav.lv>
References: <20261203-h64-usb-fault-leds-v1-0-8d2ff6b6c742@iav.lv>
In-Reply-To: <20261203-h64-usb-fault-leds-v1-0-8d2ff6b6c742@iav.lv>
To: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Anand Moon <linux.amoon@gmail.com>
Cc: Dennis Gilmore <dgilmore@redhat.com>, devicetree@vger.kernel.org, 
 linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=741; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=5PHVKNqjb6T5u+zAwD4xk77nE9psKYtCYGpd98d3SJk=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNmC10z5fsp2f/qqYhF+K0LqlsDZ2SvO6+nP0y3nerRP6
 86dhm+TO0pZGMS4GGTFFFkmHNK4lbHk6l9/D/MHMHNYmUCGMHBxCsBEFv1jZLi1pzmed86LFYd9
 on7H6HQU/FV29ulj2BB4+ey0+zO93lxl+F8sI1j4yU1K7bT4Vlf5Bp650/Svbl85cQ7/9+VnJnd
 0NfMCAA==
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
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
Reply-To: iav@iav.lv
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Igor Velkov <iav@iav.lv>

The red fault LED has no trigger. Mark it as the panic indicator, so it
blinks when the kernel panics.

Signed-off-by: Igor Velkov <iav@iav.lv>
---
 arch/arm64/boot/dts/rockchip/rk3399-kobol-helios64.dts | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3399-kobol-helios64.dts b/arch/arm64/boot/dts/rockchip/rk3399-kobol-helios64.dts
index 64b7a3ed7c75..15bd5bb384f8 100644
--- a/arch/arm64/boot/dts/rockchip/rk3399-kobol-helios64.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3399-kobol-helios64.dts
@@ -143,6 +143,7 @@ led-1 {
 			label = "helios64:red:fault";
 			gpios = <&gpio0 RK_PB5 GPIO_ACTIVE_HIGH>;
 			default-state = "keep";
+			panic-indicator;
 		};
 
 		led-2 {

-- 
2.43.0



