Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F5DE606A338
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 11:05:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Kxf3sbfe;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d28FOxv8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ZKaSqhS6wsSGfT0BHE1aUuUfsoWVwdDMBZCwqRnnnAQ=; b=Kxf3sbfeAbWxfVFC+SU9ylL843
	GT/ZpyArzl4+EBmct73sumSmkYS7O8JIkzOJ4J/4diJOiTSXLUmSS6N7Zg+r6Pav1qS8lrFoRVXZw
	nsY2/vDwFCFxXUfbZco7XtDJMeyq5qdUkRAiRezhiM9yR86saGsy77TG4GmgpyECURCMjW3U4apKd
	lPNT7aDFSG3UEmNteNqpDQ2YzNJcvP+MDVIRDWO8qHo2UBttK9A0cYgi6YG5d5nn6gkFhIf3LuJzG
	J7WFwPzNImZYK7A4H/EVwSH+q+Ie4ZLdfJ2IX0G/vLVjL2bDrK8IlkYGj3xRXEyYQ3oulX10HhAKk
	qZhZMwjQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbby4-0000000Ee7n-45Zy;
	Thu, 10 Dec 2026 11:05:44 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbby2-0000000Ee6R-3SYN
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 11:05:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 728E662641;
	Thu, 10 Dec 2026 11:05:41 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796900741;
	b=1G1fiycmarlLCN51TB48tXNcobcYnugtfReXKJ2iXlYpCCiVyiB25nE3l98SgziVT6Iw
	 YU6CbOzKtJBhzdUbSg0ZC/TqbSSc3xE4A4hh05jVwKEJ1yX7cFq7sW5QMqgt1LFJ+duuQ
	 SHNAVLo8V27D2Y8DfG6ERR2PTJ4CFW039K2phCekJOIUfj+FSOTyV5CYtweATJUxoHDvQ
	 VaeFPCIOs32ooocOtx3W5aL6S9bgRc0QvPX9GQqwYCvnbsA8NfkhRf9QM/mTCSmpwLUIt
	 2611KKq50ecPkD8x6jTaGLjGZorJ6OY3lZDhQo3UIZzWkKWsjhavmC48U7/ULZBt9DA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796900741;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=ZKaSqhS6wsSGfT0BHE1aUuUfsoWVwdDMBZCwqRnnnAQ=;
	b=0tT+nAD94globy9qYYJ57KbilKIlaFik3UOeaiE9zrFLHA3hbEYIVV9xgYeM7s+yfKcJ
	 pQAa5CIQCukOsA+1/bXa61YLQki0pSbKCKDfBGzW94hYKzv8+khw8fema2Tvvq/8oCnt/
	 flriPgLmC225WNwGMmanYSIcu3j3QNTe3KjlhK0XtPVye9qpsAWKIfcGx00rHastKOFX/
	 60TGV5mkeAktJwh2x1wFBvfdrUzkACJ6IEQTVfrIv2dfvMjLA3JaDYakcGhyjAbp+gAH0
	 zIh9BoXYGJ9j3+zbaXA45mh/zle4ILnwHapPwl7grGfiWwx/f023CVDCJDQQHDg0DFw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 837EF1F00936;
	Thu, 10 Dec 2026 11:05:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796900741;
	bh=ZKaSqhS6wsSGfT0BHE1aUuUfsoWVwdDMBZCwqRnnnAQ=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=d28FOxv8VxSRTJ+8KuxIcoTnXgZcqSgl9Kl5nvvJutwpi9502deOc/qHe8phcag/S
	 aeXBN6KXykfKz2MGELEfcUW7iRf+5GF0OtQRL+hvszmETQHtGrLzX64Vws4O+aaXX/
	 /NEme94+nOWqQnBDknojORLOKL8F/P4w1OgVMS6RMZRFU4mArXv2JoNw7ROpO5g4dR
	 XI6wxwWwsbZ2UvO2VXJixIatCLCZfq2fNijkbJESGV1uhbA96Rr80Omn+Ar58TU4Lh
	 B7aotcA/BAEKRicTZzhz1SeiVH4d+X4/ysiOJdXJd843uJPqNTehEX8M2wJm8EjGCq
	 qaxQqWbAWEAeQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CC9C051F40;
	Thu, 10 Dec 2026 11:05:39 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Subject: [PATCH net-next v13 0/3] Add Cortina Systems CS7542 network engine
 support
Date: Thu, 10 Dec 2026 14:05:38 +0300
Message-Id: <20261210-b4-cs7542-ethernet-v13-0-025bff965171@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33S7YrcIBQG4FsZ8rsWv/UMpfQ+Sn/o8biT0sm0M
 Rt2Webea9ItlYwUQiBGH4++520oNI9UhvPpbZhpHct4m+qHUB9OA17C9ERsTHVgkFxaIaRiUTM
 szmjJaLnQPNHCDKAwKaIjR0Nd+HOmPL7s6tdhmzDRyzJ8+/OnPMfvhMtmvs+d6ddz3Xh5XxBDI
 Ya363VczicJMiBECyoHjhiNFiHWN1oevOGuPkjK6o26UilhL/h8+rTXK7n/W2x5LXib2OoYZ6A
 jqmi8Beu/PF3D+ONj3e/zXuFlLMttft0vZBV7Qf87+iqql1M05FEmwxtv51bZEqZLyEokTkGhp
 aicORKqJWyXUJWoCZiknCQR05HQLeG6hK4EBZ08JktZPBzE/CMkF13CVIIjd5ABfRTxSNiWkF3
 CViJ4FMAN5QD5SLiW6Cfi9ruAYHN2EcEeCd8Sukv4SuhopUGCTF4eCWiJfqhQCZ9jdqSU0OEhV
 MFbo5+q4FtnOB8ANdTmgAdEtEg/V7F1KAbKnlLQENQDIlsE+sjWo8rXHpegpeCiRe73+29B0GY
 uSAQAAA==
X-Change-ID: 20261123-b4-cs7542-ethernet-59c15dbc7e7e
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Linus Walleij <linusw@kernel.org>
Cc: Philipp Zabel <p.zabel@pengutronix.de>, 
 Hans Ulli Kroll <ulli.kroll@googlemail.com>, 
 Russell King <linux@armlinux.org.uk>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, Willem de Bruijn <willemb@google.com>, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796900738; l=3073;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=OEbdX4KSqzLrITYBFKza6WBmS11iFK5Yzp6hHoa2XbI=;
 b=9/H5GoyEf8SIczi4VTs+2rH/OeyOdCQiLDhsLn3lOZn6bN5iBkDcBpZu3ekI4aFHWVzu5P3x4
 2rgoE/OgiopC5S52vBaSc8bnYsrgmoMJ1cw0aAYsEmreFn7sNkN0Ljt
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: filipp.dunsky@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds the three-GMAC network engine used by Cortina CS7542.
It requires the reset IDs and provider from CS7542 global-controls v7.

Tested on Almond+ with separate GMACs for LAN1 and WAN and the 2-byte
QCA tag. Bidirectional TCP on both ports passed payload checks before
and after closing and reopening both ports, with no RX or FIFO errors.
Both fixed links reported RX-only PAUSE. NAND was read-only.

Changes in v13:
- Refer to global-controls v7 in the binding and describe hardware.
- Depend on RESET_CONTROLLER and gate the driver on CS7542 or
  COMPILE_TEST.
- Validate a descriptor's whole list of RX buffers before claiming any
  of them. Refuse to reopen RX after loss of ownership until the engine
  has been reset by rebinding the driver.
- Keep carrier and link GPIO handling in phylink. Apply RX-only PAUSE
  to full-duplex asymmetric fixed links in the MAC.
- Preserve the queue manager's unused MTU field; document the hardware
  XRAM packet-disable sequence and the VOQ destination encoding.
- Recheck the XRAM write pointer before completing NAPI; batch the
  QM FIFO writes, retry immediately when the software budget is spent
  and keep RX interrupt coalescing disabled.

Series dependencies: https://patch.msgid.link/20261208-cs7542-syscon-v7-0-94bc3b586968@gmail.com
Link to v12: https://patch.msgid.link/20261209-b4-cs7542-ethernet-v12-0-388c22942101@gmail.com
DT review: https://patch.msgid.link/179689732708.3148.2299114981460369238@kernel.org
Driver reviews: https://patch.msgid.link/179689732872.3148.17122942525698617707@kernel.org
                https://patch.msgid.link/sashiko-outbox-260827@kernel.org

---
Fil Dunsky (3):
      dt-bindings: net: Add Cortina CS7542 network engine
      net: cortina: Add CS7542 CPU network datapath
      MAINTAINERS: Add CS7542 network engine support

 .../bindings/net/cortina,cs7542-ethernet.yaml      |  157 ++
 MAINTAINERS                                        |    7 +
 drivers/net/ethernet/cortina/Kconfig               |   15 +
 drivers/net/ethernet/cortina/Makefile              |    3 +
 drivers/net/ethernet/cortina/cs752x_fe.c           |  475 +++++
 drivers/net/ethernet/cortina/cs752x_ne.c           | 2097 ++++++++++++++++++++
 drivers/net/ethernet/cortina/cs752x_ne.h           |   13 +
 drivers/net/ethernet/cortina/cs752x_sch_tm.c       |  690 +++++++
 8 files changed, 3457 insertions(+)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261123-b4-cs7542-ethernet-59c15dbc7e7e
prerequisite-message-id: <20261208-cs7542-syscon-v7-0-94bc3b586968@gmail.com>
prerequisite-patch-id: 27fe25055bcadb3c3fbc8b6788f31c2fb791df38
prerequisite-patch-id: 3a72bfb97a8b8d54a532e67116fac24ef8e4cddf
prerequisite-patch-id: ba09f70c0f7c0acf2fe012c5ef8e06a05710657a
prerequisite-patch-id: 66fccae72a8f951ac0ee182490e98543af29bd89
prerequisite-patch-id: 7fbe9405265ef3d1ec62811415a46c0061afd7c8
prerequisite-patch-id: dc663ae1878ed0321a83eb8062ecf4fc379f122b

Best regards,
--  
Fil Dunsky <filipp.dunsky@gmail.com>



