Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1F84606A335
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 14:35:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z7Nh3h3A;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qSMhJ/yF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zFCHA0GI+hxIgg5XlxS7mqnhVsPMo6ReWb/Yhhdw7Qc=; b=Z7Nh3h3AQGePvQ
	qJ34NzPdPNlSLWAtk792hqwqTg4QUSLxTOIuClHQyt43hD3mAy6fDwnG9fk+R58lu4CCnRyUu1H3t
	uXCBx9hXUZMuC4ovkFYmwR7xZgsUczFp5tVWRvUjAOmKr+j+CNoG+EyiXYHGEy4Sy/lJdfx1hNl5v
	Q74FM3hk6bRvGvwPEuX3Tczy0a6BLVZnLkblvb/hJEMbCwKIfm5nwXzITRKcS5sYsgwAFvw811Y8V
	ZiJHSvSl+0AUDIvE04OD0/RtSi7rVEH5p9KDjuTH99Pg2DxxL4Z0IXbm70P4jy/dNFY/GUow5BuSA
	kP/y3VpVV0MbSPbP5N4Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZoP-000000060iG-2WIV;
	Mon, 07 Dec 2026 14:35:29 +0000
Received: from mail-oa1-x34.google.com ([2001:4860:4864:20::34])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZoM-000000060hg-2mc8
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 14:35:27 +0000
Received: by mail-oa1-x34.google.com with SMTP id 586e51a60fabf-4bd734cf350so1924871fac.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 06:35:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796654125; cv=none;
        d=google.com; s=arc-20260327;
        b=f4vWnUNoeb9dB0/U+hab6BGeOdZJfWeb7X5tbEUwOx9yx6ZOSqFT3QbxlHyUlT9jyd
         RrIAqQUU6vA2nqu7JzKk9YnHcHHiMulfiEW37pMCycUoO+c6P2WDl7z8wuD2QdZjnJj/
         GchHnIdZ+oQcyxp0uPVI+zSlfSeRWEUXKE62mg/MPHsVPPM84M8rL5yHVsDNOgiTRmaV
         Zuy5oZ1MgWh41Y8QhXmfh0tpV9gEL9KrNwY9oPOlpnURm9GdpFQiYbV9eN8IZu9BcNNJ
         ZqBvqdzV1us1a1u5ZRGql+Rk57fx/7CXMOZT1vIRc0KXbuA+19F1Cfe0Vddr35ydiDVA
         vU0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zFCHA0GI+hxIgg5XlxS7mqnhVsPMo6ReWb/Yhhdw7Qc=;
        fh=k718jCXnk88xfZxlQVK63+LsBz29z3bs3aCqk66E5wU=;
        b=LWv8wrpfz82xGy4Yc3c9x7VBWNNkT+g5BEAtNm8hTUvNXYvh1AX9CDN7GUb85MB1ME
         Tcx0nc+sQ3xj7JD4KE9gIFd0U/32L1VO8+9YhpCYhY193GhHktsVnd6i8LI4JmS099Eq
         bxECI0bJ8YvAkbJQgTlc30fJ322EMds1XtKSQAEHD7qDcHalR1sJk9NXSJYiEm4Npj0Z
         1ZtEga2cEKZXA8PFO9UbVWqJMTg/6iHEtmrc3eYcmsAcxhfJluEa7cJMb8aqbg+XZ0rq
         g5q2BdWngSPxXFWzsUImcwUBS0rBihoqVdmNSFP81SDzwLNmJlySu/ThZZn1QLef1bkr
         pdRg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796654125; x=1797258925; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zFCHA0GI+hxIgg5XlxS7mqnhVsPMo6ReWb/Yhhdw7Qc=;
        b=qSMhJ/yFYOI8xO0BhL+C4uC6SPgO6Hj/f7XUQDrnxWSNUqwt2INhOm/FFb+4LgZopE
         fhKUP+kW48gNBChWLyMShR+3rDJXcX3atXvLctNxKQNeO3Xds/3stRKX1St/to1K/O0R
         LPUpoI4sr089qJItr+eGzjbeHwOCwqvtpr2swK48fnPLkv6327vOGbBCJ2A87nEutViR
         kIBkCazcPauvtZ3GBOc59oMMZyGWAIV561StMLO5Sr9FRPioVJNFXAOFCjdUK/qu/0QN
         PIK0V9pug84cYLfaB6g8cg2WWBv27pk1t2IzqsgLApsuD9GcmRb2b+W3bImROSkElAmD
         BPKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654125; x=1797258925;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zFCHA0GI+hxIgg5XlxS7mqnhVsPMo6ReWb/Yhhdw7Qc=;
        b=Dy8kgzQhty5YTn3kmohyhBGTGAQv8NzvG/+Eforn5KB3jI+Qp8Jt5LyemzxlF00QNn
         GVkSjx2FK8M/PDJe3wvzoD+hHi7j0BBsHX8O0/htEqsHEiwCUXev+KasdFVM2VwwQiL1
         JzOLe1jp5YxRFCGXbxA1uBy40pfmyTCdovCNue+geBqxShIDIhvsDfyUXROq2b1Ko9CE
         9MD1kuowvy/WJ7vDxKPKqY7oiOYOpyj/9mEBb2SiNUY87+Fqb9hAYIqW0LyKkfJGPzaZ
         IpazOA70k/Itr4vWhBpOqmuzR+2tTJ1LWF1gnX5VujWeIvDJ9Th7d0a3e11Z7pQnMWv6
         LgMw==
X-Forwarded-Encrypted: i=1; AL+hErHMmxOt0LSEdgIfaIu/yseH3Sv/nh5OFzH34M2ct/x+5MW9H/fScLCbiTyOaBaWRSZQPwDWchW64ENNAN4RMNmh@lists.infradead.org
X-Gm-Message-State: AB4q+uHX3jO3FSqzEJnkrmYhX0hzBwsCAYUGJHJCkmJNG8HAlWUihLBI
	QRgB/wqfd85eAaYEpw+k7Ac8XaJD11GzdGGk+dDM/qoJrV8TQGz6cIurYkoyJuXzZieC7cE6YkR
	/CCQAmy+lnIdbrhjtga8PkKiX0Aag+ic=
X-Gm-Gg: AZFdTZfjIHI9L0VrBCd+DgynHdm/tpthpvnAWe+0UNgMCo0TJcvECVJqzpGB46leaPl
	fy1OqQrLJSfCX0sw3D3J+FmSfpDOZHOVzyGqxRdBWeQIWyzTpUBajVHsTUBMO8U6qj4l59BBVi+
	T9tIlGoZcOS85W5HxwW1N/femUN39IjGU/XZxHxQmdHwm9KuhQCj/yAOvT/HvfWTyRXFXizSiP6
	prADSTdF0ojpg2HVEDUcbFD//dPJyqzGuXgD8uXjx5jGMzKjZwfhJ3CvmLZfdE7h/cRHrCZ1q55
	mhNB6oezhMQ6bKnag4kwpXKdkVnaSRhAuoqzx59ziXgLcZFx2z4YgShRuv02RzNO7GzL7ak297Q
	Z1K6yipo4QUDLi10ZtYcod320CqBT9fCOdqgAPkcL2Xd1Vd3EL/ps74vIJQ+I40QPs4DgtCS6
X-Received: by 2002:a05:6871:3843:b0:4bc:b598:a664 with SMTP id
 586e51a60fabf-4e3d12221aamr8617455fac.1.1796654125196; Mon, 07 Dec 2026
 06:35:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203161314.150563-1-paul.cercueil@bootlin.com> <20261203161314.150563-2-paul.cercueil@bootlin.com>
In-Reply-To: <20261203161314.150563-2-paul.cercueil@bootlin.com>
From: Jassi Brar <jassisinghbrar@gmail.com>
Date: Mon, 7 Dec 2026 09:35:13 -0500
X-Gm-Features: Aa3M54rbZP8EU4SMbEPSBM7Ibl-s16kc3QTNuyUyFfdmQMT0oFkz-Zvb930S6qI
Message-ID: <CABb+yY1Adib49jDF9on9FjH32LL6z0CdsUgXYmc5Dn0efMCWkA@mail.gmail.com>
Subject: Re: [PATCH v6 2/2] mailbox: marvell-mhu: add Marvell MHU driver
To: Paul Cercueil <paul.cercueil@bootlin.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
	Sunil Kovvuri Goutham <sgoutham@marvell.com>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, gregory.clement@bootlin.com, 
	maxime.chevallier@bootlin.com, thomas.richard@bootlin.com, 
	George Cherian <gcherian@marvell.com>, Sujeet Baranwal <sbaranwal@marvell.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_063526_733739_12220EB7 
X-CRM114-Status: GOOD (  44.64  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 10:13=E2=80=AFAM Paul Cercueil <paul.cercueil@bootli=
n.com> wrote:
>
> From: George Cherian <gcherian@marvell.com>
>
> Add support for Message Handling Units on Marvell OcteonTx and OcteonTx2
> platforms. The module uses mailbox controller interface to provide
> communication between SCP and AP using SCMI protocol over a single
> shared memory communication channel.
>
> Signed-off-by: George Cherian <gcherian@marvell.com>
> Co-developed-by: Sujeet Baranwal <sbaranwal@marvell.com>
> Signed-off-by: Sujeet Baranwal <sbaranwal@marvell.com>
> Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
> ---
>
> v6:
>  - Probe using the marvell,octeontx-mhu string
>
> v5:
>  - Probe driver using the base compatible string
>
> v4:
>  - Use readq / writeq instead of ioread64 / iowrite64, which aren't
>    available on every arch.
>
> v3:
>  - Request an interrupt vector of exactly 3 interrupts
>  - Pass IRQF_NO_AUTOEN to devm_request_irq()
>  - Invert success condition of mrvl_mhu_last_tx_done()
>
> v2:
>  - Add Kconfig dependency on PCI
>  - Order includes properly
>  - Remove duplicated macros
>  - Pass a pointer to the "mhu" variable to mrvl_mhu_setup_irq(), instead
>    of getting it from drvdata. Then we don't even need to set drvdata.
>  - Use devm functions unconditionally. This fixes an issue where
>    pci_free_irq_vectors() was called while IRQs were still in place.
>    It also allows to drop mrvl_mhu_remove().
>  - Use pcim_iomap_region() instead of pcim_request_region() +
>    pcim_iomap().
>  - Enable IRQ in .startup(), disable it in .shutdown().
>  - ACK the IRQ after calling mbox_chan_received_data()
>  - Fix register used for polling TX done
>  - Clean up macros
> ---
>  MAINTAINERS                   |   1 +
>  drivers/mailbox/Kconfig       |  11 ++
>  drivers/mailbox/Makefile      |   2 +
>  drivers/mailbox/marvell_mhu.c | 237 ++++++++++++++++++++++++++++++++++
>  4 files changed, 251 insertions(+)
>  create mode 100644 drivers/mailbox/marvell_mhu.c
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 8f6f98acc8fc..06c49bef8390 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -15830,6 +15830,7 @@ M:      Sujeet Baranwal <sbaranwal@marvell.com>
>  M:     George Cherian <gcherian@marvell.com>
>  S:     Maintained
>  F:     Documentation/devicetree/bindings/mailbox/marvell,mhu.yaml
> +F:     drivers/mailbox/marvell_mhu.c
>
>  MARVELL MV643XX ETHERNET DRIVER
>  M:     Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>
> diff --git a/drivers/mailbox/Kconfig b/drivers/mailbox/Kconfig
> index ab869769e278..62744399cdb8 100644
> --- a/drivers/mailbox/Kconfig
> +++ b/drivers/mailbox/Kconfig
> @@ -195,6 +195,17 @@ config MAILBOX_TEST
>           Test client to help with testing new Controller driver
>           implementations.
>
> +config MARVELL_MHU
> +       tristate "Marvell Message Handling Unit"
> +       depends on (ARM64 || COMPILE_TEST) && 64BIT
> +       depends on PCI && OF
> +       help
> +         This driver adds support for Marvell MHU controller.
> +         The MHU mailbox is used by SCMI for OcteonTX and OcteonTX2
> +         to control various aspects of platform operation like cpufreq
> +         or sensors. The controller supports single channel to SCP.
> +         Say Y here to build this module. If unsure say N.
> +
>  config POLARFIRE_SOC_MAILBOX
>         tristate "PolarFire SoC (MPFS) Mailbox"
>         depends on HAS_IOMEM
> diff --git a/drivers/mailbox/Makefile b/drivers/mailbox/Makefile
> index 45dc59bb3e7f..83b26e7bbd27 100644
> --- a/drivers/mailbox/Makefile
> +++ b/drivers/mailbox/Makefile
> @@ -49,6 +49,8 @@ obj-$(CONFIG_BCM_PDC_MBOX)    +=3D bcm-pdc-mailbox.o
>
>  obj-$(CONFIG_BCM_FLEXRM_MBOX)  +=3D bcm-flexrm-mailbox.o
>
> +obj-$(CONFIG_MARVELL_MHU)      +=3D marvell_mhu.o
> +
>  obj-$(CONFIG_POLARFIRE_SOC_MAILBOX)    +=3D mailbox-mpfs.o
>
>  obj-$(CONFIG_MCHP_SBI_IPC_MBOX)                +=3D mailbox-mchp-ipc-sbi=
.o
> diff --git a/drivers/mailbox/marvell_mhu.c b/drivers/mailbox/marvell_mhu.=
c
> new file mode 100644
> index 000000000000..0dbde3d7bd86
> --- /dev/null
> +++ b/drivers/mailbox/marvell_mhu.c
> @@ -0,0 +1,237 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Marvell Message Handling Unit
> + *
> + * Copyright (c) 2023, 2026 Marvell
> + */
> +
> +#define DRIVER_NAME    "marvell-mhu"
> +
> +#define pr_fmt(fmt)    DRIVER_NAME ": " fmt
> +
> +#include <linux/acpi.h>
>
is this really needed?

> +#include <linux/device/devres.h>
> +#include <linux/interrupt.h>
> +#include <linux/io.h>
> +#include <linux/mailbox_controller.h>
> +#include <linux/pci.h>
> +
> +#define SCP_INDEX      0x0
> +#define DEV_AP0                0x2
> +#define SCP_TO_AP_INTERRUPT    2
> +#define INT_VECS       3
> +
> +#define XCP_ADDR(offt, xcp_core, device_id) \
> +       ((offt) | ((uint64_t)(xcp_core) << 36) | ((uint64_t)(device_id) <=
< 4))
> +
> +#define DEV_TO_XCP_MBOX_LINT(xcp_core, device_id)  \
> +       XCP_ADDR(0x000E1C00, xcp_core, device_id)
> +
Do you want to define 0x000E1C00 and other magic addresses ?

> +/* The transmit interrupt status register */
> +#define AP0_TO_SCP_MBOX_LINT    DEV_TO_XCP_MBOX_LINT(SCP_INDEX, DEV_AP0)
> +
> +/*
> + * Doorbell-Register: XCP(0..1)_DEV(0..7)_XCP_MBOX
> + * Communication data from devices to XCP. When written, sets
> + * XCP(0..1)_DEV(0..7)_XCP_MBOX.
> + * PS: it doesn't matter what is written into this register,
> + * Attempting to writing 'anything' would cause an interrupt
> + * to the target!
> + */
> +#define DEV_TO_XCP_MBOX(xcp_core, device_id) \
> +       XCP_ADDR(0x000E1000, xcp_core, device_id)
> +
> +/* AP0-to-SCP doorbell */
> +#define AP0_TO_SCP_MBOX         DEV_TO_XCP_MBOX(SCP_INDEX, DEV_AP0)
> +
> +/*  Register offset: Enable interrupt from SCP to AP */
> +#define XCP_TO_DEV_XCP_MBOX_RINT_ENA_W1S(xcp_core, device_id) \
> +       XCP_ADDR(0x000D1C40, xcp_core, device_id)
> +
> +#define SCP_TO_AP0_MBOX_RINT_ENA_W1S XCP_TO_DEV_XCP_MBOX_RINT_ENA_W1S(SC=
P_INDEX, DEV_AP0)
> +
> +/* Rx interrupt from SCP to Non-secure AP (linux kernel) */
> +#define XCP_TO_DEV_MBOX_RINT(xcp_core, device_id) \
> +       XCP_ADDR(0x000D1C00, xcp_core, device_id)
> +
> +/* The receive interrupt status register */
> +#define SCP_TO_AP0_MBOX_RINT  XCP_TO_DEV_MBOX_RINT(SCP_INDEX, DEV_AP0)
> +
> +struct mrvl_mhu {
> +       /* SCP link information */
> +       void __iomem *base; /* tx_reg, rx_reg */
> +
> +       int irq;
> +
> +       struct mbox_controller ctrl;
> +       struct mbox_chan chan;
> +};
>
Please avoid arbitrary newlines here and elsewhere. Also make sure you
run checkpatch

> +
> +static irqreturn_t mrvl_mhu_rx_interrupt(int irq, void *p)
> +{
> +       struct mrvl_mhu *mhu =3D p;
> +       u64 val;
> +
> +       /* Read interrupt status register */
> +       val =3D readq_relaxed(mhu->base + SCP_TO_AP0_MBOX_RINT);
> +       if (val) {
> +               /* Poke mbox */
> +               mbox_chan_received_data(&mhu->chan, (void *)&val);
> +
> +               /* Clear the interrupt */
> +               writeq_relaxed(1ul, mhu->base + SCP_TO_AP0_MBOX_RINT);
> +
> +               return IRQ_HANDLED;
> +       }
> +
> +       return IRQ_NONE;
> +}
>
 How about  if (!val) return IRQ_NONE  style?

> +
> +static int mrvl_mhu_send_data(struct mbox_chan *chan, void *data)
> +{
> +       const u64 doorbell =3D 0xff;  /* Arbitrary value, SCP requires a =
value */
> +       struct mrvl_mhu *mhu =3D chan->con_priv;
>
Inverted xmas tree please. and maybe define the dummy value.

> +
> +       /* signal SCP */
> +       writeq(doorbell, mhu->base + AP0_TO_SCP_MBOX);
> +
> +       return 0;
> +}
> +
> +static bool mrvl_mhu_last_tx_done(struct mbox_chan *chan)
> +{
> +       struct mrvl_mhu *mhu =3D chan->con_priv;
> +       u64 status;
> +
> +       status =3D readq(mhu->base + AP0_TO_SCP_MBOX_LINT);
> +
> +       return status =3D=3D 0;
> +}
> +
> +static int mrvl_mhu_startup(struct mbox_chan *chan)
> +{
> +       struct mrvl_mhu *mhu =3D chan->con_priv;
> +
> +       /* Enable interrupts only if there is client for data */
> +       writeq_relaxed(1ul, mhu->base + SCP_TO_AP0_MBOX_RINT_ENA_W1S);
> +
> +       enable_irq(mhu->irq);
> +
> +       return 0;
> +}
> +
> +static void mrvl_mhu_shutdown(struct mbox_chan *chan)
> +{
> +       struct mrvl_mhu *mhu =3D chan->con_priv;
> +
> +       /* Could be using SCP_TO_AP0_MBOX_RINT_DIS_W1S if we knew where i=
t was */
> +       disable_irq(mhu->irq);
> +}
> +
> +/* Define operations related to mbox */
> +static const struct mbox_chan_ops mrvl_mhu_chan_ops =3D {
> +       .startup =3D mrvl_mhu_startup,
> +       .shutdown =3D mrvl_mhu_shutdown,
> +       .send_data =3D mrvl_mhu_send_data,
> +       .last_tx_done =3D mrvl_mhu_last_tx_done,
> +};
> +
> +static void mrvl_mhu_free_irq_vector(void *pdev)
> +{
> +       pci_free_irq_vectors(pdev);
> +}
> +
> +static int mrvl_mhu_setup_irq(struct mrvl_mhu *mhu, struct pci_dev *pdev=
)
> +{
> +       struct device *dev =3D &pdev->dev;
> +       int ret, nvec;
> +
> +       nvec =3D pci_alloc_irq_vectors(pdev, INT_VECS, INT_VECS, PCI_IRQ_=
MSIX);
> +       if (nvec < 0)
> +               return nvec;
> +
> +       ret =3D devm_add_action_or_reset(dev, mrvl_mhu_free_irq_vector, p=
dev);
> +       if (ret)
> +               return ret;
> +
> +       mhu->irq =3D pci_irq_vector(pdev, SCP_TO_AP_INTERRUPT);
> +       if (mhu->irq < 0)
> +               return mhu->irq;
> +
> +       return devm_request_irq(dev, mhu->irq, mrvl_mhu_rx_interrupt,
> +                               IRQF_NO_AUTOEN, "mvl-mhu", mhu);
> +}
> +
Not sure but don't you need pci_set_master(pdev) somewhere?

> +static const struct of_device_id mrvl_mhu_dt_ids[] =3D {
> +       { .compatible =3D "marvell,octeontx-mhu" },
> +       { },
> +};
> +MODULE_DEVICE_TABLE(of, mrvl_mhu_dt_ids);
> +
> +#define PCI_DEVICE_ID_CAVIUM_OCTEON_MHU        0xa067
> +static const struct pci_device_id mrvl_mhu_ids[] =3D {
> +       { PCI_VDEVICE(CAVIUM, PCI_DEVICE_ID_CAVIUM_OCTEON_MHU) },
> +       { 0 },
> +};
> +MODULE_DEVICE_TABLE(pci, mrvl_mhu_ids);
> +
> +static int mrvl_mhu_probe(struct pci_dev *pdev, const struct pci_device_=
id *id)
> +{
> +       struct device *dev =3D &pdev->dev;
> +       struct mrvl_mhu *mhu;
> +       int ret;
> +
> +       /* Only support PCI devices with a corresponding OF node. */
> +       if (!dev->of_node)
> +               return -ENODEV;
> +       if (!of_match_node(mrvl_mhu_dt_ids, dev->of_node))
> +               return -EINVAL;
> +
> +       mhu =3D devm_kzalloc(dev, sizeof(*mhu), GFP_KERNEL);
> +       if (!mhu)
> +               return -ENOMEM;
> +
> +       mhu->chan =3D (struct mbox_chan) {
> +               .con_priv =3D mhu,
> +       };
> +
> +       mhu->ctrl =3D (struct mbox_controller){
> +               .chans =3D &mhu->chan,
> +               .num_chans =3D 1,
> +               .txdone_poll =3D true,
> +               .txpoll_period =3D 100,
>
100ms poll period really?

> +               .ops =3D &mrvl_mhu_chan_ops,
> +               .dev =3D dev,
> +       };
> +
> +       ret =3D pcim_enable_device(pdev);
> +       if (ret)
> +               return ret;
> +
> +       mhu->base =3D pcim_iomap_region(pdev, 0, DRIVER_NAME);
> +       if (IS_ERR(mhu->base))
> +               return PTR_ERR(mhu->base);
> +
> +       /* Configure IRQ from SCP to AP */
> +       ret =3D mrvl_mhu_setup_irq(mhu, pdev);
> +       if (ret)
> +               return ret;
> +
> +       return devm_mbox_controller_register(dev, &mhu->ctrl);
> +}
> +
> +static struct pci_driver mrvl_mhu_driver =3D {
> +       .name =3D DRIVER_NAME,
> +       .id_table =3D mrvl_mhu_ids,
> +       .probe =3D mrvl_mhu_probe,
> +       .driver =3D {
> +               .name =3D DRIVER_NAME,
> +               .of_match_table =3D mrvl_mhu_dt_ids,
> +       },
> +};
> +module_pci_driver(mrvl_mhu_driver);
> +
> +MODULE_LICENSE("GPL");
> +MODULE_DESCRIPTION("Marvell Message Handling Unit");
> +MODULE_AUTHOR("Sujeet Baranwal <sbaranwal@marvell.com>");
> +MODULE_AUTHOR("George Cherian <gcherian@marvell.com>");
> --
> 2.47.3
>

