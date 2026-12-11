Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35274606A325
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 13:38:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zUxKbY5B;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oy/FZEiI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=WjxI2KCbdgrtz4vKUO6DnYTLw/+uxyKTCuE+CFNL9Bc=; b=zUxKbY5Bm9mjEt5tAaRs93r527
	Vt/NTDDRzgYnzuzaNAb9yupuvFUq/5G2kYSumTGGrtVxM9Y3+i8/cHTrvwx5FYg9Muq1IiZrehrKU
	hNibHf8QVuUg4RxidS3/I8ygZqWoiFGgxsFK7nna9e0aMbHvjQfMbZRlBHlvP8jx2StiPCvmm6PK2
	uIykJkPMuSHLp2UvjFYinku1pbFdKPqKwctdsEHl/RhkU6fm7Pkx0BxsCYLBNc3DLwEGMutveh59o
	hmRYHF42As/CYpZZSvxELDUNgVe/aFqJt8FX6z2o4g8VFPiiWxhZBXjtMWSH7A0v/qXp9sAxoVAoe
	a5oiNkZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0pA-00000000ows-0WIB;
	Fri, 11 Dec 2026 13:38:12 +0000
Received: from mail-pg1-x52e.google.com ([2607:f8b0:4864:20::52e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0p6-00000000ow5-4B5k
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 13:38:10 +0000
Received: by mail-pg1-x52e.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so286505a12.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 05:38:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796996288; x=1797601088; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WjxI2KCbdgrtz4vKUO6DnYTLw/+uxyKTCuE+CFNL9Bc=;
        b=Oy/FZEiIpHeXV7xMWMjH5OBOBz4zLe9P6lxG/0+4CH5AlCMqt4sKsKzIfZhjv5rb/4
         pRN5IRHShcBkZ+YYwVmJ24i9Wc/UXkqLpfrNucwQsBk8GJZaZ8MFtvhTN3QwvjbMjL5B
         NT0yMbVx7l83JRvki91/WbBZ2wmuDHM+Rx2ZQEhJGnOAq2auOuXgjG/cEnQbJ7F3oNz+
         1ysuqVlC1DzCiAifrRiUuV5nyOhFp9KKnTmuPs8y/nuMTFmRva7ISWKNCeFTGoVxljLa
         doc1lBcK+zrozAfLUEQYOO6nXX9ZumoVEJF4yl3ql3SFsXpKICMWy35WV6zU8J8JkhKR
         JUGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796996288; x=1797601088;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WjxI2KCbdgrtz4vKUO6DnYTLw/+uxyKTCuE+CFNL9Bc=;
        b=Rd+QNY3AJ0mLVNN5u4TMHTqduScx4at/9PRf+67ozrAMFLx6EPmiMXq2riWuHwdna8
         GqzFyAvTv/mnuuCwcWr/glWQyTZuEHjdmIvavlUFlJEK+yPyDxtE5J96h4etMlinazAl
         kIhGtmHiz1OMGn8dteIDJD9n83jbywWPqqcV5o5nw/HVL45s9i+QDZ32CRN0RcNEgfeI
         7+Phub1QGmv9kZb7PoeLMd8KolqdrFgrPDZzAqanQ1ho830Bd8AoNb7PmfybF4ROmgjz
         PnU3xA1e2xnB3R3db1lhZaOvChMMUxrjlet/cDPUolnO2ulBsfp0kz2WjQpKxtLaHj5R
         LBtA==
X-Forwarded-Encrypted: i=1; AL+hErGGaV7yQIoiChu4AcFQ6IHW+p1vu1XRXmTQWUeatBT/GJODoBaAAFhzyXTYs6mJ/xne21lKXZWlTKXWAsDI6lI0@lists.infradead.org
X-Gm-Message-State: APuU4Z9n09kFF34UqINYTg3/AJpcxMWyO/IZ90wpGSq1aG6+WU/4+z+Q
	jKkkP0C7BM9cJHDBfs608eMX8TKQkPBwCTV/7Ir/w8H/MYrHGU83QF06
X-Gm-Gg: AZFdTZeMLbtTXIvkImQl6uBUWHCPso0wpEGzjxMDf7BsWD6RMAcH16DjRscDiB02Llr
	c4gBLdxPeoJZquq8Q5TZ5a1Wgnf/vSKnlvew51qotl6CJRztwTNj2d8/NlaZxyZzhj2NJtDOs1K
	xhFjTON6t2SMYJHtJyLKvjSr+EHGsl6hTi3ZeGguzxzceILLZUEVnWwpyA6HdZRgyID/QifscL3
	xp8gTz4Cm6ZIaz08DAb/pmuDTLWAM1W0yuaEDY+B2R4UPIBXQcns6F3TcQjRlCUqOTAzJP7HWDM
	D9WMfce+qKem1e+NG0Hh/Uifro2oll7c247gugwAS/iz+w2HMMlN0pQUXQ8MsY998kACL7mCmcl
	rI++nnCX49NR7LC/0+j1PU/A4HEtcdldH3HADO5eovtodDLz2EG/anJgr870cZzsvenTHpXatk0
	vLHdjLi5PawNIf7r4cJZB46HAuN3guaCWOoC8GfcJHUc+nliP6CW8ma0fNOLbGD9fmZQNwa0lKC
	X1Ve58O7ELoI6+fA1dfCZDMkiN6EQFy5NHsjHgM5NJkOG1I+o8rK1Ktm9mTrezn3hm8vB3Xr0EA
	eyWSY7zcmikC2OodNi2ONwtBCTaKZOmhacqrumCOB0VKVcHaSR4sak+UKMyYdT+oOcWOyNZoSXC
	qfA5435DQwniuNCiWBQtMULlfA8ST
X-Received: by 2002:a05:6a21:328c:b0:3e2:7030:9080 with SMTP id adf61e73a8af0-41f31e89eb7mr2742867637.47.1796996287687;
        Fri, 11 Dec 2026 05:38:07 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:2945:4431:52dc:4728])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195cab41esm1684170a12.27.2026.12.11.05.38.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 05:38:07 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Benson Leung <bleung@chromium.org>
Cc: Sean Wang <sean.wang@mediatek.com>,
	Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	devicetree@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	chrome-platform@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Aryan Sinha <sinha.aryan03@gmail.com>
Subject: [PATCH v2 0/3] arm64: dts: mediatek: Add MT8189 Skywalker based Tarkin Chromebook
Date: Fri, 11 Dec 2026 19:07:40 +0530
Message-ID: <20261211133756.18950-1-sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_053809_071844_3E1C5046 
X-CRM114-Status: GOOD (  13.12  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds initial support for Google Tarkin Chromebook, which is
 an ASUS Chromebook (CM1405,CM1406) based on Google's MT8189 (Kompanio 540) Skywalker platform.

This series adds Skywalker platform dtsi and tarkin board dts, and ChromeOS hardware prober for its
second source trackpad.

Tested on an ASUS Chromebook CM1405

This series is based on next-20261210 and depends on the Genio
520/720-EVK series v4 [1] and its prerequisites.

Changes in v2:
- Rebased on the Genio 520/720-EVK v4 series, which now has the SPI
  nodes and the watchdog label, so those two patches are dropped
  (Louis-Alexis)
- The SPI binding was sent on its own and is now applied (Mark)
- Picked up Rob's Acked-by on the Tarkin binding
- Link to v1: https://lore.kernel.org/r/20261128141443.13065-1-sinha.aryan03@gmail.com

Aryan Sinha (3):
  dt-bindings: arm: mediatek: Add Google Tarkin
  arm64: dts: mediatek: Add MT8189 Skywalker platform based Tarkin
  platform/chrome: of_hw_prober: Support trackpad probing on Tarkin

 .../devicetree/bindings/arm/mediatek.yaml     |   4 +
 arch/arm64/boot/dts/mediatek/Makefile         |   1 +
 .../dts/mediatek/mt8189-skywalker-tarkin.dts  |  62 +++
 .../boot/dts/mediatek/mt8189-skywalker.dtsi   | 453 ++++++++++++++++++
 .../platform/chrome/chromeos_of_hw_prober.c   |   4 +
 5 files changed, 524 insertions(+)
 create mode 100644 arch/arm64/boot/dts/mediatek/mt8189-skywalker-tarkin.dts
 create mode 100644 arch/arm64/boot/dts/mediatek/mt8189-skywalker.dtsi

-- 
2.46.0


