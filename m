Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97845606A685
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 21:40:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IZSCrC3W;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YaPaWpuh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=sUurxLPe59vqCjRivSWMS+khW+VbrlBJZAvIGLesDc0=; b=IZSCrC3W6yNOka5/cowll1NYWa
	I9sqoIps3EcSkUIkrJMveIcSHEFLsjOG6XqN1u9fO6q4xDPm/44mw6fX6rS6ws34TvqA1OpeHESn1
	2zyxDddEcVm2FZQf9hVMrNVmWGu64UMrVafjuiYtapTVf0oGD2C4a7/4q3qPSm+uvnbhM7GIFt+E+
	iZxGbzADadWy9DdJwc0mm6qLPMFbV3+DwsCI+7lOrR/LJVoYshQ1ovPIG3RiPS2S4BgUE8SACo5cx
	p7emw2tYEEzmLokcRSFTuz3ZHDiKfZTwPlZqJ7Xr2RHclUk8T9+bPCSbI9jM0Av0xIElU2u8kXe+g
	iD1EWEzA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdwjS-0000000FFCT-0uM3;
	Wed, 16 Dec 2026 21:40:18 +0000
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdwjP-0000000FFBg-1u5a
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 21:40:16 +0000
Received: by mail-ej1-x632.google.com with SMTP id a640c23a62f3a-c553eed3da8so14891566b.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 13:40:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797457213; x=1798062013; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sUurxLPe59vqCjRivSWMS+khW+VbrlBJZAvIGLesDc0=;
        b=YaPaWpuhJUVPZbXxQBQl6FihZtvrgiZHQpNerY4eS2BeGRpIiGJ7O2yI8Uk3IZz6M+
         DcWVAVbIlHOdhuFieQpDY3T5ZLZCX6qbucA/cZk3ekl/NcTr0M6V35Z2P1HsLQQnHy1R
         2v6+6nCo5dNJXLFr5UYb/XRwWPil781eJHwxG8+UmZ6GvaB2by6lDn+tCzxR1NoOqff/
         mgAnrmwrFUPZcxNZIcpP48V8gPO9lbBua0vpg5AUFHtJm6HmkTWcA00mRkMZBY66/DwU
         hHKMxGu5tsvYyM9Pw0xhZ9j4cdCFXr8ZfJnGFoMz7jXgpk55kwKDY83RR9NSAe9yMSvm
         XAYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457213; x=1798062013;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sUurxLPe59vqCjRivSWMS+khW+VbrlBJZAvIGLesDc0=;
        b=GU0mUDOGNZXNqoYub4NVUc5loG54kisCfkCOAY4pLvF035QwpGYF6SNkl00SuMR795
         6AYkR2fnJL8Gd8TVAhOhIdUyIlcsPZXMOdLh3PAHpotuWXEI0Ny5WNwZSPr7OPi2gE+D
         QHGhR2UwVv0s+AbF0PcGe6ra6BKgq8c6PlQi4XuLp8dRcJfiOlo5pb5RDk7/xHbjpUMe
         9uv/8imClUf4spqu286Rm21QmYGfLlPdGt6HQw1HDZ1Y3VLYCk8XzXRd3QCuYnFxhkC0
         it7RD5g5wHrxaUHRol8i69wXMy5infCrduIOlTGBjBAvQoRFzggbXaNc0fffQa87DorE
         sDiQ==
X-Forwarded-Encrypted: i=1; AL+hErHuidFhcjH/aKBN+e6mLsSWEde9JnX+z+yPZVFGRowFN+oYtf7KrWGe9cw9HZCTwDIJ/0JUFm444svgjoykZsrw@lists.infradead.org
X-Gm-Message-State: AB4q+uGIXTHcQX33WHT6KQrmju6sI2sThNzhuexLw/wXh4xSUINf2peI
	r7byzuZzlQ4sBO83+RKN8jy52Y8jWF09/qExnsQUoyRm2abYwb6UlsRU
X-Gm-Gg: AZFdTZdfb0zs5w51KK6dJJFZkJP7gblbyAJtIH1b97MGTkiOHYUai2ZvESe0gsGeEIQ
	BnFQbr02iasNW/iBAsQt3yD1tPdV4Q4SKoRluI616AmVLO/54JLE0xmiU3Esnqf5F5mPNEtYNJZ
	mR9M4cuDIkBlpfHOUKK8d3e75pLFjDYf23+p1reuSsrZ/9EVl78gvJ8TnmGulYq3upDADBTOiQ0
	tAFNH7cDSpxtu+XXvdxIm99hv8SbwSpzrpfL+ua7+xDBdm60wzG8FIit5J2LWXmMnxg1QwwFOwj
	B2MITt6n0SjeaGvyDKCRPXIogMOXaFuTV6wh8SYgxdEHwVTv1r9VbZdV+clk12MzVqPTzA9tJoj
	+eZ6HzcVEgfXNgw9GYW6Q8J/sVNLqu8Yoe/ZDKotOsL+4IKFMCidsadBRTNuIWfe/gkRxvxnQMC
	A1qy2q4Ll/Dbh+V+9PAc+VJVCTX9ZgrGYORJk/XA/YR1r4GGrcWLMAKrX7MtKm93V8gmaOuRWDN
	Ejp3OxGAEhHSDtVf8r72LKI+sZk9NHoqBjfygc2UGqLd0F3Aqgc6gflpyJ/O3k2Nst0vqU0/HD3
	gxjCCqTTQw9Mkmav6O9rEiG04sxyrcu3bfpjPNmn4MzV/h2dOg==
X-Received: by 2002:a17:907:608d:b0:c55:dfe7:45d5 with SMTP id a640c23a62f3a-c567517d445mr295769466b.41.1797457213300;
        Wed, 16 Dec 2026 13:40:13 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae302sm115115766b.6.2026.12.16.13.40.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:40:12 -0800 (PST)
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
	Rajashekar Hudumula <rajashekar.hudumula@broadcom.com>,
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
Subject: [PATCH net-next v5 0/2] Add Broadcom BCMBCA SYSTEMPORT driver
Date: Wed, 16 Dec 2026 22:40:10 +0100
Message-ID: <20261216214012.273316-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_134015_524674_283207A0 
X-CRM114-Status: GOOD (  20.56  )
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

Tested on RT-AX56U: v4 on the WAN port with iperf3 TCP 940 Mbit/s both
directions. v5 on the LAN SYSTEMPORT (with my local switch patches):
iperf3 TCP with the router as endpoint, RX 909 / TX 620 Mbit/s, a 20 MB
HTTP download with the right sha256, ping up to 1500 bytes, max MTU,
10x link down/up and reboot with the interfaces up.

Changes since v4 (all from Sashiko):
- add a .shutdown callback, so the DMA is stopped before kexec
- open: stop the DMA before the rings are allocated, so a DMA that does
  not stop does not leak the new rings
- when the rings are leaked, orphan the TX skbs
- RX: enable the 2 byte pad after the RSB (RBUF_4B_ALGN), the IP header
  is now 4 byte aligned; RSB mode field is 2 bits
- do not set RXCHK_SKIP_FCS, UniMAC strips the FCS
- do not set the EEE/PM bits in TOPCTRL_PM_CNTL, no EEE support yet
- read-backs before the reset and flush delays with readl()
- probe: use the resource from devm_platform_get_and_ioremap_resource()

Changes since v3:
- stop: if the DMA does not stop, do not free the rings (leak them)
- stop: disable TX queue again after TX NAPI is off, stop it before
  register_netdev()
- RX: read RDMA_PINDEX with readl() for ordering, reset the descriptor
  status when the old buffer is reused
- UniMAC reset: do not keep an old SW_RESET bit, read back before the
  delay, same for the TOPCTRL flush
- stats: use u64_stats_t
- Kconfig: fix the name of the SYSTEMPORT driver in the help text
- all from Sashiko; add Conor's Ack on 1/2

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

v4: https://lore.kernel.org/all/20261213104515.2030408-1-wafgo01@gmail.com/
v3: https://lore.kernel.org/all/20261209080642.24787-1-wafgo01@gmail.com/
v2: https://lore.kernel.org/all/20261206193516.136771-1-wafgo01@gmail.com/

Wadim Mueller (2):
  dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
  net: ethernet: broadcom: Add BCMBCA SYSTEMPORT driver

 .../net/brcm,bcm47622-systemport.yaml         |   75 +
 MAINTAINERS                                   |    7 +
 drivers/net/ethernet/broadcom/Kconfig         |   13 +
 drivers/net/ethernet/broadcom/Makefile        |    1 +
 .../net/ethernet/broadcom/bcmbca_sysport.c    | 1230 +++++++++++++++++
 5 files changed, 1326 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
 create mode 100644 drivers/net/ethernet/broadcom/bcmbca_sysport.c


base-commit: b7b7a42a794cd3db87b993dd6ae806271a039263
-- 
2.56.1


