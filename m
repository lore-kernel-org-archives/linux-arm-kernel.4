Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F812606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 19:24:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TKgAfw4S;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EYEfTRDy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=erxgSyKpSmY2FS165deWrvExkMaWDjK+wTY9/ZBaOjk=; b=TKgAfw4S3a+KGD
	6gS5DIVBTLQBwZ56hOL05EaI+jc+mf6AX0NNlYICXCrMyuocK8v7OMkjRbBvYJ4LymBIw45Sjou2f
	ChOycTd6zMeE5v4CZ6UcwNgS3w2RIyeacS0eisdVxJlzbY5Pg+x+VkuqW0F6vIzZnLwCxy1Vl/fpe
	vIvFaY6uiccNJxrdsRKG+q2F3IUT/XqxIKHm5XD41MsartqBqP3ZSOAPmA8flmZgovakpJkGQYaAI
	7N3JfXjoPCykkQDvd6iYo1eewDziE60dHuKLL9sTThjldvO+ovH2vavbo5TktFhYCZiflna+EqEe6
	4Izq/A1wlaA0FwLHbQgw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdBeu-00000008iAJ-3tkO;
	Mon, 14 Dec 2026 19:24:28 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdBei-00000008i6G-33jQ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 19:24:18 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4a42b34e930so2776861f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 11:24:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797276254; cv=none;
        d=google.com; s=arc-20260327;
        b=LJDelXE9CeYXRY5G3Txmr2jMZhxD9LGfbgCRcF1JzkUNSTeQmVcIcHWatvzzDu/rbX
         iRqTgGCtftHyVadflWc3PKlB8Ew9tKSt0Va3HFnKkHLZG4/xbme/lcu+DqHTaYcoJyLP
         4zmqQ2lgV8RbOBJCWDLICVtURP4RR13Q1zY4rgQkbtHfVkfgalAHCUKuR38zNP5s8RK3
         WkjXmp5XaWwGg7g6cmAs2lPkvnsu9eXzmt3b/ZeQpi7e45Blq+4t6LROP2xO+9mqh/mF
         f+abZxQ4maUwuyBBqFfBB/ObllDLIdrMEVuVgGYq3JYr5t/avVvdppVIpiDgDdhYW4U9
         FWoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=erxgSyKpSmY2FS165deWrvExkMaWDjK+wTY9/ZBaOjk=;
        fh=vtKwolnxwWHpCWM+d/BIrIB64BRkar6RI1BTEWD5WxE=;
        b=J1L5qd0ofs+yPENQuIe41plkH+jMhGJSh5h+U1fumRo0BtnIPHGQy36FS5v1XmfT/o
         eR7yciSE0w0CAPV3CTMNs8w21RIZCov6zLob8mSxlFGmdAFjC+3MJp5chrtcQlxsaJFm
         f4y6PLoviCAr2EBvFIwcIVdHM8K6ogqCQFn3Ol3HQiUDX0eFhPI6Y30Dqx498VBrmnZq
         2TiQ/N8XgFWpFDLTCheg113babg2lW63uZKLzZ0mgk+ZZ5sahhOtNr4HKKZ+CSRZ17rl
         qPHUWdv6iVc1kxdKVLyHDOJUuOyKVuSv3hfewVPfoE3wx0QPW7uvHshmqj5fsSWMMStO
         lRng==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276254; x=1797881054; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=erxgSyKpSmY2FS165deWrvExkMaWDjK+wTY9/ZBaOjk=;
        b=EYEfTRDy+jdr33F2DUZlrGTlT3VGNm0b1H+zFHyugAkEnD3swPRFUEQgeJ41vAuggY
         Gu4r1PjTtRomRZqcPSLLGI0DceL+R0n/LxgIIx5wBnDdxHKWVZpbFF9zS0NcOg/NTQjd
         +HmDIeqcA4BDDEm/Qz/RC0Ee/mEp2u6WbIkAJ7XGX2/gyIiFpTwiIx7MDYOsRonSuuRL
         gankqNtbNRwet8mSZciph5tzNchWWFW2CJauqzx6gNEOW3q1SsavtnbfBRkRvgLFXDw3
         P/TtuPZMznHhglT4/Zfu6I8+0ZU1Rr0BQxmhlYoIelZHa3CCF9cwz63AL3A2rfW2ah7s
         xt/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276254; x=1797881054;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=erxgSyKpSmY2FS165deWrvExkMaWDjK+wTY9/ZBaOjk=;
        b=Z1OUSr5duO/KVKM4J5RtlEb2Zf7+UlJK1B/kddZMV8mubobjVjxQlveFTtNZIzf+Wy
         jLotakN0eW81MNpHrpXGnnLNgTtKGwrJYaUwImM8NLb1KYoeylNLf7h0GpM0AiR/zXf9
         UmdMkr4xoFkbYaen/NznhTCJZMeiESHR3EPUCK4OyzchP/j2m9g/qkSZAGQ0mlY4VcIi
         vGbOg8j+Jrc0ipjykET6bpb3UUVU3OX+vTK8bMpgeYK1QP8CzaYDJyn4nonGGglnJRV3
         j1QDd2WJ4FcEwu3np4cuLmWxwIHegoI1tgvhwzhQVewWDazJfXreq/K83x9FPACnmCWb
         OBRA==
X-Forwarded-Encrypted: i=1; AL+hErEn6KVVdMfVq0w96llw8AxZlHRG8djMGSkbe54kqxJMOd/EMmiHOrNpwFluqdX55OJdXMjIoN2dac1FaD9m6Vyd@lists.infradead.org
X-Gm-Message-State: AB4q+uFrbIdD37sBXdOz1vgybgJYsjUgMv26XhYwV/3mjZXoqVpl1Ceq
	du2alDpwPTCs7+AVo6C6whlIs8PEPxNrhnQmanZFFY2AH2nC8FvFhWt6J7Y5RAFb9nzcUDmR23P
	XpgA/o3zLNCUWiEcvH0ghhRG5VhoHe8M=
X-Gm-Gg: AZFdTZeM2qXjYZpTlkF4Bh4vxlXXucv69cxCtQlGcCnM1yT/JWkf83wFqwz+OCCndEt
	315D9kL7h9dikuUo9Rbk67k1dG6cbpGSvCRX4MkwoxvEEd9hI3dyGS5mpHPLnrq57/569/HEtcT
	FhBe8G7n7jwkyok9uWaW3HqCygHKrJm4kS8M6RNOdzlW1bh2Bl7okZ6buRps71tfCGO1GTDc++M
	US6LO7ginvbsbVq5rr8O1CgXIeKYD4taicJqM8rs/LyALEgfXruREEew3Ml1qX00b4QSBKC3Q7g
	qPYv29uPzvTbUXvvdVGVs+crESjdNTTPxAJ/WIRpffGJhMgSoFcn58YfrVEjCSmoEt+MD4yySPa
	Mf18LPezR/qgB27RmTgEiYYvgQNm2Zes67Gk0Uwp6CgakVrgv7DqbQ6sxkHyauJ4F5jV0tjJ4Ul
	a4l4dhfYpXWKYPdjE=
X-Received: by 2002:a05:6000:299c:20b0:4aa:f8a3:3cf6 with SMTP id
 ffacd0b85a97d-4e4e6010926mr10676377f8f.30.1797276253966; Mon, 14 Dec 2026
 11:24:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210-dwmac-tegra-v1-1-59cafddab58b@gmail.com> <179725897422.3136.14641696732595368036@kernel.org>
In-Reply-To: <179725897422.3136.14641696732595368036@kernel.org>
From: Wong Steve <shyckless@gmail.com>
Date: Tue, 15 Dec 2026 03:24:01 +0800
X-Gm-Features: Aa3M54pCBRuyRZZ0MNdV8lzUzNz82jN-YUH-EtatlXZzHbcS_lIHk2_lOaoJTIY
Message-ID: <CA+X8SdjBrYJECsOYyEyEu6xU09UYHyjNQTxjqbb=JCKZijxvKw@mail.gmail.com>
Subject: Re: [PATCH net] net: stmmac: dwmac-tegra: Disable clocks if reset
 deassert fails in resume
To: netdev-bot+sashiko@kernel.org
Cc: maxime.chevallier@bootlin.com, edumazet@kernel.org, andrew+netdev@lunn.ch, 
	p.zabel@pengutronix.de, pabeni@redhat.com, mcoquelin.stm32@gmail.com, 
	kuba@kernel.org, jonathanh@nvidia.com, thierry.reding@kernel.org, 
	davem@davemloft.net, alexandre.torgue@foss.st.com, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-tegra@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
	james.hilliard1@gmail.com, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_112416_857293_4753C72A 
X-CRM114-Status: GOOD (  34.74  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

 Hi,

  Please do not apply this patch.

  Sashiko pointed out a problem on v1 that also applies to v2. When the
  system resume callback fails, the device is still treated as resumed,
  so the next tegra_mgbe_suspend() or tegra_mgbe_remove() disables the
  clocks again. Without this patch, the clock counts stay balanced on
  this path.

  Sorry for the noise.


  Best regards,
  Suyuan

<netdev-bot+sashiko@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=8814=E6=97=
=A5=E5=91=A8=E4=B8=80 22:36=E5=86=99=E9=81=93=EF=BC=9A
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] The patch adds clk_bulk_disable_unprepare() to the
>   reset_control_deassert() failure path of tegra_mgbe_resume()=E2=80=A6
>
> --
>
> net: stmmac: dwmac-tegra: Disable clocks if reset deassert fails in resum=
e
>
> This patch adds a clk_bulk_disable_unprepare() call to the error path in
> tegra_mgbe_resume() that runs when reset_control_deassert() fails. It
> follows the cleanup already done on the TX lane timeout and
> stmmac_resume() failure paths.
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-tegra.c b/driver=
s/net/ethernet/stmicro/stmmac/dwmac-tegra.c
> > index f786b6ce4480a..102faa960d0ca 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-tegra.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-tegra.c
> > @@ -79,8 +79,10 @@ static int __maybe_unused tegra_mgbe_resume(struct d=
evice *dev)
> >               return err;
> >
> >       err =3D reset_control_deassert(mgbe->rst_mac);
> > -     if (err < 0)
> > +     if (err < 0) {
> > +             clk_bulk_disable_unprepare(ARRAY_SIZE(mgbe_clks), mgbe->c=
lks);
>
> [Severity: Medium]
> Can this cause the MGBE clocks to be disabled twice?
>
> If the resume callback fails, device_resume() in drivers/base/power/main.=
c
> has already cleared dev->power.is_suspended. It logs the error, and the
> device stays bound and is treated as resumed. Nothing in the driver
> records that the clocks are now off.
>
> On the next system suspend, tegra_mgbe_suspend() disables the clocks
> again without checking their state:
>
> tegra_mgbe_suspend() {
>         err =3D stmmac_suspend(dev);
>         if (err)
>                 return err;
>
>         clk_bulk_disable_unprepare(ARRAY_SIZE(mgbe_clks), mgbe->clks);
>         ...
> }
>
> tegra_mgbe_remove() does the same on unbind:
>
> tegra_mgbe_remove() {
>         clk_bulk_disable_unprepare(ARRAY_SIZE(mgbe_clks), mgbe->clks);
>
>         stmmac_pltfr_remove(pdev);
> }
>
> Before this patch, a failed deassert left the enable and prepare counts
> at 1. The next suspend or remove() brought them back to 0, so the counts
> stayed balanced.
>
> With this patch, the error path already drops the counts to 0. The later
> suspend or remove() would then hit these warnings in drivers/clk/clk.c
> for every entry in mgbe_clks:
>
> clk_core_disable():
>         if (WARN(core->enable_count =3D=3D 0, "%s already disabled\n", co=
re->name))
>                 return;
>
> clk_core_unprepare():
>         if (WARN(core->prepare_count =3D=3D 0, "%s already unprepared\n",=
 core->name))
>                 return;
>
> netif_running() is also still true at that point. So the next
> tegra_mgbe_suspend()->stmmac_suspend() would access MAC and DMA registers
> (stmmac_stop_all_dma(), stmmac_mac_set() or stmmac_pmt()) while the clock=
s
> are gated.
>
> The commit message says:
>
>     The later error paths in the same function (the TX lane timeout and a
>     failed stmmac_resume()) already call clk_bulk_disable_unprepare(), so
>     the clocks stay enabled only on this one path.
>
> Don't those two paths have the same problem with tegra_mgbe_suspend() and
> tegra_mgbe_remove()? If so, this patch copies that pattern and adds a
> third path into it.
>
> Would it make sense to track whether the clocks are enabled? Another
> option would be for suspend() and remove() to skip the disable after a
> failed resume.
>
> >               return err;
> > +     }
> >
> >       /* Enable common interrupt at wrapper level */
> >       writel(MAC_SBD_INTR, mgbe->regs + MGBE_WRAP_COMMON_INTR_ENABLE);
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261210-dwmac-tegra-v1-1-59cafddab58b%40gmail.com

