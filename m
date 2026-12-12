Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3D21606A325
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 06:26:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DLOj5qxM;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=lfneHQdd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Date:Cc:To:From:Subject:Message-ID:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=r1+YiVt8Y2/qm30DNw6NXDuh/xhJQyHOUbWPW+Mo5co=; b=DLOj5qxMo19fi8sswfoLJmq74m
	tpoo2HsHz49+TpBLnOFs/SJRjZjKsdxKIGSHLAN94rbCkcQnTZBZ3SRU1WzAk7GRoOgyrb13YvH4l
	Fb/4saP57jDoyLq4DGuB1iJu55RXO6SBsDSX1keLXSyTQyb45YFosHpeTD1Bmk4r9eVvGBbjXhaCY
	HB9QoY+si/TZNGzRIyUPsC/9gOOdZwU8Ia+50KCiaqIbRs0G+8wTerB38YFisM2P8x8XKeu8sbyiH
	6ZzCB0yy+SaWuAWxeRm/jPYx1mnsefHFKTRn2N72oXZbepGU61Wxuzwy30le5edp8yuVZugEXTigy
	j55jj/NQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcGYj-00000002aUH-3uZB;
	Sat, 12 Dec 2026 06:26:17 +0000
Received: from pi.codeconstruct.com.au ([203.29.241.158] helo=codeconstruct.com.au)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcGYg-00000002aTj-1slt
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 06:26:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1797056772;
	bh=r1+YiVt8Y2/qm30DNw6NXDuh/xhJQyHOUbWPW+Mo5co=;
	h=Subject:From:To:Cc:Date;
	b=lfneHQddcYW27JLXyZ7wS9jLU4T5kmMWzSQFAujiGAhJHbZa+82GzOCn5aLhLn00s
	 08rP7eqVWwom8WLHSrrBSIPL4odJ+1EhBvTyBkf1IUTFFdDbfZFYAxFPcNVi2cVvv3
	 fSC3DjGKEdNcI26C+gE1dcnPoT9hamq/mcDBirrakoVf7eRy0RFvFUqpaVEFwS2X+5
	 WkZal3D2t6d8emNOnrg0PdnkDNf2wXmLUwoUX/yBkeNyympE4dZ3ShQOOrHGHyLLvR
	 U7ID0JvcCwlnGrxH+WVpG5v4YMuW5QRgZnlX/juvkFvYQjpfnpgFyoNke5HkjfuUwm
	 WOns0EI0QDv8A==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 041A160866;
	Sat, 12 Dec 2026 14:26:11 +0800 (AWST)
Message-ID: <740a32b8d72393b93eaf0c5aa6942589358d7684.camel@codeconstruct.com.au>
Subject: [GIT PULL] nuvoton: First batch of arm64 devicetree changes for v7.5
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: soc@lists.linux.dev
Cc: linux-arm-kernel@lists.infradead.org, openbmc@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, Joel Stanley <joel@jms.id.au>
Date: Sat, 12 Dec 2026 16:56:11 +1030
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_222614_684033_6B355E3D 
X-CRM114-Status: UNSURE (   7.61  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello SoC maintainers,

We have added the NuMaker MA35D DTS from Miquel this time around, with
some other smaller additions to the broader MA35D support.

Please pull!

Andrew

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4=
:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/bmc/linux.git tags/nuvoto=
n-arm64-7.5-devicetree-0

for you to fetch changes up to 16f04d7fb5ed4ba7f83228dc061e9ed8a63e7959:

  arm64: dts: nuvoton: Add WDT node for MA35D1 SoC (2026-12-10 12:02:10 +10=
30)

----------------------------------------------------------------
nuvoton: First batch of arm64 devicetree changes for v7.5

New platforms:

- NuMaker

  Nuvoton MA35D SoC is used on the NuMaker SoM, itself plugged onto a carri=
er
  board labelled NuMaker.

Updated platforms:

- MA35D1: Add CAN, QSPI and WDT nodes

----------------------------------------------------------------
Miquel Raynal (3):
      dt-bindings: nuvoton: Add NuMaker compatible
      arm64: dts: nuvoton: Add QSPI0 node
      arm64: dts: nuvoton: Add NuMaker board

Zi-Yu Chen (2):
      arm64: dts: nuvoton: ma35d1: add CAN nodes
      arm64: dts: nuvoton: Add WDT node for MA35D1 SoC

 .../bindings/arm/nuvoton/nuvoton,ma35d1.yaml       |  6 +-
 arch/arm64/boot/dts/nuvoton/Makefile               |  1 +
 arch/arm64/boot/dts/nuvoton/ma35d1-numaker.dts     | 42 ++++++++++++
 arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts    | 32 +++++++++-
 arch/arm64/boot/dts/nuvoton/ma35d1.dtsi            | 74 ++++++++++++++++++=
++++
 5 files changed, 153 insertions(+), 2 deletions(-)
 create mode 100644 arch/arm64/boot/dts/nuvoton/ma35d1-numaker.dts

