Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DD50606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 09:21:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J3ADIFq3;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nqZqS78z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=nCJu1cnBIyLfTU/B4a0reIl4igeNKbsStHYQ/bPEQEg=; b=J3ADIFq327PKzPebJdH67BwKDj
	3gk5PgUOcgyRLy+ZKNhPjNWSCxoH+lpEFGZvlpwTkCUws7dSwm0MRA1FY7yVb5wJkOu2mCl2JlNx2
	5Zbk1UyMkvOShkZf5luMNHWjcxUrdKQunwIpIjrZpicTDgNYjhmbp2bb1MtRyA2Z4iyZV5UPF+FEn
	0WtIJAcgPg4cRsfinufacfNZEqjLOOy1RtwpfgBrpDJIH1c/3y6FSwwu/qByHMf/GZpGUfL0F3IQh
	qUlVMlmdK1WUU/c0aqbUqJvJrVsZHfoPAqmboWU+v+Gy/yc5yqedy/onY62I8hFugVgISHFoilDBJ
	31m1Fiyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlCY-0000000D72G-40W3;
	Wed, 16 Dec 2026 09:21:34 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlCV-0000000D71B-2DAI
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 09:21:32 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-49412eb1474so1021781f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 01:21:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797412889; x=1798017689; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nCJu1cnBIyLfTU/B4a0reIl4igeNKbsStHYQ/bPEQEg=;
        b=nqZqS78zUi0OFcNDahxnmD/1JRCte2CPJfS6zlwbvOwoJvupWRmcuHNbac0FeQyPOK
         SmbN6DHxnc2Bv9aINkvMrWMvmjmGaW5P8y1CqZzB6EZDg2/+Y9gz/ywpWasQhPbWq5QI
         cIiHtThcL4GPqs68Rc1UvVsQ6FBhjmPk2u7k2P6co1mKf0b9lGTnZKZcbEC0DAGKKGZS
         x/jsU8Bus7RebC7SkpGUmQKPMdu2B2QHXOqM30FuTeuF8Msy4oAUSDLzeOpX6M8eUe3A
         wHbYYojeqYlbvWT9QvUs7eprKpWJSNL4j7BCdj1UaCeFqDGaqu2eyXl4bhbhK5LuRJUt
         hJzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797412889; x=1798017689;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nCJu1cnBIyLfTU/B4a0reIl4igeNKbsStHYQ/bPEQEg=;
        b=DIyNl3UxyyOFCwZwvszxudLJprSuJTA62qNRHIxmc2MV/iGcLTeWy3kKhqYWKsGo0x
         4Pangoh1KovDDGTQFjSxQ6YsGbhFum7o422UKOllsqgEbFdLc5trO/Ecx5fh9pfpAVa6
         ZseTw8rPLe/3j1qeFnp8gTPxt4aXTAJi+h4tcVeYM8EsVLCLZicUwaydBnGUTUFeNUsU
         twUqUYq3OsHBrruM8pur6FAcOo4K6VteyyTWgdvgFKxAhC6G8bsdmOyGR288kLfHjU/P
         2P5AzTbxdK1WzVUe5p6QkKEfvJoNDrgSb2H/jAjosSmXDQf6Qb8OGS+gQPPhhpmmScdJ
         tFaw==
X-Forwarded-Encrypted: i=1; AL+hErEwQBxor9gv7IcBacW12p8EDVWVQZwD+aLhehkv6rceyM7fZHxaTQMOtM6RC9NIXsqKLbHEpCyfIWDEbUxc+wsV@lists.infradead.org
X-Gm-Message-State: AB4q+uE4uPCqFfMjsq0rcthzSTTF1pgh28pSCAmH5X230u6X0i1Y13uN
	sxPY5YvxwNnV95mwVP03rupPputKcZYEbKtq7osYtCzJFfVm7wimQvcU
X-Gm-Gg: AZFdTZeeb/h5dSSnUWt6d6R3QVB6A5cajU0YKNv2H8kCkCkftjEys4YLK2drkBcnIEW
	ACWIqy/DHYTukLHucNqCadEOgUMAedMdPhuXT+tkjbdfoeQHNj01qdeYPOTa5w0Rqyl9Hiu3KWv
	F1CU3rcr4OoQx456qZ5FQIKIV62t5PaFyGFFjC/3tbEiJ6exoZz9PfcMMbBIqPBnWadPbmjMx1x
	e2N1dbYRdcmvrcclF6uc/hizRz5a3U2uqMqpvXsaqOhbKWnzMnQ7Q8P9XyEwUvCTmQH0E45Jmo5
	Mh7dVd5dOpgfFR3oOC2dXK7QSJT+2JL5L7ms/2bSOFJoBllBlc4HBQRHahq7Tpniny3I60KcapO
	ytA9ARlPPnS9PYcylnM4K2ZmFNxU+hVA8uayTClKd5cQFurSVQYLdKbnOBQxtZ5W++l+981cAII
	JCupJZWb7pQdX7tm+w0L+dvc9d0tCZmdLVs0nFV7tbNP370ip7zW7vAZdxdjd7Hag9uBzUNS31C
	mg5HJX3aKtB0YjBzm8hxpLbJijeIag6Cx4Jfhu0BhVY39nHC3uOdcDY2CLW+1wCuossk+vfmqT1
	BoQf9C3jb7+aSi9WYgnmx4Lq7DOqrsopZuA/XloxS0cJti9pn+vbcyBvqD2dnx/SXL0cV7q3xC8
	a48kYZLU2kqSF9o0YFVPB
X-Received: by 2002:a05:6000:2405:b0:4a6:d298:832e with SMTP id ffacd0b85a97d-4ea5cbc8dbbmr3325373f8f.45.1797412889341;
        Wed, 16 Dec 2026 01:21:29 -0800 (PST)
Received: from angelo-Precision-7550 ([45.139.101.255])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327a1dsm4292427f8f.34.2026.12.16.01.21.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:21:28 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v2 0/2] Add the SigmaStar SSD20xD clock generator
Date: Wed, 16 Dec 2026 10:21:25 +0100
Message-ID: <20261216092127.1096401-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_012131_578719_C3C6B02E 
X-CRM114-Status: GOOD (  14.92  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds the clock generator (CLKGEN) of the SigmaStar SSD201
and SSD202D: the binding with its clock ID header, then the driver. The
driver includes the new header, so both patches should go through the
clk tree.

v2 addresses Uwe's review of v1 [1]. It also adds the clock of the
memory-mapped window of the SPI flash controller, which the SigmaStar
QSPI driver [2] uses. The compatible still names the SSD20xD family,
like the gpio, timer and qspi bindings of the same SoCs; the commit
message of patch 1 explains why.

I tested v2 on a Purple Pi R1 (SSD202D), with the UARTs and the QSPI
controller taking their clocks from CLKGEN and without
clk_ignore_unused. The console keeps working after the unused clocks are
disabled, the unused gates are turned off, and the window clock is
enabled with bit 5 set even after I clear it from U-Boot. The QSPI
driver reads the SPI NAND through the window, and UBI attaches to the
rootfs partition with no corrupted blocks.

The DTS changes that use the block will be sent separately.

[1] https://lore.kernel.org/r/20261211153336.1657776-2-angelo.compagnucci@gmail.com
[2] https://lore.kernel.org/r/20261211204902.2497797-2-angelo.compagnucci@gmail.com

Angelo Compagnucci (2):
  dt-bindings: clock: Add SigmaStar SSD20xD CLKGEN
  clk: mstar: Add SigmaStar SSD20xD CLKGEN driver

 .../bindings/clock/sstar,ssd20xd-clkgen.yaml  |  80 +++++++
 MAINTAINERS                                   |   2 +
 drivers/clk/mstar/Kconfig                     |  11 +
 drivers/clk/mstar/Makefile                    |   1 +
 drivers/clk/mstar/clk-ssd20xd-clkgen.c        | 222 ++++++++++++++++++
 .../dt-bindings/clock/sstar,ssd20xd-clkgen.h  |  22 ++
 6 files changed, 338 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/clock/sstar,ssd20xd-clkgen.yaml
 create mode 100644 drivers/clk/mstar/clk-ssd20xd-clkgen.c
 create mode 100644 include/dt-bindings/clock/sstar,ssd20xd-clkgen.h


base-commit: b8fd42bc9aa0277d658e13ec485df7eabf04772e
-- 
2.53.0


