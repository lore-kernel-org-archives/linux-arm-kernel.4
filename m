Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A117606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 12:00:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d2Mort+/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=riS/7cxDfsny47uZFU/BYLEntask8S0W6ryBqWU1hTc=; b=d2Mort+/kIn97r
	umixCLSTLzYer7jHEc7qUxWc4XjcvxWyaVJsjypnZvVrt28zXo9U8MReJbj/Wti+2pyEiOX74IjNl
	Hiki0ALqLUCLgStRRW94DMSai2X1lrUoKhk9Xl5ulBNFCdD56pjbvX4wLXgJ6GmLm6cNkJU5b1mh0
	oB+RNgb0wBSw7KFuFi69KiuHJaOyJ20sbg7xCzrJluEEDsp4m/mQEOhtuNf599Xs8tJ4QIMtKHvWU
	z7bV3pYhh1bfHYc9KY7FF0lx60EdKXobVHssPxxrs/upfkMJrGMd8Mx0K7+R4NUOR02q3cbyDkSHt
	Xtl9/lwgeFMmE2z3pOmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYj0r-0000000BPAw-42GZ;
	Wed, 02 Dec 2026 12:00:41 +0000
Received: from mail-oi1-f179.google.com ([209.85.167.179])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYj0p-0000000BP9i-1if0
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 12:00:40 +0000
Received: by mail-oi1-f179.google.com with SMTP id 5614622812f47-4f14642adb4so7828791b6e.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 04:00:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796212838; x=1796817638;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=riS/7cxDfsny47uZFU/BYLEntask8S0W6ryBqWU1hTc=;
        b=RxtxALE16oA3m0dC1vOEvSYqeOprkorUF/nZNgnnq/QyQ8kqtNhuVXOIbvDcaFp/xU
         pwC+tQtuAPuUtkQCeh2cycljfSjpdGMYIQGnym2uC7eIJO15vlDby9quVOFQU65v7Um3
         PBh5JJXeBWVxXG2EnxhLh1sxaa1Lip9S3KtvSgzXlMqkf9UGxyaIzrUFSz+sb/Xm7CGE
         iVwcVxBkwvhm8ADrVjnwgCKOfCWvD5A7t6ELCrrVJdieZiIK+49BbmXiW5FiYuNMWwOv
         RpcLihGu7mLTe5ELTdWyzqMxF/3nWPmwvX2rroCxGHDuv1vJ3qKtuOMAsQUIjQHCudv9
         9ZxA==
X-Forwarded-Encrypted: i=1; AL+hErGxl/8tjvVGEw1nH+jgaQv7C4o8exRYBQpGKtufqRvZubRvhRy9XT1vANfRI8FewNny8TamEtvm7/swXcjJ03j+@lists.infradead.org
X-Gm-Message-State: APuU4Z+pRMUtd14d+/VKr7pAatcpN3HC+qiBNgZBqcANeyup6/BruryP
	HkWitgtZK96kS9TXjRCHAsOYaeUOn2Kf6/RP2ABPa2F+X5o4MjTyEtur8tUKSzNHGA==
X-Gm-Gg: AZFdTZfy9GsgNttEkBA6QM94eQHHL1pZ3Nr3o5NNgFgR1DJp4T3ne5tL/NU7eoJt6NV
	I7sVQkXRkygyiVnht0zd1WfaCH4+G7FJdlEzG1AeNusskqI2N70fUJy9Cip0NM5ol6o8ZYt5uxS
	7b47ROHmpbr53iyoHGMjlhkEEPC1aIZA/vWVIYdti8RA/uKKzl3kaJ7L2hwOpB6CuB8Efof0kN8
	x/Qvkimfwi1feQaFwd+7I3AmPuuuHpwLGJnzl7DDORTkEH21fqVbGhypRGVu3si4gPAdmTBNpL/
	aTi5YBlKuva1utClDuaN2RfVSDsXuTlZU4lKg5W2ljdUntGs2EdyK2iS/EiR7haesH/tuJLwN//
	FCFo5rKIe2CMeJQc+0LJ46+4bd6lrBzSF8WhLNFNgQ4fdqenRWyR8JdNfIDsB+3qO7PY/I5WjVf
	+33Kz25ifxhk9CvaAeKgi2sNTgflaTYdwWcSrigfIGJXCiBJvLncHQNEcfrVIioZT0VVPqpbQV/
	vEhFdrg7X2deF3VCIwYZM3czV5orutcRYRGkOwT2GGOp+5y1Xp0r4K10NCHUY9pdvJXu9zu1H+4
	KNhmcl1GrAu+spBh8T6ZeOuqW0oT3pqsh8PhJgXv0ZPHKSh0UpqImbkkmt0YmmF4rNNYqFup3SH
	4fXDrzy1j8SNbQbO70yHHMgMY
X-Received: by 2002:a05:6808:1394:b0:510:7dc8:5ff7 with SMTP id 5614622812f47-57a0a40536cmr45402308b6e.19.1796212838003;
        Wed, 02 Dec 2026 04:00:38 -0800 (PST)
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com. [209.85.161.41])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a3485a164sm28563813b6e.10.2026.12.02.04.00.36
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 04:00:36 -0800 (PST)
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-70059e4dab6so6920230eaf.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 04:00:36 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGuUPtMiCbcQ1pQSo0UM2/h+08J/m9jE/N8M6JJq732ICx7ALyAbRxAtfnq0WoQ/AoImXaUt09G2AoW+fwc0Tsj@lists.infradead.org
X-Received: by 2002:a05:6820:604:b0:6f4:9618:bada with SMTP id
 006d021491bc7-71b7a42a8a4mr23109809eaf.0.1796212836212; Wed, 02 Dec 2026
 04:00:36 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260930160629.1822-1-fourdollars@debian.org> <20260930160629.1822-6-fourdollars@debian.org>
 <ar4Ju6oGkWGCOlct@ashevche-desk.local>
In-Reply-To: <ar4Ju6oGkWGCOlct@ashevche-desk.local>
From: "Shih-Yuan Lee (FourDollars)" <fourdollars@debian.org>
Date: Wed, 2 Dec 2026 20:00:23 +0800
X-Gmail-Original-Message-ID: <CAAT15mMLQY1XDLyzG2sS_Z_Mj5LL0M_gFLXBoFNZGFsamQ17bg@mail.gmail.com>
X-Gm-Features: Aa3M54qiTprPEOfQk2Vy9bJ4_kVTLsV2wPeARP-2kCUy-6FG4Ki3WdWxhXZ3FN0
Message-ID: <CAAT15mMLQY1XDLyzG2sS_Z_Mj5LL0M_gFLXBoFNZGFsamQ17bg@mail.gmail.com>
Subject: Re: [PATCH v17 5/6] spi: pxa2xx-pci: restore LPSS private register
 state across S3 resume
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Mark Brown <broonie@kernel.org>, Mika Westerberg <mika.westerberg@linux.intel.com>, 
	Lukas Wunner <lukas@wunner.de>, Daniel Mack <daniel@zonque.org>, 
	Haojian Zhuang <haojian.zhuang@gmail.com>, Robert Jarzmik <robert.jarzmik@free.fr>, 
	linux-spi@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_040039_457993_CE768F79 
X-CRM114-Status: GOOD (  22.80  )
X-Spam-Score: -0.8 (/)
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

Hi Andy,

On Thu, Oct 1, 2026 at 3:20=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@linux.intel.com> wrote:
>
> On Thu, Oct 01, 2026 at 12:06:28AM +0800, Shih-Yuan Lee wrote:
> > On platforms where Intel LPSS SPI is enumerated as a bare PCI device
> > (such as the Apple MacBook8,1 on Lynxpoint-LP), the LPSS power island
> > loses power during system sleep and powers up with the controller held
> > in reset. Because the device lacks ACPI companion objects or MFD
> > binding, neither drivers/acpi/x86/lpss.c nor drivers/mfd/intel-lpss.c
> > restore the private register context across S3 resume.
> >
> > This causes memory-mapped I/O reads on resume to return ~0, resulting
> > in PCIe Completion Timeouts, missing interrupts, and dead
> > keyboard/touchpad.
> >
> > Restore LPSS private registers and deassert functional, APB, and iDMA
> > resets in the PCI glue layer:
> > 1. In suspend, quiesce the controller queue via spi_controller_suspend(=
)
> >    so no transfers remain in flight and chip select is deasserted.
> >    Then save the LPSS private registers (LPSS_PRIV_REG_COUNT 9 covering
> >    up to offset 0x20 including reg_cs_ctrl at 0x18). Ensure the clock i=
s
> >    active for reading MMIO registers using pm_runtime_resume_and_get(),
> >    balanced by pm_runtime_put_noidle(), before calling
> >    pm_runtime_force_suspend().
> > 2. In resume, restore LPSS private registers and deassert functional,
> >    APB, and iDMA resets via pxa2xx_spi_pci_lpss_restore_ctx() before
> >    calling pm_runtime_force_resume(). Because the controller clock
> >    remains gated (clk_enabled is false) during this restoration, any
> >    interrupt arriving on a shared line bails out early in ssp_int()
> >    without accessing registers on a controller held in reset. Once
> >    resets are deasserted and private registers are restored, call
> >    pm_runtime_force_resume() to enable the clock and mark the device
> >    active, and restart the queue with spi_controller_resume().
> > 3. In probe, call pci_d3cold_disable() for Lynxpoint-LP (is_lpt) to
> >    ensure the PCI device cannot enter D3cold during runtime PM,
> >    guaranteeing that LPSS private registers are retained during S0 idle
> >    periods and only require restoration across S3 system sleep. Set
> >    DPM_FLAG_NO_DIRECT_COMPLETE to prevent PCI subsystem direct-complete
> >    bypassing system sleep callbacks.
> > 4. Scope LPSS context restoration specifically to Lynxpoint-LP
> >    (PCI_DEVICE_ID_INTEL_LPT*) devices to avoid perturbing other LPSS
> >    PCI platforms (BYT, BSW) or non-LPSS platforms.
> >
> > Export lpss_ssp_setup() and core runtime PM ops so the PCI glue layer
> > can invoke them around private register restoration.
>
> No, as I told earlier please find a way how to not add a code duplication=
.

Agreed =E2=80=94 I will avoid duplicating the LPSS private register save/re=
store
logic in v18.

As noted in my reply to Mika, on MacBook8,1 (Wildcat Point-LP) the
controller at 00:15.4 [8086:9ce6] is enumerated as an independent PCI
function rather than via intel-lpss-pci, and drivers/acpi/x86/lpss.c
also skips its ACPI companion (\_SB_.PCI0.SPI1 / INT33C1) because it
uses PCI BAR0 on pci_bus_type.

For v18, I am preparing a prerequisite patch that extracts the common
LPSS private register definitions (LPSS_RESETS*, LPSS_PRV_REG_COUNT) and
helpers (lpss_deassert_reset(), lpss_save_ctx(), lpss_restore_ctx())
from drivers/acpi/x86/lpss.c into include/linux/platform_data/x86/lpss.h,
so both drivers/acpi/x86/lpss.c and drivers/spi/spi-pxa2xx-pci.c share
the exact same implementation without duplication.

Would extracting these helpers into <linux/platform_data/x86/lpss.h> be
acceptable, or would you prefer unifying the PCI-mode LPT/WPT LPSS
save/restore at the PCI PM layer (similar to drivers/pci/pci-mid.c)?

(Also, for the other patches in the series: I have dropped Patch 2
entirely as you and Mark suggested, fixed the probe ordering in Patch 3,
and applied your style cleanups to Patch 1.)

Best regards,
Shih-Yuan Lee

