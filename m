Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0274F606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 19:47:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jYHf1wLt;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lK6GdIP5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SMtQrLPrXLRx7006fMpQUFqL1zeRvwjyozlHhD7VIDY=; b=jYHf1wLtvh/mBX
	friCW7zCQDPX3e7XJOr+tfIi3FzaRDJrZneCTq9aC/eQqu/apt/M8M7Vcl0jh0fqtGJsLNT2EIFgq
	8HO9yLJgEoGyWpHZdykwzjl+nZ2A3u+SXJ3V92/iAYHmq1PMOEBQmhEVPAqMH31P0HRWEh66eA8L1
	A/jemxlmSxFzi0dGtJWHmCo3meELw06g1Dcue33rgWd8g8KHrf3OCiNQyy0xsSyY1RCXIhgIBwdWs
	5KzfGJHPEovnqZxNafgzi5PslUrNAqaZrZIyImREGMVfVt4ChZdJbNhVwukmeBmvLDD4fjIiLcaVa
	9cFMR5jbHrCSNxxTF9xQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdYU9-0000000BVV6-3DxV;
	Tue, 15 Dec 2026 19:46:53 +0000
Received: from mail-qt1-x830.google.com ([2607:f8b0:4864:20::830])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdYU6-0000000BVUj-2lIh
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 19:46:52 +0000
Received: by mail-qt1-x830.google.com with SMTP id d75a77b69052e-560369c1dbbso46841cf.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 11:46:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797364009; cv=none;
        d=google.com; s=arc-20260327;
        b=ae87+rBUOp/4Wl0dSUzcH0rsRIG6gii+Faetia5uKj3YFmUXmX4fQu0gQIKvlYtnnB
         RQAl7I2u04Q0uMMYb0RXgam9yBKF3FkqQIdtZzbwHVYrAGncUs/mvAfWz3185YGaV/zm
         fy+7BGygvC/hGWYaikls5CV8MIYkdju9vxy2XPgWOIBrzQH/n+ZAaCmQUhWIi52xo9og
         v/1MvAR3/6Mz2w9ZBBrvQDssiuJdnsS2RW0+6HbJMb/oQpIvRwpSUwOA+grpPp6lwYoM
         EblWDI+U5R/8udPlY4au4hlQO6Lv8Y/D0TuRHvzzclR++w3e73uL917pSIaCNHCr0gpE
         AMqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SMtQrLPrXLRx7006fMpQUFqL1zeRvwjyozlHhD7VIDY=;
        fh=M3WzECxeT346FRI6EUc5y2QEfH4gPO8A/iew+JbdA1w=;
        b=gXeTZ3PpEcRWEFUCg+87aBe08M7b8riKRJ0t0Hada+gwCoOCXEMR9cCGxAicLP1xIJ
         txYouH8HIxPGBAeLV1Qlq9IzInpjDseNRoCQpMVfBXmKCYsLJ2RXti6+VgsMj6B1HWGt
         JP0+B2x2wVO+3FWdPWVdP5TmfNL5EZnH8mU93QtDgne2PLa2TxRk/WnJts9TCzfcuN+b
         LWcUlLIBwxXXt53C6jWJUnW+gcvYqgQ6NWsj8BP+5xy45ULZqMX7vxIcUQSeYjrQEUDF
         At3JhzvPP9GUTTSmr3i7JJ/n4SjeeC6flqiXi73LQvTObwru754NimME1iQgPOkeiKwb
         nuPQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797364009; x=1797968809; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SMtQrLPrXLRx7006fMpQUFqL1zeRvwjyozlHhD7VIDY=;
        b=lK6GdIP51jvBrKasAUhiDIiViguJHlzl7XctSelEjjAi+ivxVj9RLXlQfh5JChT//D
         zg22f9rmYIM21bBNvOl2RHKQ+gLBMQjCNQY+JK06MWUHer8ybSqArcFkHnVTwN8OvvPG
         E2I1pPjsI1bjnxgPuKBr+Rgs+7SYmjTo4FB0HaFLWy69A7CCi0MY9jm0CaJOOKkys6uA
         jGrq6Q4H1bcWxQ7G1KqkOd5Z1h2EF8Rh753y4gomysmJcxR0Sq3YFPaPtNk3k1qEE/QI
         cTw+7UWTO9g8L3546AkwzbUHY7nj+ayhYCCGKJlfGlQs/6iLvM8AWm/bVdutcXM2F855
         CH4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797364009; x=1797968809;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SMtQrLPrXLRx7006fMpQUFqL1zeRvwjyozlHhD7VIDY=;
        b=sPAYGdXqHHgq5W7Z+PyzcCdug2tEnRgsu93ybLUZds8DClVKDsTN4eIY/ep95Pqdr+
         8sNmM4Tl94QUTh9f3GAHrz2ibXWZCxpqsKEKIOCBR21GQqabJaiHKfjmzsmoZqYKUsht
         hEM0Sv2fizTlSotl97PgsFRFYUBiwglNqce4t+8AsB6p1111Ija8AbjYjfiTe+PQNzcC
         NymbmcbxTzvcfwTJKlt4uiVSsoarZvGMaHvQxYbiLEgXd8xED5y6w9M4mSfuqV+kHeL6
         fHidEuYmOeCYDm1ZECFn5aGkKV1QYL/s94oNopmQGpmmOYkVARFhFkHHpQ2rqqKfyaIk
         YmUw==
X-Forwarded-Encrypted: i=1; AL+hErEkpGBufyolcMFdfMRv+BTNosHbVvfQ30YZgtJlVV4QSbXWFxa0oaFvFz6rDao1NL/gkuApgFqJsJ8Jw86GQHbO@lists.infradead.org
X-Gm-Message-State: AB4q+uFqynFz8sxwgZGxxt/SoTpaqf2BgQyKDu3RMMtrVzT56kh2OUKz
	GwlApY2gVgejyWzQUy4iuUtM8NQdKOnDMOj8boZnVzsyufHrCP+8ZdGBn4nShHLdOU/8NJdX0sP
	8lenslUyfusoUOi/C2Fk7I5UAKpTiCHu4ZK84x/1i
X-Gm-Gg: AZFdTZd4+Ly+CqHdDik2rA6HgEPu98YHOZeXvDmHwPXKUIhpZh0BaHvWZ5N2eqksODq
	JfNltAAPYOmLN8lCxv9z9Ssb81G1L5a1ZZHwQd70pk4UjUIi1jdpEE82zMsWhiZsRDErNl/+Odp
	GPvhscpmAmiogBJI/pcnerPaMQD0zcmgAsBiYahP7lxNDrQMeCV3cY5sVQ8N8SOgf/5guq7ARg3
	I19BYZTgGzpJs8DHWxxnCVZ+6cR9YiTA9yIHuOUoL6fH2Fwle9M2tJcKdM0SO2C43JQNW3pf+Ak
	Kwo4xnt10hnsLkNfzQC3Si9IF9WbFOCvFLE/qCxLzFNtYgQL4d6S4u2N+tQyN4div/xURr6OM9T
	8QttY1b6Btd5WHmFmTT+7DFog8zjh2fXAP/GsRITg4sKnPQqrQaY2b8bxywdJ96LzQl/F1d8NfU
	0IhGZSG9IzqYTV9H0n9bHb9D3c8fTfjy4sjvjQybjwDkuJIc+yMmF6
X-Received: by 2002:a05:622a:a0c:b0:560:2880:858f with SMTP id
 d75a77b69052e-5603e3ea241mr902781cf.29.1797364008374; Tue, 15 Dec 2026
 11:46:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261115180147.1208082-1-vamshigajjela@google.com>
 <20261115180147.1208082-3-vamshigajjela@google.com> <CAD=FV=VJwuHaRhWGMHyPgudyB9ocdW8nzxYFdW5o+UKxn8x2RQ@mail.gmail.com>
In-Reply-To: <CAD=FV=VJwuHaRhWGMHyPgudyB9ocdW8nzxYFdW5o+UKxn8x2RQ@mail.gmail.com>
From: VAMSHI GAJJELA <vamshigajjela@google.com>
Date: Wed, 16 Dec 2026 01:16:34 +0530
X-Gm-Features: Aa3M54rfoxIYhJXQ3iE_U0J-gmYYx0J0lfuarWDkpCXKg5cFKjinjuLb_4ZiBTQ
Message-ID: <CAMTSyjrdtWZ=D_ZqHdzo8ANeaMj3pZu7hnmSBoMZx-UVSgbp2Q@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] spmi: Add SmartDV SPMI controller driver
To: Doug Anderson <dianders@chromium.org>
Cc: Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Peter Griffin <peter.griffin@linaro.org>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Jim Wylder <jwylder@google.com>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, google-soc@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_114650_778886_00BCD080 
X-CRM114-Status: GOOD (  46.88  )
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 2:02=E2=80=AFAM Doug Anderson <dianders@chromium.or=
g> wrote:
>
> Hi,
>
> On Sun, Nov 15, 2026 at 10:01 AM vamshi gajjela
> <vamshigajjela@google.com> wrote:
> > diff --git a/drivers/spmi/Kconfig b/drivers/spmi/Kconfig
> > index a80cf4047b86..e20fcc9f2c68 100644
> > --- a/drivers/spmi/Kconfig
> > +++ b/drivers/spmi/Kconfig
> > @@ -54,4 +54,14 @@ config SPMI_MTK_PMIF
> >    This is required for communicating with Mediatek PMICs and
> >    other devices that have the SPMI interface.
> >
> > +config SPMI_SMARTDV
> > + tristate "SmartDV Technologies SPMI Controller"
> > + depends on HAS_IOMEM
>
> Please add:
>
> depends on ARCH_GOOGLE || COMPILE_TEST
>
> Right now "google,lga-spmi" is the only compatible string supported,
> and that matches how the other controller drivers in this Kconfig file
> are scoped. When another SoC family is added later, its ARCH_* symbol
> can be added here too.

Agreed, will add this in v3 to match the other SPMI controller drivers.

>
> > [...]
> > diff --git a/drivers/spmi/spmi-smartdv.c b/drivers/spmi/spmi-smartdv.c
> > new file mode 100644
> > index 000000000000..d4671667596e
> > --- /dev/null
> > +++ b/drivers/spmi/spmi-smartdv.c
> > [...]
> > +/* SPMI controller CONTROL register bit masks */
> > +#define SPMI_CONTROL_MASTER_EN BIT(0)
> > +#define SPMI_CONTROL_ARB_ENABLE_MASK BIT(1)
>
> nit: SPMI_CONTROL_MASTER_EN omits the _MASK suffix for a single BIT(),
> whereas single-bit flags like SPMI_CONTROL_ARB_ENABLE_MASK,
> SPMI_REQ_COMMAND_NEW_CMD_MASK, and SPMI_REQ_COMMAND_PRIMARY_ARB_MASK
> keep _MASK. Dropping _MASK on single-bit BIT() definitions would be
> more consistent.

Agreed, will drop _MASK on the single-bit BIT() definitions in v3.

>
> > [...]
> > +#define SPMI_IRQ_ARB_REQ_TIMER_TIMEOUT BIT(10)
> > +#define SPMI_IRQ_IS_BOM BIT(11)
> > +#define SPMI_IRQ_CONNECTED BIT(12)
> > +
> > +#define SPMI_ANY_ERROR_IRQ_FLAG \
> > + ( \
> > + SPMI_IRQ_ABORT_MST_CMD | \
> > + SPMI_IRQ_READ_DATA_PAR_ERR | \
> > + SPMI_IRQ_READ_NO_RESP_ERR | \
> > + SPMI_IRQ_CMD_NACK_ERR | \
> > + SPMI_IRQ_BUS_TIMEOUT | \
> > + SPMI_IRQ_NO_BOM_CMD_PAR_ERR | \
> > + SPMI_IRQ_NO_BOM_ADDR_LO_PAR_ERR | \
> > + SPMI_IRQ_NO_BOM_WR_DATA_PAR_ERR \
> > + )
>
> SPMI_IRQ_ARB_REQ_TIMER_TIMEOUT is defined right above
> SPMI_ANY_ERROR_IRQ_FLAG, but isn't included in it. Shouldn't an
> arbitration request timer timeout also be treated as an error?

Bit 10 is an informational status bit only (it indicates the arbitration
request timer elapsed to raise an arbitration request), while actual
arbitration errors are reported through SPMI_IRQ_ABORT_MST_CMD (and bus
timeouts through SPMI_IRQ_BUS_TIMEOUT), which are already in
SPMI_ANY_ERROR_IRQ_FLAG.

>
> > [...]
> > +#define REQ_COMMAND_TIMEOUT_MS 100
> > +#define REQ_COMMAND_TIMEOUT_US (REQ_COMMAND_TIMEOUT_MS * USEC_PER_MSEC=
)
> > +#define REQ_COMMAND_POLL_US 1
>
> 100 ms is a very long time to busy-poll with readl_poll_timeout_atomic()
> while holding spin_lock_irqsave(). If a target stops responding or the
> bus hangs, a CPU will sit with local interrupts disabled for 100 ms.
>
> At 2.4 MHz SCL, even a full 16-byte SPMI transfer is under 100 us on
> the wire, and other SPMI controller drivers (spmi-pmic-arb,
> hisi-spmi-controller, spmi-mtk-pmif) use timeouts of 1 ms to 10 ms.
> Can this be lowered to something in the 1-10 ms range?
>

Agreed, will lower REQ_COMMAND_TIMEOUT_MS to 10 ms in v3.

> > [...]
> > +struct smartdv_spmi {
> > + struct spmi_controller *ctrl;
> > + struct device *dev;
> > + void __iomem *base;
> > + spinlock_t lock; /* Serialize bus access */
> > + struct clk *i_clk;
> > + struct reset_control *rst;
> > + unsigned long clk_freq;
> > + u32 ctrl_reg;
> > +};
>
> nit: ctrl, i_clk, rst, and clk_freq are never used after probe() (and
> platform_set_drvdata() in smartdv_spmi_probe() has no corresponding
> reader either). Keeping clk, rst, and clk_freq as locals during probe
> would trim struct smartdv_spmi down to the fields actually used at
> runtime.

Agreed, will trim those fields from struct smartdv_spmi and drop
platform_set_drvdata() in v3.

>
> > [...]
> > +static int smartdv_spmi_wait_for_done(struct smartdv_spmi *sdrv, u32 *=
irq_status)
> > +{
> > + int ret;
> > +
> > + /* wait for cmd done status */
> > + ret =3D readl_poll_timeout_atomic(sdrv->base + IRQ_STATUS, *irq_statu=
s,
> > + (*irq_status & SPMI_IRQ_REQ_CMD_DONE) !=3D 0,
> > + REQ_COMMAND_POLL_US, REQ_COMMAND_TIMEOUT_US);
> > + /* clear all interrupts */
> > + smartdv_spmi_writel(sdrv, IRQ_STATUS, *irq_status);
> > +
> > + return ret;
> > +}
>
> Does the hardware guarantee that SPMI_IRQ_REQ_CMD_DONE is always set
> even on fault conditions like SPMI_IRQ_ABORT_MST_CMD,
> SPMI_IRQ_BUS_TIMEOUT, or SPMI_IRQ_ARB_REQ_TIMER_TIMEOUT? Or should the
> poll condition check:
>
> *irq_status & (SPMI_IRQ_REQ_CMD_DONE | SPMI_ANY_ERROR_IRQ_FLAG)
>
> so that an error terminates the poll immediately rather than spinning
> until timeout?

This driver currently operates in single-master mode (ARB_ENABLE =3D 0),
where the arbitration FSM stays idle so SPMI_IRQ_ABORT_MST_CMD and
SPMI_IRQ_BUS_TIMEOUT cannot trigger. For all single-master read/write
errors (parity, no-response, NACK), the main FSM still completes the
frame and asserts SPMI_IRQ_REQ_CMD_DONE. Breaking early on mid-frame
read errors would disable MASTER_EN while the transaction is still on
the bus. So polling on SPMI_IRQ_REQ_CMD_DONE alone is appropriate for
the currently supported mode.

>
> > +
> > +static int smartdv_spmi_xfer(struct smartdv_spmi *sdrv,
> > +     enum smartdv_spmi_xfer_type xfer_type,
> > +     u8 opc, u8 sid, u16 saddr, size_t bc)
> > +{
> > + u32 irq_status;
> > + u32 cmd =3D 0;
> > + int ret;
> > +
> > + /* program control register, master enable */
> > + smartdv_spmi_writel(sdrv, CONTROL, sdrv->ctrl_reg | SPMI_CONTROL_MAST=
ER_EN);
>
> Two questions/issues here:
>
> 1. IRQ_STATUS is never cleared in probe() or before writing REQ_COMMAND.
> If an earlier boot stage left SPMI_IRQ_REQ_CMD_DONE latched, or if a
> previous command timed out and finished on the bus right after
> smartdv_spmi_wait_for_done() returned, the next transfer will see the
> stale SPMI_IRQ_REQ_CMD_DONE bit immediately, read zeros out of
> REQ_DATA0..3, and clear SPMI_CONTROL_MASTER_EN while the new frame is
> still in flight. Clearing stale IRQ_STATUS bits before issuing
> REQ_COMMAND (and after disabling MASTER_EN on timeout) would prevent
> that.

Good catch, in v3 I will clear stale command/error RW1C bits in
IRQ_STATUS once in probe() (before registering the controller) and after
disabling MASTER_EN on timeout. Normal transfers already clear
IRQ_STATUS in smartdv_spmi_wait_for_done().

>
> 2. Is there a hardware reason to toggle SPMI_CONTROL_MASTER_EN on and
> off around every single transfer instead of enabling it once in probe()
> (reprogramming CONTROL on resume if needed, and disabling via
> devm_add_action_or_reset())?
>

Since we currently only support controller-initiated polling transfers
(request-capable slaves have not been verified), toggling MASTER_EN per
transfer keeps the master core disabled when idle and cleanly stops it
after a timeout, while also ensuring CONTROL is reprogrammed if a
power-gated instance loses state across power transitions.

> > +
> > + /* prepare req_command register */
> > + cmd |=3D SPMI_REQ_COMMAND_NEW_CMD_MASK;
> > + cmd |=3D SPMI_REQ_COMMAND_PRIMARY_ARB_MASK;
> > + cmd |=3D FIELD_PREP(SPMI_REQ_COMMAND_OPCODE_MASK, opc);
> > + cmd |=3D FIELD_PREP(SPMI_REQ_COMMAND_ADDR_MASK, sid);
> > +
> > + if (xfer_type !=3D SMARTDV_SPMI_XFER_CMD) {
> > + cmd |=3D FIELD_PREP(SPMI_REQ_COMMAND_BYTE_CNT_MASK, bc - 1);
> > + cmd |=3D FIELD_PREP(SPMI_REQ_COMMAND_REQ_ADDR_MASK, saddr);
> > + }
> > +
> > + /* request new command */
> > + smartdv_spmi_writel(sdrv, REQ_COMMAND, cmd);
> > +
> > + ret =3D smartdv_spmi_wait_for_done(sdrv, &irq_status);
> > + if (ret) {
> > + dev_err(sdrv->dev, "request timeout.\n");
> > + goto out;
> > + }
>
> nit: drop the trailing period in "request timeout.\n" to match the rest
> of the driver, and consider logging sid, opc, saddr, and irq_status
> here too like the error path below so it's clear which target timed
> out.

Agreed, will drop the trailing period and log sid, opc, saddr, bc, and
irq_status on timeout in v3.

>
> > [...]
> > +static int smartdv_spmi_read_cmd(struct spmi_controller *ctrl,
> > + u8 opcode, u8 sid, u16 saddr, u8 *__buf, size_t bc)
> > +{
> > + struct smartdv_spmi *sdrv =3D spmi_controller_get_drvdata(ctrl);
> > + unsigned long flags;
> > + int ret;
> > + u8 opc;
> > +
> > + switch (opcode) {
> > + case SPMI_CMD_READ:
> > + opc =3D SMARTDV_SPMI_CMD_REG_READ;
> > + break;
> > + case SPMI_CMD_EXT_READ:
> > + opc =3D SMARTDV_SPMI_CMD_EXT_REG_READ;
> > + break;
> > + case SPMI_CMD_EXT_READL:
> > + opc =3D SMARTDV_SPMI_CMD_EXT_REG_READ_L;
> > + break;
> > + default:
> > + dev_err(&ctrl->dev, "invalid cmd %#x\n", opcode);
> > + return -EINVAL;
> > + }
> > +
> > + spin_lock_irqsave(&sdrv->lock, flags);
> > +
> > + /* clear req_data registers by writing zeros */
> > + smartdv_spmi_clear_req_data_reg(sdrv);
> > +
> > + /* clear read status register */
> > + smartdv_spmi_writel(sdrv, REQ_RD_STATUS, 0x0);
>
> A few things in smartdv_spmi_read_cmd() (most apply to
> smartdv_spmi_write_cmd() too):
>
> 1. Even though spmi-core currently bounds lengths to 1..16 in
> spmi_ext_register_*(), REQ_DATA0..REQ_DATA3 is only 16 bytes and
> REQ_RD_STATUS sits immediately at REQ_DATA3 + 4 (0x24), plus bc - 1
> underflows if bc =3D=3D 0. Please add a defensive bounds check (e.g.
> !bc || bc > SMARTDV_SPMI_MAX_BYTES) in read_cmd and write_cmd like
> spmi-pmic-arb, spmi-mtk-pmif, and hisi-spmi-controller do, so
> smartdv_spmi_write_req_data() can never walk past REQ_DATA3 into
> adjacent CSRs.
>
> 2. You clear REQ_RD_STATUS before a read, which is nice, but
> smartdv_spmi_read_err_status_dump() also logs RD_ERR_INDEX. Should
> RD_ERR_INDEX be cleared to 0 here too so an error dump doesn't report
> stale bits from an earlier failed read?
>
> 3. nit: rename __buf to buf in both smartdv_spmi_read_cmd() and
> smartdv_spmi_write_cmd() (there is no local buf variable shadowing it),
> and consider guard(spinlock_irqsave)(&sdrv->lock) from
> <linux/cleanup.h>.
>
> 4. nit: "invalid read cmd %#x\n" here to match "invalid write cmd %#x\n"
> in smartdv_spmi_write_cmd().
>

Agreed on all four (RD_ERR_INDEX is RW, so clearing it before reads
avoids stale indices). Will apply all four in v3 for read and write.

> > [...]
> > +static int smartdv_spmi_init_clk_reset(struct smartdv_spmi *sdrv)
> > +{
> > + struct device *dev =3D sdrv->dev;
> > +
> > + sdrv->i_clk =3D devm_clk_get_enabled(dev, NULL);
> > + if (IS_ERR(sdrv->i_clk))
> > + return dev_err_probe(dev, PTR_ERR(sdrv->i_clk), "could not get i_clk\=
n");
> > +
> > + sdrv->clk_freq =3D clk_get_rate(sdrv->i_clk);
> > + if (!sdrv->clk_freq)
> > + return dev_err_probe(dev, -EINVAL, "i_clk rate not defined\n");
> > +
> > + sdrv->rst =3D devm_reset_control_get_exclusive_deasserted(dev, NULL);
> > + if (IS_ERR(sdrv->rst))
> > + return dev_err_probe(dev, PTR_ERR(sdrv->rst),
> > +     "could not get and deassert reset\n");
> > +
> > + return 0;
> > +}
>
> 1. The reset needs to be optional:
>
> devm_reset_control_get_optional_exclusive_deasserted(dev, NULL);

Agreed, will switch to devm_reset_control_get_optional_exclusive_deasserted=
()
in v3.

>
> I saw from the v1 review that resets was made required for v2, but on
> Tensor G5 only the LSIO_E SPMI instance (0x3a1b0000, RST_LSIO_E_SPMI)
> exposes a reset control to Linux. The CPM SPMI instance (0x053f1000,
> connected to the MAX77779 PMIC) has its reset managed by CPM and has no
> resets property, so probe() fails with -ENOENT there unless this is
> optional.
>
> 2. Right now probe() fails if clk_get_rate() returns 0, yet
> sdrv->clk_freq is never used for anything except a dev_dbg() print in
> smartdv_spmi_pr_info(), while google_lga_spmi_cfg hardcodes
> .prescaler =3D 4 below. That assumes i_clk is always 19.2 MHz (giving
> 2.4 MHz SCL), even though the LSIO_E SPMI instance is fed by a
> CPM-managed clock (CLK_LSIO_E_SPMI) whose rate isn't hardcoded to
> 19.2 MHz. Wouldn't it be better to specify the target max bus frequency
> (e.g. 2.4 MHz) in smartdv_spmi_config and compute prescaler from
> clk_get_rate()? (Or if a fixed prescaler is really intended, please
> don't fail probe() when clk_get_rate() returns 0.)
>

In v3 I will specify max_scl_freq in smartdv_spmi_config (set
to 2.4 MHz for google,lga-spmi, defaulting to the MIPI SPMI / controller
26 MHz limit if unset) and compute prescaler from clk_get_rate() (using
prescaler =3D 0 for divide-by-1 when clk_freq <=3D max_scl, and rounding up
otherwise so SCL never exceeds max_scl). That also makes failing
probe() when clk_get_rate() returns 0 required.

> > +
> > +static u32 smartdv_spmi_build_ctrl_reg(const struct smartdv_spmi_confi=
g *cfg)
> > +{
> > + return FIELD_PREP(SPMI_CONTROL_VERSION_MASK, cfg->spmi_version) |
> > +       FIELD_PREP(SPMI_CONTROL_PRESCALER_MASK, cfg->prescaler);
> > +}
>
> In v1, DEFAULT_ARB_RETRY_LIMIT and DEFAULT_READ_LATENCY were both 32,
> whereas v2 leaves SPMI_CONTROL_ARB_RETRY_LIMIT_MASK and
> SPMI_CONTROL_RD_LATENCY_MASK as 0. Just want to double-check: is 0
> intended for both fields on Tensor G5, or were those defaults dropped
> accidentally when removing the v1 DT properties?

Yes, 0 is intentional for both on Tensor G5: RD_LATENCY's hardware reset
value is 0 (no turnaround SCL pause needed on Tensor G5), and with
ARB_ENABLE =3D 0 the arbitration FSM remains idle so ARB_RETRY_LIMIT is
ignored by hardware.

Thanks,
Vamshi

