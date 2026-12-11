Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 873B0606A682
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 12:08:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tC7uG3dK;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=VVej2uqz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uvObaFqY66r/rRcaQwBsMev2hLs0bboSEH/PCD4WN6w=; b=tC7uG3dKIuSa6l
	9JaVZVZjrcOtwIfDdEG7cnz81oj26NC8bUFa25nsEZcuSpBUGC7YqK9T2H7jDp+BeFmhpSP2KURPh
	oh+QmmkRC8G45NI38CA+kwV9bCHD5TI1ZK7200OGu0Aqx+0Y5hWbRXtPZ9/C8v3OG+eL+vSyEtx4C
	3CAuyj//Kl811W5t18osr9iF91oxhXKznD292w+wrkJhuIeTd3PKjYWZCWs0dceoJmtGzDyFvd1wt
	0j1ZNwaScKoUf0BgRwkR73LmBATJVKKVa3x5hX45l3868RKc3Xo6Upjr93dXGCPX1z13K9vDjo2ey
	aCDNLAKJ+WyAIe/DozsQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzQH-00000000eIZ-1Wk5;
	Fri, 11 Dec 2026 12:08:25 +0000
Received: from mail-pj1-x1032.google.com ([2607:f8b0:4864:20::1032])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzQE-00000000eIE-2mZb
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 12:08:24 +0000
Received: by mail-pj1-x1032.google.com with SMTP id 98e67ed59e1d1-3b487f44ee0so487858a91.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 04:08:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796990901; x=1797595701; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uvObaFqY66r/rRcaQwBsMev2hLs0bboSEH/PCD4WN6w=;
        b=VVej2uqznwlDBBX6jWEktQ6mPCmbK7jgZlFep513xyqGujoIVP2UF3HYJs+1riQH2Y
         gA1Moqb18QH/LmC1Ffd4tm/3x9qQHjOhr9rdsWt0i+SJMdidJa8gvTAMZCiPetuwpwU9
         2HTzwRy3TqRG5oycWj99L1rlZTn7b9fe2Ucz7C72u88af52x9A6hs3TghX3ql00JAHbA
         KtSPRPKjCXc5oqoarwUS33LVn4rRUKBKQuHzJ4tMhQB0HnXslyqoDHS29CfcIa2Yt5x/
         dZhQxqoUAdwQ9iy5NxS+SYC1nc2KxKsPmgAxlV0BAFQG42KbJ4iEvSoM8b8qyjvKysvC
         Kqcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990901; x=1797595701;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uvObaFqY66r/rRcaQwBsMev2hLs0bboSEH/PCD4WN6w=;
        b=upEcRPVAnvcZfeQl/nrcj/QnFUcXHhJhQkr4/lgmlKUzLBKcJXYpVV5n6frv1R98Ta
         Ixk6lFXA1KwWa7/LDkZZtu4zbe08USAQ9Qs3pZ8w5Rxkc8ZMhVbEwDeGuI0TrOOmDHN/
         h+rdW2SESXyDfY/otuJr3m2LRpvoWmOWUGQnVeAosk4PR1YTJdNBqfA+Xw1y3E8MGpP1
         O3CSliaR1sQUurKrbBatRro291ThvKLisEhl26jzVvHFMVZ6XtpADsVnoY8Rk9dW/kyO
         KGzi2qKvYlo7I7w1Ym77VnOaL8T8F8nQa9jTq3VzlIooCuMrVR0ljHB9ekCClIC7CyYx
         o5dg==
X-Forwarded-Encrypted: i=1; AL+hErHsk0RXX2WTsvdEX5sOGrclIhgkYIQ6qPAWSir4ixQFKu4WDHFTOJLxe/nIZzVHrCQ2YxGMU/2v+IYC9LjRWVaW@lists.infradead.org
X-Gm-Message-State: AB4q+uEYyAPJCIrgZG36EOZCTSqm/0I1Pts4q2r86bIHxfaKXNRvPnHM
	SU3B1HoKv0Fx8qperGbuPxeM6+6hDrW5VjcYpJVQAhqleuOyU7hZpz2aP8HKatyY9g==
X-Gm-Gg: AZFdTZcxK7w9KKG9higWgJ76eXfFH2O15TUzskvfaAH9pAFuvLokuT2Q4ocKAr2PCAl
	kZua2Gfa8tFFQtVRw6T8no1SxQJvQzCY/nzplly9o//CwWvRYkM+Jx82deyS4imi6anSsOBvugi
	npUpvOMl3VDk9VStd7BLXwL2Gf0SvuMrYWeSDt51j4tYlkPS4KyXoZmBflyZuR7mderQrulkgwk
	nPGhq5pi0HJuFWeylZGbaDVRwxlpKLFnEDl9wykGbgVn/OINeXYJZaNcLjTJlNKzJd5VMePrt45
	Tnvn4Fhix5eKQReI/nRUqwQePLzVFi6OYL8QhDp0wVvgwdWiB4Vj6tjae8XJVBooWGXwEEVdFBE
	Wesp4m9mZ4lEAZqISVds7V5w0s5g4X7OvUD9McL0f9jMdfeCATBCKl6ye2jomCM5Cb8Gzq9O0GP
	QimCZeIzWmlJ1h19Ho+iZQG/2HQXi9ZHwLdaW8v+/7yzgM79tAH/I5HOWtNIMKFT9iOuKCgiqSg
	dHaK6988EZspqJ2BzaF8JKzdQBG/KSQaUujsSWWEmMXsjo2P8dxZA9/TN7CTAmZpVpwt/NMir1x
	DhSWDXR8nS5BRgh+i2gMJxmn7epgMZDkNnLkaPtC+eLOJUcu9g+ZrVLeYhtX7KsyULyPEZfDwRH
	kRcJcCy4IEY50XeN6Ag+8
X-Received: by 2002:a17:90b:2f47:b0:3b0:a1af:e4fa with SMTP id 98e67ed59e1d1-3b8ba7fced5mr2116391a91.24.1796990900891;
        Fri, 11 Dec 2026 04:08:20 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc41bbcbsm2211258a91.4.2026.12.11.04.08.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:08:20 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	0x1207@gmail.com,
	fancer.lancer@gmail.com,
	jacob.e.keller@intel.com,
	lorenzo.bianconi@oss.qualcomm.com,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net] net: stmmac: xgmac: fix flexible PPS outputs 1-3 before core 3.20
Date: Fri, 11 Dec 2026 19:08:14 +0700
Message-ID: <20261211120814.933627-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <63c0c041-305d-4063-87d7-07afb423f842@bootlin.com>
References: <20261210111619.874604-1-jjc@jclark.com> <63c0c041-305d-4063-87d7-07afb423f842@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_040822_750908_D20A447B 
X-CRM114-Status: UNSURE (   8.35  )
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

On 12/11/26 18:00, Maxime Chevallier wrote:
> Let's not re-read the version info here, it's stored in the priv info.
>
> I'd rather have the stmamc_ops updated to pass the missing params to
> the flex_pps_config :/

OK. But should XLGMAC keep sharing dwxgmac2_flex_pps_config(), and so
change behaviour with this fix? Or should it keep its current behaviour,
which needs its own small function in dwxlgmac2_ops?

Before commit db456d90a4c1 ("net: stmmac: xgmac: Enable support for
multiple Flexible PPS outputs"), PPSEN0 was set whenever any output was
started, on XLGMAC too. That commit stopped setting it for outputs 1-3,
on XLGMAC as well as XGMAC. But its message and review discuss only
XGMAC, so it does not look as if changing XLGMAC was intended. I don't
know what the right behaviour is for XLGMAC.

James

