Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B89A3606A334
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 14:12:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Yc/NG1Y7;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GmnOCmke
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:References:In-Reply-To:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LMmSETfXznVW4Sd/VKKO9q2nq8o2xTclFmfXq0pFYTs=; b=Yc/NG1Y7xLZM9p7Q6bdCljW+MM
	N2Rfuq6ycN/Xn2kXfB1C7XbKi7rGWhW4IwmQk2P/lB03SspJiK+ViqEChqz7h7W10btZ4lK9nvEQq
	wSmP3/3E35K2REhKNFLe3nhn+uYe0rNj3/d9rpVwtrbA+IJVhiIgKvZFV3WfetmGYlyDD+dqLhVsf
	hTjr0B4HXwIH/SbNyQpX1RV4J34bKtrQiE8t/OUL6CAXwvypEOCAtd3qIHfack8IQ0hSEDiZq19Sa
	oKuk8MBuCpJu0qQRx7OndMeqK1sF5X/lwAq6mYWYcfNQtXG6LeyIEpyY4R3zi1EiUDvqQKqnzgc98
	L56Rr2EQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6mc-00000007maE-2sZS;
	Mon, 14 Dec 2026 14:12:06 +0000
Received: from mail-yx1-xb134.google.com ([2607:f8b0:4864:20::b134])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6ma-00000007mYt-1gfr
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 14:12:06 +0000
Received: by mail-yx1-xb134.google.com with SMTP id 956f58d0204a3-67dc7eb1442so2909603d50.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 06:12:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797257523; cv=none;
        d=google.com; s=arc-20260327;
        b=dWQ8wdFw4h08EIQfOLUAkVY74dsSwvXi/KNmwAt7qATy0+lDghCO50wPcddmdI7L9D
         +KRj40tDxpHMzRxx+NsS2JN410gN+KaF8JrkW0q5bPLSPi0Osiv3+xfR6aGjAtmjMDd1
         DyzItu0l8Tl14BwVwaTGjZey56sEMcxXHEBPu41n1XyQkmhfTvccCCE95EO4foOwuj6m
         n6JN5M+NCnsEViQhbhIBLtmbQ9ZYxSmShniNvsLw3+Y7XtEn1SzZwOjnB2vVe0PuaLIS
         Bfh/883bK5KbhN/lVtqabqNBRIR2mNAU/hPhmL1hV4CMJynKeMFvhvYQYNDnvvZM+k5D
         5NIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=LMmSETfXznVW4Sd/VKKO9q2nq8o2xTclFmfXq0pFYTs=;
        fh=xl4R5rkog+pXxsU9kY52+g2KA4PC76q4PiFq8yKCRNc=;
        b=DKNmpJyfGT4hjgyt6lLa+C208fUxWED9ITVc1c/hQjojJvJQ3wC9X4KSp2xa1dzV07
         RCIEgLFwMrkxsUjovHiftEyv6sXv71XlOcLI+vd7RwxnUz3LZRZN2GzIE8rIclkH99Xs
         vE8ZMI2bU6Wm9R32JTF/ttHGFxtLtiKk4Ug1Us1L/bv9Iu6OqeONYj3PI/CqI93m6c66
         PLSgnGenpFQ0UTbPohqLCRU1eJzNM5MC6IOToZTfUKLJ8Mx1goxOzO9ld6tysVMFMSJ0
         4MGzBObqjB0GPEKkdmc6XN/MbH8HtiXJeoPljtglI/rh/dPs++1FpX1eyqq4HTCJleHU
         JCfA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797257523; x=1797862323; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LMmSETfXznVW4Sd/VKKO9q2nq8o2xTclFmfXq0pFYTs=;
        b=GmnOCmkenF0aMO1BjdpAwlEjwNiP0rYPQ/o61R9Hji9jB90u/UNMVPR++2/nWdVOr1
         gPyqHtMBjN5WWG1YMhoOAyaNNrL47/19jJegakEeriCTCWShExdfbYbPPJYqkzyF2M4o
         tEuxytXmqwTXGERVqo1bGvp+Q7WsT2i5LLAnP/C1Rq9QA3ZxWgWyvoOEy6aOePr0qKOA
         8PhyDrwjL/Fjcb16a7+FnDOe3DhR4QlfBKSegfm6t8n0dTCgmf0zEaPOrjJZILYbf9Eq
         diCU0W/7XCLpLkbSecSNg8LgH3JTf0rw06iCsoiYSMmUgweuZqFC0a7rBBbB4+59DmSr
         xPvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797257523; x=1797862323;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LMmSETfXznVW4Sd/VKKO9q2nq8o2xTclFmfXq0pFYTs=;
        b=kpca3n0JqrcHksvbR14A8dRjkeZcnF0T6kIQSsd4EefYFhbQh93FVe0niVIaMmjWdV
         PycQpqc/bx6eNiuvOywfTdvcrtNciOlbpXy2fDNMWB8JIhLpIWV6gOxuU4TcFce7P7ee
         rzeJdayUnDiE/hhqNNLdlloG/s1OgiVof7WMpOec7ybUidTrgppnSxyJnhSNQxvgcnTK
         xCupoVFuoPeMk1i9Ah6cGFVAql5EhlJam7XaHOyS9uacDzONWdf0Sa3rTlk9qjsfkBps
         h9cGH8WSNuNLSsEKnTouKPVLqIum0gx2YjPOtNjznQiBkei4HGquVH8SsxDyIKce4oF2
         BhKg==
X-Forwarded-Encrypted: i=1; AL+hErFtsFMPgOxS8lRySL9aokIG/6/kJk6Ez96VDASbdCgOK+Fbbok7yhlf/WArjeTteNrHVwU7jlU35bKCUH14oXlg@lists.infradead.org
X-Gm-Message-State: AB4q+uHwljK9ETl2KJpLspf87/Kh2vV00zaaa7PW/CftGVBsBaJE/zx+
	oWozeIWOnEEqNzx2B3DHJRmxlBq+7cFX8qULfHctAxoPqch3CgN+HTW4WlfdQAYDIc08/1c7Azt
	aIhy1P6Xgwy0pFHdivz8jcLWRqCd5ndQ=
X-Gm-Gg: AZFdTZfxVUQV3IlwtaNCCo8IiHKRy3keD1OHc2tGn34OM13Rt/BdxItavi3i3KR3uAz
	HpfQmpZtz19QBsEPFLvUeQOJrk5XddWS3kkV6D+tNnPe7q2UnpxQbXRUyQTwuH71UG2lfvfp/Y0
	Z1wFhaEZoaEHJqWbWbhzjv5KrpJ09abhOXEaxNd5wcvLr5bhXBj80o5Vkg0wQA4YczZd5BTjWnC
	KG50iZphzwbDC3KQaNReOac+L3hf7Sn6GfbA0zzI1P6wkMhtPwH/6Tt9CgLUP3nhPYHNye45GII
	yfMBDxFbT1fby/gckCKuhLAnDSMun3DM1ksVePPxTGY4zLTVN1xKWo7greteynbyRmy/uDlJvW0
	yfdViOjg0eCmb4UXCO+v1fIegpgtA02Jifk8mUHja2MJh+mJPCixvHM/3IeOw5PkZOclLlvR8gt
	PnvTZEIQ8gyfmrdFsAed3YLp2sapH9YZ92lc3gacy/2YpUHkzaEmINOcVvRRJhTTN9E38Z8f0e3
	/5Pyx09/5mOSMDCz9aBEgWhlsqKyWoEEc2pQ48uAg==
X-Received: by 2002:a05:690e:138d:b0:67e:64ae:90be with SMTP id
 956f58d0204a3-680644df6f1mr3546831d50.66.1797257522894; Mon, 14 Dec 2026
 06:12:02 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 09:12:01 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 09:09:21 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 14 Dec 2026 08:09:07 -0600
In-Reply-To: <af1e2928-07e2-4963-a326-8254076cd265@lunn.ch>
References: <20261213-mt7620-dsa-rfc-draft-20261208-v5-0-04f79bebed10@gmail.com>
 <20261213-mt7620-dsa-rfc-draft-20261208-v5-1-04f79bebed10@gmail.com> <af1e2928-07e2-4963-a326-8254076cd265@lunn.ch>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Mon, 14 Dec 2026 09:12:01 -0500
X-Gm-Features: Aa3M54okZH2H9HcFdsg_mFzDzxA616kA00NWqi-Ml_LbzfHptDRFIIvMu6h-c6s
Message-ID: <CAKb52UR1XUjj8W00o4tF8RvX=nkYpdCTL=NvT7KjHe=2CzZ9dg@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v5 1/8] net: phy: add a driver for the MT7620
 embedded PHYs
To: Andrew Lunn <andrew@lunn.ch>
Cc: Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Daniel Golle <daniel@makrotopia.org>, Qingfang Deng <dqfext@gmail.com>, 
	SkyLake Huang <SkyLake.Huang@mediatek.com>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Vladimir Oltean <olteanv@gmail.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	"Chester A. Unal" <chester.a.unal@arinc9.com>, Felix Fietkau <nbd@nbd.name>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	=?UTF-8?B?QXLEsW7DpyDDnE5BTA==?= <arinc.unal@arinc9.com>, 
	Landen Chao <Landen.Chao@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, linux-kernel@vger.kernel.org, 
	netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_061204_440570_65C73385 
X-CRM114-Status: GOOD (  10.01  )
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

Hi Andrew,

> This did not apply cleanly to net-next. As a result, none of the CI
> checks have been run.

I reproduced this on net-next 5522001ea087. Patches 1 and 2 apply,
but 3/8 needs the MT7620 frame engine support from the Ethernet RFC.
I'll submit the PHY driver separately against net-next so it can go
through CI on its own.

> Is this because of an LLM review?

Yes. I added the retry logic in v5 after Sashiko's review of v4.
I only reproduced the MDIO failure with fault injection. I haven't
seen it on hardware.

> Generally, there is a call to phy_package_init_once() here, in order
> to initialise share registers.

I'll drop the private init_done flag and use phy_package_init_once()
in probe after devm_phy_package_join(). I'll keep the per-port
settings in config_init().

Thanks,
Gleb

