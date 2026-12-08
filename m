Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48183606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 07:32:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fin8FYUh;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=CfvN1wG1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=+MvJ36p/JRetrF4cW3D85tGQ9iwKovkXMNSXFStq8Fc=; b=fin8FYUha3ycWGpDCEi1CUDlwb
	bFgqumRQR8yJkOLjR2OnQ5ttuM7ijR0pnZpnh4pKNZfehGuS2QquivQZ4odcYY1a81YmqBrsLOxYa
	WlCZ9YkETkdVG3LpflcLNmM3dPVjBBTBqO59hHrAh4qSqQnO6Skf90QUhoyRErUHodQuojzKBl1md
	Q7Pa1Ge2JtQcj8/v3YZ5sC02Ulp2F09PqTZJpCnR40CALQ8e+YHjEzZtxvf8gfWt+Df8foNN7haWg
	Seu72Xwc+LDFGx0ShnZkxLmvMVpvmUy/EBmZ8U6GvrcjSsO1jmOLr6zFTugzrNeXMJXpx6q+Fwf51
	4YeKLQ6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xapg9-00000008Oh7-0ATv;
	Tue, 08 Dec 2026 07:32:01 +0000
Received: from stravinsky.debian.org ([2001:41b8:202:deb::311:108])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xapg6-00000008OgH-3L3w
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 07:32:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=+MvJ36p/JRetrF4cW3D85tGQ9iwKovkXMNSXFStq8Fc=; b=CfvN1wG11E1JFPaylS1blK+Who
	SFh+bRm+cG4SmdFilOdMCbvH58b2pddqp1VyFDr9bAeUo5pB3BrS+yCUpflCxVaqB7/+ZOyxKBwgj
	hwafvYm2IC7Upijzi0uW1g5cM+C4TyXydrgIdPee8DYlieXoLLlrTKHx5kOu/pEwNtiV5qWoTjH1K
	pWmZNSe30MyOqFwhMJNlJ2kd03YSab3gnhtrUzZYKzUDIYNx5MTwLmab28bRYc1kUM5KR3kCbB4Z3
	rEh6A2p9k9FKf214gSIcaVGedXFBmqTIlp83PoW8s9ex4EHRcX3IL3nMhAh5v/FxLvpQh5FdHeoGZ
	/QT/GWgw==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xapfz-0061r3-1x;
	Tue, 08 Dec 2026 07:31:52 +0000
From: Emfox Zhou <emfox@debian.org>
To: linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	arnd@arndb.de,
	daniel@thingy.jp,
	romain.perier@gmail.com
Subject: [PATCH 0/4] arm64: mstar: add the M7642 SoC and the FFALCON 65S535D Pro
Date: Tue,  8 Dec 2026 15:31:40 +0800
Message-ID: <20261208073144.2257688-1-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Debian-User: emfox
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_233158_858099_6BEC6A83 
X-CRM114-Status: GOOD (  16.18  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

M7642 is the TV SoC that MStar designed and that MediaTek sells as the
MT9652. The vendor kernel, the system image and the running Android all
call it m7642, so the "mstar" prefix is used rather than "mediatek"; the
two are the same part.

The board is the FFALCON 65S535D Pro, a 65 inch 4K television from
FFALCON, which sells its sets under the TCL FFALCON brand; the retail
box names this one He6. TCL is FFALCON's largest shareholder but FFALCON
is a separate company, and the "tcl" prefix is already taken in the
vendor prefix registry by Toby Churchill Ltd, so the board uses
"ffalcon".

This series adds the platform and describes only what mainline can drive
today:

  - four Cortex-A73 cores with PSCI.
  - a GIC-400, distributor at 0x16001000 and CPU interface at
    0x16002000.
  - the architected timer at 12 MHz.
  - the console, an 8250 at 0x1f201300 with a 123 MHz input clock. Its
    register stride is eight bytes, so it uses reg-shift = <3>, as the
    existing SigmaStar trees do
    (arch/arm/boot/dts/sigmastar/mstar-v7.dtsi). The reg-shift schema
    currently allows only 0..2, so dtbs_check flags this value; that
    file has the same one.

Everything else is deliberately absent. eMMC and USB have drivers that
work on this board, but they are bring-up quality and need cleaning up
before they can be submitted; ethernet receives but does not transmit
yet; and clocks, pinctrl and the display controller have no driver yet.
The nodes will come with the drivers. The vendor device tree describes
all of it in 23 kB and none of that is copied here. There is a second
UART on the SoC; it is left out because its interrupt number has not
been verified on hardware.

Tested on the board. The image used this tree as its built-in device
tree (this bootloader hands over a vendor tree from a raw partition,
which is easier to leave untouched during bring-up). It came up to
userspace with no eth0, as expected.

Emfox Zhou (4):
  dt-bindings: vendor-prefixes: add FFalcon Technology
  dt-bindings: arm: mstar: add the M7642 and the FFALCON 65S535D Pro
  arm64: dts: mstar: add the M7642 SoC
  arm64: dts: mstar: add the FFALCON 65S535D Pro

 .../devicetree/bindings/arm/mstar/mstar.yaml  |  6 ++
 .../devicetree/bindings/vendor-prefixes.yaml  |  2 +
 MAINTAINERS                                   |  6 ++
 arch/arm64/Kconfig.platforms                  | 14 ++++
 arch/arm64/boot/dts/Makefile                  |  1 +
 arch/arm64/boot/dts/mstar/Makefile            |  2 +
 .../dts/mstar/m7642-ffalcon-65s535d-pro.dts   | 45 +++++++++++
 arch/arm64/boot/dts/mstar/m7642.dtsi          | 80 +++++++++++++++++++
 8 files changed, 156 insertions(+)
 create mode 100644 arch/arm64/boot/dts/mstar/Makefile
 create mode 100644 arch/arm64/boot/dts/mstar/m7642-ffalcon-65s535d-pro.dts
 create mode 100644 arch/arm64/boot/dts/mstar/m7642.dtsi


base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c

