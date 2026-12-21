Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47FA0606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 14:27:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AYUnCLP4;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=rcPRAaRB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jpK1hbowkt3E98cSarHw1/CUX95mE2FlJcM3AfiBk/4=; b=AYUnCLP4tOWQvz
	P/EdivpUri7hZKC887QO6Cju5+uu0EZLj3LUADDtsDxRZoFL2hmA54/yzbwU8EjNDOx8lLG2FyryL
	3Jpd+Q/Y9c21oUr1qMMiQBfSXBDBpC8nwAVr5JjFCpr4YNLw4s85fRdHp7+eHD10WBhGMSegD3GNH
	p89HYBT5HMxD/X2ch3wV6ENrVR9XX3FLpwKNDeYMKB0YPeCTik4MBe91fojXzhdAOF3hawrmjhEwT
	8+d6a5T+RMVu9BplBjDN5ok/9UvtbZC+amnLdk+eaeEh27/g8tT2sbzPK8uFdmsdD2MsLKNi8/mre
	E3PWVVf3b1EbmylTjTCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfeLk-00000008HUg-0JrQ;
	Mon, 21 Dec 2026 14:26:52 +0000
Received: from mail-yx1-xb132.google.com ([2607:f8b0:4864:20::b132])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfeLh-00000008HTY-1ie1
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 14:26:50 +0000
Received: by mail-yx1-xb132.google.com with SMTP id 956f58d0204a3-681db4ba033so221256d50.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 06:26:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797863208; cv=none;
        d=google.com; s=arc-20260327;
        b=aDN5xZh7kNL3197SKjMQvu5prExRi+XA7Vl12SpmwNZ67U8A+pc3ZtjEZTTrtK+Yho
         0fI7BuP8S4bTAq7M8h+CTpOSy5Sbnk1QXwoV6zahvmEapdRBu/4BSRzZcLc2YKtgrfnA
         QOgMSYNb7/WeWjsXvwC7hvC2F1hLoQkBvkv6+jMYPCFnLnc3AD2mavAzXiieFN5lPx9j
         bnxS9spaXlbO9DKQLEkKlhoA7651tFomYLiewcJrLXrxt9t1FPI3OsXZGMtrjHb6C3U6
         fqBwXLe7sdyvvLLEHZB5ckKaWajcaTVI4ZvPyY8m/FGkfCwgNUCTsg4W3AgUyMMXdr2h
         Q/bw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jpK1hbowkt3E98cSarHw1/CUX95mE2FlJcM3AfiBk/4=;
        fh=Lr4Iuy205ynKKHBfSUNG+nkykM4RZHrEzrXjrpbSkWg=;
        b=lajxSQf/eM/6fVpFiF2E39f/wTYKVVktrlJLB92KcQ9SJg8vSZNeD6zEX2wy+9z2cY
         nB73P5QKKF0zw4YG7/e6y9NWfd341/DgVPIffEble+UdBPwArPBkAGTk9dbBAMoFcjsK
         xOmGzyY/Lck4RGxdTMC5bKBWU7tA81jzXjHyTipkM5pK2a51DcJQVuvSOItuD7VGlnWA
         vzQx6npEzE0lhYR9hTb6OFaMQiwaC2OZ1UgqGv35XrwiIbHrymP7j8lDAt8+F201TceG
         H0TgGIgjF/JQQl6n2T7azRJkezq4eROLFqXvQW4dY69NuBZFkwfn/BwYLmLx2nXZASKV
         ZGHw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1797863208; x=1798468008; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jpK1hbowkt3E98cSarHw1/CUX95mE2FlJcM3AfiBk/4=;
        b=rcPRAaRBog/0De2OG+5TPfiY2taZfdx1LSjD8Ii8druBc9Fus/w9ihVPP5rCejcrZj
         7fnKLvKbUlBl18HbJqk1ukAis5IyfJed9UFi39r1LAwYzr+H2GBfjjwn/eDYjmFaO/8h
         QmawZ7bbjHfc9QOZ1uwmGRJekmJ6tVw9UKT7k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797863208; x=1798468008;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jpK1hbowkt3E98cSarHw1/CUX95mE2FlJcM3AfiBk/4=;
        b=JKdN8hKwSzr3tZYF40woHHyNwbHbBbapOgB6/2AXUVpoAHc4wmippA3/me3NJz/DY0
         2wMTL2vFeef4/jw0ugJv38+JFZ/g3tn/OyurmFR+X7/BnqHmfNDzsSBp6CsfXBkS/Fzu
         qKvPCQDGtTvAAHErbCECTsU2izeaVF/Ig8TlyiD/NhgsVwJUpG8g9qOENzS/mONOzZWX
         iC4IhA3Yfbkhyq2KI0R0ZhCXlA5evAIXBd8hCHquHbdmI+CohtWZnMRiGKiYYZxUNwuz
         QRdbDYRG2mJzu61gO4ED0P/PWiu7WQHv5ynQElXUAQWrWAqMk8gHoQ8lEyH9y7RjR87u
         47dw==
X-Forwarded-Encrypted: i=1; AL+hErGQlVkqe/46e4/YfBhg9dh74BEHjUcypwTsHHgQZYKNWLCiLQMASgy+hbMA6AoUFf3dlh6CQqyFwNCISSb9I7xN@lists.infradead.org
X-Gm-Message-State: AB4q+uE3be2mIXo+KaCuKgf4Z/XaK4Rjt0gP3qOAbeYxUFa7FAmFYPTN
	/9dz3gz94Rj78uX0XgsXz28BjuFMRow9QOnTWmF68nsQKrwCUo23k8svCgFfvx69JbfR5A5D8E9
	yJsmRwUM3LIYKOESqQZjwQI++koqwtBdt3qiYmQkpSQ==
X-Gm-Gg: AZFdTZdDQt9c9OvTewIN/FE2goNcPzNsAgnHaoB5RltjsU5tvQQjTtCvUdbUpE9qFQW
	IYO7OZHrAUZyyW7xt29ha6Y+DQ4Db0pllIySoPui0wrJqxTDs2TrIJaUiB8msYSSOp898kRHP9E
	UQzHaRlv30sEJEhxNjX7jrXU3Uw3DoE4n+DqEVnvUaMY3b2Odv0VBxjglvbGQbulNlHEnKhJ3Ev
	ohk1axluAMkXXq9so0zgb0w9i97vdCx8gOu/5AoXnC10E0w8wK0wrtful9EZvamPCGKLP1+yS5f
	IbIzLoPGAFYhl51S+sNpCUYDwTWR9OVnSuuiGRFxB6/EgYUHlOk+QUK+N4aCukchIbn7ZchkmLd
	EGT/F5IKAP5OnFQhcotxuX/vB4fZcVlGT/DPzxnIVl7/+Oi8ltXUTujwRdYOmFhN2214NqHtQIN
	cBmb4E1TcIxMCc5k0TU7RZ3jEdn6kmQEEEqrI=
X-Received: by 2002:a05:690e:47c9:20b0:681:fd6e:6aeb with SMTP id
 956f58d0204a3-68208ae21e1mr27098d50.21.1797863207917; Mon, 21 Dec 2026
 06:26:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261219075052.3490810-1-dario.binacchi@amarulasolutions.com> <20261221101846.GO7232@e132581.arm.com>
In-Reply-To: <20261221101846.GO7232@e132581.arm.com>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Mon, 21 Dec 2026 15:26:36 +0100
X-Gm-Features: Aa3M54qHvdMTHym4V-z66_jgXjhl3m9LS0tuG2NCSFc2eFD6TKCfJomE3IshLFE
Message-ID: <CABGWkvq4CjD=6aZK5kfc8-RoWXAFmHBF3OAykeZB5_NLyAYqwQ@mail.gmail.com>
Subject: Re: [PATCH v2] arm64: dts: imx8mp: Set arm,primecell-periphid in the
 ETM nodes
To: Leo Yan <leo.yan@arm.com>
Cc: Frank Li <Frank.Li@nxp.com>, coresight@lists.linaro.org, 
	regressions@lists.linux.dev, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Thorsten Leemhuis <regressions@leemhuis.info>, Sudeep Holla <sudeep.holla@kernel.org>, 
	"Rafael J . Wysocki" <rafael@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
	James Clark <james.clark@linaro.org>, linux-pm@vger.kernel.org, 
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
X-CRM114-CacheID: sfid-20261221_062649_499530_8350B8FB 
X-CRM114-Status: GOOD (  51.64  )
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Leo,

On Mon, Dec 21, 2026 at 11:18=E2=80=AFAM Leo Yan <leo.yan@arm.com> wrote:
>
> Hi Dario,
>
> On Sat, Dec 19, 2026 at 08:50:48AM +0100, Dario Binacchi wrote:
> > With CPU0 powered down, a read of the peripheral ID registers of the
> > ETMs blocks until CPU0 is powered up again.
> >
> > Since commit 65705b18162b ("cpuidle: psci: Move initialization a bit
> > earlier in the boot sequence") CPU0 may already be in cpu-pd-wait when
> > the AMBA bus reads them. The boot then stalls or hangs until the
> > watchdog resets the board.
>
> Thanks for tracking this down.
>
> > Provide the peripheral ID in the device tree, as it was before commit
> > ba345b77fae7 ("arm64: dts: imx8mp: remove arm,primecell-periphid at etm
> > nodes"), so that the registers are no longer read at boot.
>
> Restoring arm,primecell-periphid would avoid the read. Could we handle
> this in the AMBA bus driver so the fix also works with existing DTBs?
>
> On i.MX8MP, the ETM nodes have a "cpu" phandle but no "power-domains"
> property. AMBA enables apb_pclk, but that alone doesn't keep the
> associated CPU awake.

From what I measured, on this SoC the read depends on the power of
CPU0, not of the CPU the ETM belongs to. A read of the etm1 registers
from CPU1 blocks while CPU0 is in cpu-pd-wait, and CPU1 powered down
does no harm. So reading on the associated CPU would cover etm0 only.
This is the question I asked Frank and Peng in the notes of the patch.

>
> The change below uses a CPU hotplug callback to read the ID on that
> CPU, either at device registration or when the CPU comes online.
> Could you confirm if it can fix the issue?

I tested it on v7.4-rc7, i.MX8MP Dual, ETM driver built in and the
device tree without arm,primecell-periphid.

The boot no longer stalls, but the ID is never read and the ETMs are
no longer probed. Without the patch both of them probe.

>
> Thanks,
> Leo
>
> ---8<---
>
> From f60968200404de93a4864cc70ef1378c8fba228f Mon Sep 17 00:00:00 2001
> From: Leo Yan <leo.yan@arm.com>
> Date: Fri, 18 Dec 2026 22:04:18 +0000
> Subject: [PATCH] amba: Read ID registers on the associated CPU
>
> Since commit 65705b18162b ("cpuidle: psci: Move initialization a bit
> earlier in the boot sequence"), PSCI idle initialization has run at the
> subsys_initcall level. A CPU can now enter deep idle and power down
> its CoreSight ETM before AMBA reads the ID registers. Accessing the
> powered-down ETM from another CPU can hang the bus.
>
> For devices with a DT "cpu" phandle and no predefined ID, read the
> ID on the associated CPU to keep it awake during the access. Use a
> hotplug callback to do this at registration or when the CPU comes
> online. Skip subsequent reads once the ID is cached.
>
> Defer matching until the ID is available. The callback can cache the
> ID after amba_device_add() suppresses KOBJ_ADD, so send the deferred
> uevent on the next match.
>
> Remove the embedded hotplug node on registration failure or before
> device teardown so the callback cannot race with device release.
>
> Fixes: 65705b18162b ("cpuidle: psci: Move initialization a bit earlier in=
 the boot sequence")
> Signed-off-by: Leo Yan <leo.yan@arm.com>
> ---
>  drivers/amba/bus.c       | 106 +++++++++++++++++++++++++++++++++++++--
>  include/linux/amba/bus.h |   2 +
>  2 files changed, 104 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/amba/bus.c b/drivers/amba/bus.c
> index d721d64a98580..0f14f05bfbc4c 100644
> --- a/drivers/amba/bus.c
> +++ b/drivers/amba/bus.c
> @@ -6,6 +6,7 @@
>   */
>  #include <linux/module.h>
>  #include <linux/init.h>
> +#include <linux/cpuhotplug.h>
>  #include <linux/device.h>
>  #include <linux/string.h>
>  #include <linux/slab.h>
> @@ -103,6 +104,8 @@ static struct attribute *amba_dev_attrs[] =3D {
>  };
>  ATTRIBUTE_GROUPS(amba_dev);
>
> +static int amba_hp_state __ro_after_init =3D CPUHP_INVALID;
> +
>  static int amba_read_periphid(struct amba_device *dev)
>  {
>         struct reset_control *rstc;
> @@ -177,6 +180,74 @@ static int amba_read_periphid(struct amba_device *de=
v)
>         return ret;
>  }
>
> +static int amba_cpu_online(unsigned int cpu, struct hlist_node *node)
> +{
> +       struct amba_device *dev =3D hlist_entry(node, struct amba_device,=
 hp_node);
> +
> +       /* The peripheral ID does not change across CPU hotplug cycles */
> +       if (cpu !=3D dev->cpu || dev->periphid)
> +               return 0;
> +
> +       guard(mutex)(&dev->periphid_lock);
> +       amba_read_periphid(dev);

With a print added here, amba_read_periphid() returns -EPROBE_DEFER
for both ETMs. The devices are added at arch_initcall_sync time and the
clock provider of apb_pclk has not probed yet.

> +       return 0;
> +}
> +
> +static int amba_get_cpu(struct amba_device *dev, int *cpu)
> +{
> +       struct device_node *np __free(device_node) =3D NULL;
> +       int id;
> +
> +       if (!of_property_present(dev->dev.of_node, "cpu")) {
> +               *cpu =3D -1;
> +               return 0;
> +       }
> +
> +       np =3D of_parse_phandle(dev->dev.of_node, "cpu", 0);
> +       if (!np)
> +               return -EINVAL;
> +
> +       id =3D of_cpu_node_to_id(np);
> +       if (id < 0)
> +               return id;
> +
> +       *cpu =3D id;
> +       return 0;
> +}
> +
> +static int amba_init_periphid(struct amba_device *dev)
> +{
> +       int ret;
> +
> +       ret =3D amba_get_cpu(dev, &dev->cpu);
> +       if (ret)
> +               return ret;
> +
> +       if (dev->cpu < 0)
> +               return amba_read_periphid(dev);
> +
> +       if (amba_hp_state < 0)
> +               return amba_hp_state;
> +
> +       /*
> +        * CPU idle can power down CPU-associated devices such as ETMs.
> +        * Read the IDs on that CPU, either now or when it comes online.
> +        */
> +       ret =3D cpuhp_state_add_instance(amba_hp_state, &dev->hp_node);
> +       if (ret)
> +               return ret;
> +
> +       return dev->periphid ? 0 : -EPROBE_DEFER;
> +}
> +
> +static void amba_remove_cpu(struct amba_device *dev)
> +{
> +       if (hlist_unhashed_lockless(&dev->hp_node))
> +               return;
> +
> +       cpuhp_state_remove_instance_nocalls(amba_hp_state, &dev->hp_node)=
;
> +}
> +
>  static int amba_match(struct device *dev, const struct device_driver *dr=
v)
>  {
>         struct amba_device *pcdev =3D to_amba_device(dev);
> @@ -185,7 +256,8 @@ static int amba_match(struct device *dev, const struc=
t device_driver *drv)
>
>         mutex_lock(&pcdev->periphid_lock);
>         if (!pcdev->periphid) {
> -               ret =3D amba_read_periphid(pcdev);
> +               /* CPU-associated devices get their IDs in amba_cpu_onlin=
e() */
> +               ret =3D pcdev->cpu >=3D 0 ? -EPROBE_DEFER : amba_read_per=
iphid(pcdev);

Before the patch the read was done here, once the clock was there.
Now nothing reads the ID again, so /sys/bus/amba/devices/*.etm/id
stays at 00000000. Taking CPU1 offline and online makes the callback
read the ID of etm1. The one of etm0 is still missing.

I see the point about existing DTBs. The device tree patch would
still be useful for v7.4, and a change in the AMBA bus could come on
top of it.

Thanks and regards,
Dario

>
>                 /*
>                  * Returning any error other than -EPROBE_DEFER from bus =
match
> @@ -197,6 +269,14 @@ static int amba_match(struct device *dev, const stru=
ct device_driver *drv)
>                         mutex_unlock(&pcdev->periphid_lock);
>                         return -EPROBE_DEFER;
>                 }
> +       }
> +
> +       /*
> +        * amba_cpu_online() can read the ID after amba_device_add() has
> +        * suppressed KOBJ_ADD. Send the deferred uevent even when the ID
> +        * is already cached.
> +        */
> +       if (dev_get_uevent_suppress(dev)) {
>                 dev_set_uevent_suppress(dev, false);
>                 kobject_uevent(&dev->kobj, KOBJ_ADD);
>         }
> @@ -430,7 +510,22 @@ EXPORT_SYMBOL_GPL(dev_is_amba);
>
>  static int __init amba_init(void)
>  {
> -       return bus_register(&amba_bustype);
> +       int ret;
> +
> +       ret =3D bus_register(&amba_bustype);
> +       if (ret)
> +               return ret;
> +
> +       if (of_have_populated_dt()) {
> +               amba_hp_state =3D cpuhp_setup_state_multi(CPUHP_AP_ONLINE=
_DYN,
> +                                                       "amba:online",
> +                                                       amba_cpu_online, =
NULL);
> +               if (amba_hp_state < 0)
> +                       pr_warn("amba: failed to register CPU online call=
back: %d\n",
> +                               amba_hp_state);
> +       }
> +
> +       return 0;
>  }
>
>  postcore_initcall(amba_init);
> @@ -547,13 +642,15 @@ int amba_device_add(struct amba_device *dev, struct=
 resource *parent)
>                  * generation of uevents until we can read the pid and ci=
d
>                  * registers.  See also amba_match().
>                  */
> -               if (amba_read_periphid(dev))
> +               if (amba_init_periphid(dev))
>                         dev_set_uevent_suppress(&dev->dev, true);
>         }
>
>         ret =3D device_add(&dev->dev);
> -       if (ret)
> +       if (ret) {
> +               amba_remove_cpu(dev);
>                 release_resource(&dev->res);
> +       }
>
>         return ret;
>  }
> @@ -639,6 +736,7 @@ EXPORT_SYMBOL_GPL(amba_device_put);
>   */
>  void amba_device_unregister(struct amba_device *dev)
>  {
> +       amba_remove_cpu(dev);
>         device_unregister(&dev->dev);
>  }
>  EXPORT_SYMBOL(amba_device_unregister);
> diff --git a/include/linux/amba/bus.h b/include/linux/amba/bus.h
> index 80a74cd2da7ec..aae0738a753b2 100644
> --- a/include/linux/amba/bus.h
> +++ b/include/linux/amba/bus.h
> @@ -68,6 +68,8 @@ struct amba_device {
>         struct device_dma_parameters dma_parms;
>         unsigned int            periphid;
>         struct mutex            periphid_lock;
> +       struct hlist_node       hp_node;
> +       int                     cpu;
>         unsigned int            cid;
>         struct amba_cs_uci_id   uci;
>         unsigned int            irq[AMBA_NR_IRQS];
> --
> 2.34.1
>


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

