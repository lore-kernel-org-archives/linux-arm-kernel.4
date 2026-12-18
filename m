Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94DC3606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 15:42:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TCxLO8c2;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NWnp0JuO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=8b9Ufo8qBKHZCe1/18299j3OJp6FMTeOCi7MvSx4VG4=; b=TCxLO8c2v0JpXRLuE4mtnmug9Z
	LeBweq5Ae2DgvecKT1X5v+92Lk+2PDag0+kg4JIkBeJ+2ejjvFM9SekTwo3JGETl1PoSXNhaG3Zhv
	5hA/1IAX7qCGu1wFTPwPRxa0Knh8ZIFiu/QumkZj9PAXUKbvhM+dIeaBHyBzikAE6oFhUgw6Ve9ju
	CTC68y+ncW+GHpxB1Bach6Zzu9L/Az2EzMVVqBQsNyVy6BrXV/g21LEhvUJKKYflb35ugd00Ls9Fj
	qZVZOG7I7BrSbjzS1sGHXT2JaxkbJZiic0jn+Zxae+aV3hivSKiAcizekw72xPqrr8ye1jIbq1j1o
	KUfG1SNQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xea6I-00000002xXz-2Nt8;
	Fri, 18 Dec 2026 15:42:30 +0000
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xea6E-00000002xW7-1d5C
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 15:42:29 +0000
Received: by mail-ej1-x630.google.com with SMTP id a640c23a62f3a-c566eb60272so356885566b.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 07:42:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797608544; x=1798213344; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8b9Ufo8qBKHZCe1/18299j3OJp6FMTeOCi7MvSx4VG4=;
        b=NWnp0JuOE8sN9jk4thbSY0AytAqn39wr9ZgGiF0MVkWtLLWhSikdHdg+WJSXR4ZNmD
         tubRTgJ1JQ/SM9HmNiJRt+N02KSsCbLvnqNtVrEFC6q0dmH4lKtSipbBZd/eWfNMj+Or
         IR19CUuVk9VlZHECoE7jAD/MbuW2mIa0Q9ryBu91vU97Tkz+zzej+xbJeIifAkcU0H5H
         /y/lALf3CtNlARaxvraJHBdPElFpU+mibgYMrPAbiel2u1yrM9Mht177c4xceybrRNc0
         Pt36RYL5Rm/+7RR2AnWjTjHe2UfMQW8p2azvNS6EBvDeDQTRaxSaoGX1gQIq7NxVXMBY
         1iKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797608544; x=1798213344;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8b9Ufo8qBKHZCe1/18299j3OJp6FMTeOCi7MvSx4VG4=;
        b=dvnQfcZTITqvocXysyAK1omwWclBIZ1eJFFXr4cngHsPIDpvII70+aETL4agZedEdt
         BYBfoQkWnOKRZGu07GNlZIpUbUNHLJeccEFt2YEAmQZsq/lhWBwTpf1M1wxYyS65RBHp
         ohJeC7eNiY71m3K3drFJQ+TR83tc8NVNpeDvDi0f6ziVfMtkZPHxZenTtGzcht5WkBny
         9+0uH2Vygwg73VfhG+WIvCYdcjtlX4ShL9Cgz0ZLlFUzDQO9WI21+SoFfjYyyV6GQYA9
         b7ISA/HhyTROvFi0DUvqJKBkAaVFhzh7+o+M71jTgO+dGexfmoEM+EEyIUw4h86E5AOA
         75Gw==
X-Forwarded-Encrypted: i=1; AL+hErFMBcqnXACOD9lili+QD3ELnkZEG5GRoKFetAKVHKXwzml/NHcWoRVlGP+mDhaOquShWVQskDcxGwiuoO3QEI8H@lists.infradead.org
X-Gm-Message-State: AB4q+uFyYQnc3+N4Y0knkViI2PzH8Q9C17miZLEhrQ6nDIzj7cCJjH+F
	zwh9t2QVr/DnF6EIJQRhekrWRZw9h7aETjCl/poiZnzeqTpuV0WxZr3h
X-Gm-Gg: AZFdTZd1ZQ8LLQdFi01qIkvfjTJ5tbf0QSrA5ln55CXGNsxA4A2+YP3BQysE6BdqsS4
	MfeTJ9TzEdz9fzihaB5xa3wVTXlZc8tq5U+OKy+GlZS00E7UfGmEcKilc4X+zLTJ+5OrTqfUDeZ
	q/R/pzp912TEUq/jqFihlCLQH7b9Hc1AVmLOEKNCNIghAGfMJMyA22fbl5UhpSQakOA6oJOwaDQ
	SeXwjBedMfzfRYrM1DZxuBnoDWZSGiB7UYCdrnJuB97csEapnlEG+17eVb7doZGaC2nxQoPLxn7
	vNTwn84mC69NRkN7GPuGqezZ2tBabemubTzbSsPXzOya+xS3yGV8aN4RdkRUvxxNwt6Xcfy/8WG
	IZIhfs8FWepFTQBqfB1rjh1ULVEnmAOQhxxArq0P0q6IfuWfXceuAezQ1Nua+/dA0j8r1VtffYo
	iT8dSo3H7wQKwTrJGSxjUjPCDzhulbztUbSIE18r5cAtAK14+2bR9eiUvBaFbrVOgRhrzPcJg37
	rHOEF4hdSlHrRd0XAiTOFtTXVCIaizMQepF56s3QeTcJaTzDVtvvkCoVYaZkXntC1M/6ZHTgsDG
	s/PBuRVP5WUlUEF1Iun9ZOfjazERpEoKDlaDa/+yPJj3lCNzvukwXw40KXSEdB5cpdKSgzOFI+R
	x
X-Received: by 2002:a17:906:d555:b0:c51:24a7:deb7 with SMTP id a640c23a62f3a-c56a3273134mr439746266b.3.1797608543862;
        Fri, 18 Dec 2026 07:42:23 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c578e59b47fsm47778066b.32.2026.12.18.07.42.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:42:23 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] arm64: dts: broadcom: bcmbca: add TP-Link Archer AX11000 v1
Date: Fri, 18 Dec 2026 16:42:15 +0100
Message-ID: <20261218154217.559880-1-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_074226_458500_7DB70DA7 
X-CRM114-Status: GOOD (  13.38  )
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

The TP-Link Archer AX11000 v1 is a router with a BCM4908, 1 GiB of RAM,
512 MiB of NAND, three BCM43684 Wi-Fi chips on PCIe and an LP55231 LED
controller on I2C. As on the Archer AX6000 v1 [1], four of its eight LAN
sockets are on the SoC's switch and the other four on a BCM53134, and the
2.5G WAN socket is on a BCM54991E PHY.

This series describes the same parts as the AX6000 v1 series: the
buttons, USB, the four LAN sockets on the SoC's switch, and the bootloader
and firmware partitions of the NAND. The WAN port, the BCM53134, PCIe and
Bluetooth need the same driver changes as on the AX6000 v1 and will follow
with them. The LP55231 has a driver, but which LED each of its nine
channels drives on this board is not known yet.

The LAN labels follow the case, as on the AX6000 v1: socket 1 is switch
port 3.

Port 7 of the switch is not described; with commit acd017c2d4b7 ("net:
dsa: bcm_sf2: don't warn when BCM4908 port 7 is not used") in net-next,
bcm_sf2 probes without a warning.

Tested on the router with an OpenWrt build of Linux 6.18.67 that carries
out-of-tree bcm4908 patches (bcm_sf2 and bcm4908_enet among them, and the
port 7 fix above), booting a DTB built from these files and the
bcm4908.dtsi of devicetree-arm64/next, byte for byte the DTB that
dtbs_check builds: the board boots from NAND, the NAND partitions are
found, the four LAN ports register as lan1 to lan4 on switch ports 3 to 0,
TCP between the router and a host on one of its LAN ports ran at 941
Mbit/s from the router and 889 Mbit/s to it (one iperf3 stream each way,
with the router as one end), and the EHCI, OHCI and xHCI controllers
register. Each of the four buttons was pressed and reported the key code
of its node, through OpenWrt's gpio-button-hotplug, which binds to gpio-
keys-polled. A USB 2.0 stick enumerated at high speed through EHCI in the
Type-A socket; in the Type-C socket it did so with the DTB of the OpenWrt
port, which has the same USB nodes. dt_binding_check reports nothing for
brcm,bcmbca.yaml and dtbs_check nothing for the new DTB; with W=1, dtc
shows only the unit_address_vs_reg warning on /soc that bcm4908.dtsi gives
every BCM4908 board.

[1] https://lore.kernel.org/all/20261202100006.157858-1-kudzo51@gmail.com/

Kordian Chmielewski (2):
  dt-bindings: arm64: bcmbca: Add TP-Link Archer AX11000 v1 based on
    BCM4908
  arm64: dts: broadcom: bcmbca: bcm4908: Add DT for TP-Link Archer
    AX11000 v1

 .../bindings/arm/bcm/brcm,bcmbca.yaml         |   1 +
 arch/arm64/boot/dts/broadcom/bcmbca/Makefile  |   1 +
 .../bcm4908-tplink-archer-ax11000-v1.dts      | 113 ++++++++++++++++++
 3 files changed, 115 insertions(+)
 create mode 100644 arch/arm64/boot/dts/broadcom/bcmbca/bcm4908-tplink-archer-ax11000-v1.dts


base-commit: 5922e72ae0d52c4776094ec1068993d1f1647697
-- 
2.56.1


