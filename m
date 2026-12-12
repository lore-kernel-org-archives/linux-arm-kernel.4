Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 891EB606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 15:32:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jhrqPVmA;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cEQ7js2+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Date:References:In-Reply-To
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GUpzs/y7fETFxC/01eRusSowa37QPFPF4hODM55U+LA=; b=jhrqPVmAer5pq3qlsfeYB8lMc0
	tkBBHEhAbv6ZzOic+VRA3subG3stuZSMRq/q+yJAkyuG0QMTJGNwYzD7Zhq53sZQgc0lpS5lusgDY
	K+hsNyPuap+PY/ABu8Bmfi678YPQenX4M8F4OHamwxpI9xWhH0Kwa8ANeuj4wN5ubPUgDvDznjpsB
	s4C1pAbZFiAaCwtBEzgI83K/P01NZL5yOf0V92IiFXxvMp9dzQsQEaw//tKtyIIX7kzvHBkJqgepM
	hrsYdzL+Dt/GCixGyhzD3XxYvQKYSaCpwf9lBs8ovL88c925HC6gtE5th5bVoe4AFqCLyXTNlSfPK
	6RhmzO1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcP5a-00000003FW6-3EzI;
	Sat, 12 Dec 2026 15:32:46 +0000
Received: from mail-lf1-x133.google.com ([2a00:1450:4864:20::133])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcP5X-00000003FVI-2wbN
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 15:32:45 +0000
Received: by mail-lf1-x133.google.com with SMTP id 2adb3069b0e04-5c3a86bdcc4so1335947e87.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 12 Dec 2026 07:32:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797089561; x=1797694361; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GUpzs/y7fETFxC/01eRusSowa37QPFPF4hODM55U+LA=;
        b=cEQ7js2+/pCfipwqUpefm5CAx3RWABit4tZZK5LxUVoxuS0eXD66D0MbbJmyR/LWSb
         Y3lcP6oM3KIkgku0ZELUs7xB6WL1NWsSjLEFzRpGP9WxKXoPrhzYGTHTfXU8m7h6Nb3j
         BuDlg6f7oIM5GBQDeXRgCD5sqTrCzR6tD8u08C4h91MVs5KsoMxOlgdETfIQFweZfqVb
         AK7QOPt2vFA2AmcrLmHIjn4UqT1a2SxgUby4mtsAQbBCmxiZnxx9eAU1mWmZ5ngM2mtf
         EK9JY2PW/J0A/UG2bkT6jrAHvZb+qfDXrv/8mb/8BgwYSMXVXpHqfWY2GM10kPbXnHbK
         bqAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797089561; x=1797694361;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GUpzs/y7fETFxC/01eRusSowa37QPFPF4hODM55U+LA=;
        b=JZ9RULIqeoKueCRaLEzBL2ZyTctar4WSHorWUulWso956wHKmvWf2qMiWFQup9G+gR
         CIp+9pY242Ahy8j3xVCC6/oJFFP66Bugp+jstsXVfHnIIre7pX/MueI7lN9/RFHtKIzy
         NDv96iUhOWcyXn4rt/wyPJO+pv72nW0HrhW0uh9RD/wyH96F4GjimNNUhoPsIrSWnIXx
         tPxdYqVewcvZosBMCbjaTMoKUOBNsISQxz5G91cuLVWakBetdOlFPZ/wIhwRqekZFGoS
         Z6bCVseMucrCS8aXj0tYXrP3WxjDSO0r1aaGCRxa1Oihons6eCPfuXvX5DyiX+EODzQD
         /neA==
X-Forwarded-Encrypted: i=1; AL+hErFAzW+lHqB/L1NSebqkMoH6XuYbMKwNMZCv5TCscD6p7tqix/3mVLDbLoKkXpDvzch8yOuGB6p2hLCvgfw59CmF@lists.infradead.org
X-Gm-Message-State: AB4q+uFFDU5beGJSk7BOFdJSzt9rKP/Dw6WmZ+CD/CfDZtTvy57vJeR1
	WbbCNxi0NQq1oRpq1pCmMJXDWNzqomanENQe4G9FWRvsXtx/r/Fxe3ZC
X-Gm-Gg: AZFdTZfEzcECNDPy8+IzkOiy96Mm+5EDDv36P18zUJlncIxxdMGnaKWgJNZ+dn0p7Tv
	OOHr+LatR/P7DJcjENgcU3D8wUEn91zTClp6tz14Qi/9yo5ZUngMqPFpCNHPRi/h2o2XVjQVmyR
	7oQFdfLvBKMzB4dEdqXDg/B8n/RJlwN+izqRm377gQVy5yUusye+938MKQheD2GWoPMdJU7cEEJ
	FFpshgjGzWIgxi1nCW2O4BHBlkus5vcLvlgie98+/hjiQLAdxgvmVdltKL0fIuiJGVQGaDuwAL7
	q07Xo4VpEfEr+x/04oSxyETi4DB2TKBpcgevECuCN/ZC4dqkTmRjSmXNIBKNhPH0wYxME37c2dV
	cwZExeLyhv8jp7j47IGdYTjSx7UHqzOq7DarwbYkhh2/jEWBgGpGQfmbKspXRpVKEplv/Dhw2+w
	pJwMN3HWq6iaujat+FZa/LkpcGdh/faz5QdYxwQ6fNQwDU7xkLRsuBhGpKpPV/FfPKCtReu7p5e
	LVhw4lUnisQh8O65GNsIZuesmINiw2zvreJWGkgfRNGVZG8Arl6N85J8u5DbRB8XqKo4O6elHoN
	y74mQylA5r5jOFRCcP8KzoQEqtZFzcm1Bc0GLN6hXcIfKhh/EcNkSiZBHorgliG1cb41iwalz0h
	v
X-Received: by 2002:a05:6512:2c90:b0:5c3:9d02:116d with SMTP id 2adb3069b0e04-5c518484922mr318391e87.3.1797089561125;
        Sat, 12 Dec 2026 07:32:41 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51af8a5bfsm152131e87.18.2026.12.12.07.32.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:32:40 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Brian Masney <masneyb@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Stephen Boyd <sboyd@kernel.org>, Jerome Brunet <jbrunet+clk@baylibre.com>,
 Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
 linux-gpio@vger.kernel.org
Subject: Re: [PATCH v7 3/6] clk: Add Cortina Systems CS7542 clocks
In-Reply-To: <179706512247.4.6828433271457472473.cs7542-clock-dividers@gmail.com>
References: <20261208-cs7542-syscon-v7-0-94bc3b586968@gmail.com>
 <20261208-cs7542-syscon-v7-3-94bc3b586968@gmail.com>
 <179685725722.364129.13176771017870447526.b4-review@b4>
 <179706512247.4.6828433271457472473.cs7542-clock-dividers@gmail.com>
Date: Sat, 12 Dec 2026 18:32:09 +0300
Message-ID: <179708952929.5.17479795124274054889.cs7542-pcie-enable@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_073243_834655_2E0B461D 
X-CRM114-Status: GOOD (  10.54  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Brian,

I tried your divider model on Almond+. Registering CPU and APB early
and AXI at subsys_initcall time worked with the A9 timer. I'll keep
the PCIe enables out of the initial clock series.

For a follow-up, I measured serialized reads of the local root port
ID (DBI) and wrapper status (APP) on all three ports. These are A9
cycles per additional read including the interconnect and a DSB.
The AXI ratios come from the firmware tables.

  CPU MHz   CPU/APB   CPU/AXI     DBI     APP
      400         4         3    80.7   144.1
      600         6         4    98.6   186.9
      700         7         5   116.6   226.0
      750         5         5   117.0   226.7

The register path tracks AXI, but the enables also affect the link.
In a RAM kernel at 750 MHz, with both Wi-Fi drivers unloaded and bus
mastering disabled on both endpoints, I cleared GLOBAL_CONFIG bit 10
or 12 for 180 us and restored it before reading any PCIe registers.
I left PCIe2 (USB) enabled throughout.

Over each 192 us observation window the selected port counted only
2 incoming SKP ordered sets, versus 37 on the other Wi-Fi port. The
selected ports counted 19 and 20 TS1s respectively, versus zero on
the other port. On PCIe0 I caught Recovery.RcvrLock with rdlh_link_up
still set. I stopped the test there. The subsequent reboot stalled
and I had to power-cycle the board.

I can't tell whether each enable gates several clocks or the AXI
latency comes from the interconnect alone. Is there a way you would
recommend representing this control in CCF without claiming an
unverified parent or rate?

Thanks,
Fil

