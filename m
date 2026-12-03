Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F58D606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 03:20:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rTT5mno8;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=GPBZmimM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Fa5+/s4C8bANdG/qbg1265bGnG21v+Ys9kwVkAqPoMw=; b=rTT5mno834ZUBC
	662vn2aX0TqntciiqzPNC/ZeP84zRjVWSDTTlO2+R5yn4h4iqhJk54MiNHkgX1jt8flhYqqWixQlX
	vg/kfZoulC83vz47H9Zn8pxCdV+6yhB1zkRwX4w2oc+qz3MCY0wcpNowukEdV3joN2OQoArcRvWF8
	Kzr1zFgOTTytLeO2T1c7Qi9y7EC1UKPNLB4TWkqeeor3Fp9L3xs64I3HWKkSudFbslew9QGYl9bBI
	4WHU4MPU2cE26sU8DtQ7npr9pf5vI+tAUB9/guFaTnoue/xqPOOUsLEM3MtaP2N60La2nGCEh/cbk
	J/vZhtOpZG4kAyZHQEqA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxNA-0000000DM38-3yKp;
	Thu, 03 Dec 2026 03:20:40 +0000
Received: from mail-pj1-x1032.google.com ([2607:f8b0:4864:20::1032])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxN6-0000000DM1w-3kxa
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 03:20:39 +0000
Received: by mail-pj1-x1032.google.com with SMTP id 98e67ed59e1d1-3b41e5a1719so5829483a91.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 19:20:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796268034; x=1796872834; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fa5+/s4C8bANdG/qbg1265bGnG21v+Ys9kwVkAqPoMw=;
        b=GPBZmimMpXpMihQMaoJjmBv/qMa4x5ufJ0Bb1AAdliX9e9XxFA79YVq/F0TUHLUq/q
         jUIERAXaM2Q5awd9LeRcAGfM6bwnsbtqYwd+k1fBsDwVnuYUXw7GjVOZG+qYsLdE10EP
         Fr256pGZK7QT0ypU/FG5lMaB6sKDwWadirFhmYpsZNkbXQzlz3SX95tBtyyr1X1f3T/s
         hONa4ttnUVySmTTw0Oh74ZZRUydDBdD4e7O6uFGeJC73SjcXJRGVbYJLyRD7ksMrBYTz
         2BReY+W+/kZvK0Sm58vbJ8LNhqKXuNktQuXEGjsyzkVwG9nFvy01ls2ed7b1nzkL6M8b
         bMuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796268034; x=1796872834;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fa5+/s4C8bANdG/qbg1265bGnG21v+Ys9kwVkAqPoMw=;
        b=aHQSwDy5GmVlDlWo9D2ZsZAJtF3D6N9q5Ceenw58p1w9wt9aR68vv8KbRnGcP7bE6q
         pks5qFt7zrKeTVEU7rkZEVJ3OMBqQd5MhEVw6bHqFAXccSmzfCLldQj3EsedOrrrGuWm
         Ad2aXplIFoIxUel0PDl3p/boIM7xU4l/v1a7NZcKYvabcMzTCdu8QzwuN0CFTLQYjl1K
         ldXf05H1rp8gzLObtc9FYfDo3qzcL8DOqGjQwqBB3/MccSLTVSGmk6lEr9il4QV/PFz0
         SkkMyfdoXrClDLw/HULKDYdIs0FcFmOqzcsbpQkSpuF6TXfYJAep45Iq38Je40szV2bG
         wDGQ==
X-Forwarded-Encrypted: i=1; AL+hErGNF9NoxG+atgkq213oMhL0MirLC8hP1NCDzxUpJ1pfqx6bH2PMzYm5XmjIvz63f4TpM4cCHYKiSYIj3aU+aPoX@lists.infradead.org
X-Gm-Message-State: APuU4Z+BcNEkZzv0jrwLksQvgKsAaDBkNU7hHbJyl9eENUmNwVhtt/1B
	utY6TPuFFCgQGdk9ciQVVTSF99OxQupO/7X4+qZU7IgkS9GJoJhXXxW2SKwgCzmuYg==
X-Gm-Gg: AZFdTZc97i4B8ysdn0CkHPqcBWcvnAcUdNxUbnKySFHQEZcl+iNmchK3Surz3X9vvK3
	ZIbhFCYy/NOet5nw+pBXGgHPB8MgJ+LVySVu/RrSb39m23fn4/I4cgZ0LGHhfhR5RfpLcM7+mmv
	L6JwhMZTdtmxXL6rkJkZyne5RISw7Micu2C6J6mlK+Tt/dPHX9tFgUJvXL/ObP3HjT4AkFMTeqE
	fFmU3GfEGn4ZNJcgba57nRmaE37GA6VCgHv3RYBILUsTxz1LdHr7QTLfNVZilqeYIqgt5u5REb1
	R0muOOzJeSTN7Ue9tPtRnZtQeK3YG0VJMQ3ChlBL2Qog4o+OzEDETrSZSWYfWRauCheJUelapU2
	qIdNBza1NcAiqxL1qyz4yyLhxpu/m6Nvx1aZ0214DbbDjIlslR4PpFOsWcbcL8IpbzAqEd/pwOm
	ORjJERYRBmCIf5QmDbpaL3GCeY6Pnns64n5AqNzyC3CuNkcLfGc1uDhJ5miIFEMP6jASiHYubLX
	Q36Ky4ixc5Uia+r0waZA/2yM/AnN7QYMpmvCobiiDcRrntQl2vqo3I0j5T81kPWyrZX7RgalV9H
	0+XukiP2d3jVH8N+rFlHAUk40J4oh1txeiaZpkZiQnWrp91CooUTlnXYrU8m7OGV/AZ6zGdKluC
	ME5MOfh7Em78zcbK/i4w=
X-Received: by 2002:a17:90b:39a7:b0:3b0:ac2c:1619 with SMTP id 98e67ed59e1d1-3b41c961e33mr41213722a91.39.1796268034224;
        Wed, 02 Dec 2026 19:20:34 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b457a58d04sm29141298a91.0.2026.12.02.19.20.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 19:20:33 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	richardcochran@gmail.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	s-vadapalli@ti.com,
	rogerq@kernel.org,
	bigeasy@linutronix.de,
	martin.kaistra@linutronix.de,
	vadim.fedorenko@linux.dev,
	r-sharma3@ti.com,
	robertcnelson@gmail.com,
	horms@kernel.org,
	nm@ti.com,
	vigneshr@ti.com,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next v3 2/3] net: ethernet: ti: am65-cpts: wait after each event FIFO pop
Date: Thu,  3 Dec 2026 10:20:26 +0700
Message-ID: <20261203032026.3938698-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179626594448.3146.5046422925015545198@kernel.org>
References: <11860c23c6bf9e54dfb10715615641aab8415ee1.1796179313.git.jjc@jclark.com> <179626594448.3146.5046422925015545198@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_192037_569524_4EABAC11 
X-CRM114-Status: UNSURE (   8.84  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> [Severity: Low]
> Should this have a Fixes: tag? The EVENT_POP write with no wait after it
> in am65_cpts_fifo_pop_event() has not changed since the driver was added:

I omitted the Fixes: tag because I haven't seen the failure. This patch
is just to make the driver follow the TRM's procedure.

James

