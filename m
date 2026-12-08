Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A37F606A33F
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 14:06:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LCRGOCnU;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tgGic0Gv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fax2hMySRTkdqWu29wdU4CnTHh2HWx+BHN3dARamiss=; b=LCRGOCnU3NZIMA
	HRwEfAarKaSE/ome9x2bG0+hG9KUg8B5m04s0iW1vC1NMN1sCREIx0I1n/i8JWrfNdcuH8JMWVDdp
	KlZVOF2DmaCWsUf0TNCzVjC57c/qqzzVdAC/95SwfzIvNMSfTLIED4pJkKR+8VqXQMn9G1d7MmLxl
	7hq7wu8xngRtJY5GWa1uE+ySrt+4wfn0UD5LQR/WCkGkDvMstrPSPDJqNf+LFMebKUzQeCJFA6m72
	8IgcJinCcQnRSqthjZxuOLKl5jlhtz9jYcvDxrcshnzcxJdQ7XlRNh1hrdTvp716w30Q/HImm8Yus
	rtB4nga052E0TI0nF+cg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavq6-00000009B5H-0jMr;
	Tue, 08 Dec 2026 14:06:42 +0000
Received: from mail-pj1-x102f.google.com ([2607:f8b0:4864:20::102f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavq3-00000009B3r-3kwL
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 14:06:41 +0000
Received: by mail-pj1-x102f.google.com with SMTP id 98e67ed59e1d1-3b3a42a4bcdso2237445a91.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 06:06:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796738798; cv=none;
        d=google.com; s=arc-20260327;
        b=NPVwgPNYZZnlY1WYK24nwbrItC8FQPPqDnHPyK2jHTJnbqWUSP9RRsWMpI3QYSCno8
         rfCo6sl4iFj1quH66EXL3T3drtgpwooMzNXcJrACO67E52zQ6v3GKdoW2K54YI2+O2ij
         tOnNc0E07Dg5pfhKZcCgDf3j1OC4ObG3oXpyKC3YLI/n/Ck/yLzSN6e1wplRpWhR+sl1
         ts1mbGxAPTwJiNK0gNiTu/w6qU0NIc1bl0oHyd6UykcPOU8n8ztXwa7W5ra5dBxWXPSp
         haMiFKppdkG4UL2JFncitB+AzX3Q3hDNohioDM7XvqJPNrN96uXYlKhIn4QBjse5dRRP
         y62g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fax2hMySRTkdqWu29wdU4CnTHh2HWx+BHN3dARamiss=;
        fh=9Dxr0AMuySvrV1Sgwoas2aYHs6pAZIWpdImo7EQSOB0=;
        b=Y5sGvL8KLRkUH8gncijWCyvMe7J3JNlrPcuWXjeunNMB4qoBqLy4GEezyeGjQ87GFk
         S6EmwKFk+Roy+QK0KPReDDeUjsrLzVVjKq3v+GbH2IwtPpMRzUViPHhHiAXsQ7pZspY4
         vrtOEn62itEnoaMd+FsAiO+oEDYWDzGIgdy3886Af6kB4nSrdRvxSzI8IPoNDMRpReuY
         gMdmMnJilHTipey9jQGrLBjrtRfVr6mcQQIl5uRNMGCpjZijwJVrf/CjTFj/NS1T28yG
         MjTiQ6w/7oIuwqx9B2LY0KsAaAKmNuhiuGoqvoma18SKM+5YBX53dBHMXnUJNCBta1AA
         SEvA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796738798; x=1797343598; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fax2hMySRTkdqWu29wdU4CnTHh2HWx+BHN3dARamiss=;
        b=tgGic0GvH4/rzxmWUbQBn4TjcZeHVK3YyRBRJ9n4OyFzRTyvvvcxfxFlPn7+usO4ZS
         Xam40yj4HzV2N8PZiHutmk4wupmbYmCUbOTWSgQS3YvGvMAOU5fks4/Hrz63hKBoVY3A
         Ia2JLAleJQEWRvkri0GM7lgB6/Wwa2Fh2rsRcRDsVXzmUtjz8gQC4A5nCL4RXIaVF1cH
         xa/Q7A076c79cqBO1SJooSHmIijj0GkXGxWyQyfPch1Ew1qt3aE0TuhyVcsoOU1AzKeN
         NnTEDz/tJ5wzi00Ruqoq6SFyoXCgkRAx91zKxSk0IZlMpv3DhMlXGeSgb38eaiFB9/YO
         Yzaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796738798; x=1797343598;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fax2hMySRTkdqWu29wdU4CnTHh2HWx+BHN3dARamiss=;
        b=ZjXDbU6eUn0x4ABqm6mq12czVD4VAsboVjVmt7urwhc+yKmce9jTdBPQkDSyjpfAkH
         tn0AzUQAnK/kRX66yBxUCR0tsHqRP1pnOLfFDLIQnSPQGVwTVEW9mDzSs8YI1TgVqyJO
         aT+tZgw3JaWxRLCO+JRWDm/I4ark7lB8jQ0DgNzpjIXg+fJoryHs7nCAEKdxy28BNbur
         Xx2kgdLSwglSwoM2cSHNaY0KhIhPZ2fTzWVsQ759crJF/mdrBLllYI98pzpHC9aJQNrK
         4ZqkXwPKHDkPOTdSrHhcoVfedFageNb0+ekBoJSbu+yqrAWBwQtT1kqUCqprueBEWRWw
         rRDQ==
X-Forwarded-Encrypted: i=1; AL+hErH7bDH3ZG2b8s64zkPKyRwCx/YdT4cP5smzGdOLQ85eSERL6crTRPmrANL1ZI9U5qmgTr5WlnVlRqRUKDU73pSz@lists.infradead.org
X-Gm-Message-State: AB4q+uG5qNHWmI5JFXjs2PbXWVA3garpcOmP13ATs0P2il2r+b/4+hzJ
	7RuBh4IKt77LAOBOlT6hIoVZqf1RYf7V6ztObeVPlTyJPmwKwlMmTP4+QsIaXH2U0ZR3SpuSO1h
	S0ov7KT8jsvCKgU0EzykfbeO/NJhFTMI=
X-Gm-Gg: AZFdTZefQBs34R5df1+/Lh/mh/4XU1Sno7/LWRJj6LcOZpMyW3oN9kFmGF8SEq0dFOw
	OaAZLVhhMgo3Io0lPhIv6wJsUB8NRrUv6LxbIy4VktkR9nvlUz6o6Kvnu57FyIQBVZtj/TeUXo4
	Valul4rZl64Z6zkJOEXSYx0A1RxVQY8WQCvfhZMYxYyuVa27kHO0WPNO8Btaqp1RdgesphRMfwG
	gJPWcz3GSBWoiYXzdDvvPpgRHiLEwdM9ATzJphjfb31wzKfychQF1Ev9wJ8cufMTkvqxevBJvtz
	IN8dvZqOD95etEAVjVDhc7Nq3IJE2jzMpyHA98EAfxqq/jIDG8LiC9Fqvo4O5NO2oj1ORs3af9p
	YpzrXw2LUA/hgP3AS8CrXo1zcXs6W2XlqayyLCyp8I1T0Po3/KjgZtERbwpOxaf6bIEguoLorxV
	eO6KhAoBoXgmN9J2r291RvweBWvo+ahZTTDb1Q6DBeQos=
X-Received: by 2002:a17:90b:578e:b0:3a0:516d:9f88 with SMTP id
 98e67ed59e1d1-3b5e064cb37mr11932404a91.26.1796738798455; Tue, 08 Dec 2026
 06:06:38 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204110622.1106492-1-maxime.chevallier@bootlin.com> <20261204110622.1106492-7-maxime.chevallier@bootlin.com>
In-Reply-To: <20261204110622.1106492-7-maxime.chevallier@bootlin.com>
From: =?UTF-8?Q?Nicol=C3=B2_Veronese?= <nicveronese@gmail.com>
Date: Tue, 8 Dec 2026 15:06:27 +0100
X-Gm-Features: Aa3M54p2e_S8wtR45y9Fo1ZFlQnHUjjkGG2d7KMI3-pbdVBtVcLD3eQRlfJMfTk
Message-ID: <CAC8rN+ApTHr4wGCVZy1i4xxtk_FrKuyV_9VSO7qbrEVOa6yt3A@mail.gmail.com>
Subject: Re: [PATCH net-next 06/12] net: phy: phy_mux: Support SFP cage ports
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: davem@davemloft.net, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Jakub Kicinski <kuba@kernel.org>, Eric Dumazet <edumazet@kernel.org>, 
	Willem de Bruijn <willemb@google.com>, Paolo Abeni <pabeni@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, =?UTF-8?B?TWFyZWsgQmVow7pu?= <kabel@kernel.org>, 
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, 
	Gregory Clement <gregory.clement@bootlin.com>, Heiner Kallweit <hkallweit1@gmail.com>, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, thomas.petazzoni@bootlin.com, 
	devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>, 
	Christophe Leroy <christophe.leroy@csgroup.eu>, Herve Codina <herve.codina@bootlin.com>, 
	Florian Fainelli <f.fainelli@gmail.com>, Vladimir Oltean <vladimir.oltean@nxp.com>, 
	=?UTF-8?Q?K=C3=B6ry_Maincent?= <kory.maincent@bootlin.com>, 
	Oleksij Rempel <o.rempel@pengutronix.de>, Simon Horman <horms@kernel.org>, marcin.s.wojtas@gmail.com, 
	Daniel Golle <daniel@makrotopia.org>, Dimitri Fedrau <dimitri.fedrau@liebherr.com>, 
	Frank Wunderlich <frank.wunderlich@linux.dev>, Pietro Ameruoso <p.ameruoso@live.it>, 
	Aleksei Sviridkin <f@lex.la>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_060639_941385_32809F87 
X-CRM114-Status: GOOD (  18.56  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Maxime,

Thanks for the series. I have a design question on this patch.

> +static struct phy_mux_port *phy_mux_choose_port(struct phy_mux *mux)
> +{
> + struct phy_mux_port *port;
> + unsigned long id;
> +
> + xa_for_each(&mux->ports, id, port)
> + if (port->has_precedence && port->available)
> + return port;
> +
> + xa_for_each(&mux->ports, id, port)
> + if (port->available)
> + return port;
> +
> + return NULL;
> +}

I understand that the userspace API and active port selection will come
in a later series, and I'm not asking for them here. My concern is that
phy_mux_choose_port() and the workqueue state machine put the selection
policy in the core now, and that policy is specific to the hardware-
switched case. Software-controlled muxes will need different policies, so
hardcoding this logic and planning to correct it later seems like the
wrong direction. Changing the core's structure later would be harder than
settling the structure now.

The example below is only meant to show the structure: the core keeps the
port list, availability and activation, and each mux driver provides its
policy and private state through a void *drvdata pointer. The
hardware-switched mii-mux-auto driver would be the first user, and the
later active-mux series would fill in the optional callbacks.

Here's a rough sketch of the interface, signatures only:

struct phy_mux_driver_ops {
/* Called under RTNL when availability or mux state changes. */
void (*update)(void *drvdata);

/* Optional: called before the netdev is attached. */
int (*prepare_attach)(void *drvdata);

/* Optional, for active muxes: userspace asks for a port.
* Return 0 to accept, or a negative error (e.g. -EOPNOTSUPP). */
int (*request_port)(void *drvdata, struct phy_mux_port *port);

/* Optional, for active muxes: report whether the driver can
* switch to this port. */
bool (*can_select)(void *drvdata, struct phy_mux_port *port);
};

struct phy_mux *phy_mux_register(struct device *dev, int max_n_ports,
const struct phy_mux_driver_ops *ops,
void *drvdata);
int phy_mux_activate(struct phy_mux *mux, struct phy_mux_port *port);
struct net_device *phy_mux_netdev(struct phy_mux *mux);

Would this structure fit your plans for the complex port MUX work? If you'd
prefer to keep the current structure, I'd be happy to understand why.

Thanks, Nicol=C3=B2

