Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAA9F606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 20:49:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1oXafdxf;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qkvumybd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=YsuZp7u9AnYG/8askYsxv54R5n8vbjaTDLNb5ASvVfA=; b=1oXafdxfXyofFr1O+ass3Egw40
	hP2RnJbZ+BlmaOcN0XaPmC1ZXKdlstPK5etXmE7fQh2YdoJ5sPGi4lVNtPLnP2Ddn3wofa+Kss8H1
	siGgOftyADcedrvmG77CPEogvC9ZgZNekuYWtoYjzNyZXRU4DI1RWMGLaS3IP6ckhAL2KT3GJN8xM
	Y/u0/BSodm+/eITpINkaJg3BspFpnlFIxIcTvhGOtZG5g0wnSI80oIGqEzvd87BdBvi380CuZubXT
	FAbPIMBvWVGU1tqGncQXzCUKbjjOiN0Oi7q/lh022ap3NGTJbDvHoDU2/7GX8PppcCtVhL192Aao+
	lQc3OQYQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc7YC-00000001xcC-2o2w;
	Fri, 11 Dec 2026 20:49:08 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc7YA-00000001xbU-1u5y
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 20:49:07 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso11105105e9.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 12:49:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797022144; x=1797626944; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YsuZp7u9AnYG/8askYsxv54R5n8vbjaTDLNb5ASvVfA=;
        b=QkvumybdJq0nuZnhUkksrdSygZHkV8B8fbVpqbs8OEXXopP/7oYz1jXT3Subal3VDf
         nNzSyyX1bG03qB3ZeRUiJi+qF2gDdzfTz6MpTDy2IaPiUw8zCIFLJa85DxwNcjV2Ojh6
         LKzJJMEhYNli23tIJhcE+psAX6+s8BfzZZ27lsT3LxAsJ2dv0czSHHlHjaokgelAm3OB
         qfWQXHEOVRPwb+YCKG0T7QMuBSn2/rwykMJTdQIVatvrHbyXPE1rSZipdE1uQJB3cH3F
         oAkVWiXBuEYlbqaSTBJEDKtCQ9YftqOi9GNRJZPKMzDpHj55nAcGBu8V22ljNYofyCW+
         Aphw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797022144; x=1797626944;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YsuZp7u9AnYG/8askYsxv54R5n8vbjaTDLNb5ASvVfA=;
        b=VO+ErZLBkWwjkEEfcZqVjbT+FX/ddj4qhn03iaUMmZIjs2JgvSvcgN0lSjudnNja/Y
         WoPsXjYARfjGsc3XVyxCuKaEKR/5Uy+yA80jAzSxQiNBQLe2zfCgdgUb7Aayyc7Zkb7j
         mSbn7S6yjAWyfQhtXJq/In+LplKdB1GbZOHzaDgzP7YruKPfVmrpooJ3187o9MmFWkkU
         BO/gJ1yaZvXu3Mj0YHgpB66Ux8wmbTmrFTeZgaD7difJvnEsTEdWD3zs+taVCUH+e6HJ
         RgpK2JT/53SKqz6buw6M6pExVAxDen0LRxhbQf7ZdAZmYTkjVRuHZT1NPLJUh4j5rK+8
         LP4w==
X-Forwarded-Encrypted: i=1; AL+hErGbP8uTpygfoPMHCxizwMiunEkjJmroIHkGimdemsWZ9vxAc8G9LLGv5fyNwIv7M6ju4w/+X4KrAZ7s3OYaXHa7@lists.infradead.org
X-Gm-Message-State: APuU4Z/mLTuLE7gMh1D6lM3OxEWRBLiF9Y6K1f6t9aTklFhQVmmPw9hd
	oPbFgoRU4qJIcVPJw6k/vfsNIz6e8sYms0jYX61aPk74kbXHnDu+oabp
X-Gm-Gg: AZFdTZcBn9n7myAkOi14bOYj8m+Z9p+MQ4x5MlSVlCrqRl5rBR2NAVmBo+CYqSm+ylB
	ZhptbuVtkjqmBLc5sE0biW3kF/sYCNLjXbbAiiFdYZ40M5pu0kAyAwR+NeuanwZZzcD8VBK/Q8z
	d8GMVQbVYuLz+Sz3MutZ3f/f/07fNFBnHeXu5Z7m+ufpcIgrDUtd1E7LaJXfhkJQwgJPRFTmJR5
	2EwIftjPMGnBs+GacFj1zktCB3t7TNtvG4ZXQ2q3xq9zB29L+/pDAm4Sdd4tza64IQ5EMFi5kRC
	cVBc3WmbSx8EvvIlyRcQx9Z3dl+5Vv2hqPXpnEdUquIohFjpHgJsnlUjOZnS/TaGlAeqzuPqtNs
	yWfCVDjHiSAMm//o2mZRNOkVKw4BBWn9Z39hzeNqS34h/G16PbeqWlqg/AvDmwmnMlsjhxLgz9b
	gz9V3tXUcZgZTj9mwfL5rGIpVG4iGFK+CXbAoT0j4J6rTwl6X7LLteenNPW6Q7e4zouo8XvGURA
	vXv8xIxevWLnsBGlAphMQSN50BcugamIckeOrTa1gAOpnzsaAsyD6+6hgcnOz5qCYf/vbUSiLlf
	BbtG9XboyN47qcWMDD2bQvbMDTr/WyUJBkSQL7hPezixHGUNH+I=
X-Received: by 2002:a05:600c:a00b:b0:4bb:d924:fc00 with SMTP id 5b1f17b1804b1-4bc27babde4mr76802355e9.33.1797022144406;
        Fri, 11 Dec 2026 12:49:04 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a460e3bsm71566955e9.0.2026.12.11.12.49.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 12:49:04 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	linux-spi@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] spi: Add MStar/SigmaStar SPI flash controller
Date: Fri, 11 Dec 2026 21:49:00 +0100
Message-ID: <20261211204902.2497797-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_124906_519774_E317C233 
X-CRM114-Status: GOOD (  19.50  )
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
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds a spi-mem driver for the controller of the boot SPI
flash of the SigmaStar SSD201 and SSD202D. No driver for this
controller is in mainline or was posted before.

The controller has two parts that the driver uses:
- FSP, a command engine: up to 15 bytes out, then up to 10 bytes in,
  per command. The driver uses it on one line.
- A memory-mapped window for reads. The read opcode, the address length
  and the data bus width (1, 2 or 4 lines) are set in the QSPI
  registers.

Commands and writes go through FSP, split to the buffer sizes. The SPI
NAND core already splits page writes into random program loads (84h),
so the small buffer is enough. Reads that fit the window go through it.

The older ISP block of these SoCs, which sends one byte at a time, is
not used. The vendor kernel does not use it either.

Sources:
- The datasheet [1], table "QSPI Register (Bank = 17)", documents the
  read opcodes, the modes and the function settings.
- The FSP registers are not in the datasheet. Their layout comes from
  the SPI NAND driver of the vendor kernel [2].

Tested on the Industio Purple Pi R1 (SSD202D, Foresee FS35ND02G-S3Y2
SPI NAND; the chip entry is in a series sent to linux-mtd [3]):
- The vendor UBI root filesystem attaches read-only (0 corrupted PEBs)
  and mounts read-only. The md5 of several files matches the running
  vendor system.
- Every partition gives the same md5 with spi-rx-bus-width 1, 2 and 4.
  Reading 235 MiB takes 68, 49 and 40 s.
- Erase, write and read back of 13 MiB of free blocks, two passes,
  pseudo-random data: no errors. Write about 1.3 MiB/s, read about
  6.6 MiB/s.
- A warm reboot after quad reads boots normally.

Only SPI NAND was tested. I have no board with SPI NOR on this
controller.

The controller has two clock inputs. I checked each one on the board by
turning it off and by halving its rate:
- The SPI clock, from the PM domain, is the flash clock (SCK). With it
  off, FSP commands time out. At half rate, reads take 44% longer.
- The clock of the read window, from CLKGEN. With it off, FSP commands
  still work, but a read from the window hangs the bus. At half rate,
  reads take 8% longer.

Neither clock has a provider in mainline yet. The DT node will go to the
soc tree together with them.

[1] https://eaw.app/Downloads/SSD202D_Reference_v04.pdf
[2] https://github.com/OpenIPC/linux/tree/sigmastar-infinity2m
[3] https://lore.kernel.org/linux-mtd/20261211103629.353092-1-angelo.compagnucci@gmail.com/

Angelo Compagnucci (2):
  dt-bindings: spi: Add SigmaStar SSD20xD QSPI
  spi: Add MStar/SigmaStar SPI flash controller driver

 .../bindings/spi/sstar,ssd20xd-qspi.yaml      |  70 ++++
 MAINTAINERS                                   |   2 +
 drivers/spi/Kconfig                           |  11 +
 drivers/spi/Makefile                          |   1 +
 drivers/spi/spi-msc313-qspi.c                 | 391 ++++++++++++++++++
 5 files changed, 475 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/spi/sstar,ssd20xd-qspi.yaml
 create mode 100644 drivers/spi/spi-msc313-qspi.c


base-commit: 10eb184050eeae1661a69eb59b8094633d1a9e94
-- 
2.53.0


