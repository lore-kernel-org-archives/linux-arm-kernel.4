Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 175BE606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 15:13:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZC0VK7Uc;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lo1/fS4i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kTTVxAAaWNlvCTVbohp0W928D/O/LV8Al2/GIvnp1BY=; b=ZC0VK7UcLOG9HK
	9S8ykSP0vpglnDxSel1yeDcCn3wifXL6bBet5wHuc3Jay2QUHEzvSvyHn9AFOsZQnA2myxs+hMP66
	dk0W0Opb06x1SlIB7HWrac1SR6khtTurUojC3Rt/+RsMwp5KKygLEoL2mx+fNozGc7amwyJjx22xf
	OH1c3djVCctuR6714x5N/0OtUJnT7D+KLMx8YGC/qfzgl6OkN0z9+8EbPpLwBDhgx3PE9JooVlZX5
	cWmkczdWMoYjJu7bwPvpuIuaBZXA9F9SpngU1qtMWEKYYgEqPqgnHhvodv5TEkjUo/SLTLFiTUHsU
	sZaHB2kwZ4vYM8Q/45eA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg1Xw-0000000AuvK-06eX;
	Tue, 22 Dec 2026 15:13:00 +0000
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg1Xt-0000000Auul-43GP
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 15:12:59 +0000
Received: by mail-ej1-x635.google.com with SMTP id a640c23a62f3a-c56bf0629c1so208448366b.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 07:12:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797952376; x=1798557176; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kTTVxAAaWNlvCTVbohp0W928D/O/LV8Al2/GIvnp1BY=;
        b=Lo1/fS4iPgggBRW7/9meFgSYK4x70NiXkyR4eA2mk3jzHqAqVvOP1E70JFJ30+pp1w
         8c0YDVimStQX0PqYHvJ+xPtHjoa0dwAt9SWjgIHD9kqu0wawC2WVYdKHakiFctu0i/5F
         4Jka67wwxHyyw7pA6BkPc1qjXuv575MBAlrxULZD3ezxdSMEN7syGRwyq2GYlUnmVprn
         YnVyojMhUwilNjn3OpzLcZ1JV1VdMPpWVD/vXdYzAWUjZnNavLGEB7b3IrEi8AmMifJ6
         1oxjwj8L5xp0GSC4tak/vh8Mjm0lIslLhxsHcLZl8ikQYegGg+P5jyiCyKbzVDDxowsi
         3ZLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797952376; x=1798557176;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kTTVxAAaWNlvCTVbohp0W928D/O/LV8Al2/GIvnp1BY=;
        b=keH515xvkXwI6GfAXoUTC8G5A4wz3PG3Grvkqc9BDBoz70rY22jH45wqdokrjRH/ok
         hZNNA3eQ4omLQ/88Kx4HTZFmgQmwDfPkBx8MKGkgiQ/XhB3S0dYx0P+lsd02nWfwZdxO
         4c3IAdwjQauihXRkdosmkQVo2shG5o8TSj8x5qsbKd8NkCciLz6kWjnLGL+x5vHRvSVD
         XDJdD8LCjVEc/lkkaKUIcvMqSSGjkrPB1em2RQSizPFnvJ+B41rNtan3Ci5djo5e5/mD
         iwmQaPo7WNO+qtdI1B6ZguYT2GaA4G9EZVbsCM3/sM0J16FE7X63533lC+DeaNLviZHz
         BVdQ==
X-Forwarded-Encrypted: i=1; AL+hErG61X8CYvtyl336mAmy6DtetFBspNUZL7PgK2qrbftPhvqfyDbQsatexPnCdCYwftAtN0/Q8Io7bwEbtxhA/wlF@lists.infradead.org
X-Gm-Message-State: AB4q+uFdKZn+/gvUx2PmshamYbNHqWhlctMVtI/tiOo5lgUhZbRhB94/
	ZL6L2LTuTBR9CGTuiH0aQ2GNveHh8Gk/eKinrB5qZrdbaUoSdT22VjSViUT9O/yV
X-Gm-Gg: AZFdTZcbe53c014EOp+bKegopoj63MaLWj+biqSXLvivUSQWzQrRDhpW5uu0rHTBkhS
	9GmoFqLJAuaMvg5U+ndGFg7LcRb2lQDC4I5J2a13ng0gkteMUt1LfVoHoVKufyCcccABKbyMbqN
	7IjLlgLKV0oklSHXCTE3oS/ahTpnwyCqCyW7iPiJMIPzqP4t9m20yyoWk1W4F0I1LVJsogtxyXp
	txmpnl7uA/Zby32uDOtttwvQposum+L6knpfBRsgfape+IUP40nSdQvQEk17973XKS4yWBVfPsK
	DVIsRTkX6tHmHQZQIt6+q61kw1Cebu7D0qmOvCWYzYqVKd7ciwxNHCxcPkmkHNufit5aCyfDkO8
	AlwT9BIajd7O9gprb1UoQjObIzMuRDTCp19oXK093orTYalmJxXQySU1noj7A/hhTTCFJxMFC3O
	lp0iu5LM+/q0zYDXxGyESEsXWcYhJoBLVIpkxKTWlZzvzk6bzfZA+P9NHncyGzVTxJ+v6RAVED9
	znvoC+6PZa0l9lW67emicVfcmfCpVTHukDpecLjUBDzf1JJDrLuNqCJKKcyFy/BrPMs3st7d+wF
	GpVX+nXhCS2gd1U4WBVYMZcawq1p9+TgGRG4pXGgwfg9Y09BwqOowmRJ61nU
X-Received: by 2002:a17:907:3e85:b0:c59:9c02:18b5 with SMTP id a640c23a62f3a-c59e126d140mr281856966b.11.1797952375801;
        Tue, 22 Dec 2026 07:12:55 -0800 (PST)
Received: from dev.Default ([2a0c:5a86:4d07:5000:3c0f:a5ff:fe86:2946])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632746sm251705866b.49.2026.12.22.07.12.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:12:54 -0800 (PST)
From: Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>
To: =?UTF-8?q?Stefan=20D=C3=B6singer?= <stefandoesinger@gmail.com>
Cc: Navid Ghahremani <ghahramani.navid@gmail.com>,
	linux-arm-kernel@lists.infradead.org
Subject: Re: zx279128s pinmux questions
Date: Tue, 22 Dec 2026 16:12:52 +0100
Message-Id: <20261222151252.981074-1-isasmendi.agus@gmail.com>
X-Mailer: git-send-email 2.30.2
In-Reply-To: <t3-pikmoRouYvbxuO07nTw@gmail.com>
References: <fWpK6nqqTOKOq96a3X8SYQ@gmail.com> <20261121092601.1543468-1-isasmendi.agus@gmail.com> <20261121101615.3726892-1-isasmendi.agus@gmail.com> <t3-pikmoRouYvbxuO07nTw@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_071258_019276_BFA460F5 
X-CRM114-Status: GOOD (  19.25  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Stefan,

Thanks for the patches.  I put a pin table for the zx279128s on top of
them and tried it on my H3600, on v7.4-rc1.

On Wed, Dec 16, 2026 at 23:02, Stefan Dösinger wrote:
> My question to you is if you think the driver structure is suitable for the
> zx279128s hardware.

Yes, it fits.  zx_set_mux() works as it is with only
ZTE_ZX_PINCTRL_HAS_TOP set and fields of 1 or 2 bits, using
ZTE_ZX_PIN(pin, 0, func, 0).  The external PHY and both PCIe ports take
their pins from it and work.

> Your board likely needs different pinconf (pull up/down, input enable, ...)
> handling. We'll have to think about an abstraction to describe the board
> differences here.

Yes, ours is different:

- The pad config is 6 bits per pin.  Bit 0 is pull-up and bit 1 is
  pull-down, 00 is no pull.  I don't know what bits 5:2 do.
- Input enable is not in that field.  It is one bit per pin in separate
  registers, 0x30 to 0x38.

I gave our SoC file its own pinconf_ops and that was enough, so I don't
think a bigger abstraction is needed.  Pull-up, pull-down, no pull and
input enable work on GPIO6, a free pin on this board.  It needed struct
zx_pinctrl moved to pinctrl-zx.h, and two more fields in struct
zx_pin_data for the offset and the bit of the input enable.

> Please let me know if you see anything that needs to be adjusted for zx27.

Three things in the shared code:

- PINCTRL_ZTE has to select GENERIC_PINCTRL.  Without it
  pinctrl_generic_pinmux_dt_node_to_map() is a stub that returns
  -ENOTSUPP, so the driver probes but no pin is ever set.  You may not
  see it if another driver in your config selects it.  It should also
  select REGMAP_MMIO.
- The probe requires wclk, pclk and a reset.  I don't know of any clock
  or reset for this block on the zx279128s, so I made them optional.
- zx_pin_config_get() returns 0 for settings that are not active or not
  supported.  The pinconf core expects -EINVAL and -ENOTSUPP there.

I can send the zx279128s part once your patches are posted.

Agustin

