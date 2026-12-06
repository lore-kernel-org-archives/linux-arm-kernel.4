Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BC37606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 19:35:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AuPmjvBt;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dp9RuG7r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=dIOyqDSNq0LDBaOHEZ2/y3GRV6e225lRzaXgJ4MHG+Y=; b=AuPmjvBtHFV4sAMX7Ktgzigtw0
	zH/pmmMytxSOk9qApW3Ak3w0WeYRnH8mPO4LIAmGVqhgHakJ7EpdmyUB1yJl07sMGXZbuxTC5GxoD
	fqoFluu0UqxuEuT5pDzTzJU0i0dDoEOW9j4MF45WrsoADAtwymFDCGywFhIQwubzioCN5SAnkyc+m
	KlCjqO9CFAK+hY0hB579Ig5T1mapTN6gS4EXIayzTTS3sA2DhRGt3UdLbkWF/r1AH67l7GyTIGGMI
	0HNplWyPU7uPcurx84tJwU7D3Z/E9z9Eg7QcjnJmNBxEozeQj8dPxiP2Uu1d6ix+kue5kG1WWfPzb
	z/uZ/TvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaI1A-000000040Bj-1ji0;
	Sun, 06 Dec 2026 19:35:28 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaI15-000000040AH-22S2
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 19:35:26 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so22414885e9.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 11:35:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796585721; x=1797190521; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dIOyqDSNq0LDBaOHEZ2/y3GRV6e225lRzaXgJ4MHG+Y=;
        b=Dp9RuG7rBK40whtw7z8pvGKpxFML5dKXnQTZNFCb0MfIehWUAIadA85Z8m6tMwaEqQ
         XyAG5HrzlzPj3RUxHj3F43qVUc1o9xKYW2xQlXHnrgOu/BUBQuO/iokuAvmnGlA887RP
         5rGrM65prTZEb3rUk+3Zif1OvtH3QBosA4uh5Oq8MFriQYucghosW1RuJung4vvaJY4W
         mDWN+EnmeCa/wl7JhzP1MW63MeY5Z3Tbkh/mhLP/BkUWGVxe+l5nt8YrmTJXNlGcO7YU
         uclolAsyAZR3UJ1AciL/ZZt1z/4O4mgCFdDIEYp+d2nQRAr1U7LdFHSglGLdJORQDbIg
         oogQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796585721; x=1797190521;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dIOyqDSNq0LDBaOHEZ2/y3GRV6e225lRzaXgJ4MHG+Y=;
        b=ql7tNOPCTlVgknoxvzouS2pTFd2b9Xgjs4a/iJPshOb7sauRJliRHqbY/idOiyfbpV
         h92xiSoJBfGvfDNG7dOvTEWb8F8jeSfj1NfLlYYH/0Y9cTQGes0pFlYbNgQIm2gwwpB5
         T4edOmOgxw0MVZWKnp0KEB2S4mvyIyNYUFrq/wvLS+qZNUFKoGSE087vq+Z3kABeUaX+
         eJfUHJrRo/JTCAb7H6D+qDgvUuWUPQuhwUvgMG06dQi2IUXZiuQIWzWTble+0nzK91sU
         mwtgebXjyDARdl8cQiG5QTb1T8ZG5wdu0EsVZbnzULm+d6J8UL5KeiKwXyTqjc1rkxtS
         KXfQ==
X-Forwarded-Encrypted: i=1; AL+hErFV7GPMrFjlvOrrrGauf46IkL4mpkZuUbAbkLqIDt46mIXfJElIrkVdCFUdJnpqA+Ly8Zso8meOxvKP3sboUDWJ@lists.infradead.org
X-Gm-Message-State: APuU4Z+XOnxk/F/kSm4XwEfO09hhSwrC9n2CO62pvxxyH7sUIpLMa079
	c9WPgkmIUO24zbwlGBTtPLqGNteDvMH9weI8IBlts7jsNHBmlrD1t7bU
X-Gm-Gg: AZFdTZc5iwuqQAMXztE+u2DhUUDvatmYlQ66IUjsnvrBhRlnzVlMvWpFutZZ/FJskzh
	qHaZQlZK75E7H91JbKrrByizGVskJ2hUjVldwM0TfEwS4KmTC9lUPp1HnPmSa8SE2zEyrrIazUZ
	Ioj8gghPpISiF8l+DmYKJWE8fLwlrlc3bjGcvOYgXB+PGqQDiLDyKDHAOsQLO2597w/BKwBEYFB
	caRhVc8u2zpxTBLBKvJOuckjnjVcnoV3C7/NjLDCaf7GFfdTFinQTEU4wbDMItPsvVG4KEHEzkj
	UmtWYsZtw1AlFtoDdvGSLKXIueVNNIf7VPcqs8CNrHaHbQDMYAK1d2eUvROLdRATZj+jVj2Qt0E
	OKPRpFAIUgzFhjzA18zjjvB6CwjK+zaQP0XW7x7ECL9F/OPrhIAR0ayXaig6dJeLnEZq/dVlQ2W
	c7O6f11nY8RMMDUeq7JTA1VWvsTR6VJpASDhhHynFZW8F6xOZcq/qIQnSpBPUVWuRCxyEs07Zdy
	hkR44cGqIqPuFvhq25RdMij16d1iRmK5Xg+IFeoLs0jL7qvv1G0XEhWpHzEvDMtoacB6NCjElkJ
	Q17ZP9TPkPntH1zB2mLaF4wSng==
X-Received: by 2002:a05:600c:6306:b0:4a5:75d2:c104 with SMTP id 5b1f17b1804b1-4bbeb8b9319mr161143455e9.22.1796585721446;
        Sun, 06 Dec 2026 11:35:21 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d2f5494205sm12617021f8f.6.2026.12.06.11.35.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 11:35:21 -0800 (PST)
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
Subject: [PATCH net-next v2 0/2] Add Broadcom BCMBCA SYSTEMPORT driver
Date: Sun,  6 Dec 2026 20:35:14 +0100
Message-ID: <20261206193516.136771-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_113524_740627_5CC6AA35 
X-CRM114-Status: GOOD (  13.97  )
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
family SoCs (BCM6755 on ASUS RT-AX56U).

UniMAC is the same as in bcmsysport, but the DMA engine is different
(DDR descriptor rings, 32 byte RX status block, other register layout).
So I made a new driver and share only unimac.h, like genet and
bcm4908_enet do. Only one RX and one TX ring, no Broadcom tag yet.

Tested on the WAN port of RT-AX56U with a local DTS node: ping with
small and 1500 byte frames, oversized frames, MTU change, link down/up,
MAC address from NVMEM. The DTS node comes with the board series when
this binding is accepted.

Changes since RFC v1:
- binding: all six interrupts with names, fix the example (Jie Feng)
- RX: check length, SOP/EOP and error bits from the status block, drop
  truncated oversized frames (Jie Feng)
- add ndo_change_mtu, ndo_get_stats64, ndo_set_rx_mode (promisc only)
- reset UniMAC before stopping TDMA, a pause frame can stall it (Jie Feng)
- fix interrupt ack ordering, mask all INTRL2 banks, IRQ_NONE if idle
- NET_SKB_PAD headroom, max frame length includes FCS
- remove tx_lock, use netif_txq_maybe_stop()/netif_txq_completed_wake()
- named register fields, fix RXCHK/MISC_CNTL masks, error path in
  hw_init
- TX NAPI: no completion with budget 0, dma_rmb() after index reads

ethtool -C (coalescing) I would like to add in a follow-up.

The vendor driver is only available as binary objects, I used Ghidra
to understand the DMA setup and the RX status block.

Thanks to Florian Fainelli, Jie Feng and the Sashiko review.

v1: https://lore.kernel.org/all/20261204143652.386911-1-wafgo01@gmail.com/

Wadim Mueller (2):
  dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
  net: ethernet: broadcom: Add BCMBCA SYSTEMPORT driver

 .../net/brcm,bcm47622-systemport.yaml         |   81 ++
 MAINTAINERS                                   |    7 +
 drivers/net/ethernet/broadcom/Kconfig         |   13 +
 drivers/net/ethernet/broadcom/Makefile        |    1 +
 .../net/ethernet/broadcom/bcmbca_sysport.c    | 1143 +++++++++++++++++
 5 files changed, 1245 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
 create mode 100644 drivers/net/ethernet/broadcom/bcmbca_sysport.c


base-commit: 76c4fde2458287eb92924f35fe7888e5fc427ed5
-- 
2.56.1


