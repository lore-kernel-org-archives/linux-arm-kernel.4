Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5A8A606A333
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 02:42:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GuPUvLx7;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=p1Wa99yb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:Subject:Cc:
	To:From:Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=JqQTGjqlabMerzV3RDvyEl+iUIpQ89593Xfv9CVH+nw=; b=GuPUvLx7/If/z5UEWmnZsKN+n8
	7TVIoLfl6IECWJDca31fYYenVBwzZ33R/FmO3UyXuRaBAyeuaVL9+Y5gh0rph4nmddwcu0anolI9x
	SF+ou9kgqGWtN016+dl1+c2VO628q4ElEe+rq/PghBAUdyxjbsJcETyhrO+nwcyoAIfxpSRxSiLsR
	YmlES9CVu/ngXJ4hQFHJJxnfUkKgZJbhqbF0R0UrRvk1ODcaQp8qS6Wr7SLbNRWMdfZs/ihNv94Im
	4nm0KhjE+wLljGjGPgEGXMysXgsyaCO/NlbzfsWf6hJCyIG+IO6wmUSkKteKxLheiKpJapftDwdls
	49FqqtMQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa2Ci-000000038oE-0BmD;
	Sun, 06 Dec 2026 02:42:20 +0000
Received: from m16.mail.163.com ([220.197.31.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa2Ce-000000038nt-0Ei1
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 02:42:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id; bh=JqQTGjqlabMerzV
	3RDvyEl+iUIpQ89593Xfv9CVH+nw=; b=p1Wa99ybLEaUH0QRZareHsULLGy5SY1
	2MO+mZrvZlyJ0N9u010mS/DtgB5ROo+aBdHQQ/WQ0IQUMPL5Qbt8tTEiM9TGwZXD
	dDDwD067AccDnBraCCmXRBPjJ0BIrqolYjYOiDuKlE27qi34opqHwTBtiUPxd2Do
	hyBD4sXm/8cw=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wBHDMx5yxRrHzm6MQ--.31468S2;
	Sun, 06 Dec 2026 10:42:02 +0800 (CST)
From: Zunyi Hu <roberhu001@163.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Zunyi Hu <roberhu001@163.com>
Subject: [PATCH v3 0/2] Add AiLian MR-DHV3 board (Allwinner V3s) with SPI NAND
Date: Sun,  6 Dec 2026 10:41:58 +0800
Message-Id: <20261206024158.31959-1-roberhu001@163.com>
X-Mailer: git-send-email 2.17.1
X-CM-TRANSID: _____wBHDMx5yxRrHzm6MQ--.31468S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Gw48Ar15Cr48XrWkJFWDArb_yoWxZrc_XF
	yfuw4rCws0yF4v93W5ZF4DJFW3ArWkXr1DZw1UZ3yIy34UC34fCwsak343Jr15tFWavryx
	u348Aa1kJ39I9jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRRjg4UUUUUU==
X-CM-SenderInfo: purev2tkxqiii6rwjhhfrp/xtbC6BrwjGsUy3olPAAA3Z
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_184216_513283_06A270C8 
X-CRM114-Status: UNSURE (   5.52  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Add DT support for the AiLian MR-DHV3 V1.0 (Allwinner V3s) board
with onboard W25N01G SPI NAND.

Changes in v3:
- USB is host-only for onboard CM108B audio (mic + line-out); set
  dr_mode=host, enable ehci/ohci, drop unused ID detect GPIO
- Replace deprecated sunxi-common-regulators.dtsi with a board-local
  fixed vcc3v3 regulator
- Drop redundant mmc1 disabled override; sort nodes by address/label

Changes in v2:
- Include board hardware details in the commit messages
  (PCB silkscreen, SoC, SPI NAND, UART0) as requested by Chen-Yu.

Patch 1 adds the ailian vendor prefix and board compatible binding.
Patch 2 adds the board device tree.

Tested on MR-DHV3 hardware.


