Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DE6E606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 14:34:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BYu/7t7r;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=teXu9+cG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=tEmMRzMCfLefCpj/VxqYGs4gjk7nV7JraKiktlCZKI4=; b=BYu/7t7rJyhIAA10WhhDepzwk0
	DpSPVDhrpEehV8HjxCcxQKtx4PVpnCoukp4adLcY0j/6kOkb97EmIAz5qAhpfG+gmsBYZ5xr2pgf7
	awOrWK3lnzoASZSPfmEAC/pztDUWHV0/AoOU2MJmU/3l/arRZvcH6THVS+SrvKoC4Ud+wqolmnRZ8
	k5url+UdWJWSiaHxEhAavtEowogzVCj6jO9zbSjaOZE4+cP2l8/5k0pUZG5zSP34V+l2oW7HyKVgD
	M1C8Zoa5M9m0qCd/RQLy/mjKvNtoFQ8fznGo9mscJkZzAYgHY6Lzu4jbjwNRFs+QPfaGnImYNjgdW
	Xzmngkiw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk0BI-00000002dmI-0Dw8;
	Sat, 02 Jan 2027 14:34:04 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk0BE-00000002dkF-1uyX
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 14:34:02 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so47671405e9.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 02 Jan 2027 06:33:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798900438; x=1799505238; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tEmMRzMCfLefCpj/VxqYGs4gjk7nV7JraKiktlCZKI4=;
        b=teXu9+cGQMYwqV2UFU0cNgKx+0UwMrwtPLypXSHdwQrFpr/VRd6lsW2wdJ94m4IOqc
         7PIA3vWyrN6uZH+Y5kN16if3cB4nOKV5QPzTScy1a4T14PjRjg/x4rccn34xn33ujlPb
         YNb66z1pziH36PKcsnDcURgwht0+BNVdCyglz9WwyUS3KXnAEuZEBuSaCHAOMrBJHyOk
         gXqS1mU7DgKbq9E5IcTY1lQ1vY32cS5lNFgnO9Sec10QnN8fWI8bvlW/yhm3MYRJJV5M
         fMJWSQFuersFErB3zHn2Rylaj85vpEdXYn4GZWtk1sRhL1EaGOIQXFDcsdoVSqUfZoyl
         YKUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798900438; x=1799505238;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tEmMRzMCfLefCpj/VxqYGs4gjk7nV7JraKiktlCZKI4=;
        b=0JaHKW64GOomxGRDZl8VunTNGpY7tSf5gi1laU0SbiRWFrruV7NeKnQ0pQR9RxVHe0
         LDxtWMNnYrEoj6iBTJgAka1qKz5NVznfYFt1pty3ld7rCPfg7+6BiToxhm7tx4+anHF5
         Ifa0BthKwHcq7XWUyebtRfvhvLPntAenWPhkRwxJS7aP9tZiErvgVTnGErhtnlh09t7Q
         TTAn5jSB181OltBBFXVnEsCmQv9YY1qCyKHwkLcfpSX5DImQgXLLGNQKkerfhaC4OfdW
         6JX80rpj/y+XLB0P/wAWMiat1eTtkwwR6M3r24DWFyhefRTXXbFmD2cIDCPjzXNc3xFn
         DcBg==
X-Forwarded-Encrypted: i=1; AL+hErHXRP2H2WK5vjXAa4oPg4uviUKpD0awWT2emnCzsxZvXs0d0FIEPzzmncknNZUDFl/ehugOQDVGtkndFUGMqxNC@lists.infradead.org
X-Gm-Message-State: AB4q+uH6Y3oFKH7crpSvXq9Biw57HFcH4v16hf0K83UN45TAQShmOcmp
	WNSA18dE0ShJJkcMc5O54JRsZz+n6jupOi4mVsgwb0D/wiaigXSoUMFy
X-Gm-Gg: AZFdTZcWNoxRkVxLtPmjlOeJjfnQP/vhO8SUezgcoYXT0zhBqT3kAU94bfd5gXmPXxR
	N7WdEe5J/Isf1vKnUELZx+BoLFTNclHMYnE93lFEX4ckuTcQchqs9qxHfs1b8wvi1L34+JCpCZS
	suw8Tgq5cnrkGdbQk1jbVRqRUi2dZsQE51GMsMAWTW2YBxf9pebO2ShJ+65Z04RizwtUlbjEc6y
	9GaiXLZIInNiz1rc10HxvQf46RFxbANaAkajGNFA3ReyapMhaIAF20AUjQOO30bKUuwHjFJZVOv
	h1a/kXjQrVLggt9QZ1P3mdhkMVtQMgBsu8J+AGe14o3bIBKgS/+anianu2Ss/wzLT4vcHlLQrOI
	3amyP0fR6brmVAN1iwRdChUjWS49YJms0fNgzEPRwfH93mo2lXONZ0xPI9BgIpGlpIbHgBoNvZ5
	lrtaJDhY9/JZbplnrH0rkXS2PI5DTLLdFcMmLJDszZZIzVuMU+Mga6q302mYMqreGARLUuUFzax
	p9ldhEP1EZOhm2mpfH2apm2PYpaWWXzVZ6VKciDH5MwfvNcb8ZI+SMtB9gHuKzccs3DMd9r7cAI
	qBK2LkSVAVazjHXevRkJ+2TLAAuBa8Myrz3O/VXfIIfOSkn6+Q==
X-Received: by 2002:a05:600c:3b89:b0:4bd:cc48:250c with SMTP id 5b1f17b1804b1-4bdcf8a25f9mr480134755e9.15.1798900438221;
        Sat, 02 Jan 2027 06:33:58 -0800 (PST)
Received: from [127.0.1.1] ([79.117.201.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm916980685e9.7.2027.01.02.06.33.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:33:57 -0800 (PST)
From: Jose Manuel Delgado <jomadeto@gmail.com>
Subject: [PATCH v6 0/3] Add Magicsee C400 Plus support: vendor prefix,
 board binding and DTS
Date: Sat, 02 Jan 2027 15:33:44 +0100
Message-Id: <20270102-magicsee-c400-plus-v6-0-e090d6a74d53@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NQQ6CMBBFr0Jm7ZhSoEZX3sOwKO0IY4CSDhAN4
 e4C7l2+5P33FxCKTAK3ZIFIMwuHfgNzSsA1tq8J2W8MWmmT6kxhZ2t2QoQuVwqHdhIsrpVPbap
 JewXbcIj05PcRfZQ/lql6kRv30m40LGOIn+N1Lnbv78FcoEJDJr9o77OM6F53ltuzCx2U67p+A
 ZwfkGDGAAAA
X-Change-ID: 20261230-magicsee-c400-plus-59bd1a12e2d0
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 Jose Manuel Delgado <jomadeto@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798900436; l=2116;
 i=jomadeto@gmail.com; s=20270102; h=from:subject:message-id;
 bh=dFv55BYZcKLowAVRWVZN3I69pyxOG37NCEz8VccaPEw=;
 b=VvdzVA3tvIPktG8hT90DqIxMRzaZmDVnmAzYJvLPezIO2Rp6iBKCQw2F3XbGnq48L1fnMMLMb
 3Kp8WY+C+AaCmqsSHc1SQuDPjt5KB9drHFQkKqL8fIFovdlvhyNSxyI
X-Developer-Key: i=jomadeto@gmail.com; a=ed25519;
 pk=6rbeOYZ5L5xTv+UcgGvzqAev1CQDmqqEb+7hwO9nPJ4=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_063400_538893_22D458C5 
X-CRM114-Status: GOOD (  13.99  )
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds support for the Magicsee C400 Plus, an Amlogic S912
(GXM) based TV box. It includes:
- a new vendor prefix entry for Magicsee
- the board compatible in amlogic.yaml
- the device tree source for the board

The DTS has been tested on a physical device: Wi-Fi, Bluetooth,
Ethernet, GPU (Panfrost) and SD card detection all work.

Signed-off-by: Jose Manuel Delgado <jomadeto@gmail.com>
---
Changes in v6:
- Use full name in From and Signed-off-by tags.
- Add missing version changelog to the cover letter.

Changes in v5:
- Resend with the full list of maintainers in To/Cc (no code changes).

Changes in v4:
- Fix alphabetical sorting in vendor-prefixes.yaml, amlogic.yaml and Makefile.
- Clean up DTS formatting and comments based on review feedback.

Changes in v3:
- Split vendor prefix, board compatible and DTS into three separate patches.

Changes in v2:
- Add dt-bindings documentation for Magicsee vendor prefix and board compatible.

To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Neil Armstrong <neil.armstrong@linaro.org>
To: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
To: Jerome Brunet <jbrunet@baylibre.com>
To: Kevin Hilman <khilman@baylibre.com>
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-amlogic@lists.infradead.org

---
Jose Manuel Delgado (3):
      dt-bindings: vendor-prefixes: add Magicsee
      dt-bindings: arm: amlogic: add Magicsee C400 Plus
      arm64: dts: amlogic: add Magicsee C400 Plus

 Documentation/devicetree/bindings/arm/amlogic.yaml |  1 +
 .../devicetree/bindings/vendor-prefixes.yaml       |  2 ++
 arch/arm64/boot/dts/amlogic/Makefile               |  1 +
 .../dts/amlogic/meson-gxm-magicsee-c400-plus.dts   | 40 ++++++++++++++++++++++
 4 files changed, 44 insertions(+)
---
base-commit: 706f2c822c2e65b77d2be43618f8ad38e89ae495
change-id: 20261230-magicsee-c400-plus-59bd1a12e2d0

Best regards,
--  
Jose Manuel Delgado <jomadeto@gmail.com>


