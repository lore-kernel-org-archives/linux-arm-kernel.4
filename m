Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E55E6606A6AE
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 14:31:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2B2/rAuh;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=S90CXHtl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1efkh0toDtyLv25PPyt9RSyT0/LipMGNy/fZDdQQ6tE=; b=2B2/rAuh0mK1Uz
	/NWL/AdsYOtGASvGqcEjA1Uj49GANge0x7UpMEQgcdd5z89wqg+6k6UgBYHrAZZu31a68fmJK2suF
	wXoXP1R2dTfKaEW4hGmGX0oO9+kf4qkZ9TSgmJ9sTnAzZS8jGc0/n0Zwjei+SN6CDisbXafwqkzN3
	9MwiT6zIt4KtzpaCi9m6b0bbdY3BSJJ+f5G92oBFPJO7GQviIuoMzgzWASs1DcGhWWLB73PASzaCI
	cWIVwNjr/1RDAoGjKHrevQf7l/kpOdd9RWCnjQ011UhMFSTdSKBBc5JcL1wwB4MGIFnl+/1u62siR
	3dX6zpTujXTYdeWox7Xw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfePz-00000008IM3-3GUk;
	Mon, 21 Dec 2026 14:31:15 +0000
Received: from mail-yw1-x1136.google.com ([2607:f8b0:4864:20::1136])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfePx-00000008IKV-06aE
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 14:31:14 +0000
Received: by mail-yw1-x1136.google.com with SMTP id 00721157ae682-8b90f99dfb4so3557607b3.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 06:31:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797863471; cv=none;
        d=google.com; s=arc-20260327;
        b=oL69S9EW2tUcOe2xZ8Qy/G7tNhyzexORttyX/wDue65y//h3w9b+SknktmM2JrOzl5
         f+tjjMxfdqDa7/1ptjFxawIgiWx29Jcp4L9hykEwZka0QyE1L9Z/CyWmd+x53pREfgPk
         AIzXIAC0gbrVb2v53IDQx4e57ioZymOtDPYANm9RHu4YyVFrmPs5fq3Okajqrk3s4Xvl
         iyTDQuVvDKMH+pLAOieFFJu69FurPXSH5cL+o30GflSETyGzJdMZrFaYvc+SyHaaj4tD
         NNd6G3jMYHf0kei3WwJrmypwmCRAgbhm1otA0xd3PeeZn5wAPTeStxl9VY+a+EmnT3Hh
         ezww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1efkh0toDtyLv25PPyt9RSyT0/LipMGNy/fZDdQQ6tE=;
        fh=1Au4qC7/h9+FaFCu46q9LEzcNh7K1rbpMVbEqwhTC/Q=;
        b=HDXocNFKckcEU5nDqowsvv5U98Bqr8wMT3exGO0BQRAo9bfagHaFHwZG0pDljL4QtU
         Em/An0JiRXth6brzPTXdQchvAL41SwJZ6X/y0j6of3V6xl0IFhaB9BDlUTA1Hf0mb05o
         KIP/SPhzc+4+/adhq46KJAble+JXxRscYebHuThiw71XB6MmWLq/YdxND5chprPJ/qC+
         HbPXhhfOQgwCIguHHlqksikjo7z1AH8KICm0MQaM3Gm5N4qET7g9HutYj5StRhAx+Ryb
         HYFPJ0i9NXc+GAD60B9nJuptFGnUdpnODCpybed9vAXK9escInzgHhE9gdzW8pRQvZCY
         +U+w==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1797863471; x=1798468271; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1efkh0toDtyLv25PPyt9RSyT0/LipMGNy/fZDdQQ6tE=;
        b=S90CXHtlyn77e6BXgn/mku5Wi8fhHFNoo45txF6iSFC51ZnrTAFzlC1jtNmeZ1nAqN
         8/an5LV0NYx3lAM1omxXFH69D4wNcgO6osQMXRs4r3QxrFRj8Po1up1ebQ9ZiDBtRqDq
         YzO3Ba0XRlTjZJzjyR2y7LqDmZvQvwxFZno0o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797863471; x=1798468271;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1efkh0toDtyLv25PPyt9RSyT0/LipMGNy/fZDdQQ6tE=;
        b=RayM4WMru8QbJ7hdKo0F9vWJeoko65Lvoq/S0wTVg6IH9IyBZs4CKH2uLjTDUAJkml
         g3SOhCPdtaNm+xG/cBe5NNq6D1k5EjNJdW2eUGS1EkuTJkZsPEzYXuMkUqCsWx6zn8Pu
         S7dc2oUeto5xxkU2hdc0/qNfpMGmj/WrVH8AZJHfinjb6j0sKsMxW35DFBo02Dfke/Cf
         rvUy3HmWe86PZPxbn4XIvJ0VhCxdkK7mCPp7n5piMHWtDb3kf/Qo7BPPBm4AiC8SrKE9
         Tblncd6bAhVo30uZNv3tvx/dqT7G+SWnpGMpwR2qpjiqT3uCTapgqQEd/8dAqzePY2MB
         t/kw==
X-Forwarded-Encrypted: i=1; AL+hErG8epbKxSksyTTFefGk/WJDnNLuHQxutjs1SAQH8b9f7myuYGKldl5oEcpN+Vek0dfrUOXwcYAfc5Hi2a/9RQl8@lists.infradead.org
X-Gm-Message-State: AB4q+uE66uaOQoRcWGjNfBdeXFIhQiEtzmCTe4Z2ZPOj5DK+xXGQbZow
	o+l9HIS8VHTtMKRFdzOXyvgmmcqmiUKLWTdNBGBGvqNnQFYaGQwUq4t2UyrsczdO5bjn+VFk5Yw
	DhVb6Cjs6X70FybrVb6ejZuWO9d5vWgkyXpy31kg97Q==
X-Gm-Gg: AZFdTZeTV6cUzRGv3Tn+ePtzOFq1wjDUm1j8XBPgEYz9iZUDysGBcfFnjDsr8DYIG0j
	OlaE0BdUAY0hev6B0FEsieYLt9JAN95HMi7NUElRQ+l2iFRyxiaNbgKoIhxSr6IhkrrnMhpHSTK
	BDqYOMA7l8IlBI9FBZx4IATZ9hsU7nL1Aglb7pTWmGAoebcQ8kOhkcxMjdE+pqDp8KGt5/Fb2Q+
	By1UAZoARU5jx2U6/XmlcJSNtUiYy+vAuLVyaEaUSpZ3QjToKqf2UF1kEUYE1t7EzW+4cWQrVQE
	W3T3ZohbWS5xQgS354IfzMg/XbJho70tlGEqWwK4WZwqGzK3Ql0SvXRNKYwLcuJh9VxzlXCCCPU
	XNFUZDrzD7PNbmVCqI41FwfeJbXPZfMwAA+VAs//4m9+oFbLX6bgi+BjBl0GvyCaYlIq//yM9sv
	CT/BxVkVray9SVkA==
X-Received: by 2002:a05:690e:4853:b0:67d:994d:3923 with SMTP id
 956f58d0204a3-681da78b007mr1020258d50.70.1797863471561; Mon, 21 Dec 2026
 06:31:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261219075052.3490810-1-dario.binacchi@amarulasolutions.com>
 <20261221101846.GO7232@e132581.arm.com> <20261221-new-sage-elephant-bdcd20@sudeepholla>
 <20261221115957.GQ7232@e132581.arm.com> <20261221-comical-righteous-anaconda-f6c911@sudeepholla>
In-Reply-To: <20261221-comical-righteous-anaconda-f6c911@sudeepholla>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Mon, 21 Dec 2026 15:31:00 +0100
X-Gm-Features: Aa3M54oe_JbbocIUchO2pWyuHxoBEtu4XINVJ0bVUSGam47wW0JrqHLALYopYC8
Message-ID: <CABGWkvoGch4tV5toNXPzu+L+J56YTzkHnPxV+RGaXWUONDYG7w@mail.gmail.com>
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
X-CRM114-CacheID: sfid-20261221_063113_562413_B6BFA1F1 
X-CRM114-Status: GOOD (  33.95  )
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

On Mon, Dec 21, 2026 at 3:00=E2=80=AFPM Sudeep Holla <sudeep.holla@kernel.o=
rg> wrote:
>
> On Mon, Dec 21, 2026 at 11:59:57AM +0000, Leo Yan wrote:
> > On Mon, Dec 21, 2026 at 11:33:54AM +0000, Sudeep Holla wrote:
> >
> > [...]
> >
> > > > The change below uses a CPU hotplug callback to read the ID on that
> > > > CPU, either at device registration or when the CPU comes online.
> > > > Could you confirm if it can fix the issue?
> > > >
> > >
> > > Well that is still not complete solution as we may need to take care =
of
> > > the same in CPU suspend/resume path ?
> >
> > If the CPU is already online, cpuhp_state_add_instance() runs the
> > callback on that CPU. If the CPU is idle, it has to wake up to read
> > the ID. So I don't see how the local read could race with CPU
> > suspend or resume. Am I missing anything?
> >
>
> OK, if it is always local read, then it should be fine. I was thinking if
> there is any sysfs entry that can be force read on any CPUs.

On this SoC a local read does not seem to be enough. A read of the etm1
registers done on CPU1 blocks while CPU0 is in cpu-pd-wait, until CPU0
wakes up. With CPU0 offline it never returns. CPU1 powered down does no
harm to a read done on CPU0.

So here the access depends on the power of CPU0, whatever CPU the ETM
belongs to. I asked Frank and Peng about it in the notes of the patch.

>
> > > Just disable coresight on this
> > > platform or don't do power management. Looks like both are mutually
> > > exclusive features on this platform(either because of h/w or f/w limi=
tations)
> >
> > It's common to enable both CoreSight and CPU PM.
> >
>
> Understood, I was referring only this platform.
>
> > The ETMv4 driver already reads the ETM registers on the local CPUs.
> > CoreSight also has callbacks to save and restore context across CPU
> > suspend and resume.
> >
>
> Agreed.
>
> > I think we can keep both features enabled if the AMBA bus driver
> > also reads the ID on the associated CPU.
> >
>
> Ideally, it should be just power domain needs to be turned on to read
> those registers.

That matches what I see. The ETM nodes of imx8mp.dtsi have no
power-domains property today.

Thanks and regards,
Dario
> We can't may AMBA peripheral ID register reads CPU
> specific, that may need some new binding. As Suzuki points out, the cpu
> property doesn't explicitly call this out today and (re)using that may
> cause issues as it was never intended for that and we may break
> compatibility if we try to use it now.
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

