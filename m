Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9631606A336
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 10:30:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=g3jZyoQD;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gAI7EtEj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5eGeK0pscdOJAJZg5b6LqdSwwJcMOdTJR76PAkXsdUk=; b=g3jZyoQDQttLz4WFr0s2lxIk75
	Utif/gfOl3yRY22E49cIxr8ApCgbeH4TAqL5QRwMvOVnY29qSQfKSGftjZf39WXb78wLBjxn4W6mH
	v3JyRscgVm1MTnM2uaJdLfDm40BJb++oPkY4VHzz24MumEQdMYXyy+SZA0Yb9u0AlsbudWZjP7L/Z
	S+RQO5nmyLmFpgQIALHjJIbIgH19cdo7clZ+88SkzMf0pXFOTAjd4nCYcYpu3nBHjC7S6f6NPrLgd
	qhD0TLRqGGKQa4pSWYCHmPIuxzsG1A7a9Cykvx6HmbegoyMfSpWRW8fji4wrLbPTTRQCBK7KF+H1T
	gADu/sGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xasSY-00000008lP3-2X0u;
	Tue, 08 Dec 2026 10:30:10 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xasSW-00000008lO4-1UyR
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 10:30:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BF1DD44DAD
	for <linux-arm-kernel@lists.infradead.org>; Tue,  8 Dec 2026 10:30:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5F361F00A07
	for <linux-arm-kernel@lists.infradead.org>; Tue,  8 Dec 2026 10:30:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796725807;
	bh=5eGeK0pscdOJAJZg5b6LqdSwwJcMOdTJR76PAkXsdUk=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=gAI7EtEj/JkUfwJXi827IPloBA9ILCKXYImfR8TybauzzucC7MW5SnR8bORYihsyt
	 z3hPETkvj3kEMhNGOdfCaAkeJuCidxKEmiybBDsptL1Eh/yLfJiiRjWg71DVZlRnU7
	 AyXKDGms7Ecl21+CJOY9iOQ2vrnU8Z83/gMjymxFnksSAhmzCHYLnXanStXeuDFNXw
	 e8vvYIRSlb+DbVjKS6NqnE8vcIHsUippyx4WBj/qprPryMX3lnhiY9w6+zC6nAOjqe
	 PoGKvDl/r8jI+KJ8X/IVdYDAqMzWbS63amjcts/s2Vi5HNQ+KL9poh8DN2WwIz7SFl
	 Z3tNw/5PgRwOw==
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3ae5ab4fcdcso36258021fa.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 02:30:07 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH2C6SODCVpifxMQUUi66AFaZRo2wIY24vdrz/UI++egG0101Zfs68NfGPozBVB5KiU91r+ZKSdv98xP/Xl1vVl@lists.infradead.org
X-Gm-Message-State: AB4q+uGPaMK5fGHOf7hRvI3Okh8djKgFMVPGwMZsK8i0D1hmz83nQ2Ai
	LmuBxt9g9EaEMnMnLM17CrLUfKSBnI3QK/cSrpPWvwSwv2MDgIzHkeSdf5xNY89juEqO8B9+oK8
	nkWKr9+LSWfZdAKH6kCoxqKupMrmX6ec=
X-Received: by 2002:a2e:bea8:0:b0:3b0:1749:a499 with SMTP id
 38308e7fff4ca-3b0367da4b3mr6610511fa.11.1796725805944; Tue, 08 Dec 2026
 02:30:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207-submit-stmmac-rx-checksum-capability-v1-v6-1-92458d03b9c9@gmail.com>
In-Reply-To: <20261207-submit-stmmac-rx-checksum-capability-v1-v6-1-92458d03b9c9@gmail.com>
From: Chen-Yu Tsai <wens@kernel.org>
Date: Tue, 8 Dec 2026 19:30:00 +0900
X-Gmail-Original-Message-ID: <CAGb2v65LCHjEvjw1DUmhzf7kR+YgcG1T=bNtqxtAvDFf=1N-OA@mail.gmail.com>
X-Gm-Features: Aa3M54osHJwoHFEnN6tcYs06ieSzX59coxbhS5pZi0IcHCB5ZlaRtbs08UtGJT4
Message-ID: <CAGb2v65LCHjEvjw1DUmhzf7kR+YgcG1T=bNtqxtAvDFf=1N-OA@mail.gmail.com>
Subject: Re: [PATCH net v6] net: stmmac: preserve RX checksum capability when
 offload is disabled
To: James Hilliard <james.hilliard1@gmail.com>
Cc: netdev@vger.kernel.org, Maxime Chevallier <maxime.chevallier@bootlin.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Giuseppe CAVALLARO <peppe.cavallaro@st.com>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: wens@kernel.org
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 8, 2026 at 4:35=E2=80=AFAM James Hilliard <james.hilliard1@gmai=
l.com> wrote:
>
> The GMAC, GMAC4 and XGMAC rx_ipc callbacks return whether checksum offloa=
d
> is enabled after programming the requested state. A zero return is
> therefore expected when hw->rx_csum is zero.
>
> stmmac_hw_setup() treats every zero return as a lack of hardware support
> and clears plat->rx_coe. Disabling RX checksum offload with ethtool and
> then reopening the interface loses the saved capability. Subsequent
> attempts to enable offload are rejected by stmmac_fix_features(), which
> uses plat->rx_coe to filter NETIF_F_RXCSUM.
>
> Only clear the capability if offload was requested but could not be
> enabled. Keep calling rx_ipc when offload is disabled so that the hardwar=
e
> is still programmed with the requested state.
>
> Found while investigating RX checksum offload behavior on H616. Maxime
> Chevallier reproduced the capability loss on AgileX5, CycloneV and
> STM32MP1 and verified that this change fixes it.
>
> Fixes: d2afb5bdffde3 ("stmmac: fix the rx csum feature")
> Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> Tested-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

Reviewed-by: Chen-Yu Tsai <wens@kernel.org>
Tested-by: Chen-Yu Tsai <wens@kernel.org> # RK3328 and RK3399

Test was done by a coding agent, disabling rx-checksumming via ethtool,
changing MTU (1500 -> 2000 -> 1500), and verifying rx-checksumming can
be re-enabled afterward.

