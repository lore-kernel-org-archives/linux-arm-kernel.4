Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E082606A692
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 14:15:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UIx6VF39;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nKDCHW3U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ERPqsCnjbbCfiUGk2TMymEExOjMLJF4vHo8/F7MKvmw=; b=UIx6VF39vI7GW9FD9Yxjo68lk4
	DAKOD5Ngc9qHhr4g1TIS5MdrH5S3dhWk+2h690d5y6aJXRhDrvlTo68TS1KiSoR9Ila/s+8iDPn6w
	+ITTShN3wWLXTB4nbCqGFX+90IAQnG7EGI+uKZ1Q6Thv7modNkLE8FLCUQjBQzKMu/RspiCGiBSXe
	z+2YFSnpdlkfdvGYf7jjRcePVNBCG4oCHLUspqJjUFPEHTeEayM7O6Lb8eubp9StM0B9KFmvIF7IG
	wuTrMgrBQlZ4rr45V1vy5gyErNkgavSJpFmrzWltle/pH6LEZ0Ekle4pnZzTaS3wjAvIMtDbWFvLM
	vE3+zqcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjGvn-00000000AwS-27vR;
	Thu, 31 Dec 2026 14:15:03 +0000
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjGvl-00000000Aw0-2Hs3
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 14:15:03 +0000
Received: by mail-pj1-x1030.google.com with SMTP id 98e67ed59e1d1-3bb81a06d39so3833506a91.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 31 Dec 2026 06:15:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798726500; x=1799331300; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ERPqsCnjbbCfiUGk2TMymEExOjMLJF4vHo8/F7MKvmw=;
        b=nKDCHW3Uo2bj5WC0408c+B7upHT10RlTp36NbIzvAHWf/VfazwE2CQNNssVSyPqWw7
         0f3D2m8j/7CgjwpKmXSJ58Cp5rD6DEYDNbD7KORw8HnKZ7ryu3p9O378LfrT/Z5WlESq
         k1QQ+ldSxf5vmajnBiPrdTzBKSSK7JMbjWNzTahome3Fhp163SmzcB/huL5jx6uXVnYm
         xY/1maePJLUoqQEVBsfkY2BadwvNq4sGm21Dk81LOgOuLj++olyXNbqJe3tqsU8lq8GV
         IakhmNyZidMKf8mKw6YUHmFcIG91fYHYhbwlCe8s4x9/lOLmTDsuU5N0pgSgrnjBFba4
         kXbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798726500; x=1799331300;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ERPqsCnjbbCfiUGk2TMymEExOjMLJF4vHo8/F7MKvmw=;
        b=r6jlDgB4M6eDSc25E/QlTnI79nhVOCItdQkjDubT7s76UT3I0m00sbTbY3rhjMITBK
         CgEONs6qZbjSwvznIL5vAK4ekkEadFAI+SO0mDzOewH8rGjB5dhQ7fncrByP7FCwY/Mh
         J5iLOqim+rvrtWS/34+JpSwj1+zoFDo20udpyECqVznhUzwNVmfsconqAAv3ZcKvBp9m
         427eYPm3Ss+duk2ghfZbd0CAT/WEVUH/4pkz9mTqr4lEVdXhtc3leyrvvcbHciCvAVWG
         wdliJE6yC25Niz+5n0UbrL8igoIp9X6gcRmkhWvgVv6nbYcgshmngKbNR7N5qPME/ea6
         Fa0w==
X-Forwarded-Encrypted: i=1; AL+hErGMUyrcx7jBD2xScDl5kjVSkFB/OPHebYZnRLm9GOO1YtiYi4LJV5QoSpPD8jXEHY+54zNH4XxO5GtHmhPfnID5@lists.infradead.org
X-Gm-Message-State: AB4q+uGZSKeIHFcNQlCn3JIoEi/3k1DTbI2LnbHKZYGBSQu29oD/WVdb
	MSb7QC4tpfjovD4hA4rF2YueltqZzf91P51Pj4eT19NfvbJ9+wq+JmIi
X-Gm-Gg: AZFdTZc9tmQiEbHYgvTVj3DhRzO05mhRRjQRVdl2lS+3kaQ+f9+uIbFWeF60Gla+U7t
	umF9qvJsw1JdhgtWGW/DF2mWX2A4Ojlf/i4+nno2YUj+g/GJi1mEx7PLTK2Pp0bP261wqWzzMh4
	jThde/roxZ8KxcvEgWCzRHkoZNrpjATCjgixTeo4Fk3nKm8Q3GQaJUGAwiCgw4xFqHEv4vBQXnq
	59Z8bab5uF6GT8S1vRFVkkfqrUuGSNQjvDA+b020wcIf78iAp1dRrwbdglpvdhvnOoBW6paJdxD
	DDHCX5/J1clWBNm//m2DneLZ3WHDJ1FuUdITdSIpZM34Kj9/IUKE/1HfoNAmB0nlThyc6OcrDVc
	UGTETJxQ/n1i4EtuBiFkoevTkfcv8djXZrot5FIK8E1rrsW4SGxPPpVUIWAM6pEJYYklhLeUR0P
	tDVBRojL/xssE8JREAXmpjM4kj8cWvJHRqiv90VK9rCmPs32URgn4rm15jMQKVuc9FNL85AaIR1
	GNlE6dbA1ufxp7wyDGXdeLt+jVelxILhMlaYU+9LLYBRwbDt67hcszVxdmwoUkubIP1foqUl88d
	9m3i/5gY4PiFEQJyKEIxcNLYmFmmCpzdEcQmtCwGMIKc5BoLyJ/d2HKrvk7fdlgoKk2HcglOq54
	j5oRdFgzKzjlXGu0KvvNsl5SM+fGntBy1LE1K2fEPwtIWpA==
X-Received: by 2002:a17:90b:5210:b0:3bb:ec78:d09 with SMTP id 98e67ed59e1d1-3bbec783a45mr19302486a91.36.1798726500070;
        Thu, 31 Dec 2026 06:15:00 -0800 (PST)
Received: from peterbmc.dhcpserver.bu9bmc.local (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb830e7970sm58087308a91.15.2026.12.31.06.14.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:14:59 -0800 (PST)
From: Peter Yin <peteryin.openbmc@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Tan Siewert <tan.siewert@9elements.com>,
	Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Peter Yin <peteryin.openbmc@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>
Subject: [PATCH v2 0/2] ARM: dts: aspeed: add Facebook Baliisland BMC
Date: Thu, 31 Dec 2026 22:12:52 +0800
Message-ID: <20261231141254.3381544-1-peteryin.openbmc@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_061501_587760_C38A64A8 
X-CRM114-Status: GOOD (  10.45  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds device tree bindings and initial device tree support
for the Facebook Baliisland BMC platform based on the ASPEED AST2600 SoC.

Changes in v2:
- Patch 1/2: Add Acked-by from Krzysztof Kozlowski.
- Patch 2/2:
  - Drop redundant max-speed = <1000> on mac0 and clarify rgmii-rxid
    comment and commit message per Andrew Lunn's review.
  - Rename standby-power-regulator to generic regulator-1v8-standby.
  - Remove unused mac2 RMII3 node and conflicting GPIOC0/GPIOD3 names.
  - Switch i2c1-i2c15 clock-frequency to bus-frequency for i2c-aspeed.
  - Add mctp-controller on i2c4 CX8 NIC mux child buses.
  - Drop idle-state = <1> on i2c-mux-pdb to avoid mid-transfer NACK on
    downstream linking board CPLD.
  - Add linking board LTC4287 HSC (0x46, 100 uOhm), FRU EEPROM (0x56),
    and two Delta Q54SW120A7 bricks (0x65, 0x66) under i2c_pdb_linking.
  - Relocate fan board and linking board I2C aliases from i2c20-25 to
    i2c60-65.

Link to v1: https://lore.kernel.org/all/20261211102821.1874867-1-peteryin.openbmc@gmail.com/

Signed-off-by: Peter Yin <peteryin.openbmc@gmail.com>

Peter Yin (2):
  dt-bindings: arm: aspeed: add Facebook Baliisland BMC
  ARM: dts: aspeed: baliisland: add Facebook Baliisland BMC

 .../bindings/arm/aspeed/aspeed.yaml           |    1 +
 arch/arm/boot/dts/aspeed/Makefile             |    1 +
 .../aspeed/aspeed-bmc-facebook-baliisland.dts | 1245 +++++++++++++++++
 3 files changed, 1247 insertions(+)
 create mode 100644 arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-baliisland.dts

-- 
2.43.0


