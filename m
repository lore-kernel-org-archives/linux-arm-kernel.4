Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85AA7606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 07:46:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iCZfgBGe;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jLLC5lJg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=4/qMRjFT7nFlhmgT1l0HOYmI4pprfg/2rFa/Ho9VEiQ=; b=iCZfgBGe/w+RSmB49/Y7Aq/hfI
	SSdqbxSCvw09YNN95yacThviO/dtU59x19bKVYghnmlnug/+gn/9LaPAJJwzCTmFbFmse9Bi2t+Hb
	kD6P4UPCVTxcyAvdqdRdXn7PRoXrPyw9bUsYfvbTCtEfEOexfOF3XXhioX+xNSV4yg8zcco+c5DX+
	9w2ju0nLTgsZK9qe4HoIySFoi+4O0iFARm06RzD8aHUbr4v4sc/C1QhhJdLT+gpmZnwwsne5ChiTq
	PH6CvAnnzGfpBNnE15847JpbJ9wjvm9mUVSEZSta1BPKIe+2vsCUm1B3L4V0g6sKDsVvXKyKB6uOr
	I5XYdiWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCMx-0000000B8SH-2WZ3;
	Wed, 09 Dec 2026 07:45:50 +0000
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCM9-0000000B8L9-2c0A
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 07:45:37 +0000
Received: by mail-pl1-x629.google.com with SMTP id d9443c01a7336-2f0621eec70so5765565ad.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 23:44:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796802290; x=1797407090; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4/qMRjFT7nFlhmgT1l0HOYmI4pprfg/2rFa/Ho9VEiQ=;
        b=jLLC5lJgI3rggkXuMSvycaiUbPsiJUNGJjoQIGkVmho1Mg6esHhsL9+0qb2xKreRN4
         ItOfQTOkkOTZfZ9Ar0K1aG9lDaq8NNAjnqoIcywCxXAWYpnplBcb/b2neGfRJDpWgys9
         WZES1NPnCbdpgr+qxz2TbxAD6xzgjMrlxQ3ryE/PubPKqY2nPHyufS1/aAr41d4OEbrW
         jKDgfhcu+miQjYGO2xV/nuRYn/GRvzwRC9AjuTLU93zb+tnk1USz78aJhumeXTHQFxJY
         9pV0+O4HFxzslog1gA+gR/gLRHSvbxJWvgCao8DhF+ZQsx/FuXtLrq2exZqo95gCifYR
         9+PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796802290; x=1797407090;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4/qMRjFT7nFlhmgT1l0HOYmI4pprfg/2rFa/Ho9VEiQ=;
        b=NDHd66N5ACM1fzgnD5HdUx+QZikZFxuYDRRgPswNQrp7+cdqQZM5LpumNCdvwy+P+8
         ZUA76S93mDdarvk92fDvFA2k7OnGzsJKnevIBmdTXvIJe+Kgg7A7G7TYR+LS4PmcugFE
         cT2NAG5+eSYrBNJ5awehSiV0iy2hjRR4MwmatVMWJSK91sT0pHL0VCBV0MZhUhQE61TJ
         fQ9Y3Y+gF0/es9QE0uX+UfNK716s69NrqM2DVIVQk6urrs/kppudDjcm2sDDlLJUKgcY
         2ukzh4ZAtFRqwKStyKUxwnsvO620H0JspKd5V/gV+TOQIUZNl3YzUl435YO6RejxynaK
         FDRA==
X-Forwarded-Encrypted: i=1; AL+hErFG6vVfEMjeHql7zuWP8PYdUEIYsREzl4R1pjlWQvcL097TO75A0OkZjhFEv2RkZEkAiwn/M2+git224BlrvCiM@lists.infradead.org
X-Gm-Message-State: AB4q+uE2UDdsJLgJ+wvq/okP07Lpp5IasGPLQroz2atvoa/+8AcafL8j
	Ew0WpEF11H784c4CAFVQ00TK1OyouiVn04xS8Jz7XNEBVrSih9wiyJng
X-Gm-Gg: AZFdTZfiF09E/+cfDTmBIqvnzxY/oReIQND8dOi8R2Gc0xK0/LzFcswydrKbc/zjcgG
	qi2BbbpryxYvQ2g4wCSSxPLDJ2E20yYPF3iWwygIrtfJpeqm9gbzHEEA6YcNqCiDswvuPmzALpk
	pHqmKu8bgkgZML3dhpY7XTGTqRwXtnywae+E/C07gcNvhOb9wFLdK6u6BFVpl3bkDsEQ7Gi1JDJ
	La3vXCWZQ4muricFTP0GuSzzY0ApTr5ENt2iN0EHSy0qWUGK2frpUZHxd+g4SsD8pUSZybFKhai
	cLlhWizo0ruODGNlY1njYJYx1yx0eT1XjbwcsjXUtATXYGKGyykmn6LRiY37caRt2BhrEpWgtin
	I2zSXfk0WWtMQ5UNtOOuIRvdZXRqF4fh0bOnYLEv8bzQzBXSJ0tJ7Do1/zinRnadaqX8XvIN9mI
	km5B1W34MySLo4cMzr4KdZOkeMzIeevpCymaQcUHzMGI1tRY3mmmxfH7yjGL7cyqGNe17jF0Tiq
	XZMS3SqHhTttqhSFeIbbGTYlTvl1PnGrNij1rdD4sDbU//AtRsPJUxyR3XKSYoY8AtRqaChDFnn
	2horRKxZqwHX/tun+8nm1hO6cbwqDo9e4I2usTx5DmrELyX3EeGxUTXrc30vBSqG4ea8D4j50Xd
	O3seyQ4YPAqk=
X-Received: by 2002:a17:903:291:b0:2e9:8ef0:cf6c with SMTP id d9443c01a7336-2f42c53fba1mr21116295ad.26.1796802289881;
        Tue, 08 Dec 2026 23:44:49 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3de2f9sm10265935ad.45.2026.12.08.23.44.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:44:49 -0800 (PST)
From: Zi-Yu Chen <zychennvt@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Zi-Yu Chen <zychennvt@gmail.com>
Subject: [PATCH v13 0/3] i2c: ma35d1: Add support for MA35D1 I2C controller
Date: Wed,  9 Dec 2026 15:44:38 +0800
Message-Id: <20261209074441.2726458-1-zychennvt@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_234454_155962_06329988 
X-CRM114-Status: GOOD (  12.30  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds support for the I2C controller found in the Nuvoton
MA35D1 SoC. The driver supports controller mode, optional target mode,
and runtime power management, and is intended for single-master buses.
Multi-master arbitration is not part of this series and can be added
separately.

The implementation has been tested on the Nuvoton MA35D1 SOM board.

Signed-off-by: Zi-Yu Chen <zychennvt@gmail.com>
---
Changes in v13:
	- Use devm_reset_control_get_exclusive_deasserted() (Philipp).
	- Use DIV_ROUND_UP() for the clock divider (Andi).
	- Fix target-mode races and recovery paths: issue STO on bus error,
	quiesce the IRQ in unreg_target(), and send I2C_SLAVE_STOP on
	target data NACK.
	- Drop the arbitration-lost target handling (0x68/0xB0) and the
	redundant zero-length write case.
	- Misc cleanups, including I2C_FUNC_SLAVE and the Kconfig wording.
	v12: https://lore.kernel.org/all/20261016010448.324856-1-zychennvt@gmail.com/

Changes in v12:
	- Synchronize IRQs while initializing transfer state and issuing START.
	- Clear wake-up control if enabling IRQ wake fails.
	v11: https://lore.kernel.org/all/20261001075101.489660-1-zychennvt@gmail.com/

Zi-Yu Chen (3):
  dt-bindings: i2c: nuvoton,ma35d1-i2c: Add MA35D1 I2C controller
  i2c: ma35d1: Add Nuvoton MA35D1 I2C driver support
  arm64: dts: nuvoton: Add I2C nodes for MA35D1 SoC

 .../bindings/i2c/nuvoton,ma35d1-i2c.yaml      |  63 ++
 .../boot/dts/nuvoton/ma35d1-som-256m.dts      |  20 +
 arch/arm64/boot/dts/nuvoton/ma35d1.dtsi       |  72 ++
 drivers/i2c/busses/Kconfig                    |  13 +
 drivers/i2c/busses/Makefile                   |   1 +
 drivers/i2c/busses/i2c-ma35d1.c               | 774 ++++++++++++++++++
 6 files changed, 943 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/i2c/nuvoton,ma35d1-i2c.yaml
 create mode 100644 drivers/i2c/busses/i2c-ma35d1.c

-- 
2.34.1


