Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1D8E606A336
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 08:52:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=M4Uv1P/0;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=b2zqW8Hy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:References:In-Reply-To:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qPuxgWznnRzMOe59EHeqx2VXwGpDOq+25VhvaH7eV2U=; b=M4Uv1P/01k3FG0
	tnH1ftxedVc0Ep6nx6AZ7YwYxucqOk2uSpQCmXcGu5xpoc6umyBNJOzrJIa5Q6eKcddh5DfNlgJlX
	Q38OfSHFWN2dQfzGJAR3mBFmhNJ/WXJCS9DP5rjzIbRlWc/ct10Km/aBB+Y/gyloSUdjbEut6G+ti
	SlhswVSAt4YTTKNPXOgfQuW5x6M1IqA4h+A4JdZkeKZoupxaYxPqjBUX4jxglAwiOHNwinA7PzeM3
	30lpjTx4O2TWRAqvzo3yWzyXo0JHnduApgQaPxD5e6j/h+C1KwWPB98di5iZ/O1wIYpO/wc2m9Pjs
	+IcEFfWzh2q1Nwwd76EQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7Du-0000000G8Kq-1pmh;
	Thu, 17 Dec 2026 08:52:26 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7Dp-0000000G8Iy-2L3U
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 08:52:25 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-4a32576da88so251760f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 00:52:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797497538; x=1798102338; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qPuxgWznnRzMOe59EHeqx2VXwGpDOq+25VhvaH7eV2U=;
        b=b2zqW8HyfVIjcyMeY/V+436pjhy6IusVGAryVXwQRSpiLm7wWTBMq8l56te2qoP+yR
         gvwrL2irrx8ObgieEXYPZvvJn93hW/I41Z87YGK2HyEW95foq+OiMDEthNBxXlr38qsz
         1TYujuUBu19ox+M5OhTB8v9nwTWvmAN5zDeo1F6vXDEvmlU98BF7BUXi9rMqL0DK94Iz
         SJfn0ojPmA1FKq3NIQPyRgcVBzu6zG7juIv00J/x/HOcfVWq8MWiek/G2YIU+ux2BGdT
         xrAIUny/gzQhunTaiwC8AuzOm4RPuaYdcXdbg5OEsJ5GDtXdXNnYl2zLrvTqSmVUXK/Z
         pJqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797497538; x=1798102338;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qPuxgWznnRzMOe59EHeqx2VXwGpDOq+25VhvaH7eV2U=;
        b=nS4TW4VHM+Sg2Wdw3OpXxKfvPFfdvCNTXkW79P0BHNRdG5Orr0og262+8u+1L0Nhvz
         OU7kOhTB1LiVbJyXL8BVcyy/DM3VkytnnnKSqUDN2lgvwa0YuDgxu1i+kIK4rWwojQDB
         WGU8HlIWiJU59rspqOCEuLE/Oj805bOGE3OOz4V1A9oBbNxWSEJZrLCL/qiWj9ODQD2D
         YA+lbLKzbEykCv1NTOZK8Ttui0kt+hpcdXDYNniWutp8nvhDONAZaTP+vb1ce4ZqBmsj
         Og03KeKD3ULWr2wAaC5Ebv0Z8pJlptXQac6El7JJQFGtNFcUJoH+uNAfqFkGdvhJmL71
         +o3g==
X-Forwarded-Encrypted: i=1; AL+hErFneHzhyKBtNvIOUIZ5kypVacCtJBcgT4U9dmhgRXd387ZvvkaODSKgAnp3Vus6dQPcKbkWUpit9d2i/q6M39YY@lists.infradead.org
X-Gm-Message-State: AB4q+uGGsSO4TL8HHyChu5eIjEpLAc6J3nq9pUkbI4TpItkYr4RS5+r+
	1Z9c+n+4NeJ4CY4hkQvLLQJRI+J2Pz0fTQW0yl+ZDU2/xHLSiHYy6PbUC8SKYKPGN38=
X-Gm-Gg: AZFdTZeq6bc0svs6SbCfOU2rdt9qkgAmGwg+i9clGEWtcNoMOYP6T2xwKdVVh3kFpvP
	gJrOTuSGHzJeyXaDcvhw4m/yw7k/3ZNDxbmpm/qVC6jq9zzi7V2ktd1SJMlaxns6lOXUXQGtyOG
	pA9RmY0KFS9uWMNbFYZiGyhAAujOK6voI0giDXRS5Al/TtNTiMxUquAj+19ETTpFKNuWpYmPYbK
	Ioz1fYlzeW+S88QfpgkApdooqEns/O292GnQL/nYt21TVNLIqIjyPH0aWQjqP1hzspauWKh5f24
	AO0khcXfkMAnWOsdLp5I6Mbe0FUJdvyz/NctJRWwOiLkccbSm04I91aTINqzgKRZUCxoXNsGKVX
	p0NqD2aydCR95b48XvTJO0cFT82ctLkilwip/4XYSLNdsRf6RbT/M0orh0DauRXMphYz1jlaTrI
	LzAAbdb7QXvgzRp2fb3mMFUjCuWftO4rp2kg3QbAEeXKPLSDqFCMW4iDmdzqbpxepsGL+i36wl3
	qKVkbBipdymYvv/M+oyYc3foLPVE5VjzwJgAmlN2mXJQNvBAqb3TA6m/XJZMzWr6eEfxAfhoziO
	28VXt/4BItnvH3Nx0V3dNUiGjgsytvAzW8ymeSpXt6Heje5Tsr0wUMVj4aQuePv7prsgFQ==
X-Received: by 2002:a05:6000:40cc:b0:4a6:4687:2cec with SMTP id ffacd0b85a97d-4ec1a883baemr2157057f8f.5.1797497537741;
        Thu, 17 Dec 2026 00:52:17 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm11103458f8f.58.2026.12.17.00.52.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:52:17 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>, Neil Armstrong
 <neil.armstrong@linaro.org>, Stephen Boyd <sboyd@kernel.org>, Brian Masney
 <bmasney+clk@redhat.com>, Kevin Hilman <khilman@baylibre.com>, Martin
 Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, Igor Velkov <iav@iav.lv>
Subject: Re: [PATCH] clk: meson: g12a: restore the CPU clocks after a
 firmware suspend
In-Reply-To: <20261217-b4-g12a-cpu-clk-resume-v1-1-6a48319e3514@iav.lv>
References: <20261217-b4-g12a-cpu-clk-resume-v1-1-6a48319e3514@iav.lv>
Date: Thu, 17 Dec 2026 09:52:16 +0100
Message-ID: <1jtskc2ssf.fsf@starbuckisacylon.baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_005222_390027_3BB5BF88 
X-CRM114-Status: GOOD (  40.87  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On jeu. 17 d=C3=A9c. 2026 at 06:13, Igor Velkov via B4 Relay <devnull+iav.i=
av.lv@kernel.org> wrote:

> From: Igor Velkov <iav@iav.lv>
>
> After PSCI SYSTEM_SUSPEND the firmware leaves the CPU clocks in a state
> CCF does not know about. On SM1 (ODROID-HC4) cpu_clk_dyn0_sel ends up
> on the xtal (HHI_SYS_CPU_CLK_CNTL0 0x80000801 -> 0x80000800 across a
> suspend entered at 2.1 GHz), and after a suspend entered at 1 GHz
> sys_pll is disabled and in reset (HHI_SYS_PLL_CNTL0 0xd80104af ->
> 0x280104af). The 1 GHz OPP then runs from the 24 MHz xtal (a 3.46 s
> busy loop takes 163.9 s), and the first switch above 1 GHz moves the
> CPU to the stopped PLL and hangs: sys_pll_dco is CLK_IS_CRITICAL, so
> CCF never calls its enable op again, and meson_clk_pll_set_rate() does
> not start a disabled PLL.
>
> Save the CPU clock and PLL control registers on suspend and restore
> them after a firmware resume: both dyn channels and the dyn mux when
> any of them differs, each channel while it is not selected; then, if
> needed, the PLL with the CPU on the dyn path; then the final mux,
> unless the PLL failed to lock. Before the first write and after each
> mux write, the hook polls the read-only state bits (31, 30, 28 per the
> S905X3 and S922X datasheets) for up to 1 ms; on timeout it warns and
> waits 100 us more.
>
> The cluster with the boot CPU is handled in syscore hooks, before the
> secondary CPUs come up. The G12B A73 cluster is handled in the noirq
> callbacks of the clock controller: its HHI_SYS_CPUB_CLK_CNTL reads 0
> once its CPUs are offline, and after a firmware suspend the CPU_ON that
> brings them back during resume sets 50 MHz and disables sys_pll, both
> outside the syscore window. If the A73 cluster is offline at suspend,
> 0 is saved and still read at resume, so only its sys_pll is restored.
>
> The hooks do nothing after a hibernation restore, which is not a
> firmware resume. struct syscore is not available in 6.18 and older.
>
> Fixes: ffae8475b90c ("clk: meson: g12a: add notifiers to handle cpu clock=
 change")
> Cc: stable@vger.kernel.org # 6.19.x
> Signed-off-by: Igor Velkov <iav@iav.lv>

Hi Igor,

Notifiers handling cpufreq sequences, or other form of DVFS, is causing
problems CCF and it is someting we'd like get rid off, not extend so
I'm not keen on taking a change like this one.

As I've explained here [1], I think best would be to use cpufreq-dt
instanciated through an aux device. That would maintain DT stability
while removing the needs for notifiers.

I'll eventually get around to do it unless someone else beats me to it.
Let me know if you'd like work on this.

Once it is done, we'll see what is the best way to handle the FW changes.
Having both the SCP and Linux poking the same registers is certainly
not ideal.

> ---
> Tested on Armbian's 7.4-rc6 meson64 kernel; its patches do not touch
> drivers/clk/meson, but add the 2016 and 2100 MHz OPPs on SM1.
>  - HC4 (SM1): 20 suspend-to-RAM cycles, two entered at each OPP from
>    1 to 2.1 GHz, each followed by an OPP switch.
>  - N2 (G12B): 25 at 1 GHz followed by a switch to the top OPP; 16, two
>    entered at each OPP, each followed by an OPP switch; 4 with the A73
>    cluster offline, 3 of them followed by bringing it back and raising
>    it to the top OPP.
> After every resume the PLLs were locked and a busy loop ran at the
> speed of the selected OPP. G12A is not tested.
> ---
>  drivers/clk/meson/g12a.c | 199 +++++++++++++++++++++++++++++++++++++++++=
+++++-
>  1 file changed, 197 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/clk/meson/g12a.c b/drivers/clk/meson/g12a.c
> index beed610e4a82..0e3c01e96cec 100644
> --- a/drivers/clk/meson/g12a.c
> +++ b/drivers/clk/meson/g12a.c
> @@ -12,10 +12,13 @@
>=20=20
>  #include <linux/clk-provider.h>
>  #include <linux/init.h>
> +#include <linux/iopoll.h>
>  #include <linux/of.h>
>  #include <linux/platform_device.h>
>  #include <linux/clk.h>
>  #include <linux/module.h>
> +#include <linux/suspend.h>
> +#include <linux/syscore_ops.h>
>=20=20
>  #include "clk-mpll.h"
>  #include "clk-pll.h"
> @@ -1755,9 +1758,13 @@ static struct g12a_cpu_clk_dyn_nb_data g12b_cpub_c=
lk_dyn0_nb_data =3D {
>=20=20
>  struct g12a_sys_pll_nb_data {
>  	struct notifier_block nb;
> +	struct syscore syscore;
>  	struct clk_hw *sys_pll;
> +	struct clk_hw *sys_pll_dco;
>  	struct clk_hw *cpu_clk;
>  	struct clk_hw *cpu_clk_dyn;
> +	u32 saved_cpu_cntl;
> +	u32 saved_pll_cntl;
>  };
>=20=20
>  static int g12a_sys_pll_notifier_cb(struct notifier_block *nb,
> @@ -1820,8 +1827,187 @@ static int g12a_sys_pll_notifier_cb(struct notifi=
er_block *nb,
>  	}
>  }
>=20=20
> +/* Fields of the CPU clock control register, the same for both clusters =
*/
> +#define G12A_CPU_CLK_DYN0_EN	BIT(26)
> +#define G12A_CPU_CLK_DYN0	(BIT(26) | GENMASK(9, 4) | GENMASK(2, 0))
> +#define G12A_CPU_CLK_DYN1	(GENMASK(25, 20) | GENMASK(18, 16))
> +#define G12A_CPU_CLK_DYN_SEL	BIT(10)
> +#define G12A_CPU_CLK_SEL	BIT(11)
> +#define G12A_CPU_CLK_MUXES	(G12A_CPU_CLK_SEL | G12A_CPU_CLK_DYN_SEL)
> +/* Read-only: bits 31:30 report the inputs in use, bit 28 a switch in pr=
ogress */
> +#define G12A_CPU_CLK_STATE_SHIFT	20
> +#define G12A_CPU_CLK_SWITCHING	BIT(28)
> +
> +static bool g12a_cpu_clk_switched(u32 val)
> +{
> +	return !(val & G12A_CPU_CLK_SWITCHING) &&
> +	       (val >> G12A_CPU_CLK_STATE_SHIFT & G12A_CPU_CLK_MUXES) =3D=3D
> +	       (val & G12A_CPU_CLK_MUXES);
> +}
> +
> +/* Count the timeout in delays: syscore order does not guarantee timekee=
ping */
> +static void g12a_cpu_clk_wait(struct regmap *map, unsigned int reg)
> +{
> +	unsigned int val =3D 0;
> +	int ret, err;
> +
> +	ret =3D read_poll_timeout_atomic(regmap_read, err,
> +				       err || g12a_cpu_clk_switched(val),
> +				       1, 1000, false, map, reg, &val);
> +	if (ret || err) {
> +		pr_warn("cpu clock muxes report no switch: reg %#x =3D %#x\n", reg, va=
l);
> +		udelay(100);
> +	}
> +}
> +
> +static int g12a_cpu_clk_suspend(void *data)
> +{
> +	struct g12a_sys_pll_nb_data *nb_data =3D data;
> +	struct clk_regmap *cpu =3D to_clk_regmap(nb_data->cpu_clk);
> +	struct clk_regmap *pll =3D to_clk_regmap(nb_data->sys_pll);
> +	int ret;
> +
> +	ret =3D regmap_read(cpu->map, clk_get_regmap_mux_data(cpu)->offset,
> +			  &nb_data->saved_cpu_cntl);
> +	if (ret)
> +		return ret;
> +
> +	return regmap_read(pll->map, clk_get_regmap_div_data(pll)->offset,
> +			   &nb_data->saved_pll_cntl);
> +}
> +
> +static void g12a_cpu_clk_dyn_restore(struct regmap *map, unsigned int re=
g,
> +				     u32 mask, u32 val)
> +{
> +	/* Set the dyn enable bit first, as meson_clk_cpu_dyndiv_ops does */
> +	regmap_set_bits(map, reg, mask & G12A_CPU_CLK_DYN0_EN);
> +	regmap_update_bits(map, reg, mask, val);
> +}
> +
> +static void g12a_cpu_clk_resume(void *data)
> +{
> +	struct g12a_sys_pll_nb_data *nb_data =3D data;
> +	struct clk_regmap *cpu =3D to_clk_regmap(nb_data->cpu_clk);
> +	struct clk_regmap *dco =3D to_clk_regmap(nb_data->sys_pll_dco);
> +	struct clk_regmap_div_data *od =3D
> +		clk_get_regmap_div_data(to_clk_regmap(nb_data->sys_pll));
> +	struct meson_clk_pll_data *pll =3D dco->data;
> +	unsigned int reg =3D clk_get_regmap_mux_data(cpu)->offset;
> +	u32 pll_mask =3D SETPMASK(pll->m.width, pll->m.shift) |
> +		       SETPMASK(pll->n.width, pll->n.shift) |
> +		       clk_div_mask(od->width) << od->shift;
> +	u32 saved =3D nb_data->saved_cpu_cntl;
> +	u32 idle =3D G12A_CPU_CLK_DYN1, busy =3D G12A_CPU_CLK_DYN0;
> +	unsigned int val;
> +
> +	/* Only the suspend firmware reprograms the CPU clocks */
> +	if (!pm_resume_via_firmware())
> +		return;
> +
> +	g12a_cpu_clk_wait(cpu->map, reg);
> +	regmap_read(cpu->map, reg, &val);
> +	if (val & G12A_CPU_CLK_DYN_SEL)
> +		swap(idle, busy);
> +
> +	/* Reprogram a dyn channel only while cpu_clk_dyn does not select it */
> +	if ((val ^ saved) & (idle | busy | G12A_CPU_CLK_DYN_SEL)) {
> +		g12a_cpu_clk_dyn_restore(cpu->map, reg, idle, saved);
> +		regmap_update_bits(cpu->map, reg, G12A_CPU_CLK_DYN_SEL, ~val);
> +		g12a_cpu_clk_wait(cpu->map, reg);
> +
> +		g12a_cpu_clk_dyn_restore(cpu->map, reg, busy, saved);
> +		regmap_update_bits(cpu->map, reg, G12A_CPU_CLK_DYN_SEL, saved);
> +		g12a_cpu_clk_wait(cpu->map, reg);
> +	}
> +
> +	regmap_read(dco->map, od->offset, &val);
> +	if ((val ^ nb_data->saved_pll_cntl) & pll_mask ||
> +	    !clk_hw_is_enabled(&dco->hw)) {
> +		/* The CPU runs from the dyn path until the PLL locks */
> +		regmap_clear_bits(cpu->map, reg, G12A_CPU_CLK_SEL);
> +		g12a_cpu_clk_wait(cpu->map, reg);
> +
> +		meson_clk_pll_ops.disable(&dco->hw);
> +		regmap_update_bits(dco->map, od->offset, pll_mask,
> +				   nb_data->saved_pll_cntl);
> +		if (meson_clk_pll_ops.enable(&dco->hw)) {
> +			pr_err("%s: no lock after resume, CPU left on %s\n",
> +			       clk_hw_get_name(&dco->hw),
> +			       clk_hw_get_name(nb_data->cpu_clk_dyn));
> +			return;
> +		}
> +	}
> +
> +	regmap_update_bits(cpu->map, reg, G12A_CPU_CLK_SEL, saved);
> +	g12a_cpu_clk_wait(cpu->map, reg);
> +}
> +
> +static const struct syscore_ops g12a_cpu_clk_syscore_ops =3D {
> +	.suspend =3D g12a_cpu_clk_suspend,
> +	.resume =3D g12a_cpu_clk_resume,
> +};
> +
> +static void g12a_cpu_clk_unregister_syscore(void *data)
> +{
> +	unregister_syscore(data);
> +}
> +
> +static int g12a_cpu_clk_register_syscore(struct device *dev,
> +					 struct g12a_sys_pll_nb_data *nb_data)
> +{
> +	nb_data->syscore.ops =3D &g12a_cpu_clk_syscore_ops;
> +	nb_data->syscore.data =3D nb_data;
> +	register_syscore(&nb_data->syscore);
> +
> +	return devm_add_action_or_reset(dev, g12a_cpu_clk_unregister_syscore,
> +					&nb_data->syscore);
> +}
> +
> +/*
> + * The firmware stops the clock of a cluster without the boot CPU when i=
ts
> + * CPUs go offline, before the syscore hooks run, and programs its own o=
ne
> + * when they come back, after them. Handle that cluster while its CPUs r=
un.
> + */
> +static struct g12a_sys_pll_nb_data *g12a_cpu_clk_noirq_nb_data;
> +
> +static int g12a_clkc_suspend_noirq(struct device *dev)
> +{
> +	if (!g12a_cpu_clk_noirq_nb_data)
> +		return 0;
> +
> +	return g12a_cpu_clk_suspend(g12a_cpu_clk_noirq_nb_data);
> +}
> +
> +static int g12a_clkc_resume_noirq(struct device *dev)
> +{
> +	if (g12a_cpu_clk_noirq_nb_data)
> +		g12a_cpu_clk_resume(g12a_cpu_clk_noirq_nb_data);
> +
> +	return 0;
> +}
> +
> +static const struct dev_pm_ops g12a_clkc_pm_ops =3D {
> +	.suspend_noirq =3D g12a_clkc_suspend_noirq,
> +	.resume_noirq =3D g12a_clkc_resume_noirq,
> +};
> +
> +static void g12a_cpu_clk_unregister_noirq(void *data)
> +{
> +	g12a_cpu_clk_noirq_nb_data =3D NULL;
> +}
> +
> +static int g12a_cpu_clk_register_noirq(struct device *dev,
> +				       struct g12a_sys_pll_nb_data *nb_data)
> +{
> +	g12a_cpu_clk_noirq_nb_data =3D nb_data;
> +
> +	return devm_add_action_or_reset(dev, g12a_cpu_clk_unregister_noirq,
> +					NULL);
> +}
> +
>  static struct g12a_sys_pll_nb_data g12a_sys_pll_nb_data =3D {
>  	.sys_pll =3D &g12a_sys_pll.hw,
> +	.sys_pll_dco =3D &g12a_sys_pll_dco.hw,
>  	.cpu_clk =3D &g12a_cpu_clk.hw,
>  	.cpu_clk_dyn =3D &g12a_cpu_clk_dyn.hw,
>  	.nb.notifier_call =3D g12a_sys_pll_notifier_cb,
> @@ -1830,6 +2016,7 @@ static struct g12a_sys_pll_nb_data g12a_sys_pll_nb_=
data =3D {
>  /* G12B first CPU cluster uses sys1_pll */
>  static struct g12a_sys_pll_nb_data g12b_cpu_clk_sys1_pll_nb_data =3D {
>  	.sys_pll =3D &g12b_sys1_pll.hw,
> +	.sys_pll_dco =3D &g12b_sys1_pll_dco.hw,
>  	.cpu_clk =3D &g12b_cpu_clk.hw,
>  	.cpu_clk_dyn =3D &g12a_cpu_clk_dyn.hw,
>  	.nb.notifier_call =3D g12a_sys_pll_notifier_cb,
> @@ -1838,6 +2025,7 @@ static struct g12a_sys_pll_nb_data g12b_cpu_clk_sys=
1_pll_nb_data =3D {
>  /* G12B second CPU cluster uses sys_pll */
>  static struct g12a_sys_pll_nb_data g12b_cpub_clk_sys_pll_nb_data =3D {
>  	.sys_pll =3D &g12a_sys_pll.hw,
> +	.sys_pll_dco =3D &g12a_sys_pll_dco.hw,
>  	.cpu_clk =3D &g12b_cpub_clk.hw,
>  	.cpu_clk_dyn =3D &g12b_cpub_clk_dyn.hw,
>  	.nb.notifier_call =3D g12a_sys_pll_notifier_cb,
> @@ -5348,7 +5536,13 @@ static int g12b_dvfs_setup(struct platform_device =
*pdev)
>  		return ret;
>  	}
>=20=20
> -	return 0;
> +	ret =3D g12a_cpu_clk_register_syscore(dev,
> +					    &g12b_cpu_clk_sys1_pll_nb_data);
> +	if (ret)
> +		return ret;
> +
> +	return g12a_cpu_clk_register_noirq(dev,
> +					   &g12b_cpub_clk_sys_pll_nb_data);
>  }
>=20=20
>  static int g12a_dvfs_setup(struct platform_device *pdev)
> @@ -5380,7 +5574,7 @@ static int g12a_dvfs_setup(struct platform_device *=
pdev)
>  		return ret;
>  	}
>=20=20
> -	return 0;
> +	return g12a_cpu_clk_register_syscore(dev, &g12a_sys_pll_nb_data);
>  }
>=20=20
>  struct g12a_clkc_data {
> @@ -5465,6 +5659,7 @@ static struct platform_driver g12a_clkc_driver =3D {
>  	.driver		=3D {
>  		.name	=3D "g12a-clkc",
>  		.of_match_table =3D g12a_clkc_match_table,
> +		.pm	=3D pm_sleep_ptr(&g12a_clkc_pm_ops),
>  	},
>  };
>  module_platform_driver(g12a_clkc_driver);
>
> ---
> base-commit: a4b9f7723cd96be08908ebf3928efe5c3a835884
> change-id: 20261215-b4-g12a-cpu-clk-resume-cd4c5561a227
>
> Best regards,
> --=20
> Igor Velkov <iav@iav.lv>
>
>

--=20
Jerome

