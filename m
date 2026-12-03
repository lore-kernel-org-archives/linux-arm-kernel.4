Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92926606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 02:46:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ajRaXEsk;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ctLRJru2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=sfonlJfdd8SqIYCFkZbXSVH2NFN+YOgaRb68OR9Hsyk=; b=ajRaXEskmUguqWkg+Ei0xXnkO/
	2/rwTxY7630okpTeO52Y5okwC7WLRD60M114kOJGNV7HDZGYNbJCgjxac8Fi+BNAVheOfLbln+b13
	30DKk2W2xp8Farwd0pwlgKw61JVlBSggAZVaTxWWYaDIULdooLxcmzh5jLWAxfn9rbmcR03ItizE8
	Z0tpkAaef4qPUxbnztKx3V9AzJCTLG13CCt7ihDhqLGo7fCj3xDPDx71eu+vHMhBp/0uad1Fyvtcr
	7QrRYJDTBLL7ytOcRtsZ/MCxKptciqZ99fW4REANuLVJf5maoMBMPeqYTCcm5rjx/wcEu2AOb8hey
	ZC6aBMaw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYwpj-0000000DGvt-1s2N;
	Thu, 03 Dec 2026 02:46:07 +0000
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYwpe-0000000DGtE-3pLr
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 02:46:05 +0000
Received: by mail-dy1-x1332.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso10715001eec.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 18:46:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796265961; x=1796870761; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sfonlJfdd8SqIYCFkZbXSVH2NFN+YOgaRb68OR9Hsyk=;
        b=ctLRJru2XTl4QR6Gsaw7OD0utVypJSW5XZ3UyiXU+Zvc4svKanma1T1QT4T2t8v1Po
         HnpCsi9pVvx/ovL+PJQAWr4M2CGCWmrNul3OAJZHTZoBDDDlVL6iu6qiey1zai0pg3Lc
         t+9CswBcHuGTZ+oQ507RJlp1fav8GXjPiGBOJS6PxbAEDF1j7EOmA85BnzxfODIlWWCK
         eWLV0T8NMiK9Zze7TiEAw1Tm+w9U7VMxq8/6LMAEJuByxnZa7uExdhinszSU3VaLFjA8
         oL5S8D2Xn+elaTTN04o1CQC94iDxoAINLsDPKd69LgLxRVwHtKOGIFwcOrtS8Ho5w1JG
         Bh0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796265961; x=1796870761;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sfonlJfdd8SqIYCFkZbXSVH2NFN+YOgaRb68OR9Hsyk=;
        b=j3i3RBEFLqWuJekKKiVTPEgl5W7CD3NrLOsaLrgMCNm0N8Ay2UH6j9wp193EiHqCf+
         peHOroEktf7imqqmh/v4VSMshqgr/jIgQFKvjoa8myGtyH2sv0/G0QrlikmwRurw6S38
         +eyIU9BQuDTIvXHb3V+9AFxxCMnYueMIKrzQ1a2xYAOdzoeVQtM5LU569zkgsOhZ4yWg
         RRxTfRUxDwfG/PtWQ38LFydP6+viW7reyBMPgkRsWTI/lJ+vGl0PeUGHJXb4yeJDwK8Q
         iv3phnQTmaBbVttpTdfwJVNL5xGdOQdL0Ivq5xl7W0WLNyxxcafviJqKqjeTrDaewL3y
         GOkA==
X-Forwarded-Encrypted: i=1; AL+hErF1moQb20PnACDu3etAk9SPqsGIQSyw14/QqrCWRqCd0sZ7WWH2wnzGsXeIiJhZUFF8ThmkONnfplqdIBKST52/@lists.infradead.org
X-Gm-Message-State: APuU4Z+zfgY68WMGPODPfpYyiibFGhSgET+KBL/TeEdpp+6AGGtOYjA5
	Fvpu+xBKAKoTD9WeTuSPQDgyjCg8sE9VbPPGt68H/tbOeHYe8PMgH/z/
X-Gm-Gg: AZFdTZcHNHh9bBvBukNLuWTPUiSRpp0d4fn979nzzWq/ShHMOGyuuYa/4ey1ZmyxCca
	scq+X9NOVu2RRcVl5hI68OHGYN0MPG13i5YNOLi2WI/pbUgnQebb2bQfSEzukIWLlcvtH0MIlot
	4cEU/eQKaTCGUBd3XI5myN27uQuCEVo88peQsWrRxVxfghFIJ9UBMWUaR1pToXjGX840t/aYo9n
	A55dV5yABwJb8dn7O0HYS6dMb+BTJymMd7y6qpk9T3tomGaViPmlkryZ9b/sLkSP1l5SGN8Lp5A
	P8JQD5FLfCie1hM8/O1LouptYpECSZiVgWrOCLBYWoc3uf1NntOd4TWgQ+0WxOY10qDniSUkGW0
	9mlaCdrfp0ziyfyqYOx2SqKzm4tvKzjvOyVXClACMAt4L8+cf/wH15cQagWljEX+zc2F62By/SP
	pFlvGw13LsE8EE58hU/E6N92LU2LOGs54EIMkciSnzlwpbuqs2Mm59paVKJbbTbmaasWubI1HX7
	zVp5F1qvRrLT7T5ORelK/LGUECv3AOT/RQMognSDe7eyeYeeD0Q3wBtW/EjFOFinLJVGZoQ/J5b
	7mP/k4rbjhw5HM7ZBzA+Oy5ymJ7I7R5XXo9colhPVC8Vluo5MN7Cz5c=
X-Received: by 2002:a05:693c:415c:20b0:386:c4f1:bbdb with SMTP id 5a478bee46e88-386c4f1d23dmr34056237eec.21.1796265961242;
        Wed, 02 Dec 2026 18:46:01 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c090:400::5:6099])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567ea2cc5sm110161104eec.29.2026.12.02.18.46.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:46:00 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	Andre Przywara <andre.przywara@arm.com>,
	Alastair D'Silva <alastair@d-silva.org>,
	Norman Herms <dockseed@proton.me>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH v4 0/3] pinctrl: sunxi: number the IRQ banks from the first one that has IRQs
Date: Thu,  3 Dec 2026 02:43:34 +0000
Message-ID: <20261203024338.13729-1-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_184602_970160_12B3056D 
X-CRM114-Status: GOOD (  12.72  )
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The DT pinctrl helper numbers the first IRQ bank 1 on SoCs without
PortA. The A523 got a DT interrupt for its unimplemented PA bank to work
around that, the A733 would need the same, and on both PK is written
past the end of irq_array.

Number the IRQ banks from the first one that has IRQs, map them to the
hardware with irq_bank_map on the A523 and A733, and drop the PA
interrupt from the binding and the A523 DT. The B288 (IRQ banks on PB,
PD, PF and PG) then needs no made-up interrupt.

v4:
- rebased on the pinctrl fixes branch, where the A733 no longer sets
  irq_read_needs_mux
- 1/3: only start counting the IRQ banks at -1, comment the A523 and
  A733 maps, and explain both in the commit message (Andre)
- 2/3, 3/3: add Fixes tags, reword 3/3 (Andre)
- add the review and test tags

v3 RESEND:
- rebased on v7.4-rc1, no changes
- add Rob's ack on 2/3

v3:
- apply irq_bank_map to the A733 register layout too (Sashiko)

v2:
- give the A523 and A733 an irq_bank_map, and drop the PA interrupt
  from the binding and the A523 DT

Pablo Mazzini (3):
  pinctrl: sunxi: dt: number the IRQ banks from the first one that has
    IRQs
  dt-bindings: pinctrl: sun55i-a523: one interrupt per implemented bank
  arm64: dts: allwinner: a523: drop the PA GPIO interrupt

 .../bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml   | 8 ++++----
 arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi            | 3 +--
 drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c               | 6 +++++-
 drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c               | 6 +++++-
 drivers/pinctrl/sunxi/pinctrl-sunxi-dt.c                  | 4 ++--
 drivers/pinctrl/sunxi/pinctrl-sunxi.h                     | 7 ++++---
 6 files changed, 21 insertions(+), 13 deletions(-)


base-commit: 5ae02132d8038b5290a21e05c0fa5376472c191a
-- 
2.52.1


