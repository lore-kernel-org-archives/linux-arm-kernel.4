Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42CA2606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 14:59:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gk1ZL9pl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BYF7MzLo7lE1NkuGw1dV/SyQyOgolfu675LOxndg33s=; b=gk1ZL9plSVsmJa9uq4WAY+teFb
	O9En209bJ4FebqyeUb0/BrMOZjBlE2y3yHsqmeiI5rA08VvXfaIHNb/mEtVV3iKZJI2JUtziLQhAr
	O7eXYabyDd5p39v4R3LzS4ri2YpMw1r8Xl/oJlWYAb2Oiz+e7mjCZnEN0aoThvPfcPxICzJUPstp0
	qnjSvcGsQGiOohjoyBkFFuo0TOtpq7AWbAIXDGRYoBXyn+Jk1CWKgeLuHVhotjIJSltQRUQiSgaRB
	nznQeYKx2GLXeZ/YMJvt/k1GmXhDwU0xbd79u2vZLVmg5kC6V/0rZ8d3Mm5bCoc6krMnjXHoegAVO
	s9MNHyQA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7Wg-00000007wyK-0gTI;
	Mon, 14 Dec 2026 14:59:42 +0000
Received: from mail-vs1-f50.google.com ([209.85.217.50])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7Wc-00000007wwl-43G2
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 14:59:40 +0000
Received: by mail-vs1-f50.google.com with SMTP id ada2fe7eead31-7db17787a16so819367137.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 06:59:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260377; x=1797865177;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BYF7MzLo7lE1NkuGw1dV/SyQyOgolfu675LOxndg33s=;
        b=xfdxVOdq8ybecjPOFGq4cXaA/w6vr8aZeiefZdzLvlhJyBMw7N1z9logr6MkvbDhGh
         5xA71uPNHMDbEo2NndgTK/A5A+VjSCOCDqKHVu1efzHrW8GceKQgjWPrHeQgOP3koYwa
         rUbQ2+mOLnhp7RCK5FqxcXhGiZENQncJxBGxRuks/kxutkwj3U/zvDlOtOxe1vSzC962
         jbqWL8AnfPSRtAH0bkNwfbsGhMQR3NQhkV4oWLlEwK3bmWqS+iNFKfVrEhYW3QpOkuVD
         YrrVu/rVlq4tTFG87A1fthDy3jMCWYtY0T+qAYKsaBi1cqtOadydMaisPyRfTAJPCCCa
         Bq6g==
X-Forwarded-Encrypted: i=1; AL+hErGQcYI5Ze0GhMptDM+q0gVcpTqa77FSLAnIb08V7hlf4u18nb8loX1iLtuhkEVBaMiXyHEeqq+NscNf7DmH85VP@lists.infradead.org
X-Gm-Message-State: AB4q+uF8xijXrlMXNqio4Lcnrov97lVXN7vl2IAf0naIWZiJX8RixFGq
	uc5D+zVNJtbmXV1ZyGKHP1/VJL1dXBAePE3J1iF5Ko0b8bbfsmiSZgOX93NqNxrC
X-Gm-Gg: AZFdTZdarzM2IWrfPIB4nbrXa0rotlT0PhEFXM7TK2C1DXFX7629P/IkIBaxuHciw+I
	2d7jdl6BzfAY8Vv9PX9jOXsrsOzwzw13G/dCyHtPFNk2ZuAqSBvbuq18pov8RTjQQEVuenU8yVu
	fTVOn3jD3oZc3mgDdK8m3yYUiKP36kXT9ZikWjk0DIHLsYpBf7c7YeYzVkS8VHm/TfM7BkYvsWh
	MfyZHdiQyfQYSYtiXZ80vl7MAhHgcWaEDNFzxXj8gbzVpK3EzsuQtQLYYyrXoDLT/P+i5/dd/NW
	GGaKQ7uRyr4darwMihaNa4bvHmDZxlnQTrOVj7Zc17OJ+VzU9BABYL5ptoEQv9MIZAO5eTmTrDE
	wdNMyGM1gD6WaDDkYW+eLXJnl8U2g0KcbVnFpJq9FlTM/PEQDyJcWlX99sgEFg98vNmkCE5GJU4
	uC2sNp6sUB9jIkiMwzn1Lq3wfMMToRXLhd5J+MAUmHDxjNyCTTEcpH84Sin2S7gNJOMcItFhZQz
	DPscPNvULd0zLNx+XlCVyBq/wDUkHnMxswGXEp2TcPZRlAXd4xSAeCQLYwyBF9Rt3MumzbtajMQ
	tBacUumUy87RyYzr+y0HX7rX5cVfGYzjO58FUZKBOv+uYqpiKfDGbIqLNZxe8qmg3Uz2qZqEn+y
	eCz/YICHIFPKESw==
X-Received: by 2002:a05:6102:5cc2:b0:7a7:19aa:f0d8 with SMTP id ada2fe7eead31-7db8e197f28mr2882242137.37.1797260377263;
        Mon, 14 Dec 2026 06:59:37 -0800 (PST)
Received: from mail-vs1-f49.google.com (mail-vs1-f49.google.com. [209.85.217.49])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1479b3f25sm2099693241.6.2026.12.14.06.59.35
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 06:59:35 -0800 (PST)
Received: by mail-vs1-f49.google.com with SMTP id ada2fe7eead31-7cc91ddf447so925855137.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 06:59:35 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGbn9sFiaT9FuPhpPrWvGAgQYRWIgGp7AuDMjvWKHBvyfk9uSLAibG1bJfsUxzy2ffq5U64JeqOunpVKbg9pN10@lists.infradead.org
X-Received: by 2002:a05:6102:161f:b0:7db:13da:e31c with SMTP id
 ada2fe7eead31-7db8e184f4emr2582471137.35.1797260375599; Mon, 14 Dec 2026
 06:59:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260508123910.114273-1-ulf.hansson@linaro.org>
In-Reply-To: <20260508123910.114273-1-ulf.hansson@linaro.org>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Mon, 14 Dec 2026 15:59:23 +0100
X-Gmail-Original-Message-ID: <CAMuHMdU4mrUrsw2MhtpRspgroUD0+5QmYAwPBivWyz0pVXEN6Q@mail.gmail.com>
X-Gm-Features: Aa3M54qcHqbyMgKnC6PlCIu3GY1K6Es7q_VM3RKNx88Jyh-jpf4nzcK0BdZs5Fo
Message-ID: <CAMuHMdU4mrUrsw2MhtpRspgroUD0+5QmYAwPBivWyz0pVXEN6Q@mail.gmail.com>
Subject: Re: [PATCH v3 00/13] driver core / pmdomain: Add support for fined
 grained sync_state
To: Ulf Hansson <ulf.hansson@linaro.org>
Cc: Danilo Krummrich <dakr@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
	"Rafael J . Wysocki" <rafael@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	driver-core@lists.linux.dev, linux-pm@vger.kernel.org, 
	Sudeep Holla <sudeep.holla@kernel.org>, Cristian Marussi <cristian.marussi@arm.com>, 
	Kevin Hilman <khilman@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
	Marek Szyprowski <m.szyprowski@samsung.com>, Bjorn Andersson <andersson@kernel.org>, 
	Abel Vesa <abel.vesa@oss.qualcomm.com>, Peng Fan <peng.fan@oss.nxp.com>, 
	Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>, 
	Maulik Shah <maulik.shah@oss.qualcomm.com>, Konrad Dybcio <konradybcio@kernel.org>, 
	Thierry Reding <thierry.reding@gmail.com>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_065939_020377_C9D4CCC2 
X-CRM114-Status: GOOD (  27.22  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ulf,

On Fri, 8 May 2026 at 14:39, Ulf Hansson <ulf.hansson@linaro.org> wrote:
> Changes in v3:
>         - Dropped tested-by tags from Geert, due to changes in patch2.

FTR, I had this series in my local tree for the last half year, so
Tested-by: Geert Uytterhoeven <geert+renesas@glider.be>

Unforunuately I have to drop it, as it conflicts with
"[PATCH 1/2] driver core: Fix race between sync_list flush and driver cleanup"
https://lore.kernel.org/20261209132530.168320-2-ulf.hansson@oss.qualcomm.com

>         - Addressed the comments from Danilo and Geert, more information in the
>         changelog for each patch.
>
> Assuming this is accepted, the best merge strategy would be for Danilo to pick
> up the driver core patches (1 to 4) and host a branch that I can pull into my
> pmdomain tree so I can take the rest of the series. Danilo, please let me know
> what you prefer.
>
> Since the introduction [1] of the common sync_state support for pmdomains
> (genpd), we have encountered a lot of various interesting problems. In most
> cases the new behaviour of genpd triggered some weird platform specific bugs.
>
> That said, in LPC in Tokyo me and Saravana hosted a session to walk through the
> remaining limitations that we have found for genpd's sync state support. In
> particular, we discussed the problems we have for the so-called onecell power
> domain providers, where a single provider typically provides multiple
> independent power domains, all with their own set of consumers.
>
> Note that, onecell power domain providers are very common. It's being used by
> many SoCs/platforms/technologies. To name a few:
> SCMI, Qualcomm, NXP, Mediatek, Renesas, TI, etc.
>
> Anyway, in these cases, the generic sync_state mechanism with fw_devlink isn't
> fine grained enough, as we end up waiting for all consumers for all power
> domains before the ->sync_callback gets called for the supplier/provider. In
> other words, we may end up keeping unused power domains powered-on, for no good
> reasons.
>
> The series intends to fix this problem. Please have a look at the commit
> messages for more details and help review/test!
>
> Kind regards
> Ulf Hansson
>
> [1]
> https://lore.kernel.org/all/20250701114733.636510-1-ulf.hansson@linaro.org/

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds

