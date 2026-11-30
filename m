Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10E0B606A320
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 06:19:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FZtB9Rbh;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nT1Bd82n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=O0v5ArXMW7bfT+IGbXaP5YzOTg1bdOp6RGk68PTjTQY=; b=FZtB9RbhUK6AoXQXtwsglBkxTs
	/wUuDOoK9aECUSYr+Mb4zxM/0t9PwFi6Ey7hmytHx7R5N0UnvQTFnKNAzQ/uO56q20+WG1qJfeQKG
	7G5ZVi4/C+pBXtXAlXkxHna9sOOQXPhg/YWBWT7Nl94bW4vLS9gXd7pddn7y2DYr++dK6HDFwI/WL
	97jipYbhVGIrjOnwBArOrhk+CMBbNUNobUK9ji8Pcb6nff9dof4CksB1Te8t7zlYdvc1ckwVcEYnM
	hcsqOSkDHBIheza0MnBCIFm7SURBBMSalDy3YIOiDOVEOTC2Cd+jGrjH1nvmQECW9RpkrB2C4qfE8
	Xzj6Xxgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXuj6-00000003P6q-3vV4;
	Mon, 30 Nov 2026 06:19:00 +0000
Received: from mail-dl1-x122c.google.com ([2607:f8b0:4864:20::122c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXuj4-00000003P5s-1657
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 06:18:59 +0000
Received: by mail-dl1-x122c.google.com with SMTP id a92af1059eb24-170135e43c7so1857161c88.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 22:18:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796019537; x=1796624337; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=O0v5ArXMW7bfT+IGbXaP5YzOTg1bdOp6RGk68PTjTQY=;
        b=nT1Bd82nYTYpHggnXx7zFbPMUw20myPYBz3TiD4Xajw5WFrVuXa0btKCTjZeOxtF0x
         6NbWmsxX6jkcUtz/ulP332KjmgRAUaHxws86WpqFbdcuQ3a4NlF0SX4jWmuUTn1Clpko
         ixNlGTv+o/1ezdWebRknxvA/QYssf5sZScDJXLo+vGPiCqrCoUj9ao76EGs7nQbL8u2L
         0cm2ffv/jcwE4+xNdJEINZTO+4e/M/TyKVwrMBWEq24pe3Y4ngIZcxjGBokkuQC3VEWy
         Dl9AZoox3Y3/Z2xe9+0zrQSlZLcfE4AuAfvhGebrta+HMyMXGwcQhpekAi1PUh30+czf
         AZLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796019537; x=1796624337;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O0v5ArXMW7bfT+IGbXaP5YzOTg1bdOp6RGk68PTjTQY=;
        b=ad1zhzDu4XM/8Jj8BYJE5NqEav6LOwDKOl6/fEwSWksoKSs3jkEGWdCtT7KL1zIYvn
         CHVOIrjWnzwv5jIZBFiGQz07g5DS3CQ21dDhX3CHvVBOQYwP63VOkCAlzK7RiSlDc1VM
         fHp6vFP5et9986QsyRiDe/lVdfu7VLiA4L5XSgOWBf6K7LlPCiyJJbf5actdlh5wcefZ
         PSTp+KtYNGfGb184r6zXQa5uld04V5ZE9kP63772rjRxBYSM3EQ3jrvc8AR+oAiRM8hF
         b4nYYhlQnFC4Cyxxc3BOvyKg2WSPG5mMymo0pcVdFq1lxDurl/9ZvmbikxnH+wxHyCwD
         ib2A==
X-Forwarded-Encrypted: i=1; AL+hErFA4L5WARvCCTfgR1mSenXik+4jvxRMfP8mrSHVEja6+HkOltFMK3e5oZ2ZSarlWDaFwhmUcjJQq1jhC/HfBqC0@lists.infradead.org
X-Gm-Message-State: APuU4Z9uO2Jt8bK7vSAjirSJvof/T6qd7TOkVcL8qFGvpJF/Vc9wTRzF
	Gk9DMg0BIRDPy7Co1KaJlNExf1TrqQeXcaEcl90dAiIjWJwE0rLKQNhx
X-Gm-Gg: AZFdTZe/gHwaXlJzEFcoJTNB11VXgXZtc5PNvlvHkcPBLVTEqRK8v9RwwRfFwKMK1nf
	aw+Be5jb27grtHU78hPSMVyRxInASlfVwYn0mmcMiZpfYJetr0OgeUAv3WdWwewaZcEJGvGZEko
	P905pnHjyxy+CoZUMWsddOu3KMin3V3FxGpySj/tSaoHddvZ/9NnA18AFY/GKHD0/lRoymnVnnQ
	0IggaubEfxIvj7Tp2Azxt9IGdlbn4Kpmup2KJZlvglcFe+4mhwvpIYvnR6S+tmfyaIh2B5YDy4Q
	x0j3smoU9Jzyg8hP+gc2wfIuApSUxcyqA4TLznmlgEL48yzdrUMIw8g4WJ/ygbnpvgoUjGF41zZ
	qtb6EL+QljDLnmhn7Lj9jDUPpy62mOtW9KkpgPvymZQoKKG16rYl9gUHHS0dnfDXn+928K2YcXe
	8GPdO7gLjh9nl225RrTSbOx+ITCShBBeX70VTSgmwngbc3twvvcn9sksqWqUtZmgzmia5yUEmy5
	mtZhdoD41G9+KgRURskO7QOcComMW/D4OEEbD3yVAqDcmCSXyS+dG80A0kpuXrab+IELj87cd4L
	zRj3aZJzLPexk+rRST7yRzcT3fp4+sSW7IRgXdAfRjf4
X-Received: by 2002:a05:701b:2817:b0:1b3:aceb:b8dd with SMTP id a92af1059eb24-1b556911012mr30368511c88.38.1796019536648;
        Sun, 29 Nov 2026 22:18:56 -0800 (PST)
Received: from localhost.localdomain ([183.82.31.95])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556829d31sm122120784c88.9.2026.11.29.22.18.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:18:56 -0800 (PST)
From: dineshkumarv85@gmail.com
To: Frank.Li@nxp.com,
	robh@kernel.org,
	krzk@kernel.org,
	conor.dooley@microchip.com,
	s.hauer@pengutronix.de
Cc: daniel.baluta@nxp.com,
	imx@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	kernel@pengutronix.de,
	festevam@gmail.com,
	Dinesh kumar v <dineshkumarv85@gmail.com>
Subject: [PATCH v6 0/3] arm64: dts: imx95: Add ADLINK LEC-iMX95 board support
Date: Mon, 30 Nov 2026 11:48:17 +0530
Message-Id: <20261130061820.66437-1-dineshkumarv85@gmail.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_221858_307795_83ACAC42 
X-CRM114-Status: GOOD (  12.18  )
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dinesh kumar v <dineshkumarv85@gmail.com>

This series adds Device Tree support for the ADLINK LEC-iMX95
SMARC 2.1 computer-on-module and the I-Pi SMARC Plus carrier
board, based on the NXP i.MX95 application processor.

The series includes:
 - Add ADLINK Technology vendor prefix.
 - Document the ADLINK LEC-iMX95 module and I-Pi SMARC Plus
   carrier board compatible strings.
 - Add Device Tree support for the LEC-iMX95 module and
   I-Pi SMARC Plus carrier board.

Changes in v6:
 - Clarify the hardware relationship between the LEC-iMX95
   SMARC module and the I-Pi SMARC Plus carrier board.
 - Clarify compatible string descriptions in the binding.
 - Update the binding commit message to explain the module
   and carrier board combination.
 - Update the DTS commit message to describe the module and
   carrier board split.
 - Add Acked-by from Krzysztof Kozlowski to the vendor-prefix patch.

Link: https://lore.kernel.org/r/20261126160102.52163-1-dinesh.v@adlinktech.com

Dinesh kumar v (3):
  dt-bindings: vendor-prefixes: Add ADLINK
  dt-bindings: arm: fsl: Add ADLINK LEC-iMX95
  arm64: dts: imx95: Add ADLINK LEC-iMX95 board support

 .../devicetree/bindings/arm/fsl.yaml          |   6 +
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 arch/arm64/boot/dts/freescale/Makefile        |   1 +
 .../dts/freescale/imx95-lec-ipi-smarc.dts     | 118 ++++
 arch/arm64/boot/dts/freescale/imx95-lec.dtsi  | 609 ++++++++++++++++++
 5 files changed, 736 insertions(+)
 create mode 100644 arch/arm64/boot/dts/freescale/imx95-lec-ipi-smarc.dts
 create mode 100644 arch/arm64/boot/dts/freescale/imx95-lec.dtsi

-- 
2.25.1


