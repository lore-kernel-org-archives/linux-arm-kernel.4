Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CD3D606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 05:04:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GOoNvuu0;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c1VeMTqk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=IgDClbaQV20s9P8HFff9bcmx3+xdl9Fjakjg4qvjL7M=; b=GOoNvuu0I/y5GMJQfy4tL3GuDc
	0Fjtqunl9/Es5y22NR32REXVCHZTcdhhHA/UwbCUHv+inrnyt6QajYN/HWHo0JYY/GNppdJKRV/n4
	6gf7frabLXHFDHyeD12rgakS1AjYmsA2r1L+sNsE/PE9qotLo1w0Bd6er94VbS0vc+lqC24QF7Zd2
	sPK0Fa3hj6A5/18+LmSlqKCU++rVsMFYr6r4yMUno/jw/7o5ncEHzUY1vhMsM9CnLOLQXDsRUhBI6
	KstKouIWBSjdX7C8XrLf5lhZEemAJn+DeLJ973vuDLCvqnvXzdLNXRZmfOLsoL0vl9lM7D8VMmttt
	QVMEFZcQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZhwm-0000000219q-2num;
	Sat, 05 Dec 2026 05:04:33 +0000
Received: from mail-pf1-x436.google.com ([2607:f8b0:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZhwj-0000000218x-2RC0
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 05:04:31 +0000
Received: by mail-pf1-x436.google.com with SMTP id d2e1a72fcca58-8dfe501002eso81226b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 21:04:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796447068; x=1797051868; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IgDClbaQV20s9P8HFff9bcmx3+xdl9Fjakjg4qvjL7M=;
        b=c1VeMTqkVo1yqLm10umAvPEX12V+fS8wsMgIwxyO+XEidrBPsLzEPEH0uoPvM3+2dX
         4UZ4WFmMk2O8GIMA7kX/w8u5opdhLrgTRXVvTwxIehp03LbqtqyCavGTrfjAsliyPv/1
         KfKWADfwieoURkKjeAQyU6qz+dXiQLFM3mtcivXiT9OR/3I7dDuP4IQankig8szwv9Sj
         Zx4pUzvTplamlsCpO5LML/hYwuqu22U9TlQ/WQNRP571lfHQzXLQSOgPA3FFAaRktyUT
         ek/aZAZ34XFcFGpG+zm/EtKUzhU0p7fY8R0W084YLw95SXygwx/F2E6inLsRO35bK+yd
         m3sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796447068; x=1797051868;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IgDClbaQV20s9P8HFff9bcmx3+xdl9Fjakjg4qvjL7M=;
        b=baV9LM3m9gu8T6EZbmReexlkq8sBmI00vAv5k+8D2X26GuFAbCi1uB6R8a2clMKnxc
         MGE0Oyq5TL7IDY/6A8//HSR4/B5vmf65ljcQUjCFsPsoRpF13SK8UARhv1RA8yyoQtCA
         lGho6SbYQhCxql5FRCtm3ZWAGwroDIzdCU05JWBdB3B1kDFNNZTURExCq8pX7kuAR/Pl
         BupvKxe7mqlrjgkPwBv304NM04r2FGkfKhqJbRJ/7xEav808mJMu3qwzxPobEBS/zXN7
         N4d7MFbN1bg3Fcu3bMOpHe2CJMMDOirYWZBj6Z4vkApwjYESBjLpzYRaHeA/6rdGAEXY
         5ClA==
X-Gm-Message-State: APuU4Z8T7rFWzp/QCz+ccWy7wJGppDRRHdWMwijBP3RYHAP/CWewYDvc
	zLEQtax6xouahfLBl1yFVi5b/hzOk6R5nEXB8aiGDUThRM8xgZCD+7EdGtabSw==
X-Gm-Gg: AZFdTZc3JKlEgczdBAvKksP7I9AvHMi0DxiJzPY875Kd7glquiGO77PhViQWLeqC1hJ
	/oJAhd4jYFpP9OUrxWY1H205mP8/4t3gzXWSLJnO0uTV5L4GKKaZBzIR0G/OTleswiP/7CCA4HQ
	v5v5EyU6zCxY+IBlfz9st9v9CEcwD/7/Bt1fvh08RmlXIwd9N8njju2feXwz6Xwr6ycvpHCGiHG
	vtZQgWobSXjqRb4NqKcvn4P8/WfqWWjbBm9SCgKNgAr9mb8URygJGBO+G4QLZAhiZv7YZDeE+Y5
	07EvaWWJmtAMtXs7JzUY4oeXMdgh4OkBLlYVtTE24b+8vUnKabrAKv7LrOO21hBN5h7SjPMCwQ+
	pEjUMZQSZV4nCcv/qm+A0fV98Flf8RsluuQMygqNgBwFZpesRy32nk61YMR66wpBrr9L7wT1cBQ
	aC9mGKKGr27ZH0tFImncQgpn2CTrn9Yp+IX9GCRIj1/79T6aGwgsT/YJt+oAVPCZM7TdNouRlB6
	64r1UYnkCxAAsYCmylUT7hDSAV05A54h/auLZxH+w35D2qHzTrvXgDzE2x9siSPwfSONmMk5bHW
	LgpmdZ18A1osGX5+tsAkoqL0x5qus6Pjw65ghmfZl5frdtaiJapJ7E/gQHaW7MyOGfCdbT4QUuU
	RWYAZQqpjaoFHic4kijEPFnOL7qssMEZhTsXqQEFaCDnPtGpK7dxplp26LjXyoIrtf7uT/K+qPg
	XqxQ==
X-Received: by 2002:a05:6a00:2194:b0:8bf:ef6e:1eb5 with SMTP id d2e1a72fcca58-8de2dd04851mr3848338b3a.43.1796447068440;
        Fri, 04 Dec 2026 21:04:28 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f00f0d3sm2829470b3a.4.2026.12.04.21.04.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 21:04:26 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Gregory Clement <gregory.clement@bootlin.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: [PATCH 0/2] ARM: dts: armada-385-linksys: describe switch port 6
Date: Fri,  4 Dec 2026 21:04:15 -0800
Message-ID: <20261205050417.61345-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_210429_623988_050C3D45 
X-CRM114-Status: UNSURE (   8.67  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On the Armada 385 Linksys boards, eth0 is wired to port 6 of the
88E6176/88E6352 switch over RGMII, but only port 5 (SGMII to eth2) is
described. Patch 1 adds port 6 as a second CPU port, as was done for the
Turris Omnia in f87db2005f73. Patch 2 changes eth0 to plain rgmii, as
the switch adds the clock delays. This makes no functional difference
with mvneta.

Tested on a WRT3200ACM (Rango).

Claude Code (Opus) was used to help prepare these patches.

Rosen Penev (2):
  ARM: dts: marvell: armada-385-linksys: add switch port 6 node
  ARM: dts: marvell: armada-385-linksys: use rgmii phy-mode for eth0

 arch/arm/boot/dts/marvell/armada-385-linksys.dtsi | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

-- 
2.56.1


