Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6C0E606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 16:40:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sbBFetAj;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=dcVIYU3a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=e1nzZ+i2IcgB1TanvtASmUyjp7NfEknOFmTlXJtQEK8=; b=sbBFetAjSZpGa6
	5nXDmklgnM8V0RzgGXX2cmhvnNt2uNmUMej3sme78Qy9REkdmF6HHa7Wldm4SAq+F5D9qD6og1BoX
	B2cOuGjeMqIaUHmPw7h+D6WOKKlZdXLZSJJV+oL0hSh/SsD7jnG+YecU+976B8HFLWA9MKRa9tYBz
	MkrjNK7b4rJz4qu6c5nFCV36vtmR8SV8dOd8JKMCxFBAEJ3eJCRxQnpy1vKp5jcX0+3bxS9GHjEHY
	yLAAHmvfJcnfbC04VO1odkEEAfs39e+mP6sQTXtA4q77hcgKsmEJCCen19aoyvwhI45sI8G6ZaDxT
	r72uroMiV2pFdsmFS/bA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfgQV-00000008ZyV-0ELR;
	Mon, 21 Dec 2026 16:39:55 +0000
Received: from mail-yx1-xb12b.google.com ([2607:f8b0:4864:20::b12b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfgQR-00000008ZxJ-3QVU
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 16:39:53 +0000
Received: by mail-yx1-xb12b.google.com with SMTP id 956f58d0204a3-681ed1a6cf0so1190283d50.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 08:39:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797871190; cv=none;
        d=google.com; s=arc-20260327;
        b=S8iAkYHEUErMi/oe1PQUeyZJBAw1RUfcTzEyRcZF0mT1vNQ9Baf/js/ktRY/UV0AXe
         wHwAOKZXfDEWwenw0yccbKNfHkDMgEu/46m8Rtl0EIujcgz36Du0ncpEiJQ1SjU0Wb8K
         tB1aY0qmVX6RZX/UIqz4jT5/e71R1zI54yjyWLvruE5qjbcE3Csd5stkSK907KX8NF2L
         CGkcJ3jyGWszRR2FtZfG3IA6gWgSZEV2X+ImP6ADbVBQP2uIonIhz8Up/iFcZ8Wpqjd7
         wk8LxeaFwGJVVskbH3rYZjl31z+H/LaAMcxYCIkMxCfWC3eaUiJBIvd+UqBau4sS/OuK
         Nzlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=e1nzZ+i2IcgB1TanvtASmUyjp7NfEknOFmTlXJtQEK8=;
        fh=Hds0JaZ78TxWjtgdVEkMG9Miu11RvygZQLtUrLEFswA=;
        b=k7B8l2gcIR61+Y/j1seny7o0rLyH5E4U+7KLN1IMN4y0y8Z81HK5EJaGZwCF3CzP5W
         m0ae3L0DsyG13CAQIfEXjeWavUdNoOM4Q9H/j0oQKAyBDRmLzEgkvbqDZbnrYMzBWtnr
         fBYvcXpy6rRIa+aqmYwPvxsJ+XzJBpJnmWVivPEW2K8w2T2OPy06mYgdEEx0F5Xrkiph
         U1ar5nout6FDglXi3KEyXgF96awkRq5WM+6u1xydFKxqGhIaZGA+e+a9sGZmwNEayjfA
         itLGNOS1Y0T21z/+sLZdBpvnl7pM2D8IiQsulQYS+RgLMxkBeBX+q4+xpeVYdZwrkKl0
         tGmQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1797871190; x=1798475990; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e1nzZ+i2IcgB1TanvtASmUyjp7NfEknOFmTlXJtQEK8=;
        b=dcVIYU3aUUM8tqqZBSqgWhfK653PYSH2y2ac5Lgoxbl6+vQlUDAIkUmittpn+6dwvW
         EoDLSy4VKPM/xunWbZ9IIfHb+gAo/+qpxriaFhII4NlskseuOyhdE+4vMdRG7lMO7bhi
         Cf27akAinhYY3d/Tq9wwBoCKvFgI8+OxFdpvs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871190; x=1798475990;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e1nzZ+i2IcgB1TanvtASmUyjp7NfEknOFmTlXJtQEK8=;
        b=oGSsx8yZNywo+k45RQLwM8UKtonGflkDfROAJfHDh4/Ttov0szeKytU5vuuCFBbe1/
         pvcKBIOM6hsbvMYUCe80N0pzx5eUcEFxSaADFWjNG1rDxgb+wAaWxhlu92ctMd67i327
         dZeXqv7askpT4Ij+NBebuILJmjDuTp0t5BrmQN1sKx3PaZ+nlZBTpV1Wz+lN9ZLKc80W
         1kGeDGsGUG8iqumyf5OSlQft4jgQDFMDsjf+cpoXWUamqHo1S+E4GlUBL6S+hXigthZG
         2L2PnsMP0CZ1GhD92OUNewGYg0puh/jRYD/15xV3OjE5lsQ3Lk2O4klDhQq+/KapJ6tp
         NsgA==
X-Forwarded-Encrypted: i=1; AL+hErFnt1qPyOprSnncZQBKfb6OHsponTNkjUvz3ug2UTiMth0ZzPstNSJoE1BgPzaUnaHKkip5gEdgl7O/gUIK40mZ@lists.infradead.org
X-Gm-Message-State: AB4q+uFxOJVFiMQ/iXhNnzdqjoIv5RsSxjdHc2YqSG71TtLP9U4SDwQJ
	murm7YYWzZJQuicvbAw/pFBFh1W/Drg4RnILUBvLgh0YanrSZv4ZJbhXNT/1ipxQaI8P7X38Ncb
	gEe/OnKDJTxAIeHIHLySLLCPPdsIqqNPHIg+/ozahCwGvmi+z5tSXriUXRA==
X-Gm-Gg: AZFdTZfJARaIjUtUUs0qO2eg4RocSVQwbK9B8t3vnJoDDsM2qUXyEjZiEYVidVSa2lB
	Xza7YldKdtClYHbdgWoBroEmq3os4MOF/RyFT65/STQQf7rtf2t2RTneRF9igTng7VC/IevhGA/
	ZpF39rlgLWv4sxQ03ie/NNtN8m5GbAbv20H3jp2aVffp7a1R9vvhc5Q7kMWDJudcp3pIQgUCjnG
	H/07b3JGdzcAv6TSRQtn8xgNhYnFXzUewzVA67Zingndq1Nk4qrqKKKQLAVVkCc8NaXAwYGvJOw
	jj/ETjKzpVkuv+YmDfcl8nHY9YFKM2RqOOLHSXvS4fT/3SvgDSKBy/nlpJ6DqoYXoxNGDyL8FZH
	gNsmJb5SNCpv6Ir3JXrNns+3q/1/gTeQ+2nXcgUVdDoqbl1xKCx3Rl+RTKNesZaMzjuxOuvtEM1
	vR2LJ/cGLQZFf7Wg==
X-Received: by 2002:a05:690e:4396:b0:680:b23c:6eae with SMTP id
 956f58d0204a3-681da78997cmr1037481d50.68.1797871190398; Mon, 21 Dec 2026
 08:39:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261219075052.3490810-1-dario.binacchi@amarulasolutions.com>
 <20261221101846.GO7232@e132581.arm.com> <20261221-new-sage-elephant-bdcd20@sudeepholla>
 <20261221115957.GQ7232@e132581.arm.com> <20261221-comical-righteous-anaconda-f6c911@sudeepholla>
 <CABGWkvoGch4tV5toNXPzu+L+J56YTzkHnPxV+RGaXWUONDYG7w@mail.gmail.com> <20261221-dragon-of-splendid-renovation-dee2d8@sudeepholla>
In-Reply-To: <20261221-dragon-of-splendid-renovation-dee2d8@sudeepholla>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Mon, 21 Dec 2026 17:39:39 +0100
X-Gm-Features: Aa3M54p5Mht9gzLUKu8cWFKCNBZBDHz97KFlijMhsKmPNTxeNRR5xSJPWfBlLEw
Message-ID: <CABGWkvo9TmHUO2q14eioNNaMWGcjzJR8xdLhZ95hezX-WwVOWg@mail.gmail.com>
Subject: Re: [PATCH v2] arm64: dts: imx8mp: Set arm,primecell-periphid in the
 ETM nodes
To: Sudeep Holla <sudeep.holla@kernel.org>
Cc: Leo Yan <leo.yan@arm.com>, Frank Li <Frank.Li@nxp.com>, coresight@lists.linaro.org, 
	regressions@lists.linux.dev, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Thorsten Leemhuis <regressions@leemhuis.info>, "Rafael J . Wysocki" <rafael@kernel.org>, 
	Ulf Hansson <ulfh@kernel.org>, James Clark <james.clark@linaro.org>, linux-pm@vger.kernel.org, 
	Mike Leach <mike.leach@arm.com>, Christian Loehle <christian.loehle@arm.com>, 
	linux-amarula@amarulasolutions.com, Peng Fan <peng.fan@nxp.com>, 
	michael@amarulasolutions.com, Conor Dooley <conor+dt@kernel.org>, 
	Fabio Estevam <festevam@gmail.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Shawn Guo <shawnguo@kernel.org>, devicetree@vger.kernel.org, 
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_083951_886374_1F2C1B65 
X-CRM114-Status: GOOD (  34.42  )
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sudeep,

On Mon, Dec 21, 2026 at 5:33=E2=80=AFPM Sudeep Holla <sudeep.holla@kernel.o=
rg> wrote:
>
> On Mon, Dec 21, 2026 at 03:31:00PM +0100, Dario Binacchi wrote:
> > Hi Sudeep,
> >
> > On Mon, Dec 21, 2026 at 3:00=E2=80=AFPM Sudeep Holla <sudeep.holla@kern=
el.org> wrote:
> > >
> > > On Mon, Dec 21, 2026 at 11:59:57AM +0000, Leo Yan wrote:
> > > > On Mon, Dec 21, 2026 at 11:33:54AM +0000, Sudeep Holla wrote:
> > > >
> > > > [...]
> > > >
> > > > > > The change below uses a CPU hotplug callback to read the ID on =
that
> > > > > > CPU, either at device registration or when the CPU comes online=
.
> > > > > > Could you confirm if it can fix the issue?
> > > > > >
> > > > >
> > > > > Well that is still not complete solution as we may need to take c=
are of
> > > > > the same in CPU suspend/resume path ?
> > > >
> > > > If the CPU is already online, cpuhp_state_add_instance() runs the
> > > > callback on that CPU. If the CPU is idle, it has to wake up to read
> > > > the ID. So I don't see how the local read could race with CPU
> > > > suspend or resume. Am I missing anything?
> > > >
> > >
> > > OK, if it is always local read, then it should be fine. I was thinkin=
g if
> > > there is any sysfs entry that can be force read on any CPUs.
> >
> > On this SoC a local read does not seem to be enough. A read of the etm1
> > registers done on CPU1 blocks while CPU0 is in cpu-pd-wait, until CPU0
> > wakes up. With CPU0 offline it never returns. CPU1 powered down does no
> > harm to a read done on CPU0.
> >
> > So here the access depends on the power of CPU0, whatever CPU the ETM
> > belongs to. I asked Frank and Peng about it in the notes of the patch.
> >
>
> It is clear from the DT, the cpus can independently enter cpu-pd-wait,
> but if CPU1 is running and shares some power-domain with CPU0, then the
> platform firmware is expected to keep it on even if CPU0 enters deeper
> idle state where that shared power domain is powered off. The platform
> firmware will retain CPU0 at shallower state though the requested state
> is deeper. This sounds like a platform firmware bug and it just seem to
> be showing up now but I still wonder how this hasn't happened before the
> commit that moves idle driver initialisation early.

The commit changed the order at boot. The AMBA bus reads the IDs of
the ETMs in pl330_driver_init. With initcall_debug:

  v7.3       pl330_driver_init 0.837 s, psci_idle_init 1.092 s
  v7.4-rc2   psci_idle_init 0.609 s, pl330_driver_init 0.972 s

On v7.3 the IDs are read before the idle driver starts, so CPU0 cannot
be in cpu-pd-wait yet. On v7.4 they are read after it.

The problem is not new. On v7.3, once the system is up and CPU0 is in
cpu-pd-wait, the same read from CPU1 blocks.

About the firmware, I tried a TF-A that does the whole power down
sequence of core 0 except the final power cut in the PGC. With it the
read from CPU1 works. So it is the power cut of core 0 that blocks the
access.

Thanks and regards,
Dario

>
> --
> Regards,
> Sudeep



--=20
Dario Binacchi
Senior Embedded Software Engineer
M. +39 328 0625246
dario.binacchi@amarulasolutions.com
=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=
=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95
Amarula Solutions SRL
 Via Felice Cavallotti 25D, 41012 Carpi, MO, IT
info@amarulasolutions.com
www.amarulasolutions.com

