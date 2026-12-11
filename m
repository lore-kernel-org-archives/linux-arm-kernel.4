Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E49A4606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 00:21:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Y+065pCQ;
	dkim=pass (2048-bit key) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=eBtl5rmg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MQq7P0Jzkcm8nxwrmyeStGo/184uefedAAnSlXPVymo=; b=Y+065pCQ94VstR
	hfMwqZq7VPJmczb/OY78NtsNyr6r7dZCHmpv8L/Ef8lxMQNbnzD5fMH97O0Sga1qkmjaZXTNuu/Ob
	WCHW5OTYnX2MOzRJY6WbSWmZ9qbvqS9GKGm53b5/MB2ukCEJoZweLf57KsnyXv3oM4h9kejjs+nrW
	XUAHi1likcx2NXLYo/0rpNBuF2pg+vG03he63ly7Pm19rvK/G7NgweVKgxRrMfyyakZgfwQVNY5YI
	b6lObER1HWZtnchAevZvcC7d5II3n8DhbJbaMdxfDAJFK+RkNa86BjN22aKXC5Gb82y0eX7tSYfOg
	XBmS5ZbhRee8wVP+h1SQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xboOI-0000000Guyz-48x5;
	Fri, 11 Dec 2026 00:21:39 +0000
Received: from mail-pf1-x431.google.com ([2607:f8b0:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xboOG-0000000GuyT-2ofy
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 00:21:38 +0000
Received: by mail-pf1-x431.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so121817b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 16:21:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington-com.20260707.gappssmtp.com; s=20260707; t=1796948495; x=1797553295; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MQq7P0Jzkcm8nxwrmyeStGo/184uefedAAnSlXPVymo=;
        b=eBtl5rmgeDfru54k6Ac4nWFZwcU7B1fwmDHQNaQjZFKBHktUxlm27+ReHVm5Du4PPz
         +tHBcd/fniv21wNoYXDGoDWHMx1bc4hoCIjLkebvTaLZNhvV4Rrcc+mjVcElwzcWVjdE
         5YLBMYOxz0dgRGFSztBeE0TaXP9ywTDwFLZzoFjzuWbzMSwXxPKh9DcOowqNCIL2ASKl
         jubuOKaR7qs451prnAL3SPi0cd3S1DWHPpZGtsazyfZ4ErvvpC7veeG7z2mmhpa1suWI
         sA2adCA9vddoLWBTrkWOImgTsErERwKhllEfylkqr2dvGTM4kYAw+BdB1YtI0b56oocR
         9ZQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796948495; x=1797553295;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MQq7P0Jzkcm8nxwrmyeStGo/184uefedAAnSlXPVymo=;
        b=z7QeEMd8cMXKwcAU32GI4qqhen4TT+YA+E0rSlBpvtoguZKRoVyi4s8me0i6yUImsT
         tsPLFrRaFOnD2gN90mh+FZpQgLbEoT+zSqll4ELMPBWqe7oLj7u+NTPQg0LjWj57oYNA
         /WZKybJf+bwNv7t4c57ubcTvkQtkZg5PrYzTR2xY9uPG/EH0NUpXSewuGNE4f/mCM3Dn
         jHxEFuyhaOQZzHZWLfexqVXaw+ldEdP+MklTA9fni8p/HyjddKibFIs13/UjTSgmSUN8
         lknDOU4ZWcFK5Kw08/APiJoEX2ew7BnUxW1rjqD4juaoaMPmfFk1GNX8MYL95y7o+aGz
         F9PA==
X-Forwarded-Encrypted: i=1; AL+hErEdbZgbFm9LX+g5263HdzzVnGggk+qIHryzqeYk+ozjwjOIBa6e1IdzwOs7HMhryWPqwEvYcrtcrWZEgjlgYBb1@lists.infradead.org
X-Gm-Message-State: AB4q+uFHQ3k8z95t4GKGLiCIia6FwfMTpahGrXNcubu/6QwKOO/IwoVO
	XwHZLiGmYzHsPasPLJxpaG1xkflCIpDrgxghCgEkJ0qgbNWInXIFLMMNTVJ2U0QamGQ=
X-Gm-Gg: AZFdTZd8hrOtds01rGlaDT42lkR+aLjZa7FtDOTLZKiHNAXzHaWsmIG+Iuea9RWN6S6
	j1c6HExqcODiKjelouHJX3jr/ZCN0SwPIC69jY/NqQYugsrBSKrNgbUd9d7TTHGKetCKW5HD016
	1+W+2qMc7w8vZkrJ8mEZa69H8iSJlCgJ24DQFt4oPj2ffLRDVH5Bo2twipHqiKB9S4dgrYh69X4
	Ip7AYr1VpoMUJP0jUwXse8k+Nkc3a8RBDkIhAspl4yYtUZ13BvIa68BXB2fMz6ZPcR4Sk8NzLrG
	+vgEpWd0NXUUmbFLqHmDtsxm7RhEGERVJM2SIL96dBIAo5NQwK3zoMfOZz6ZnJae2BJWql1iuSb
	3FWtueUIwu/mm8fieb5B6mUdNMm6iqxf6ELp+gghuSkJnwfK4xI0LDJKTsXgAvHG1FdBDhPmHDZ
	A+UmgnW5l5DKOXIHN7Ltb69D2Y7nvJKrCQZrfpUAmIZyYsC9vmIux6TvXRZ7WyYp4L3PVekTC7k
	ZHUpk06TnFrJdzO1unnItKsMYoNPzrSOWh77HImHKBstLqoW5mTPFpFAamY71FBzu9Uujf6ez7T
	jeAPPu0wpemfQQ+m3boQxCqcqTpmJKts5q2YwDyLQH/Pdd8IWFTxq4nWd29cCJ2GysL1xHTuqYO
	KyhaVcCXi+jQKYw==
X-Received: by 2002:a05:6a00:b44:b0:8e0:467b:9b2a with SMTP id d2e1a72fcca58-8e7c77cdfc6mr1142008b3a.25.1796948494875;
        Thu, 10 Dec 2026 16:21:34 -0800 (PST)
Received: from wak.c.googlers.com.com (246.21.127.34.bc.googleusercontent.com. [34.127.21.246])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f1f781bbsm365007b3a.29.2026.12.10.16.21.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 16:21:34 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Corey Minyard <corey@minyard.net>
Cc: Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	openipmi-developer@lists.sourceforge.net,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	openbmc@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 4/5] ipmi: kcs_bmc_npcm7xx: Quiesce hardware fully on probe and remove
Date: Fri, 11 Dec 2026 00:21:32 +0000
Message-ID: <20261211002132.153845-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <axlP2-sQbThun6WQ@mail.minyard.net>
References: <axlP2-sQbThun6WQ@mail.minyard.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_162136_772719_6375BF7C 
X-CRM114-Status: UNSURE (   7.42  )
X-CRM114-Notice: Please train this message.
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

On Wed, Dec 09, 2026 at 06:55:55AM -0600, Corey Minyard wrote:
> > +		npcm7xx_kcs_hw_quiesce(priv);
> > +		devm_free_irq(&pdev->dev, priv->irq, kcs_bmc);
>
> devm allocated resources are automatically freed if probe fails or on
> remove.  So this isn't strictly necessary.

Right, I'll drop this in v2.

