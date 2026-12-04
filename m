Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D993606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 16:01:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hTsuw3hf;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=lDnUREhI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7IUFGO/J3uQTMtnkF/ZrUBvIF/uow7FGdS7QdTDQ7QU=; b=hTsuw3hfMYViLn
	OO63zCGQ4NttwJp8fIVDDe5SzpVe4jfUdAYyIMVHXtqDGccsqktq21GcU7M5VfzzXUzQMGPd9XHWt
	gy8r4qTNYlW9b9sMfC/TBOouEMXeT0tUK0K2z0aFtxLs0D43tDx6U6TCjeL03JEAqNsunBd2qYQ+X
	tCT1BJJNTGgeRPhntFFwaBwGSMURYnSVJ/XfSWA7H+zNi6Xh2HVa2kImk+aLM25v9omBhoDDilUu1
	gcUElulZ1UYRTMuB8ZrHTpaReacbv3BAmq6gZ8KWA9vPxa2B8jN4bewtLpfttb0q79xtvT8l9hYGO
	rfDiCqoddoFOQzTY527A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVie-00000000rGG-1HRk;
	Fri, 04 Dec 2026 16:01:08 +0000
Received: from mail-yx1-xb136.google.com ([2607:f8b0:4864:20::b136])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZViT-00000000rDs-28Pe
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 16:01:06 +0000
Received: by mail-yx1-xb136.google.com with SMTP id 956f58d0204a3-67ea52372f7so1941595d50.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 08:00:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796400056; cv=none;
        d=google.com; s=arc-20260327;
        b=KZRkXsvglSN3cbU/Q5/juM+XTcFeUNHcr7P/9Wh8P4k+sFLhsjzrWbZeQoizGXMKln
         oy0MMngRXFJlE1g23hYtRT35VCfe6cSQSFHHgyMJeohc7wjzZguyaSMRwJ2MP/76hZf7
         de4gNP+W128Zup9gYWooEn7Zcn6wlL9vmBS3qTPvrloOtB0HpnykfT7sCHjxUxTWdckp
         HyMX6/1toD+MIeb+YT5+VZb3z/vgCzHM85QUdkK6K+kbf/hfWZYTV1Unz1rnr2zR/cdf
         sHQMbP7aPaz64k6egvkfZi1yiV+cTQObAL23fKzUlBykOk0C3UtrZ5v2Lv0VM/4uSjfp
         9PYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7IUFGO/J3uQTMtnkF/ZrUBvIF/uow7FGdS7QdTDQ7QU=;
        fh=8vKDEDJMgmQpp2MGWVcQFseEVogOfbnKE2OQGV5Ajew=;
        b=SzH8SVcsXr1q8BJoqwhGr52k2jphSC9Ceh2cgS/1jEQ2Jh7FGjFFt+Z/NcokrOpgFo
         NisMkjeHfaCszuU9PAELOLG4EgSQKg9YR2t8Eds3UO+cTaR0F/nlPaN6geEmCIqjwSde
         pJ5+oy8Ry2O4VpzJGgRSQ6/ci4vbgtoL5AccG8bPp4JyOrmWJJR/IOo2byTHePUNj1N/
         HBdSSgmF/IpBEbJ+1bFV1vYwdiFMuA/uLPX+Yj5BQHQm5LBkgJ+9Q1BokYpMPS7J9YfH
         47Bn/UplnbLfQqoxht83oseAFSx3/ZOxaaT7fCgaFgsRnxgcT2Jpb1bj6OKyw/rjLBpD
         X1Pg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796400056; x=1797004856; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7IUFGO/J3uQTMtnkF/ZrUBvIF/uow7FGdS7QdTDQ7QU=;
        b=lDnUREhIoPS6LxYytYS9QYTBVwuhunmNrDVVq+GARis4Ly/45ZGxUCyvccrojUbETY
         8fXDaDEYjs94uXTD7BeBSLE+ButfXsdfVDWq0tS+rvDmxE9yZNCiC/8YkpbAfiXGdAmH
         ypmdOhY+pSG4ag8jGuJgj3zEaYywepe360yb0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796400056; x=1797004856;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7IUFGO/J3uQTMtnkF/ZrUBvIF/uow7FGdS7QdTDQ7QU=;
        b=1i6wwW7XQpI6wX7pv1gjSz0SpUscwrXBIy2TjXsKfL4PYmxRmFHMa+enGQWtf4es6s
         RXnyiG1Po5L0Ho0PhuOSTkYmSD3s78NRGYk7cGWCGbR9FON2OCwpbXBtTF4r7fUf4QAq
         BgtZ01XV/q83mDRimw77dGRGMcuSOLOpkUb962gs+lpfnsPHYLlfmcwSREVDQsv36ag5
         6SQ0FHffJuF28AOJrcAa9cJMKbrZVhx/0zxlV6HetfVu7qqUiVV8rFhJ1QFKIcL5omIj
         2HE6STbSUlWpe3GFJLHw/uCQMo48fj5BXhZscbXLbG0ZLLWVzk/NJBDNWewhsVMBktIM
         e1aw==
X-Forwarded-Encrypted: i=1; AL+hErFyp4uYLQOX7st4gZB0JYFVaTzTIv7KDazQmwUQ5prwhh7STMbgkdy/QjaiCvdEK/2zGZv8aUqHHkPlZslqe1rQ@lists.infradead.org
X-Gm-Message-State: AB4q+uGtnT49yBbtDgc8NSSL7TfFOdN1emPm7t+sl/ONTcBJWkJGxfGG
	T4DlcmntHWY2LZ5P+MGXso03bte/A7Q8t5n4q/sYqRV9XqkzVFjJW5fLdbc9L9kxCJiHRwUxAWk
	LYGWBhUqF+vn/7iB3iZtB0VQmzjfW2BvF16xEzPeW+A==
X-Gm-Gg: AZFdTZfUwUOFgxuiYzUyZXPkRelYfWDdpMMYWifAPUe/P+swagmFFqV+20uqw8G2++h
	XN/4eKE2lSC6qQ4YwcdR+4czZRgfkFM256YNKTZT8iKPvxp+8zrIIOnp+DJV18iflnDxAHtlZrg
	JyloK75alIgyuj15unkQ6EAfBYKToQflykhZ2wemGY7G/GOht5w2KX6e2p1dvnX5etD8ptlV+tj
	sy4kUSnpBTvmseTCAzJP/QPqXBrd4YtFZ5Z+/sxjq8M+iKYO8ED7sA8A183Us4AEpHCL84M06kq
	xIliCUbHWPI21pnHFoAfCK4WxdM9mLL+bGcQiFpeQq55cflkbZN4dIcOfrhf+Huhu0WeVtW5G5y
	aGN4yZUXN361NfaKmcOSLAy3zCyjaBerVXFIVGVY2PezZ2f+FawgjXpyhtA86tOAjeQ==
X-Received: by 2002:a05:690e:4806:b0:67d:af5f:44aa with SMTP id
 956f58d0204a3-67f6eca24d4mr720344d50.42.1796400055862; Fri, 04 Dec 2026
 08:00:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261122205136.138173-1-dario.binacchi@amarulasolutions.com> <CAPx+jO9kioaEq14zdqVRp--eqvwS87MG7j6Ztg30Xs91wdOEHw@mail.gmail.com>
In-Reply-To: <CAPx+jO9kioaEq14zdqVRp--eqvwS87MG7j6Ztg30Xs91wdOEHw@mail.gmail.com>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Fri, 4 Dec 2026 17:00:43 +0100
X-Gm-Features: Aa3M54r2BX2og24K0bBiYWOIP9bRqAGP_cqkM05agIE9TfXRppLFkKwjoaBBZ9U
Message-ID: <CABGWkvqv3HEL+=-bd7XkWvW=05JjNmK7sZqt5vMtyPD-iUXYug@mail.gmail.com>
Subject: Re: [PATCH v4 0/4] pmdomain: imx: Keep the domains left on by the bootloader
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Lucas Stach <l.stach@pengutronix.de>, 
	linux-amarula@amarulasolutions.com, michael@amarulasolutions.com, 
	Peng Fan <peng.fan@nxp.com>, Fabio Estevam <festevam@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
	Jacky Bai <ping.bai@nxp.com>, Kees Cook <kees+treewide@kernel.org>, Marek Vasut <marex@denx.de>, 
	Ming Qian <ming.qian@oss.nxp.com>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
	Shawn Guo <shawnguo@kernel.org>, =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	Xu Yang <xu.yang_2@nxp.com>, bui duc phuc <phucduc.bui@gmail.com>, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_080057_652651_31092456 
X-CRM114-Status: GOOD (  28.89  )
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ulf,

On Thu, Nov 26, 2026 at 2:32=E2=80=AFPM Ulf Hansson
<ulf.hansson@oss.qualcomm.com> wrote:
>
> On Sun, Nov 22, 2026 at 9:51=E2=80=AFPM Dario Binacchi
> <dario.binacchi@amarulasolutions.com> wrote:
> >
> > The i.MX8M power domain drivers register all their domains as off.
> > A domain left on by the bootloader, e.g. to show a splash screen, is
> > then powered up again by its first consumer, which on the i.MX8MN
> > turns the display off and hangs the system.
> >
> > This series reads the state of the domains from the hardware, so that
> > the ones left on are kept on until their consumers have probed.
> >
> > The first patch fixes an error path of the blk-ctrl probe. The clocks
> > held by the last patch are released at sync_state, so they stay on
> > until all the consumers of the blk-ctrl have probed.
> >
> > Tested on i.MX8MN (BSH SMM S2 PRO).
> >
> > Changes in v4:
> > - Register the power notifier before powering up the bus domain
> >
> > Changes in v3:
> > - Add Reported-by and Closes tags
> > - Drop the runtime PM reference synchronously in the probe error path
> > - Keep the bus domain on while the state of the domains is read
> > - Remove the domains before releasing their boot-on references
> >
> > Changes in v2:
> > - New patch
> > - Release the resources of the domains left on when the driver is
> >   removed
> > - Take the references once the probe can no longer be deferred
> > - Clear the boot-on state when the domain is powered off
> > - Release the references when the driver is removed
> > - Rebase on the changes of the previous patch
> >
> > Dario Binacchi (4):
> >   pmdomain: imx8m-blk-ctrl: Remove the power notifier on probe failure
> >   pmdomain: imx: gpcv2: Keep the domains left on by the bootloader
> >   pmdomain: imx8m-blk-ctrl: Keep the domains left on by the bootloader
> >   pmdomain: imx8m-blk-ctrl: Hold boot-on domain clocks until sync_state
> >
> >  drivers/pmdomain/imx/gpcv2.c          |  77 ++++++++++++-
> >  drivers/pmdomain/imx/imx8m-blk-ctrl.c | 156 ++++++++++++++++++++++++--
> >  2 files changed, 223 insertions(+), 10 deletions(-)
> >
> > ---
> > base-commit: d0f871bfb831705d9f55479f5b2b40f636ea7b16
> > branch: imx-pmdomain-boot-on-v4
> >
> > --
> > 2.43.0
> >
>
> I started by applying patch1 for fixes and by adding a stable tag for
> it. Deferring the remaining three to conclude on the reviews.

Peng has now reviewed the remaining three patches too. Can they be
picked up, or do you prefer a v5 with the collected tags?

Thanks and regards,
Dario

>
> Kind regards
> Uffe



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

