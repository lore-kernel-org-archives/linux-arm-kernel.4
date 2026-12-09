Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 157BF606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 08:08:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BPdFFqyB;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u9+hnr7A
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=7NvURvLgqXYTXB9ag9nBjbXJfL4OGT95b6a9FoSpTCU=; b=BPdFFqyBy+V7lTGsEsWPKV0Wxj
	KedAUwi3nQEJyAP9SOvYH6BybF60U5VeGkI1/cSptH18507svEC692ijjkyzWINhtRGAJR4QlLKZm
	kFfwyQzwsiuqYu5fQ6Y3a/TRqX15L59cc+eaf9yWYeGS70XwVorWnLHGvB8WHWWLSzI46LwzkjPI4
	o7HGASqLhJtBpGoIcgdc6vY7CiIjXl9w5w+fcl8EuKAVUM0XAgQnucnKIda0Apvxm7R4XtkvZGZGq
	wLmm/hMnkv0F+NcT+9Wh9jsg4C/xjfXg0doRme7oL1tGiDk5vsgPmAIcke3kZDpMHDIRVzf/f8IdU
	r1etMllg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCiP-0000000BAnX-3lyg;
	Wed, 09 Dec 2026 08:07:53 +0000
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbChM-0000000BAdB-2nGQ
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 08:06:59 +0000
Received: by mail-ej1-x632.google.com with SMTP id a640c23a62f3a-c525b413cceso87895566b.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 00:06:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796803605; x=1797408405; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7NvURvLgqXYTXB9ag9nBjbXJfL4OGT95b6a9FoSpTCU=;
        b=u9+hnr7AUIHhOfwigw4XlHp2HUJgRn367I9OrqQj8K1oyPpYbGVlWnqx4cgLRT3Cff
         Y/4qXpobXYF7r0V6Cli5KHS7tJc0ahjzXbF8tH1E3v7yw+UoHor2Lob3F2yFFEaNLCI/
         2v9tu9SBSh80lj8yVWmpRuX9hGAjZO4i6PXwawc3+2npbabsDLnsfQkxoEWIM8URku2u
         uW9lhaG6NwB4wHt/wMjCFZnl62Eb8ehfQINDQTK9usOoQdOblXwYnj7ewZOXZIb6sMWu
         I5+UTNPH6EXm6IFrT8A6+PWNDPTdzRQWwlo7SmW8yCwQKc911D4rzCjfloCSdv1Og3wk
         dCog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803605; x=1797408405;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7NvURvLgqXYTXB9ag9nBjbXJfL4OGT95b6a9FoSpTCU=;
        b=Px+hdsiqrpruxRwk8aQ2bnswX6OqCU/xRu/FJO9Lo281BShlwDtKj+nBhvYiWGH4hs
         J5QXmb9jXO3OkiEB/YDdyoRknKr//uMmldrmTRDK7Z2l2y1mQaZpTZs2t79XIbLkb/46
         NCaUubf1AC7lkvzgh2qIF2/e4WOLnhfFDrEEvrKrNBbZnzPZFha+UqbM86MxlRBp10ov
         c1p8dChvVTL8UdAEPrJXCJOhyS9EEIspAnwzPOk5HvRNKUxrXCi9RAId/EYYU933/ZhS
         c2mZOAqWJyb5RKjhcmqg8F12WB9lPaNF+3wnknKXeV+2NKIHMjsDQojsiYZ9f+gok9pN
         cauA==
X-Forwarded-Encrypted: i=1; AL+hErGrTubzzii+Y0PC00ntOs+6N7pEydi5iWpQPEVt8fUl3PVXd3/xCWHOuleGcDd1TeH1uWFhgiq8uH6hLnId80pR@lists.infradead.org
X-Gm-Message-State: AB4q+uHsLqOhiCTifFZZPCVlJ8dFImXcX3TqtpHhawhE6brY9JXFlcGj
	wPa/VKAvusEES/CfvR3e26qiaduxkXw/0un1BNJHGw50hF50m73RjIuc
X-Gm-Gg: AZFdTZdh/yYZdenFnnTSMIkeGiDwPxMqXdtApmCtn55QomXW72znX3Ur/uJsrSOWS47
	W7AanWlA/cumJMIyEVmaTPOhv0438K6tYnSVw5exO2jc39S/mfic18CainS3F/j+5GxGR50kGem
	prFW9GlA3ZqkMgmg9zgrCS2fNVRP2yW6LXQnkLbmFdxFiwT40ZfLFxXF6z80haKBtJS1JCGdUiP
	1YLbWI6Q/0TPT8A7FV1u15k3lPwK2iOn7QljtQlwcG4u6laGX9bzZheupbsTpl7mRI55S5/aXkn
	TvCS1wRg8P6yiFn4veCl64LaH1PjZJzCt1Lm8PVfzR/I11N9d+iuA3bJKBH0XRCmUs2kQCDbh0f
	ctpQFiiDn08mhXr4jJKT2f0M99lWnCq89p6K4gHSjdGGCzTjLuck1FUQfXH9Z2NdBkhfQVWJRky
	Z+JNYay6O8IKbgx5xGWXffdZjoOXqVUbMxzuFc6bKIYAKkyUMZUsd7p5hUYsTvrZrbsahcoaT/w
	Woeaqt04gT+Zn7O4B+W64OwBYQh22Zmd6J4Lf8HitwQPnQSb4H3/1ifIuhRfw1994GYFb/7j8jE
	VlSV86RjGoMbTB6z0jCWMiklpmU=
X-Received: by 2002:a17:906:4348:b0:c55:8c17:3798 with SMTP id a640c23a62f3a-c55965dd926mr106378966b.33.1796803605319;
        Wed, 09 Dec 2026 00:06:45 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:bfe9:2afd:b7e0:2df])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf8543sm58164366b.45.2026.12.09.00.06.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:06:44 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Russell King <linux@armlinux.org.uk>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH net-next v3 0/2] Add Broadcom BCMBCA SYSTEMPORT driver
Date: Wed,  9 Dec 2026 09:06:40 +0100
Message-ID: <20261209080642.24787-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_000648_778035_D9B5BBFA 
X-CRM114-Status: GOOD (  14.01  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is a driver for the SYSTEMPORT Ethernet controller in BCM47622
(BCM6755 on ASUS RT-AX56U). UniMAC is like in bcmsysport, but the DMA
engine is different, so it is a new driver.

Tested on RT-AX56U WAN port: iperf3 TCP 940 Mbit/s both directions,
ping up to 1500 bytes, MTU change, link down/up. With my local LAN
patches I also tested routing and NAT between WAN and LAN at about 1G
line rate.

Changes since v2:
- RX: do not drop frames with RSB byte 0x0e bit 0 set. It is not an
  error bit, v2 dropped all TCP frames (ping still worked)
- probe: stop the DMA left running by CFE after a network boot
- RX/TX NAPI: ack the interrupt before the last ring check (Sashiko)
- TX: fix tx_cons ordering with smp_store_release/load_acquire, drop
  too long skbs, try_stop on a full ring (Sashiko)
- lock UMAC_CMD read-modify-write (Sashiko)
- set max_mtu, RSB and frame must fit into one RX buffer
- name the IRQs <ifname>-rx/-tx
- binding: describe the interrupt router, drop the mdio node from the
  example, BCM6755 uses the BCM47622 compatible (Conor Dooley)

v2: https://lore.kernel.org/all/20261206193516.136771-1-wafgo01@gmail.com/

Wadim Mueller (2):
  dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
  net: ethernet: broadcom: Add BCMBCA SYSTEMPORT driver

 .../net/brcm,bcm47622-systemport.yaml         |   75 ++
 MAINTAINERS                                   |    7 +
 drivers/net/ethernet/broadcom/Kconfig         |   13 +
 drivers/net/ethernet/broadcom/Makefile        |    1 +
 .../net/ethernet/broadcom/bcmbca_sysport.c    | 1185 +++++++++++++++++
 5 files changed, 1281 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
 create mode 100644 drivers/net/ethernet/broadcom/bcmbca_sysport.c


base-commit: 32f501970f1d0449b2f30e037de77afc8adc0689
-- 
2.56.1


