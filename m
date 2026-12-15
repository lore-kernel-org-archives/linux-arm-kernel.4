Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC69C606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 05:41:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3DhuXosF;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Jk2f87Ra
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UuYj+pg/Xx/3eez6GP8gOdO0iA7r8XYuisuJB13Alog=; b=3DhuXosFVi3JbjVfLT/KuURNuG
	a8+wi3B6NAvx76in6XczEF0oaZTmUw8zGyWM1eGX3EbD+FcNPCJicOHhRJc7to6jXTeVA1py2P9fA
	8Zr2kLjnYGXmg+Xk1Sp92hycODOdR7qK9xv+H3+UIFMzaf0xvTpP5towYBohSruG0Y9cEWcICiwxR
	8XPrlriL2nOnQATDsF4nhnzyDiLXHLI5LvKeswshiDAuc9W8SR2uW5MQAeIfQVBGaAyeB7sThxS97
	DPBXvG+nyKnldXXhEeAlCM9sQjwgfBCbCVugLxq2gPnn+vfHPBHkNskvan0wzSJV7yR4bJfp0Rh5c
	11Bq+U9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdLHj-00000009geG-27q4;
	Tue, 15 Dec 2026 05:41:11 +0000
Received: from m16.mail.163.com ([220.197.31.3])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdLHg-00000009gdf-2Abl
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 05:41:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=UuYj+pg/Xx/3eez6GP8gOdO0iA7r8XYuisuJB13Alog=;
	b=Jk2f87RaVhaB8ju73iCI3TQoy1x2jxbC84TQwUy3ZtzrV2gFskhcs1PZHLGsAT
	wmmlOYRfIGVKzF271RaeCb6BfLsL/YdCbhMBMUI1TuyyNCZTAUkaAYwh7kLV+B1W
	8u5eXFRiSVLAwSkww7cwMpA+V6GGDbuHDLYLP5ODOfBto=
From: Yi Lu <cod2643377464@163.com>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Uwe =?utf-8?q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>, Yi Lu <amatri@whu.edu.cn>,
 Jing Chen <chenjing@whu.edu.cn>, Cong Wu <cnacwu@whu.edu.cn>,
 Ruichao Liang <ruichao.liang@ntu.edu.sg>, linux-pwm@vger.kernel.org,
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] pwm: mxs: Disable clock on invalid period divider
Date: Tue, 15 Dec 2026 13:40:43 +0800
Message-ID: <179731324374.38952.15765602670003012028@163.com>
In-Reply-To: <ayA7q2U2QdtEeEBR@SMW015318>
References: <20261213074652.408-1-cod2643377464@163.com> <ayA7q2U2QdtEeEBR@SMW015318>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: PCgvCgCn74Xb0iBrrGuxKg--.25916S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Ar4UGFy8KF4Utr48Kr47XFb_yoW8Ww1kpr
	WDJr4FyFWUXry0ganrtrW8Gr1FgrW2qFyYkrn5Ga4Fqan8CryIgrZ5Gas7Xa92vrWkC3Wf
	Xr1xtF97Jw48urUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Ua9aPUUUUU=
X-CM-SenderInfo: hfrgjlyuttllquwuqiywtou0bp/xtbC8x3OvGsg0t10GwAA33
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_214109_088297_89284546 
X-CRM114-Status: GOOD (  13.59  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,FROM_LOCAL_HEX,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 12:55:39PM -0600, Frank Li wrote:
> > @@ -78,8 +80,11 @@ static int mxs_pwm_apply(struct pwm_chip *chip, struct pwm_device *pwm,
> >                 if (c < PERIOD_PERIOD_MAX)
> >                         break;
> >                 div++;
> > -               if (div >= PERIOD_CDIV_MAX)
> > +               if (div >= PERIOD_CDIV_MAX) {
> > +                       if (clk_enabled)
> > +                               clk_disable_unprepare(mxs->clk);
>
> suppose check stat->enabled should be enough
>
> if (!state->enabled)
> 	clk_disable_unprepare(mxs->clk);

Hi Frank,

Thanks for the review! You are right that the extra clk_enabled variable
is unnecessary, though the condition here needs to check the current
channel state (!pwm_is_enabled(pwm)) rather than the requested target
state (!state->enabled), matching the clk_prepare_enable() guard at the
entry of mxs_pwm_apply():

- If the PWM is currently disabled (!pwm_is_enabled(pwm)) and the caller
  requests enabling it (state->enabled == true) with an out-of-range
  period, mxs_pwm_apply() enabled mxs->clk at entry, so checking
  !state->enabled would skip clk_disable_unprepare() and still leak the
  clock enable reference (as __pwm_apply() does not update pwm->state on
  error).
- Conversely, if the PWM is currently enabled (pwm_is_enabled(pwm)) and
  the caller passes state->enabled == false with an out-of-range period,
  mxs_pwm_apply() did not enable mxs->clk at entry, so disabling it on
  !state->enabled while __pwm_apply() leaves pwm->state.enabled == true
  would cause a clock disable underflow on a subsequent valid disable.

Since pwm->state.enabled is not updated until .apply() succeeds, I will
drop clk_enabled and check !pwm_is_enabled(pwm) directly in v2.

Best regards,
Yi Lu


