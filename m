Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0019606A339
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 12:21:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I66mP/tU;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=L3H+7a8i;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PHnAMS+Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IC3aoKpe51BbvEaCUYp/D20kCwc1lJ3xieyBDVGeFoM=; b=I66mP/tUSr28vq
	sA1/NNf3SXbZhAFK9dG8SYi2l4aHO8JgTF+ijcQX88d936WxAgsaicuMYBdQvL9uYbREHkdDqLCAe
	T0mAXfwE5FOo4xLuRQ2psZdXvsIinomgeHmDplF45J2rwxMifU3uaEMssI/Gm4oMI2KlaMiU4g/gK
	Ccw1+pg3BP8g0uD3meRbwsxfj+/Fmk3xBDSJ8EE0zbhI2juCZdo7gM/cs/GNnhdPtk0aMnz9IOJj7
	Fid25j4XFCAwQrcdYxRYxbHidx/hQ0hk8t0nUWEKBH0TUTyu16f27dTV4qQTrYAGejYvY7eqV1YA5
	3Y9DrGGONFRwVglZnJMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGfI-0000000ByqS-3diL;
	Wed, 09 Dec 2026 12:20:56 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGfH-0000000Byo7-0sWA
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 09 Dec 2026 12:20:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=IC3aoKpe51BbvEaCUYp/D20kCwc1lJ3xieyBDVGeFoM=; b=L3H+7a8iS6JUpLzSGFuaQP3XX0
	LNFR3WJTMBWo2B8j4IVGBbslNUq7g/TM8SK/zoTl+UOR8xr7Z+wqKPd9BC7laWFanWSQEgqDLYfg5
	BWvOrM11DZc30I8h6rAShgsZlXyKgXw92d1QPL+fUBGUM5IZDxcdmxPqINgj694YdWEjcIwINI5Zv
	RBpzcXyuZTerUQtBVAjxndXJ7uX2BbiT1E1ZxSZRbGUiFrsp/STTQ1JUfu+iIXeWKfD+hVihD5gup
	So4SKO9ba54/mf7n4zbOtQMaaSNk7Ng0nwRcbwSgpBgFUufut06bBeNjNpMB0MUirDutcvOSQ3EhP
	hpMQqviQ==;
Received: from mail-pj2-x05.google.com ([2607:f8b0:4864:39::5])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGfA-00000006XJu-0ICy
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 12:20:53 +0000
Received: by mail-pj2-x05.google.com with SMTP id d9443c01a7336-2f066a193bbso7142045ad.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 04:20:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796818844; x=1797423644; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IC3aoKpe51BbvEaCUYp/D20kCwc1lJ3xieyBDVGeFoM=;
        b=PHnAMS+Z7JlBs1Szl0h1z9YfTMf6LPsPrGmUMTISShRPp5gKDmMolxM0ZfaWCaKr+0
         V0A0+tKEfTTnDnoMK33dF6bqxRxhlFBaUzpLrOOocPO4H9MCyWk76zPGJz+GB+N/yGqo
         oOvsB++C0TkjPSiFznBsZeZwqPvBseKonY5pyIZqzT6Ez18MXvpRhb4VVddEQlIB9TlP
         JimWdUmAZOo1j8ct7kb9W2H0+Rph8i7NXcdzK/G5LaBHR4pwErCWDIkVyK8RaYhZlqb5
         xFGfe6N4N5XxUUCPJnBy4S6fMfz7KOW0KkolzL4ISQx7Rh7LObwh/raUhn8wqh3wmBNN
         pJpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818844; x=1797423644;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IC3aoKpe51BbvEaCUYp/D20kCwc1lJ3xieyBDVGeFoM=;
        b=hqnDA8iNx5R2ohkTqvHRTDYzdBDcBO4vNaiS+WRm8AK2HbspFduN7MvgqMvVvY5sGY
         keJb3Og8JIZhm7qumN0Y2YguO18h5OazqbHVX1AXTagFs2LWyij8MxHtyH/CDYtFo9Pe
         VmuO62GRo4g2e+VFv1Elfu9gRw+po7kl/joTg+fOE5MH6Vhi2SWk5Z6t7OlSSZFqHy14
         2UXUSblOM4LpmMqyeGewnTpicuA81UkjQOTC3RR3V0oKyRAgWMeO6lO4ioY44T2u1RYU
         w0i+umwxM1ph/7wF6nf0JtvJfA56+c7wwN0iILpsL1l2z2HxCZ2JjNn6BoBV74hhTU69
         iJfQ==
X-Forwarded-Encrypted: i=1; AL+hErEdTbGXAuTZbd9jc/ePtrJ7PPoFAGdz59claN3FQG5vSTi3RhIYyLeZCGAc8ohMzV51mzKtFN3ZKYsAS+NfVcf4@lists.infradead.org
X-Gm-Message-State: AB4q+uGbHyz/SvDJyfJ0TnxAxRvbZ8q/GOFvh7dIGR5bT8VtKMc46GW/
	q7h3Gp/RNgnZDO5rC9yjelGI1fpLdAoxHeaTeVrRPRkC2C4AgLA+Nn2JdVsDmK0c7g==
X-Gm-Gg: AZFdTZeQaElXyYXBkAT0uE+nnBeSW55i027wl49fAiaQQL5glZ0bPZD6aOtZShB9W3r
	Sl0ee3naQzB9+GiFeX4BwTTX58MVG07z4YNjcvfPdBJrGC7l2/bbUJ96+gHrBZsNwqM27SFZbPF
	FCHFcjN9Oifl+QHp8Il5SHGRBcNolIw5MnbaFQkVTJhvNY5WwhnMTPBckA1pqlroBr8mEXEr64v
	PJ4PZ5P2wMLoXbQUgDe96OmDXj/KN78MtddtAaNdsI3jUAEyQf1FFpPxIY8/G/ZPs8rvG2WnGE9
	RrKVyiSWA0zr2/8bt/K3ZAgUWPL/gcOrmbZLAf8GXUA5HCxpst8yeFlYM2/2T9KVlvgDN7puyVd
	+mNjU7jpL7YwvdX6unEyvShXyNe3CD6lMbQ4E8rkvKDc80JgSxiN5wcu7pUkS6Ywg1cymS0ADkS
	sMiPtf5OZUCDNQbobNnUb7AJeyoGXZJdhkJnGbe6kcpy9IUAMOqarqYdeVQCDBzc+C0MnEhqLAv
	/N8oYvtHARXMD+y1mAbuTbjIvDvZNFGhCeWcmYlMhyTm6k3DIOooDepgkLscGGgWCw0WsTpjfxv
	9lSwq69jwpR9GACZ6/liUaGq07UdeK+iAyfxshCkIctV/C/Q5HihET80gliRrMOk+DoM1lg/0rV
	rYPQ2l9/SoOHCqJaDC+Y=
X-Received: by 2002:a17:902:ce10:b0:2f0:41c7:9a3c with SMTP id d9443c01a7336-2f42c34a734mr28670345ad.8.1796818844149;
        Wed, 09 Dec 2026 04:20:44 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f3b31sm15273035ad.60.2026.12.09.04.20.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:20:43 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: netdev-bot+sinfo@kernel.org
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Zxyan Zhu <zxyan0222@gmail.com>,
	Rohan G Thomas <rohan.g.thomas@altera.com>,
	Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next] net: stmmac: dwmac-socfpga: complete cross-timestamp on ATSNS
Date: Wed,  9 Dec 2026 19:20:36 +0700
Message-ID: <20261209122036.697431-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179681840417.3307.17961277355622656919@kernel.org>
References: <20261209121054.695949-1-jjc@jclark.com> <179681840417.3307.17961277355622656919@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_122048_188716_B78E25F8 
X-CRM114-Status: UNSURE (   5.81  )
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

> - How the issue was discovered, e.g. hit in production, hit during
>   development, syzbot report, manual code inspection, LLM or static
>   analysis tool scan.

Zxyan Zhu and I found it independently. I found it during a local
Sashiko review of our XGMAC external timestamp series:
https://lore.kernel.org/netdev/cover.1796744156.git.jjc@jclark.com/

