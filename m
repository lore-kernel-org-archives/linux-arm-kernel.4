Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC6F8606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 14:04:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G+4+XXS0;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aj4V1QEd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Rxa1mT2Y9FnspYb4HohitfVDJQKSXzLInTNeLwZlvIw=; b=G+4+XXS0pLQwbJaWN9rw+S0SBw
	WxUuR65834GWOqMaxLMo6/VNM+q7niG18L/16ZBzRl3LqMg+ZbgCGwm9uYVY8sDUVSPI8JusAag96
	EDMYy0Ynh9xty/2NgLUCy30DBRwXbon/k1qy20lK2LQdwS77BTtJIZLe0OaOKAXWd+xeIOG+1N81u
	JmQ1yUNvm+k2YDTJvVBtCVVqkWhT2HbM8AaRxnOPqr2renuDIZiFsL5ZMMoUMkt7/6XrrlyAJV6/3
	RiYklVj3jJPdYh51KZgvGel/E/S9eW8L6XxAzUcF4v/39uHsCSmTaaf9WuMPRNyU7nX8yU0byZIof
	7co+amlg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjzir-00000002anB-48s8;
	Sat, 02 Jan 2027 14:04:42 +0000
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjzip-00000002amh-10T0
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 14:04:40 +0000
Received: by mail-pl1-x631.google.com with SMTP id d9443c01a7336-2fa4938ff44so3009105ad.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 02 Jan 2027 06:04:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798898678; x=1799503478; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rxa1mT2Y9FnspYb4HohitfVDJQKSXzLInTNeLwZlvIw=;
        b=aj4V1QEdGFEE2WBmfOj4itV+8O3tUufQVrxoYs4Ksiw1jfEFkxWDCsoX6OMMVdjg1a
         EoMfTZZL5bJLvsMhfvuvzitwJyP/FQQ4KzTxBMCy2KQwGgHGtGaym7US/LQmrRu34ABm
         AEbJubmVqt8O8B62xSusqXxDQoF9GeUy9+MqUfX/LH/fYwKP4nsl6RiQ+5yRbGwr6xXs
         aiSA7aFa0VhZ0vL7C00gWmh3zPV72QgGilfhDVcQ41hfoKB+YfuH89uvviZaCI2DihUK
         ZT8xCIyYU5zEl/JFkofSE0LFCBghma1a4YTkH3UxGzKdrs4DFshs7uISGMUjfZDe4jxV
         d+Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798898678; x=1799503478;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rxa1mT2Y9FnspYb4HohitfVDJQKSXzLInTNeLwZlvIw=;
        b=q2ypETNLiw3mmn877NyLQ1mbQ4uWdHV+T5K91h958VGVaKuW+RdO4PwLp++L5JRVpU
         I2K8UNboX7Y1ErAlIuS5WQrmYoBYViVszEQGMWUVmEs8wfr4vzN0j3xpRxBL6oA3cPkF
         LO8K7FKBN8pX/VYxZcw5MFqW7LZKh/XFnGiZxdvDA/YpWJmyqj44xtudzPTxy3bqVPkY
         b9VQhpNCMI5EKuWMx87lJG5Cp78zFqWAs1fYA9hKuH4rCPiIdHOdI+Y1NYkRopmlLGr0
         Cpp/eQlUBJj/dP7hHAFpt6kqRL3ZfYfQvj4wExCVyZaWmgRlxP6p7Yu+LnVm4YnKQCe2
         P+UQ==
X-Forwarded-Encrypted: i=1; AL+hErG7bHEGi9FV022oT+QWru7l9h3p26Yl1mImLjWPAUTO6uWqYa7PM4juWQSpweImoj4QM8aoIoddRp6jcx3h34h9@lists.infradead.org
X-Gm-Message-State: AB4q+uHK598BBBBWgbp9WGcE5CrpOu4+DEC9XOUs3HJJaW2fWLiE1OHd
	ip3m/MZ6Ul72E8vp71H/d9UTqfwT+PXv+R2ttcjMFsxh7WSN6jqmj5q5
X-Gm-Gg: AZFdTZcOdnbk29ZWB+mUSR8t0Cm6gvq204wKYVbx6EBTvEJnokY5Yka3ujA6xPj0Njj
	9nU0T7ae14+vd5TSU7QXEgNhyxAeU6eCPJv38dgRpxInaUkKiI3wXrHIRmybBtrbT2ZUkdhjOUZ
	tzma3MpsNZ5JmFB6d/cgf4/d556tdPCQgwS5ZD/rq+6jMv7IWrNYJLwAxvKOh6D2VYUukzPd7ZY
	8ZVIhzweiIJbAlNDiYDAfR7T1FCPeGLV3PcJqT+C7o1j41Y5akiZMhUTZdxYVSIo7eN/yPJgdOx
	T9tZibv2sZMX0FCWBKqf7MY31xPHt/tYZkBMrEYgWNFHZqoxSIWiL3jIPFO4Hc4Y6cKuCx9zhkH
	WWxVD2WWggPa2TCI9xcB6KrvBRsV1OAXNunARAjB2xXTce5IgLxi102awCd1jDKWp8oFg2pCgdr
	NTEaRAU4vM8JZO10O7PJ/MOnwpzd3aGJUWaWjFy3Qc9wkjc5A66ouLqMrW0rAlO+u4QHg+WPcFD
	Gj+H2T3gxahm5dPbsS8/MrRasuwzn6gVSB7aPvjwqGMw+Q5unuPNddMWT9TcUopagwF+dTcMH8H
	QtFye44XSvsgg+j1xAw3AHKW0vx32oJzls19QoeUPhhevovwhfHRgWlChLf2Ujc7u2qhma7xsfJ
	80H2nRyZTJ9ozNv56TnxVlCGNnbrubZCedW5TfTjaja3uK9gz
X-Received: by 2002:a17:902:e949:b0:2ed:1b26:2bf2 with SMTP id d9443c01a7336-2f77210b946mr260972935ad.3.1798898678004;
        Sat, 02 Jan 2027 06:04:38 -0800 (PST)
Received: from acemagic-m1.lan ([2401:7400:c804:b668:6336:cbd8:5c5c:5bf9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm289341205ad.19.2027.01.02.06.04.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:04:37 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [PATCH v2 0/7] Add BCM47622 support to the BCMBCA PMB drivers
Date: Sat,  2 Jan 2027 22:03:55 +0800
Message-ID: <20270102140417.1204477-1-hjf3108@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_060439_299659_7431E9B3 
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The BCM47622 reaches its Power Management Bus through the same PMC3
interface as the BCM6846.

Add support for it alongside existing BCM6846 support by specifying
the BCM47622 specific data.

Tested on the ASUS RT-AX55 (BCM6755)

Changes in v2:
- pmdomain: use designated initializers for the BCM47622 power block
  (Florian)
- Collect tags from Rob and Florian
- Link to v1: https://lore.kernel.org/r/20261224073316.285601-1-hjf3108@gmail.com

Ho Jie Feng (7):
  dt-bindings: mfd: brcm,bcm6846-pmc: Add BCM47622
  mfd: bcmbca-pmb: Add BCM47622 support
  pmdomain: bcm: bcmbca-pmb: Add BCM47622 support
  reset: bcmbca-pmb: Add BCM47622 support
  clk: bcm: bcmbca-pmb: Add BCM47622 support
  hwmon: (bcm_pmb_pvtmon) Add BCM47622 support
  ARM: dts: broadcom: bcm47622: Add PMC

 .../bindings/mfd/brcm,bcm6846-pmc.yaml        | 35 ++++++---
 Documentation/hwmon/bcm_pmb_pvtmon.rst        |  8 +-
 MAINTAINERS                                   |  3 +
 arch/arm/boot/dts/broadcom/bcm47622.dtsi      | 46 ++++++++++++
 drivers/clk/bcm/Kconfig                       |  3 +-
 drivers/clk/bcm/clk-bcmbca-pmb.c              | 37 ++++++++--
 drivers/hwmon/Kconfig                         |  6 +-
 drivers/hwmon/bcm_pmb_pvtmon.c                | 73 ++++++++++++++-----
 drivers/mfd/Kconfig                           |  3 +-
 drivers/mfd/bcmbca_pmc3_pmb.c                 | 38 +++++++++-
 drivers/pmdomain/bcm/Kconfig                  |  5 +-
 drivers/pmdomain/bcm/bcmbca-pmb.c             | 44 +++++++++--
 drivers/reset/reset-bcmbca-pmb.c              | 24 ++++++
 include/dt-bindings/clock/brcm,bcm47622-pmb.h |  8 ++
 include/dt-bindings/power/brcm,bcm47622-pmb.h |  8 ++
 include/dt-bindings/reset/brcm,bcm47622-pmb.h |  8 ++
 16 files changed, 299 insertions(+), 50 deletions(-)
 create mode 100644 include/dt-bindings/clock/brcm,bcm47622-pmb.h
 create mode 100644 include/dt-bindings/power/brcm,bcm47622-pmb.h
 create mode 100644 include/dt-bindings/reset/brcm,bcm47622-pmb.h


base-commit: 5a05cba5d4d4d5cd80e893bc0be7c36e3273c5b9
-- 
2.98.0


