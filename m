Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A155A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 22:06:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tdRTZ4Hu;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BouOcRLM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Jdp0eGr5pcDB1huuFC/W7kANkgtdp6vT7tjI9dUl4Hs=; b=tdRTZ4Hu0XAxXyUXmLavMUGZ2z
	X7xubTmCEAlZC/qPv5CVQVAuw47B2OKjy4etjC1BbPR76aFZ1B0lA/Hh1XLWrBnxYV77SrMcNUehR
	7aGRhDhQ9fttf8FJ9covw2GADgs1K5JyCa3NdIFxxoVv4LtzO5IYrbpivyCcpBNOSmZCdNCRZyLMO
	PuX86eE0umPOArsbnBvRoeKiDsvyZDRzjBw6MRYds6pCQ56f5RvpP0nlYz9n6tLzhCuSHZOHgVmKy
	eUnpUDkq62zz7xomP3PHqD9piJarNO4IZslAB1NZTnK1sDDy5mZwMiw7BaZrwOT3YStsBuk0g64qd
	tjJur7yQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc8kY-000000023yI-2Z10;
	Fri, 11 Dec 2026 22:05:58 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc8kW-000000023xy-0E66
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 22:05:57 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-48e09aa5264so755330f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 14:05:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797026754; x=1797631554; darn=lists.infradead.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Jdp0eGr5pcDB1huuFC/W7kANkgtdp6vT7tjI9dUl4Hs=;
        b=BouOcRLMOL6iDsNChu4/Oog3YFi1xOISusVjKCQZy7r5pOlzCI9SV57JxsKnuQfjWV
         dR1VJngBFLXPdFHuQg+bEnb2dWNqkkfF3ypW/wwDADPjIrvW4cLbl7oxInak2sV7Bd6Q
         5ZLY8y6H/nZkHkFNWzl2UaUc4yQ9/zCQLcQlDLb0c9StPp1gw16Qee7cc8t29AibJjE9
         p4uZc8NrXIL/v20s/95hiXy0/ZNHmgECclJMFoVuq8KKkiYeYxYbJ16jVZfJo/C//8Gf
         TyIpggNhvn1XLPAd9TjeieAWGcQG8FR6l8i03IGYhDhGZoe0aklRj6tOctJRCJ+bmQ5B
         tWcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797026754; x=1797631554;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jdp0eGr5pcDB1huuFC/W7kANkgtdp6vT7tjI9dUl4Hs=;
        b=MBTnczBNPjru8ox/dTgj9+jDmiyjAptc8bpTQXYm7xIGgiOcznqvgl3K+CwA/R2Dei
         pZlyw3TfsIYF8cIjsFZ5iexCQjjDMd3p6NJ4oxRG3wF7E8H3+r359NZAOAHJ6m3VPKS9
         NH++is38x5KuD6jKZ5TB0z2DmU6byXpeSxwGWLwP09EBXuwZkdLhBkZRSZc9dvjMYhO8
         lp6VeAUDP9o4ue+Q5h8nV90ipDRlD5nJzoINGW5jd7rZktjh0J7wcXiVNG3tGuAS5BpQ
         AZPL3FOgTVJNvkxW0d0aCGILmIkbAj/yX8F3h0oIWOFQWNj2wmfHUGiwpI9eqFMpp6uT
         YCsw==
X-Forwarded-Encrypted: i=1; AL+hErFV1/R1ChWkqPg3Q8dRaziF+M8BCiuNaOXK7DhWvcv17uuFPQDXshIVSOOIxS35/yeH6bnBUfdPJGJ94UsVwZOR@lists.infradead.org
X-Gm-Message-State: AB4q+uEWQGVvzWL9WTg8kRLTmMr4qETwc8KRWXQGDASKivklb6F0vR4a
	8J0iNMdjvkH+gcf/p/Wq5rK7P1U6GqXhHvLZiA7G0j4C0DTb/yVJOhPc
X-Gm-Gg: AZFdTZeueIJqsd8PvVy85r7zu2pJ4X3x3Ou+eYnDBcpxo8kjIJMzjoYScAQyKQvbgc1
	0dKSx8/kA7VMr7lJwQo9DnE54CeY17wBRaDhzn//2pfs/Nkc2DB8Skk4M+s5JBSprFNtofyV7nH
	IQfDPadfwbMyzjPuhNm9zMBWM5Ez2F4niKuPiVKmHP83f0/aDY/W8L4EfRjee5GeorSTwHADK0F
	IHc/glzdXkZG/DRtXodtjR7kmPelhK3Gr30Rdf6/6lXhMqXWizJBjxhf0xS0MCWElNqG7NabOck
	lTa8o2ou242aCJh0aZS+NFnVNRW8oW/8lLfLQO1Vu3GgkIYvLWMB2VVm3Ve0zHjs7X2aXMtfTJh
	Kq232cF9q36dEmRNXOvP7HT3yRqiNjUJJ/dqQKaXmSlmCstRYLXkwlssqkZe/pTYVMWR2P+5T8t
	stQrSd7d5NdvSHfYFlAhx2JEqIGhiwElyH4mHpv7mJ+hA+WESTs4qlqdMdpn/H3hLMV3h1KHQyE
	7/PIWoUj2v5vL42KUJgGR1eiqnGqlf2rAWj36L9Ki6OjL60jgQAv5yTLlQ/jz9zGsgGrprEJp8Z
	AT1fNx0m3nQbgSksSZ/QomwqglMdA1vGfKq2Un/+ntBK1jRNPJVxnOGCkdchnd50LvbO5TPAgoB
	uweYicsxyHWPZ7C8p
X-Received: by 2002:a05:6000:4412:b0:4aa:5396:a7bc with SMTP id ffacd0b85a97d-4e33db0e440mr5413704f8f.40.1797026753806;
        Fri, 11 Dec 2026 14:05:53 -0800 (PST)
Received: from ?IPv6:2001:8a0:c4c6:f00:19ef:241b:a094:3f5e? ([2001:8a0:c4c6:f00:19ef:241b:a094:3f5e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e4707d41cfsm1978977f8f.32.2026.12.11.14.05.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:05:53 -0800 (PST)
Message-ID: <ac8f895eeeda8ec28cdee4b838d626cb4956ef9a.camel@gmail.com>
Subject: Re: [PATCH v2 0/2] pmdomain: imx: fix suspend/resume order of the
 blk-ctrl virtual devices
From: Vitor Soares <ivitro@gmail.com>
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Frank Li <Frank.Li@nxp.com>, Sascha Hauer
	 <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>,
  Fabio Estevam <festevam@gmail.com>, Vitor Soares
 <vitor.soares@toradex.com>, linux-pm@vger.kernel.org, 	imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, 	linux-kernel@vger.kernel.org, Lucas
 Stach <l.stach@pengutronix.de>, Advait Dhamorikar
 <advaitd@mechasystems.com>, Marek Vasut <marex@nabladev.com>, Peng Fan
 <peng.fan@nxp.com>,  Adam Ford <aford173@gmail.com>
Date: Fri, 11 Dec 2026 22:05:50 +0000
In-Reply-To: <CAPx+jO8trn3vjCUfkWnzFo5vA8m011YQMrBd8WpcAUX6-VM4fQ@mail.gmail.com>
References: <20261126164058.2373605-4-ivitro@gmail.com>
	 <CAPx+jO8trn3vjCUfkWnzFo5vA8m011YQMrBd8WpcAUX6-VM4fQ@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_140556_111699_D59BFDE8 
X-CRM114-Status: GOOD (  18.51  )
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

Hi Ulf,

On Thu, 2026-12-10 at 19:00 +0100, Ulf Hansson wrote:
> Right, but rather than using runtime PM to control the parents, can't
> we use the genpd power on/off notifiers to control the sequence of the
> reset/clocks? I did have a look at the code a while back and to me it
> looked doable, but I may be wrong.
>=20
> More importantly, the problem with using runtime PM for these kinds of
> cases,  is that I think it just works because of luck. For example,
> what happens if user space writes a value to the runtime PM's sysfs
> control node for the device? I believe that could break the required
> sequence, right?

I have no answer yet to these two points; I need to look at them in
detail first.

>=20
>=20
> The above said, I still think the series makes sense, at least as an
> intermediate step.
>=20
> Due to conflicts with queued changes for
> drivers/pmdomain/imx/imx8m-blk-ctrl.c, I only applied patch2 for
> fixes.
>=20
> Please rebase patch1 on my next branch and send a new version.

Thanks for picking up patch 2. v3 of patch 1, rebased on next:
https://lore.kernel.org/all/20261211215751.510915-2-ivitro@gmail.com/

Best regards,
Vitor

