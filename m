Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D377606A680
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 11:34:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uQ4HNIcV;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O9EvfWaz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=GErLkXABkW2d9aicota1gXFAnz2H6VRWG31eP4p0lDc=; b=uQ4HNIcV1gmG3xETtseXBvzNWq
	pyn7j4JfN/aI52JKBiW0Oi5SP6N7DVQ4k8OdmWsYLLZDzUnaLw4wfGaYABB9kF+tfIWbkF6fvItJ4
	Q6HQZEydCXemVZQERBMwROhGr0MLj7Iv+r0VarvrHffl4NpaAJ46UyXLRxdfQwIRuZQKlA57xnOWf
	3hvrygSjXi/3NeascACT7ED2MF/A0xvIvn/V572hX+E3nb/vxJF/tKuOfIaafZoIqrZ6w/m1cDhNn
	S+suwp2B8eGmGfbfuHtTRwcOjdDEAZ6rK2v9XRJ4EqRVjpQBU97qdk0lcmACiy1euJNMa1aCpt8Re
	RcDdNptA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchqT-00000004ivE-12Kn;
	Sun, 13 Dec 2026 11:34:25 +0000
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchqQ-00000004iu2-128G
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 11:34:23 +0000
Received: by mail-ej1-x62d.google.com with SMTP id a640c23a62f3a-c525b413cceso355255066b.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 03:34:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161660; x=1797766460; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GErLkXABkW2d9aicota1gXFAnz2H6VRWG31eP4p0lDc=;
        b=O9EvfWaz96BX5hUGdwdf+vMGhT97JbTlwROwrdcVyK49EXpi8+cgj88U10invFp0hr
         1E+X2crNjlAmeR5ymjmfugB1NLm4jFc0w5G40UNh6q/QT3lVFBy91OfMvA6kZjdusJyt
         NaJH9mSMxqBbbzF0NFD9+jH/SM678gKrwMwss14CnZuACkS/YmZThGabHBooj4CCzQNG
         5OQc7s05rNqsElqJkA98NOpZpCG0SMlGgvyvHH0PU9zs7JYZ0H1zpiad2/iH3WlwTPRf
         6llS64L6bTT/H/PvusESDLVj0nJG6UJuwz3xGw4jBii+IvxKlq14Fum1yN5imu/Gcw8V
         WTxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161660; x=1797766460;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GErLkXABkW2d9aicota1gXFAnz2H6VRWG31eP4p0lDc=;
        b=TCXN4nGlCLHqtz570k5PSHwn1w2x445+xVgvO761kW0JMw4VkP1we5gJl+ZMaPBNoK
         qTidNr5WpaDrwZp0NtzvsAR7TCbcxp0mHftNSnNwpyj8xzjOQbIQGZyb/WaYkfdeMpFp
         TJ5AwJa9SGcs77hH8nfLuwNmrI/7ckZgsHDWXTHJycicFfjk4p7N7zmkeChTILjkQDt4
         qYB+G6fmnB7+b3GzMiovvhxhyDSaPjr5Cw3pokfZypKXinaj0+WYB7MBiKoAxHasmWmp
         QCwcYMMT5oho+h2ID51Cd54NP1FGPlZHvKe1xVd/uZydZujh1PIFlGg1l8pwhPGgt9D1
         cbOA==
X-Forwarded-Encrypted: i=1; AL+hErHUuksKs2pKHYxDLqFczYUTjOeqU6o9seD/tqxKPYC+gC2wsPsPXWuTkqAo5O57lk/y+4lJFqXna6Y/3+U7JEt9@lists.infradead.org
X-Gm-Message-State: AB4q+uEMgEtv6q4lllXsp0CpD8qwFUhK70PewV/2hoZpiAYc/UZgd7eG
	1bKv18hVzHKTOTETv5A5NvxYm6Ez8L882P3uF6fHNEszTvCUL8NdbL5D
X-Gm-Gg: AZFdTZe46Rut5CWVUbxTZXYc8KZJOYNNTY/Lho/zU33R4vZ78x4NC1cdLnQOb4Dai3N
	T6O8lDqNz+e0UI3oFYmC6jSubWeirn/ldCN3iN4MRXWDbcOciaI/UBYY09WTUojspiBGgmfCSO7
	dOFU7AeGc32KQcFmwkgdEsfHkIoEelWnNG617t8efOHeMi0XpdFZbr8nSUb5Af8SHbrm955ssHh
	IVEdgaBDQevba6EKg3UEcsWQpPpvgPFF5PGmEvhB+jueeDsxUq+XNBfuQgREjJpj9l93l6kh9n1
	UBQ5VL7G+zFJvz12MQT+hkgMhbQ9hx/AxrDMlcjl7uFQmnuBepCbko+saprPBvBTIT1Cc9EyikS
	J8tAqq17KK6zZQQxGaT0a+y1C+306KeTEbRZCzwBrbJEEieKqWSrTfW+IgBURPCXGLA7bN3YhD3
	xUTg4WU9DA0NnEYlaOl5gkYX8Ad69oXPMNRp2U7cJ8Nak319ATdMUoerL2bbzaDwjsoDeyq7FU2
	TseRTIZz0ZRJx0ibnckYb8z5qtVm4af4fAsEMaiVu7x+hd+qIxp5GgiHnWtRE4Vw7z2v2HXEd9h
	7XoisJgpdv7KBLoL8muUtccql6EmB2gBwGsj01FQBiQ3Uvg=
X-Received: by 2002:a17:907:9494:b0:c55:a19e:e2b8 with SMTP id a640c23a62f3a-c55edd851f6mr235775066b.40.1797161660131;
        Sun, 13 Dec 2026 03:34:20 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601788edfsm58122666b.13.2026.12.13.03.34.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:19 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 00/25] wifi: brcmax: Add driver for the BCM47622 802.11ax MAC
Date: Sun, 13 Dec 2026 12:33:35 +0100
Message-ID: <20261213113411.2139181-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_033422_339436_1E6BCEE2 
X-CRM114-Status: GOOD (  20.65  )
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

This RFC adds brcmax, a new SoftMAC driver for the two 802.11ax d11
cores (rev 130) inside the Broadcom BCM47622 family. I use the BCM6755
in the ASUS RT-AX56U. Slice 0 is a 2x2 2.4 GHz core, slice 1 a 2x2
5 GHz core. Both have an ACPHY rev 51 with a 20704 radio and sit on an
embedded bcma bus. There is no firmware CPU, the host runs the MAC
like brcmsmac does. The vendor uses the closed wl.ko.
I wrote the driver from reverse engineering of the vendor wl.ko
(disassembly) and from register dumps of the running vendor driver on
the same board. No vendor source code was used.

What works on both slices:
- AP mode with hardware beacons and station mode (one interface per
  slice)
- HT, VHT and HE-SU (AP only) rates with minstrel_ht, 80 MHz on 5 GHz
- A-MPDU TX, RX block ack, one TX fifo per access category
- hardware CCMP keys, multicast after the DTIM beacon
- channel change inside the band
- hardware TX power control with the mac80211 power limit
- monitor mode with the signal per frame

Not done: HE and power save as a station, MU-MIMO, OFDMA,
beamforming, radar detection, scan of the other band (each slice has
one fixed band).

I tested it on the RT-AX56U against an OpenWrt station (MT7981) with
WPA2. TCP through the router: 5 GHz HE80 2x2 about 375 Mbit/s up and
275 Mbit/s down, 2.4 GHz HT20 about 98 / 85 Mbit/s. AP up/down,
rebind and kmemleak loops are clean.

Firmware: the driver needs brcm/bcm47622-d11.bin. It holds the
microcode and initvals from the vendor wl.ko and the PHY and radio
init data of the vendor driver (as op lists for a small interpreter,
not as C tables). The format is described in ucode.c. I build the
file with my own scripts from the RT-AX56U firmware, but I can not
share it. Arend, would Broadcom be open to put it into linux-firmware?

Questions for this RFC:
- Is a new driver below brcm80211/ fine, and the name brcmax?
- Is it ok to keep the PHY init data in the firmware file?

Structure:
- 1-3: bcm-pmb power domains for the two WLAN slices
- 4-5: brcm,bus-axi binding to DT schema, BCM47622 WLAN subsystem
- 6-13: bcma support for the embedded WLAN bus and d11 rev 130
- 14-15: DT nodes. They apply on top of my series "ARM: bcmbca: Add
  BCM47622 and ASUS RT-AX56U" (v4), see the prerequisite IDs below.
  The other patches also apply to net-next.
- 16-25: the driver, split by file to make the review easier. It
  builds with the last patch.

Wadim Mueller (25):
  pmdomain: bcm: bcm-pmb: Move SoC specific data into a struct
  dt-bindings: power: brcm,bcm-pmb: Add BCM47622
  pmdomain: bcm: bcm-pmb: Add BCM47622 WLAN domains
  dt-bindings: bus: Convert brcm,bus-axi to DT schema
  dt-bindings: bus: brcm,bus-axi: Add BCM47622 WLAN subsystem
  bcma: host_soc: Add support for an embedded WLAN bus
  bcma: Translate core addresses through the bus ranges
  bcma: scan: Fix core revisions of 128 and above
  bcma: scan: Skip cores with slave port at address 0
  bcma: Add BCM63178 chip ID
  bcma: Reset the second master wrapper
  bcma: core: Pulse FGC after reset on d11 rev 128 to 132
  bcma: host_soc: Add BCM47622 WLAN bus
  ARM: dts: broadcom: bcm47622: Add #address-cells to the GIC
  ARM: dts: broadcom: bcm47622: Add PMB and WLAN buses
  wifi: brcmax: add headers for the BCM47622 802.11ax driver
  wifi: brcmax: add core, firmware and microcode loading
  wifi: brcmax: add PHY and 20704 radio init
  wifi: brcmax: add RX calibrations and noise measurement
  wifi: brcmax: add TX power control
  wifi: brcmax: add DMA, buffer memory and RX status ring
  wifi: brcmax: add MAC control, beacons and keys
  wifi: brcmax: add TX path and rate entries
  wifi: brcmax: add mac80211 support and debugfs
  wifi: brcmax: add Kconfig, Makefile and MAINTAINERS entry

 .../devicetree/bindings/bus/brcm,bus-axi.txt  |  53 -
 .../devicetree/bindings/bus/brcm,bus-axi.yaml | 161 +++
 .../bindings/power/brcm,bcm-pmb.yaml          |  11 +
 MAINTAINERS                                   |   7 +
 arch/arm/boot/dts/broadcom/bcm47622.dtsi      |  38 +
 .../dts/broadcom/bcm6755-asus-rt-ax56u.dts    |   8 +
 drivers/bcma/Kconfig                          |   4 +-
 drivers/bcma/core.c                           |  91 +-
 drivers/bcma/driver_chipcommon.c              |   7 +-
 drivers/bcma/driver_chipcommon_pmu.c          |   3 +
 drivers/bcma/host_soc.c                       |  50 +
 drivers/bcma/main.c                           |  30 +-
 drivers/bcma/scan.c                           |  79 +-
 drivers/net/wireless/broadcom/Makefile        |   1 +
 .../net/wireless/broadcom/brcm80211/Kconfig   |  14 +
 .../net/wireless/broadcom/brcm80211/Makefile  |   1 +
 .../broadcom/brcm80211/brcmax/Makefile        |   6 +
 .../broadcom/brcm80211/brcmax/beacon.c        | 214 ++++
 .../wireless/broadcom/brcm80211/brcmax/bmc.c  | 177 ++++
 .../broadcom/brcm80211/brcmax/brcmax.h        | 441 ++++++++
 .../wireless/broadcom/brcm80211/brcmax/cal.c  | 705 +++++++++++++
 .../wireless/broadcom/brcm80211/brcmax/core.c | 233 +++++
 .../broadcom/brcm80211/brcmax/debugfs.c       | 269 +++++
 .../wireless/broadcom/brcm80211/brcmax/dma.c  | 219 ++++
 .../broadcom/brcm80211/brcmax/iqcal.c         | 396 +++++++
 .../wireless/broadcom/brcm80211/brcmax/key.c  | 122 +++
 .../wireless/broadcom/brcm80211/brcmax/mac.c  | 390 +++++++
 .../broadcom/brcm80211/brcmax/mac80211.c      | 737 +++++++++++++
 .../broadcom/brcm80211/brcmax/noise.c         | 316 ++++++
 .../wireless/broadcom/brcm80211/brcmax/phy.c  | 176 ++++
 .../broadcom/brcm80211/brcmax/phy_ac.c        | 321 ++++++
 .../broadcom/brcm80211/brcmax/radio20704.c    | 636 +++++++++++
 .../wireless/broadcom/brcm80211/brcmax/rate.c | 552 ++++++++++
 .../wireless/broadcom/brcm80211/brcmax/regs.h | 222 ++++
 .../broadcom/brcm80211/brcmax/rxhdr.h         |  54 +
 .../wireless/broadcom/brcm80211/brcmax/seq.c  | 313 ++++++
 .../wireless/broadcom/brcm80211/brcmax/shm.c  |  24 +
 .../wireless/broadcom/brcm80211/brcmax/sts.c  | 199 ++++
 .../wireless/broadcom/brcm80211/brcmax/tpc.c  | 457 ++++++++
 .../wireless/broadcom/brcm80211/brcmax/tx.c   | 987 ++++++++++++++++++
 .../broadcom/brcm80211/brcmax/ucode.c         | 204 ++++
 drivers/pmdomain/bcm/bcm-pmb.c                | 270 ++++-
 include/dt-bindings/soc/bcm-pmb.h             |   2 +
 include/linux/bcma/bcma.h                     |  15 +
 44 files changed, 9097 insertions(+), 118 deletions(-)
 delete mode 100644 Documentation/devicetree/bindings/bus/brcm,bus-axi.txt
 create mode 100644 Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/Makefile
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/beacon.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/bmc.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/brcmax.h
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/cal.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/core.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/debugfs.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/dma.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/iqcal.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/key.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/mac.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/mac80211.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/noise.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/phy.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/phy_ac.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/radio20704.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/rate.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/regs.h
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/rxhdr.h
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/seq.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/shm.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/sts.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/tpc.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/tx.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/ucode.c


base-commit: 7e987df82b4e02d4c742dfdf4185593cc0536302
prerequisite-patch-id: fa57f49dce9a06e296351ad8cd6a8276cb335e6f
prerequisite-patch-id: 778e52b5260b8115cff2ab3ac419b666c9557a61
prerequisite-patch-id: 8fe12b26c9f4e791154653fe2a8549b65e7944ad
-- 
2.56.1


