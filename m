Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD105606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 00:36:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MQmT2wDF;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qCbyd+ZL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Wqpqvoiua2DKdfaQqeLtmpKx8caYTPZmgNgxL+E9yEo=; b=MQmT2wDF3CQHY2
	OXAsG1ozgKDCF+sXf9x3NJQmrujiz6lxyQ40Z68wyKvoZU3KVEg+bhAL/u4aCXBtXBZpEIub87H3g
	dZ5o55CBrmODetaPUcpJBbsJfOSxv688NN7uSMGAVza1xQ13LJWOhMLGz1UwvbGWSI3lXF+iedOLQ
	ZdjAsIQlvIN8sUXzmCIFgu+fB5rRw8EXfgr/yqCG8fa+Abpuervo6EK9NX4JjD24W6U8X7Jw7rlBD
	eAwy4Sy/zQoUHv+5ykcyx0IHnOZsg0bH5yn0oeD3kjjhK8INUKV+sAF5aqVqVeIyxHZi66FPjTwLF
	9y/vuFHxykW65jG9q9XA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXpNz-00000002gX4-3RJx;
	Mon, 30 Nov 2026 00:36:51 +0000
Received: from m16.mail.163.com ([117.135.210.3])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXpNw-00000002gWh-1i4H
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 00:36:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Wq
	pqvoiua2DKdfaQqeLtmpKx8caYTPZmgNgxL+E9yEo=; b=qCbyd+ZLy2qDWotqhj
	1IkhRoaugUIcM03Avkiur/Jy/8TdA1K/wbauMSAFVKqDOe1/ybm64SES1Cfc5WOu
	dHPypPp++pLrN3P05HUYUDHudJwxoC6N7/r9a7YEMPi7c30zNrWcEOd/X1//LNq/
	Jx3X0PK55sqZ+qVlYu1u5R+rE=
Received: from SYPC (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3t+gMxQxrEcbCKw--.30875S2;
	Mon, 30 Nov 2026 08:36:29 +0800 (CST)
From: Yang Siyuan <hsyysy@163.com>
To: Linus Walleij <linusw@kernel.org>,
	Mark Brown <broonie@kernel.org>
Cc: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] pinctrl: sunxi: request the per-bank supply optionally
Date: Mon, 30 Nov 2026 08:35:41 +0800
Message-ID: <20261130003541.2938773-1-hsyysy@163.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAD++jL=Ph=OrHU15hWrmh1K4mrv-Tdo6Tt_ixk_8R3EHXpwu2g@mail.gmail.com>
References: <CAD++jL=Ph=OrHU15hWrmh1K4mrv-Tdo6Tt_ixk_8R3EHXpwu2g@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3t+gMxQxrEcbCKw--.30875S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Aw4kGF1UXFW5Wr4DZr4fZrb_yoW8ZF18pr
	ZxJ3ZxGr97AFyxWw4kuw1xt34F9r18Jw13Cr95Jr45Gw1fGF1ayr4Syw15Ca4xAwn7Jr4q
	9ryqya4xCFn8ZFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRwXocUUUUU=
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7Q1ShmsMxQ2IpAAA33
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_163648_883686_725AF64B 
X-CRM114-Status: GOOD (  16.72  )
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Linus,

thanks for the review.

> > +	/*
> > +	 * Use the OF-only lookup: regulator_get_optional() also falls back to
> > +	 * a global regulator-name lookup and could bind a same-named
> > +	 * regulator that is not the supply of this bank.
> > +	 */
>
> Is that a real problem or a theoretical one?

It is a real code path, and the concrete failure is a refcount imbalance
rather than just picking the wrong rail.

regulator_dev_lookup() falls back to regulator_lookup_by_name() only when
the DT lookup fails, i.e. exactly when vcc-pX-supply is absent.  With
regulator_get_optional() "this bank has no supply" is not a permanent
answer: if a regulator named "vcc-pX" is registered later (deferred probe
of a provider, module load), pin requests made before that point return
early, while later ones acquire the regulator and start the bank refcount
at 1.  sunxi_pmx_free() then disables the rail when the last counted pin
is freed, although the pins requested earlier are still active.

With the OF-only lookup an absent supply property stays absent, so the
refcount is consistent for the lifetime of the bank.
of_regulator_get_optional() was added by Chen-Yu in 5441b6975adc
("regulator: Add of_regulator_get_optional() for pure DT regulator
lookup") and is already used by i2c-core-of-prober, mtk-pm-domains and
tcpm.

One caveat I found while checking: a few DTS files name a regulator
"vcc-pX" without wiring it as vcc-pX-supply on the pinctrl node.  On
sun7i-a20-olimex-som204-evb.dts for example &reg_ldo4 is named "vcc-pg",
the &pio node has no vcc-pg-supply, and UART3 (Bluetooth) uses PG pins,
so today that rail is enabled through the name match.  With the OF-only
lookup it would not be.  I see that as a DT description gap, but if you
would rather keep the existing behaviour, a v5 can use
regulator_get_optional() (with the absent result remembered, so the
refcount problem above cannot happen).

Mark, are you happy with the OF-only lookup here?

Thanks,
Yang


