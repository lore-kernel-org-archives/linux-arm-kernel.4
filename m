Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79018606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 11:27:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Aoys/BI+;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Bb90hZ/b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=51O8KRqJMKqyy/eu7X4N/QlymnqjCMoaJ4uQSdpNaiI=; b=Aoys/BI+nd8sB0hFEpe/am/WJX
	a+NUrZzEw28B8ME48dqQv6RkzaM9dXbDbuywda7F8Pc/qNbUomVn+s34O8zRvyBFgS9Ape229LmLT
	/hluCYo5U7KFwBZayKDaeBiecmOb6CS7jF60/+7RXdXxtqmn7rBPXfzqidCmmsy32F7MF4Yt9LSnt
	oDapr2ijrUm3BiXR7w4AuCC31e0p1VnAG7yRBUGdiP3bdS2OHyiuW0VgboO4eSMWdJAW+x0mVAvbN
	Ow5lPLpor0WbGMFgyKSnTQ/o2utoteoB6cgypwGD9QNk3C1bEjdZD/9EZSAqLlm85iNMmUucB/6+A
	KU2iPDLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbymA-00000000YI6-03ds;
	Fri, 11 Dec 2026 11:26:58 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbym4-00000000YGI-3bSE
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 11:26:56 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so393265f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 03:26:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796988411; x=1797593211; darn=lists.infradead.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=51O8KRqJMKqyy/eu7X4N/QlymnqjCMoaJ4uQSdpNaiI=;
        b=Bb90hZ/bjKN4nmi25TfrDuePtpO/q9N5WrtGplmb+Jx9mX5rzYGioZ27eMvkSlgAPa
         Cvi87K+EfVTc/dLo4vK7v6vrIguoZ9CtcbroqcsnvRU+fSxNz6koZ/iG6n9kosvvddb0
         XSm9hu50yGaWMAuaj1PhMKtsm80gSrh6ghUWxcNknnN3Erqc34IsWCZjHda+k+PT2CrY
         E1sDHx3qJ39XiSb7qM3wVt6WtL0FFavZ2NmSy6GYPdvdoDOXxolWSkqoEWfjGFM9WS2j
         kn84FURNqT0T/ouUXc7wAYw8N06tToXYa4m0ChAUCYqNWRApHCaZ5UdgQp2dahKoZtyQ
         S10A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796988411; x=1797593211;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=51O8KRqJMKqyy/eu7X4N/QlymnqjCMoaJ4uQSdpNaiI=;
        b=u5MgbxJ6qbQzAg61xN1ZeNnYuVCg9E8U3rC2RbImkySwlHkTPtKl3DHjZhf2tYBKQA
         MM9bvkuMYSlYb1HB7G5NmQMmsT3Ac+n1prA7jfF9FODiS8UjCLz0/0E0cxOKFioKl3fD
         0eIQzRwpKVaW5Ssc1ptnzdxI5BZpV0YRjnquwpU1s+0HO1wl87PiE41EVi/34qXCzkK0
         4Lo+ANy+2+YJ8IVNppt20Bh8pNXoNERxugShcHMm3GyU/Gfbqi3qo0dg/0ZAc+cLR5ZI
         zmOr9V+ocKuiJoFEDW1B1mKS+ZE+vT7Z216OI2OycZFl5GH2fa6if7Ux8NCdWpTfyqmV
         feGQ==
X-Forwarded-Encrypted: i=1; AL+hErFIJ6H68tXX95GbEwx45DO4isY+SV/l/Ztmzf3s0EX1xptZmfEP9kjL9ap4fRQ1EYESorlz6r9YD4Z+d1B+UuuS@lists.infradead.org
X-Gm-Message-State: AB4q+uEXmqrhG9t4EPslZyfkWMASm1hW59HM3sWD+Bc9tpd8So6Zmdmv
	pRtDtlXBGib0CihxJbzdYsmqFpz55Q+AuYUrUfcP0M7sk/Wvcx2yenRpT62Ix6X0XVBQDPH0xCM
	7GaOz4ME=
X-Gm-Gg: AZFdTZeFwN3VNsuylorsrBMsBIdjdkwJ+yHk6IQF8vhafcT6pRNuz0Wa1j9jNMST4SL
	206F1lAvdALDiDoxLAp2p/5bJty1WvQ74hZ5MTTwJBdUmzNZR/3jptkcDOsALNZvS3xZ+RPdHyU
	5h13yU+Dm/M4Tma8533CTpaSzd5vEC2Ps6I6+6Wd9auEX77473tEcpIvYgg2q9kGrgtcTBgTNXh
	cKyxVSTSDDLdD4Lj/vsZgq5/LlMNdEXmDpZXt+lkHfieh2B+BYpG2qyG/MkS4Lpbqs5e7VCMarE
	slccArzPZyLX3q1k+F7GHtXOuplYCNfYoa/hIcvhHceQjHSglgrumqk9nozkZmVQ1Mqe+Soah09
	eZmYELTARbhOqXXgKEIiCyevTafhFIn5ARp4V38A1lCAF68ddQhtGgxBKJubvAc4VGfHsmA2Sfd
	2QJasBNFkDQlJD1VZ0TrC3yBJxU5TuHANWP27J1UCxlhQGPZzEozRCjtMLXwHOeR0Vzj49ceo8Z
	MjPiFmWmnLQVn7uvtX2XqdQlF2TNs3r8AECCyFTM6xkFveClMf8BaRF/mg/jGf5NSmni2GDmZrz
	BC/DDlPFVoOBxD39JUfBB0QalJe4eAq7KcSQDRSENwxaHDeozaTLG+4azxxB5Xr0gA94e5K5
X-Received: by 2002:a05:6000:40dd:b0:4a9:760f:1824 with SMTP id ffacd0b85a97d-4e33f8dba71mr3906456f8f.21.1796988410829;
        Fri, 11 Dec 2026 03:26:50 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34290babcsm4619390f8f.45.2026.12.11.03.26.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:26:50 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Fri, 11 Dec 2026 12:30:53 +0100
To: Gary Guo <gary@garyguo.net>
Cc: Andrea della Porta <andrea.porta@suse.com>,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <ukleinek@kernel.org>,
	linux-pwm@vger.kernel.org, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, devicetree@vger.kernel.org,
	florian.fainelli@broadcom.com, rjui@broadcom.com,
	sbranden@broadcom.com, bcm-kernel-feedback-list@broadcom.com,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	naush@raspberrypi.com, svarbanov@suse.de, linux@roeck-us.net,
	linux-hwmon@vger.kernel.org, krzysztof.kozlowski@oss.qualcomm.com
Subject: Re: [PATCH v14 2/3] pwm: rp1: Add RP1 PWM controller driver
Message-ID: <axve7XJ9Ise9a7hA@apocalypse>
References: <20261125162453.23573-1-andrea.porta@suse.com>
 <20261125162453.23573-3-andrea.porta@suse.com>
 <DN9POZ0N51IL.1ZSILRZ11NKMV@garyguo.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <DN9POZ0N51IL.1ZSILRZ11NKMV@garyguo.net>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_032652_960888_48F0FEA0 
X-CRM114-Status: GOOD (  54.06  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Gary,

On 21:25 Tue 01 Dec     , Gary Guo wrote:
> On Wed Nov 25, 2026 at 4:24 PM GMT, Andrea della Porta wrote:
> > From: Naushir Patuck <naush@raspberrypi.com>
> >
> > The Raspberry Pi RP1 southbridge features an embedded PWM
> > controller with 4 output channels, alongside an RPM interface
> > to read the fan speed on the Raspberry Pi 5.
> >
> > Add the supporting driver.
> >
> > Signed-off-by: Naushir Patuck <naush@raspberrypi.com>
> > Co-developed-by: Stanimir Varbanov <svarbanov@suse.de>
> > Signed-off-by: Stanimir Varbanov <svarbanov@suse.de>
> > Co-developed-by: Andrea della Porta <andrea.porta@suse.com>
> > Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> > ---
> >  MAINTAINERS           |   7 +
> >  drivers/pwm/Kconfig   |   7 +
> >  drivers/pwm/Makefile  |   1 +
> >  drivers/pwm/pwm-rp1.c | 428 ++++++++++++++++++++++++++++++++++++++++++
> >  4 files changed, 443 insertions(+)
> >  create mode 100644 drivers/pwm/pwm-rp1.c
> >
> > diff --git a/MAINTAINERS b/MAINTAINERS
> > index 93abbb315065..5c7b280a2bdb 100644
> > --- a/MAINTAINERS
> > +++ b/MAINTAINERS
> > @@ -23376,6 +23376,13 @@ F:	drivers/clk/clk-rp1.c
> >  F:	drivers/misc/rp1/
> >  F:	drivers/pinctrl/pinctrl-rp1.c
> >  
> > +RASPBERRY PI RP1 PWM DRIVER
> > +M:	Andrea della Porta <andrea.porta@suse.com>
> > +L:	linux-pwm@vger.kernel.org
> > +S:	Maintained
> > +F:	Documentation/devicetree/bindings/pwm/raspberrypi,rp1-pwm.yaml
> > +F:	drivers/pwm/pwm-rp1.c
> > +
> >  RC-CORE / LIRC FRAMEWORK
> >  M:	Sean Young <sean@mess.org>
> >  L:	linux-media@vger.kernel.org
> > diff --git a/drivers/pwm/Kconfig b/drivers/pwm/Kconfig
> > index 729776086879..523789e82355 100644
> > --- a/drivers/pwm/Kconfig
> > +++ b/drivers/pwm/Kconfig
> > @@ -637,6 +637,13 @@ config PWM_ROCKCHIP
> >  	  Generic PWM framework driver for the PWM controller found on
> >  	  Rockchip SoCs.
> >  
> > +config PWM_RASPBERRYPI_RP1
> > +	tristate "RP1 PWM support"
> > +	depends on MISC_RP1 || COMPILE_TEST
> > +	depends on HAS_IOMEM
> > +	help
> > +	  PWM framework driver for Raspberry Pi RP1 controller.
> > +
> >  config PWM_SAMSUNG
> >  	tristate "Samsung PWM support"
> >  	depends on PLAT_SAMSUNG || ARCH_S5PV210 || ARCH_EXYNOS || COMPILE_TEST
> > diff --git a/drivers/pwm/Makefile b/drivers/pwm/Makefile
> > index 5630a521a7cf..c07fd24f69f3 100644
> > --- a/drivers/pwm/Makefile
> > +++ b/drivers/pwm/Makefile
> > @@ -57,6 +57,7 @@ obj-$(CONFIG_PWM_RENESAS_RZG2L_GPT)	+= pwm-rzg2l-gpt.o
> >  obj-$(CONFIG_PWM_RENESAS_RZ_MTU3)	+= pwm-rz-mtu3.o
> >  obj-$(CONFIG_PWM_RENESAS_TPU)	+= pwm-renesas-tpu.o
> >  obj-$(CONFIG_PWM_ROCKCHIP)	+= pwm-rockchip.o
> > +obj-$(CONFIG_PWM_RASPBERRYPI_RP1)	+= pwm-rp1.o
> >  obj-$(CONFIG_PWM_SAMSUNG)	+= pwm-samsung.o
> >  obj-$(CONFIG_PWM_SIFIVE)	+= pwm-sifive.o
> >  obj-$(CONFIG_PWM_SL28CPLD)	+= pwm-sl28cpld.o
> > diff --git a/drivers/pwm/pwm-rp1.c b/drivers/pwm/pwm-rp1.c
> > new file mode 100644
> > index 000000000000..30ab06b4cb75
> > --- /dev/null
> > +++ b/drivers/pwm/pwm-rp1.c
> > @@ -0,0 +1,428 @@
> > +// SPDX-License-Identifier: GPL-2.0
> > +/*
> > + * pwm-rp1.c
> > + *
> > + * Raspberry Pi RP1 PWM.
> > + *
> > + * Copyright © 2026 Raspberry Pi Ltd.
> > + *
> > + * Author: Naushir Patuck (naush@raspberrypi.com)
> > + *
> > + * Based on the pwm-bcm2835 driver by:
> > + * Bart Tanghe <bart.tanghe@thomasmore.be>
> > + *
> > + * Datasheet: https://pip-assets.raspberrypi.com/categories/892-raspberry-pi-5/documents/RP-008370-DS-1-rp1-peripherals.pdf?disposition=inline
> > + *
> > + * Limitations:
> > + * - Channels can be enabled/disabled through a global update flag, while the
> > + *   period and duty per-channel registers are independently updatable, and
> > + *   they are latched on the end of (specific channel) period strobe.
> > + *   This means that period and duty changes might result in glitches if the
> > + *   period/duty is changed exactly during an end of period strobe.
> > + * - Since the duty/period registers are freely updatable (do not depend on
> > + *   the global update flag), setting one of them close to the period end and
> > + *   the other right afterwards results in a mixed output for that cycle because
> > + *   the write ops are not atomic.
> > + * - The global update flag prevents mis-sampling of multi-bit bus signals in
> > + *   the PWM clock domain. This ensures that all PWM channel settings update
> > + *   on the same PWM clock cycle. Channels start in sync only if they share the
> > + *   same period.
> > + * - If both duty and period are set to 0, the output is a constant low signal
> > + *   if polarity is normal or a constant high signal if polarity is inversed.
> > + * - When disabled the output is driven to 0 if polarity is normal, or to 1
> > + *   if polarity is inversed.
> > + * - Disabling the PWM stops the output immediately, without waiting for current
> > + *   period to complete first.
> > + * - Channels are phase-capable, but on RPi5, the firmware can use a channel
> > + *   phase register to report the RPM of the fan connected to that PWM
> > + *   channel. As a result, phase control will be ignored for now.
> > + */
> > +
> > +#include <linux/bitfield.h>
> > +#include <linux/bits.h>
> > +#include <linux/clk.h>
> > +#include <linux/err.h>
> > +#include <linux/io.h>
> > +#include <linux/module.h>
> > +#include <linux/of.h>
> > +#include <linux/platform_device.h>
> > +#include <linux/pwm.h>
> > +#include <linux/units.h>
> > +#include <linux/spinlock.h>
> > +
> > +#define RP1_PWM_GLB_CTRL			0x000
> > +#define RP1_PWM_GLB_CTRL_CHANNEL_ENABLE(chan)	BIT(chan)
> > +#define RP1_PWM_GLB_CTRL_SET_UPDATE		BIT(31)
> > +
> > +#define RP1_PWM_CHAN_CTRL(chan)			(0x014 + ((chan) * 0x10))
> > +#define RP1_PWM_CHAN_CTRL_POLARITY		BIT(3)
> > +#define RP1_PWM_CHAN_CTRL_FIFO_POP_MASK		BIT(8)
> > +#define RP1_PWM_CHAN_CTRL_MODE			GENMASK(2, 0)
> > +enum rp1_pwm_ctrl_mode {
> > +	RP1_PWM_CHAN_CTRL_MODE_ZERO,
> > +	RP1_PWM_CHAN_CTRL_MODE_TE_MS,
> > +	RP1_PWM_CHAN_CTRL_MODE_PC_MS,
> > +	RP1_PWM_CHAN_CTRL_MODE_PD_ENC,
> > +	RP1_PWM_CHAN_CTRL_MODE_MSB_SER,
> > +	RP1_PWM_CHAN_CTRL_MODE_PPM,
> > +	RP1_PWM_CHAN_CTRL_MODE_LE_MS,
> > +	RP1_PWM_CHAN_CTRL_MODE_LSB_SER,
> > +};
> > +
> > +#define RP1_PWM_CHAN_CTRL_DEFAULT		(RP1_PWM_CHAN_CTRL_FIFO_POP_MASK +  \
> > +						FIELD_PREP(RP1_PWM_CHAN_CTRL_MODE, \
> > +						RP1_PWM_CHAN_CTRL_MODE_TE_MS))
> > +
> > +#define RP1_PWM_RANGE(chan)			(0x018 + ((chan) * 0x10))
> > +#define RP1_PWM_PHASE(chan)			(0x01C + ((chan) * 0x10))
> > +#define RP1_PWM_DUTY(chan)			(0x020 + ((chan) * 0x10))
> > +
> > +#define RP1_PWM_NUM_PWMS			4
> > +
> > +struct rp1_pwm {
> > +	void __iomem *base;
> > +	struct clk *clk;
> > +	unsigned long clk_rate;
> > +	bool clk_enabled;
> > +	spinlock_t lock; /* sync for RP1_PWM_GLB_CTRL RMW access */
> > +};
> > +
> > +struct rp1_pwm_waveform {
> > +	u32 period_ticks;
> > +	u32 duty_ticks;
> > +	bool enabled;
> > +	bool inverted_polarity;
> > +};
> > +
> > +static void rp1_pwm_apply_config(struct pwm_chip *chip)
> > +{
> > +	struct rp1_pwm *rp1 = pwmchip_get_drvdata(chip);
> > +	u32 value;
> > +
> > +	/* update the changed registers on the next strobe to avoid glitches */
> > +	value = readl(rp1->base + RP1_PWM_GLB_CTRL);
> > +	value |= RP1_PWM_GLB_CTRL_SET_UPDATE;
> > +	writel(value, rp1->base + RP1_PWM_GLB_CTRL);
> > +}
> > +
> > +static int rp1_pwm_request(struct pwm_chip *chip, struct pwm_device *pwm)
> > +{
> > +	struct rp1_pwm *rp1 = pwmchip_get_drvdata(chip);
> > +	u32 value, polarity;
> > +
> > +	/* init channel to reset defaults, preserving the polarity bit */
> > +	value = readl(rp1->base + RP1_PWM_CHAN_CTRL(pwm->hwpwm));
> > +	polarity = FIELD_GET(RP1_PWM_CHAN_CTRL_POLARITY, value);
> > +	value = u32_replace_bits(RP1_PWM_CHAN_CTRL_DEFAULT, polarity, RP1_PWM_CHAN_CTRL_POLARITY);
> > +	writel(value, rp1->base + RP1_PWM_CHAN_CTRL(pwm->hwpwm));
> > +
> > +	return 0;
> > +}
> > +
> > +static int rp1_pwm_round_waveform_tohw(struct pwm_chip *chip,
> > +				       struct pwm_device *pwm,
> > +				       const struct pwm_waveform *wf,
> > +				       void *_wfhw)
> > +{
> > +	struct rp1_pwm *rp1 = pwmchip_get_drvdata(chip);
> > +	u64 period_ticks, duty_ticks, offset_ticks;
> > +	struct rp1_pwm_waveform *wfhw = _wfhw;
> > +	u64 clk_rate = rp1->clk_rate;
> > +	int ret = 0;
> > +
> > +	if (!wf->period_length_ns) {
> > +		*wfhw = (typeof(*wfhw)){
> > +			.enabled = false,
> > +			.inverted_polarity = false,
> 
> Hi Andrea,
> 
> I found an issue here: when testing adding a fan (with a local DT patch) to
> enable cooling device, I found that when I set cooling state to 0, the PWM is
> disabled and the fan becomes running at full speed instead.
> 
> I believe this is the intended behaviour of the PWM waveform API, so the code

Hi Gary,
thanks for testing this!

yes, the behaviour when disabling a channel is pretty much arbitrary as long
as it saves on power, as explained by Uwe here:

https://lore.kernel.org/all/aiHn5-gQMbjttrR6@monoceros/#t

> above isn't wrong. However the comment at the top says:
> 
> > When disabled the output is driven to 0 if polarity is normal, or to 1                                                                                                    
> > if polarity is inversed.
> 
> Which isn't true.

Ack.

> 
> I think this should either:
> 
> * Skip updating the PWM polarity if the switching from enabled to disabled
>   state.

This is perfectly legit to do from the PWM core perspective, but
as stated in the above link and also here (see comment from Uwe):

https://lore.kernel.org/all/alowzfIvKGFkZI1q@monoceros/

the consumer should not rely on disabled channel to be low and
should not disable the channel instead. Which makes me think that
the preferred solution is your second proposal, here below:

> 
> Or
> 
> * Remove the comment about disabling behaviour, and somehow make
>   pwm_enable_reg_enable available via device tree?

Seems to be the correct route, even though it would mean tinkering with
pwm-fan driver plus bindings, which I'd like to avoid if not necessary.

An opinion from Uwe about what solution is best would be great here...

Many thanks,
Andrea

> 
> Best,
> Gary
> 
> > +		};
> > +		return 0;
> > +	}
> > +
> > +	period_ticks = mul_u64_u64_div_u64(wf->period_length_ns, clk_rate, NSEC_PER_SEC);
> > +
> > +	/*
> > +	 * The period is limited to U32_MAX, and it will be decremented by one later
> > +	 * to allow 100% duty cycle.
> > +	 */
> > +	if (period_ticks > U32_MAX) {
> > +		period_ticks = U32_MAX;
> > +	} else if (period_ticks < 2) {
> > +		period_ticks = 2;
> > +		ret = 1;
> > +	}
> > +
> > +	duty_ticks = mul_u64_u64_div_u64(wf->duty_length_ns, clk_rate, NSEC_PER_SEC);
> > +	duty_ticks = min(duty_ticks, period_ticks);
> > +	offset_ticks = mul_u64_u64_div_u64(wf->duty_offset_ns, clk_rate, NSEC_PER_SEC);
> > +	if (offset_ticks >= period_ticks)
> > +		offset_ticks = period_ticks - 1;
> > +	if (duty_ticks && offset_ticks &&
> > +	    duty_ticks + offset_ticks >= period_ticks) {
> > +		wfhw->duty_ticks = period_ticks - duty_ticks;
> > +		wfhw->inverted_polarity = true;
> > +	} else {
> > +		wfhw->duty_ticks = duty_ticks;
> > +		wfhw->inverted_polarity = false;
> > +	}
> > +	/* Account for the extra tick at the end of the period */
> > +	wfhw->period_ticks = period_ticks - 1;
> > +
> > +	wfhw->enabled = true;
> > +
> > +	return ret;
> > +}
> > +
> 

