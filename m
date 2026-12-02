Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1FCC606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 11:15:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xmJQo3Kr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xLAY8hX/X0S0m5l0ACievJZG+PdNT+0j236XvLpenEo=; b=xmJQo3KrpvzU5I
	3+M1ZdDO0o4MMdcichoL1FfcpuEr/vAbDVeNbz9tbBP3wGDags72PpHtYnXqfHBuvrmDza+eBf7oA
	GDtFDAhrVKFJ/amCLOW7mGWHXtAJ4zsjvSvm8Pk/oVOOc8gMjX/joZ7kW49kWQmps9mztfkGA4izJ
	7RK38ot+kKYW027227lnHmRdGnouV48YxAGt6+s0Yfu3BWiab0kzMtiU2noBR6G9m9mGXWUHdsNK1
	JBsPpeONtfTBHsuwhBmkv3r8Rt3oTEr4MMGilAwq+Knlzp4L25w+MW8OCqSsFGPUj/0IY8H6qZUOc
	LMcN1cBa7huM7FWAGeBQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYiJR-0000000BHgM-030m;
	Wed, 02 Dec 2026 11:15:49 +0000
Received: from mail-ot1-f43.google.com ([209.85.210.43])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYiJO-0000000BHf8-08WI
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 11:15:47 +0000
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-862d919fb1cso6326245a34.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 03:15:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796210144; x=1796814944;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xLAY8hX/X0S0m5l0ACievJZG+PdNT+0j236XvLpenEo=;
        b=re6EQSc1ZonIzI4KnSjbzhg+qxiedSNAd0gMquvVZxwsbCtsJfk8vYMlJ5tUoBrF3v
         UDpT5iDBAvJsbGO1mxbyluWyf/wT0GkulqmqJr4/hnY/FIHWox/woHow0sMD718ECr2v
         jpv6JhK12rOXINfQau4UD0iNlmEJ6QkncbnC8zTrrTAGy34+2kcrF8HHrBnsa5shj9l8
         AdYN0s0+e7Q0nBcKYp0VpZEMltldEqazvEIjCH1v+ZL52zoC6egK6lQ3BXcCBK/dE8DC
         QSQm9r6ocf+4fjCRl3i3MDbE6vsW25BQosxvX+sQGYXJMzsc+F3/30gwPnJ0TBkjaaxO
         /Okw==
X-Forwarded-Encrypted: i=1; AL+hErEAZwvnmHD36Y/SBcKZHINId4LmNGTiNaVp0TsT/0YyTwZzVi1eSKK/y0EXSkf1Ru51KKXX+v97pvQQmvDOQ7a8@lists.infradead.org
X-Gm-Message-State: APuU4Z+seSRaMiXtP/3ryFWKErWTwga2wd2cqopgyt03mtCTwtjN9yh2
	4qXe13O2cEDXoqGR32FtqI7F2YVav6yvneuSF6WzOtZ1Lvdaw5oHEMkyCj70XMw/Hw==
X-Gm-Gg: AZFdTZfKSBMG2sqR0e+l1C3wjLhhNM6V7YSP/3zL52bCDqEyN1U7ZwOhZOI0EfVUHDQ
	OQVl25xSKC1y6vqgIg93wOFQqPI38wqd1eHypN6C/D8xfZNaso5/X9881sXJOkpsBEJNeGU9Fgs
	rQCRl0JlcGt2cs3rgALcw3nX2GaqdrH5gWPYuVQQdkpZ4kV6fFsIPaWtVgJdX6lF062ggjQEJll
	lLFPQBatVkZ5ePfdvXNCyJzMRed0nPIt/fTuJjh02uXHmhrJ/YjM9dE6wfnG89gbg85N1OB/dCK
	zV3rjiAAty4PUehiIieStlanisg9NjP9tE2GgEjeM8cb2iYbb/+sbNk0TxEMQodl0DhGCrlmukT
	5VSSQaELaSoWPgdyqfHDABemzGrLP2Sc/pzSnF3trExjwYFIjL4zVoOqC+juHlRTFhvncAHH7ND
	jiGebjya6XEJqe6LkZx4uVYTyqMYf0WNPsrKnL+4W2mXKKhy4cKCUO54tDoGl25/BfJJ3Nmi8UW
	Y41hhdi9pM+sAwU/Qao689TYnsJixCWDPJyfymRc4NaiwrGrMQCXhD5OM4j6KTJ/6p1s4f1bhlr
	zJ0SYUUWajaTmXdsnUcuclUfce7tMYYJlWrNeIfaGHWWhtYKnOhMptRsCsk2r1m+pMtdkLGBJXX
	Mk4Uq60JoGJPzYaYcTC3K3P4=
X-Received: by 2002:a05:6830:25c2:b0:82f:5471:4dd7 with SMTP id 46e09a7af769-863159c9683mr43298526a34.30.1796210139589;
        Wed, 02 Dec 2026 03:15:39 -0800 (PST)
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com. [209.85.160.54])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8631670c44dsm27994834a34.0.2026.12.02.03.15.38
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:15:38 -0800 (PST)
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-4adae3eb4d3so5026393fac.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 03:15:38 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHnfB7wQ8oz/6HQDFlQY1ogphzI8UkLb7kDgGjVCdEcX3l2f2+XlSzMl+1iOyqMDXxf9ZhUUW2pKbj0LSQ0Eo9e@lists.infradead.org
X-Received: by 2002:a05:6870:160f:b0:49a:84fb:a67e with SMTP id
 586e51a60fabf-4bc81aa22e7mr39413360fac.19.1796210137977; Wed, 02 Dec 2026
 03:15:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260930160629.1822-1-fourdollars@debian.org> <20260930160629.1822-6-fourdollars@debian.org>
 <20261001041301.GC176164@black.igk.intel.com>
In-Reply-To: <20261001041301.GC176164@black.igk.intel.com>
From: "Shih-Yuan Lee (FourDollars)" <fourdollars@debian.org>
Date: Wed, 2 Dec 2026 19:15:25 +0800
X-Gmail-Original-Message-ID: <CAAT15mPZnOd+kmZv-SuM6QHTqT_s5aDAs8j9Re6PnbuLWtytWg@mail.gmail.com>
X-Gm-Features: Aa3M54qQo66rodlWvfc49TTXDscE7i_vReiZDtPO5EXoPvyvpBvPD5blLKPr6Es
Message-ID: <CAAT15mPZnOd+kmZv-SuM6QHTqT_s5aDAs8j9Re6PnbuLWtytWg@mail.gmail.com>
Subject: Re: [PATCH v17 5/6] spi: pxa2xx-pci: restore LPSS private register
 state across S3 resume
To: Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: Mark Brown <broonie@kernel.org>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Lukas Wunner <lukas@wunner.de>, Daniel Mack <daniel@zonque.org>, 
	Haojian Zhuang <haojian.zhuang@gmail.com>, Robert Jarzmik <robert.jarzmik@free.fr>, 
	linux-spi@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_031546_076926_76891471 
X-CRM114-Status: GOOD (  18.59  )
X-Spam-Score: -0.7 (/)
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mika,

On Thu, Oct 1, 2026 at 12:13=E2=80=AFPM Mika Westerberg
<mika.westerberg@linux.intel.com> wrote:
>
> Hi,
>
> On Thu, Oct 01, 2026 at 12:06:28AM +0800, Shih-Yuan Lee wrote:
> > On platforms where Intel LPSS SPI is enumerated as a bare PCI device
> > (such as the Apple MacBook8,1 on Lynxpoint-LP), the LPSS power island
> > loses power during system sleep and powers up with the controller held
> > in reset. Because the device lacks ACPI companion objects or MFD
> > binding, neither drivers/acpi/x86/lpss.c nor drivers/mfd/intel-lpss.c
> > restore the private register context across S3 resume.
>
> Hmm, how is that possible? The LPSS is a single PCI device that only the
> the LPSS MFD driver binds to. I don't think it is any different in Apple
> platforms than any other regular PC platforms in that sense. What does
> lspci -vv show on this system?

On MacBook8,1 (Broadwell / Intel Wildcat Point-LP PCH), the Serial IO
controllers are exposed as separate PCI functions under 00:15.x rather
than a single multifunction MFD device handled by intel-lpss-pci:

- 00:15.0 [8086:9ce0]: Wildcat Point-LP Serial IO DMA Controller (dw_dmac_p=
ci)
- 00:15.2 [8086:9ce2]: Wildcat Point-LP Serial IO I2C Controller #1
- 00:15.4 [8086:9ce6]: Wildcat Point-LP Serial IO GSPI Controller #1
(pxa2xx_spi_pci)
- 00:15.5 [8086:9ce3]: Wildcat Point-LP Serial IO UART Controller #0 (8250_=
lpss)

Relevant `lspci -vvnn` excerpt for 00:15.0 and 00:15.4:

00:15.0 DMA controller [0801]: Intel Corporation Wildcat Point-LP
Serial IO DMA Controller [8086:9ce0] (rev 03) (prog-if 02 [EISA DMA])
    Subsystem: Intel Corporation Wildcat Point-LP Serial IO DMA
Controller [8086:9ce0]
    Control: I/O- Mem+ BusMaster+ SpecCycle- MemWINV- VGASnoop-
ParErr- Stepping- SERR- FastB2B- DisINTx-
    Status: Cap+ 66MHz- UDF- FastB2B- ParErr- DEVSEL=3Dfast >TAbort-
<TAbort- <MAbort- >SERR- <PERR- INTx-
    Latency: 0, Cache Line Size: 256 bytes
    Interrupt: pin B routed to IRQ 20
    IOMMU group: 3
    Region 0: Memory at c181c000 (32-bit, non-prefetchable) [size=3D4K]
    Capabilities: [80] Power Management version 3
    Flags: PMEClk- DSI- D1- D2- AuxCurrent=3D0mA PME(D0-,D1-,D2-,D3hot-,D3c=
old-)
    Status: D0 NoSoftRst+ PME-Enable- DSel=3D0 DScale=3D0 PME-
    Kernel driver in use: dw_dmac_pci
    Kernel modules: dw_dmac_pci

00:15.4 Serial bus controller [0c80]: Intel Corporation Wildcat
Point-LP Serial IO GSPI Controller #1 [8086:9ce6] (rev 03)
    Subsystem: Intel Corporation Wildcat Point-LP Serial IO GSPI
Controller #1 [8086:9ce6]
    Control: I/O- Mem+ BusMaster+ SpecCycle- MemWINV- VGASnoop-
ParErr- Stepping- SERR- FastB2B- DisINTx-
    Status: Cap+ 66MHz- UDF- FastB2B- ParErr- DEVSEL=3Dfast >TAbort-
<TAbort- <MAbort- >SERR- <PERR- INTx-
    Latency: 0, Cache Line Size: 256 bytes
    Interrupt: pin C routed to IRQ 21
    IOMMU group: 3
    Region 0: Memory at c181a000 (32-bit, non-prefetchable) [size=3D4K]
    Capabilities: [80] Power Management version 3
    Flags: PMEClk- DSI- D1- D2- AuxCurrent=3D0mA PME(D0-,D1-,D2-,D3hot-,D3c=
old-)
    Status: D0 NoSoftRst+ PME-Enable- DSel=3D0 DScale=3D0 PME-
    Kernel driver in use: pxa2xx_spi_pci
    Kernel modules: spi_pxa2xx_pci

The full `lspci -vvnn` output from this system is available at:
https://raw.githubusercontent.com/fourdollars/MacBook8-1/refs/heads/main/ls=
pci-vvnn.txt

Best regards,
Shih-Yuan Lee

