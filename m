Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B018606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 07:33:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G5y6XAVz;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FzzQaE2r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=8NCv3R5NqX5NIGZm9Hs7mKsU78b814FTt+/mHi/4I8E=; b=G5y6XAVzQskC0omu4sjJWAHm0f
	yPBzUzrFW6zJKGc1iBWkDHdu+WQUg0Ptquk90Tjr/g7x1YNA4Jew0K+0aqNi2v/pbddlc0n0dHJ2A
	ENbuEi30Jw6wqYIPJ6tPipWCgdKyvqN3ZO1uPK5lObzmZgGjelOYJz8GEwsGgWtUtBHjU2kB/JMTM
	fRWLlJOOZq2VOnwSLDmikjyO49hbwb7qREPQYUdUKKirI1C720Ma7URAjmI0i00y1KAHhLqbq42F9
	Walwb5HZS3i5o4efAM+x+cf5Hlz+Zq1WFSX+EBc+kg0rurk0Z6QwO8vwEeBHAuRGc66+s/SlmM1F+
	00SZkoCA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgdKO-0000000EcQI-1KKP;
	Thu, 24 Dec 2026 07:33:32 +0000
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgdKL-0000000EcPw-2sC5
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 07:33:30 +0000
Received: by mail-dy1-x132c.google.com with SMTP id 5a478bee46e88-38ab58f2d41so6041908eec.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 23:33:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097609; x=1798702409; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8NCv3R5NqX5NIGZm9Hs7mKsU78b814FTt+/mHi/4I8E=;
        b=FzzQaE2rcWmWtaLLlVgsHm60JplUnXGXfO0sjACghFMRCe4gRVFlnDWJKVTr/XjAr0
         QCvuphT44cs7YT1+2CREL7MNsxeHZrPQXmtYnNguaks2qvsqlqfClh8OqYYZ+9xCBfLA
         mKaSwF6FmsLF0jVRLVr9sKObpXXuEZX7kvCjoDrxJnCpuLy63K9etLeU0BgEMKZczwut
         FAWULTkJ3Kezb75Kaxsyopj2dsYr5AKY1AbMuTHB3OdZBI52rBID0c4EMZMvIKHk9ux9
         jEPtnyvNKb8mOM0+U70wEdd+69q9kkJfVbrDQIYd1a0WX/Zia68uwJJ6dBJGF7EG0B1g
         8djg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097609; x=1798702409;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8NCv3R5NqX5NIGZm9Hs7mKsU78b814FTt+/mHi/4I8E=;
        b=oE4yt0PJt8u0V+IHu7B+DEppd+5F0n9AHCOEvZdrfb3JY1wiAL584xSc5drIXd3G5S
         +jUqRhv5NVHybY9p/K6Xcd6g5jowb2um9QR4UG3d6KqXRmVkXgEL+Ps6euKWI8wrs7Pw
         NjWDdw6ZhMd8cHtyOrKQqAkSEEBzy1dt02nZum9J5EZoBtupbZcbljuQvQYbiqUIkrTf
         uMFkexwVFErDfspIohSV5vBSJiEf4L5xCbe4PbQaXkUCS8InjI61tbYHMz6XePMYuXzF
         /pOOKMMf6AcHi5kMsdsQjMlPir830R40uGJiT0l6qmealLfP1KejydJTpRtsUyiOrPY5
         D+Lw==
X-Forwarded-Encrypted: i=1; AL+hErGzhY2Wzubudux1PERQ+2YWJuGAAML7anqNguZhkOz5e1lveDY016OhnlLZ9uEmfQoCdJyoJxAdms0CQFm88Pb5@lists.infradead.org
X-Gm-Message-State: AB4q+uEcKec1bVUZqKOtAObR0N6/2nIG2smykQj9S2Bqpc+NHZboYkOW
	z6Bc8n2t2qOsfUkMhqBrouN049TY8CXlGXioIdMoxKENpu9/UY5NJRUC
X-Gm-Gg: AZFdTZfjrwpfB8aNl5Ab1gm0KERxIvV0OAcXFK9PRNeLXf41DNDsqcteySkUvROehuo
	+uPcq5zudFMKuJvQ2yLzRbbJdTjhDchx/lPgQBDir0vV4Q10NEEr6KhXG23JYSoX1VWSB5MFqlV
	AeJh7/zqyR9NrtRUf6n8OZyKhhI4O012ymh2WVyV98gTXS1bMEQh6FSB/NfjlNhUDhM4nr/7s0H
	lxxUAcOQIeP4ydC1Pgo05AoAd43lwD+vftFuqhcVdLWqlhMnhd1RILUAqEqeHdc6Hok32MJtLtg
	ZxmDgYCui6KpxYoqpaeVjd6xok+HvGIisTSnQvcyV8VhztGMorh3How5rCKalkyHHMjW0HOPQNi
	1rwVmmijd/NqUzDbQc1SQt0JZup3hQzqrzpR6CAiAt6eSxIfhJknVHQSCctzDrl97Jn+Ma468pJ
	+Bb1gNsqwZM0LLY8PPoZ1heeVxD1Ckn5OIEjt4z0LwwsbcAbR2wsKYMgfgqeUvaw/o9YEslG+7v
	T89rUb8jcup4GEsKmHcQFQyWLXCA5at62JzzAmXpHXwXkWzp8ddXcLeS+Si8dun+N42GaZ8eeW8
	X78uxE1cYn7mFTXlJlPYk18WtY29ME2PvJyuYFON21Bty/EiUU6+jZxbUzAWfit9XFUGToydGS8
	fo5NhKKeFxpqox8zGqtvA4orn2ZvUeh7R1fldPabP+/U+mmCpozynW9tVvRK8a4Mmcw==
X-Received: by 2002:a05:7300:6401:b0:386:cffd:bda6 with SMTP id 5a478bee46e88-38b27896f98mr11626542eec.5.1798097608459;
        Wed, 23 Dec 2026 23:33:28 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f24c:77d3:9d5d:77e7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm1348958eec.27.2026.12.23.23.33.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:33:28 -0800 (PST)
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
Subject: [PATCH 0/7] Add BCM47622 support to the BCMBCA PMB drivers
Date: Thu, 24 Dec 2026 15:32:52 +0800
Message-ID: <20261224073316.285601-1-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_233329_727529_63D538D2 
X-CRM114-Status: GOOD (  10.65  )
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

The BCM47622 reaches its Power Management Bus through the same PMC3
interface as the BCM6846.

Add support for it alongside existing BCM6846 support by specifying
the BCM47622 specific data.

Tested on the ASUS RT-AX55 (BCM6755)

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
 drivers/pmdomain/bcm/bcmbca-pmb.c             | 42 +++++++++--
 drivers/reset/reset-bcmbca-pmb.c              | 24 ++++++
 include/dt-bindings/clock/brcm,bcm47622-pmb.h |  8 ++
 include/dt-bindings/power/brcm,bcm47622-pmb.h |  8 ++
 include/dt-bindings/reset/brcm,bcm47622-pmb.h |  8 ++
 16 files changed, 297 insertions(+), 50 deletions(-)
 create mode 100644 include/dt-bindings/clock/brcm,bcm47622-pmb.h
 create mode 100644 include/dt-bindings/power/brcm,bcm47622-pmb.h
 create mode 100644 include/dt-bindings/reset/brcm,bcm47622-pmb.h


base-commit: 5a05cba5d4d4d5cd80e893bc0be7c36e3273c5b9
-- 
2.53.0


