Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1648F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 05:36:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ayfhlrZq;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ireF/AU0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=H8XsuJAreBgJJjSXH4a+Le3WauoF0Z0kAip1HEKeAlc=; b=ayfhlrZquw+ljE
	PXH12OOpQGKH3YdxFvRjwZ4l44Z66xpqKLAv7SlaT0Ke+/h5ZwIao2qLZK5ZpztdAcZjQWX8AtMmA
	NtSJQ3uMwijg//nHGLqcnpDGJ/OmGYIms+sm6/wpUQCk/EuhHRXFA8yMyRd/7+JNl7iDJK/z/Xp3A
	deLP6N/nLkrp4il19RlWWZfICx6F0Batx1eKNCK2dV0wgbu9niHdhvhD8U0Dty8v7Nb+1Fj/5/XEm
	vVHXF+0X72a1/T0EQtYHpX3/t3nFg0Pcir1Qf1cb490+5ln10GBjdv7ajxX+D8ggdmXUzcpKcWqgB
	rWMhWLEZzIA44VXHHgcA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbWpF-0000000DuJy-2jk7;
	Thu, 10 Dec 2026 05:36:17 +0000
Received: from mail-pi2-x0b.google.com ([2607:f8b0:4864:3a::b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbWpB-0000000DuJS-3xYB
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 05:36:16 +0000
Received: by mail-pi2-x0b.google.com with SMTP id 41be03b00d2f7-ce1416c5995so71059a12.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 21:36:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796880972; x=1797485772; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H8XsuJAreBgJJjSXH4a+Le3WauoF0Z0kAip1HEKeAlc=;
        b=ireF/AU07U8LHHYpfryrqmMtqKkn4qKJxyUqEgeFH+GrQSHcPB3/g6Hxe2k9AHVV9N
         cgz7rdTPP8rBlpBxpQ3I20Z/JUFOExgWCS2x5WT44/oJNGwqAQlAYG0MNW0rTZPyWN4L
         Uyu6kuhP9zsXE/wM04RMb4ctPTPFa+cjHzLx8rgpV0zsjdxlQ3ZwGV2b50MZK89C2W0r
         u+AoHKlK8LjASu2E9/EOEwTN798gdxMHm5/UbZSnkkeytYuZ1Hv6qOl2O0nqm8FfW8KO
         +ecHqp3kVEWuffVv3txA/BA7C6IBwN7hZTiofYBj8MkBNdH84NGO/TBZqghZ8ocOQgXC
         CxQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796880972; x=1797485772;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H8XsuJAreBgJJjSXH4a+Le3WauoF0Z0kAip1HEKeAlc=;
        b=COrI8ciSMFCbJdZz/cugdw1AMg2uXA+oR+m55oK/oc/BcpsFac3sA+dIalZaI5NdPJ
         4vEqCpuGburtyFLXmkon/jCB3vV61eBJ8PEB0UlPVrXSaxN/i9sXR5ne8Ah0duIbb3uK
         eu1oZ+eeHsx1AxQSLuBwoEQ24OVHXJvQYIgHV8pSIt5cqY+5DrJg3UAF7IhGRdIqeTK5
         01K3Y347TyTAlD9S2JT8V9qSZOP16V7+ZiwfTM6Te0jmgNsDTFY6EkX1YwB1Z074eAzG
         4/UJOUOoY7GIvkj4Ju7lVxN3UYcBNkoxEBU3XPwgxM+XaWayTGJqICsA8WG5m2IPpw1R
         dMgg==
X-Forwarded-Encrypted: i=1; AL+hErF+BtPT4YIVwXKTixVSTXRdOWEJ2vIPQdckXoTX3YMB+VQBEWagZENAK1ZI8yU3Imkyog8ioNe1YDhYwiGgOjZQ@lists.infradead.org
X-Gm-Message-State: AB4q+uGzWfz5xSklJN58+XUPZZF6fFGHGW0hodiWenkOK7Dqodm5Hx9C
	xXuV3wilSAdtK7jnFYi9FKGNCASgS2Vgqz/GtuZ935k9Crfq+yITtGovEivG8h43Vg==
X-Gm-Gg: AZFdTZfjDuHlTEocg6lo5jH+tNME9+iQHlFh+eq6QetgjUuIWEWpwG/f/mynkg4RnLL
	r+qjJiCFE3/OwC+/5elAfP5Nrzmh+G3VKWRL6XILiQ7h53XKHLWadckIKVRhnnI5AesvZ+MDooS
	4yUfLW3miMkBq8Md54+QXl9B25Ha6ND28KsC4ZRrThogIeYXQUKP7Gtgd4040SEGU7M4ys3BR7Y
	dUfLNhYVGDJ2Nvs9XlGf52nsS9CnEKrjlYNbr+SFMFMGI0JetrFsIZgEZXk6F9VTFgS134/StWu
	XvOQ+3+l/o/WykFVD1ArpcAbnSkvJWDA0Cm2a+bDTc98PBjlmMuXrLdpqKo23KD4Cr4yiSjHO7I
	6KlNI9OzEcx/FBXGbeKiOT8d3zW99xPDwfBZE/9+8K+GiS0xbj8ne5z7m6dSkng83wmaTGruVOF
	0ds4Uj1CQyDbKH4JS0LcvGxIstIWkC9W6RLOEstvpRQZu+sJiKEVOHkAKkfq4zchjLVBDADA+KB
	Nqoe0so34puUfKAVAKh8oOJ8Stx1Gqrr/WKtOdF07l9DfattdQmtEak8SGCXmtaZRtdb2Gvc5Eh
	OAK6BXiMrLiit8FSjlhYMypgOxcMMmN0/QrTGQhcd36kKwrZaiz9NN6BPxfuyCVhSSIxhzutxTf
	7bTbI2mj8HRIXQD7vRMY=
X-Received: by 2002:a05:6a00:464f:b0:8e2:a5ee:b3bf with SMTP id d2e1a72fcca58-8e4fe91b5f2mr5418509b3a.16.1796880972380;
        Wed, 09 Dec 2026 21:36:12 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e653220303sm1089174b3a.17.2026.12.09.21.36.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:36:11 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: netdev-bot+sashiko@kernel.org
Cc: maxime.chevallier@bootlin.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	richardcochran@gmail.com,
	zxyan0222@gmail.com,
	muhammad.nazim.amirul.nazle.asmade@altera.com,
	rohan.g.thomas@altera.com,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next 1/3] net: stmmac: xgmac: read the timestamp status register at the XGMAC address
Date: Thu, 10 Dec 2026 12:36:06 +0700
Message-ID: <20261210053606.855102-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179687388781.3148.3101980543966460487@kernel.org>
References: <344e52398945182d0c75c2a34859e51fdbb2e9df.1796744156.git.jjc@jclark.com> <179687388781.3148.3101980543966460487@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_213614_178480_9579B314 
X-CRM114-Status: GOOD (  10.24  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> [Severity: Low]
> This describes a user-visible bug, but there is no Fixes: tag here or in
> the other two patches of the series.

I left out Fixes tags because this seemed a bit much for stable:
external timestamps have never come close to working on XGMAC since it
started advertising them in 2023, and the changes needed are
substantial. But after looking at the rules again, I think it is better
to add Fixes tags and keep the series out of stable with
Cc: stable+noautosel. I'll do that in v2.

> [Severity: Medium]
> Can dwxgmac2_timestamp_status() race with the other users of the auxiliary
> snapshot FIFO?

The race with smtg_crosststamp() is an existing bug in that function,
fixed separately by:

https://lore.kernel.org/netdev/20261209121054.695949-1-jjc@jclark.com/

The race with stmmac_enable() is a bug in how it switches channels,
which affects the GMAC4 handler in the same way. Fixing it means
changing stmmac_enable() for both, so I think it is better done as a
separate patch.

James

