Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37A6E606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 07:46:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ODzDS+JO;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aFwv6+LL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FoglpP+VbTkm9x6o2wjqN2zRl4XhlKdCxiDEzEMwVgk=; b=ODzDS+JOTXFDmP
	NoS38mW+blfN5A65HSph2MEre27Z9y+QgwiaBkFu8jK1QWa/SZgd8Ee0mAc0L2tyxvSjZSML1NqOY
	ttifA1Qt0eWxFF6spkXs8Po1EfVhjnLQXgfmz62V7bsXfdM5DKyPT4efM6TiojuY73VMjHnSIUfOs
	Wd3ollwOeogVosNVLSUurvDrUhb8tnbbwBN2Z/Hg4FwF1yfGttj4ZWCQxeXSyo+fWOcLVsI0MHWKy
	CrYgfxRWNrGe2p/6QixTCJPmlCzGdIoZO24k1ho9jtiYdiITBVuq2e22msRiFu9HoxkEDNw1SGy0o
	S9vItFRgTGhiG4+NUe5w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXw5I-00000003dvq-0MQU;
	Mon, 30 Nov 2026 07:46:02 +0000
Received: from mail-pl1-x630.google.com ([2607:f8b0:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXw58-00000003dpf-2D1t
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 07:45:58 +0000
Received: by mail-pl1-x630.google.com with SMTP id d9443c01a7336-2f05bc71e01so41762755ad.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 23:45:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796024749; x=1796629549; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FoglpP+VbTkm9x6o2wjqN2zRl4XhlKdCxiDEzEMwVgk=;
        b=aFwv6+LLWSCXf8EkvMSKiFGrREVmJNWLKO3oZNtO1wKm4wfQwisroSQ2wjT/u91VUK
         +LLH3XYTdcvN7fjDd449OYwPkHuoTzkmwUAk3TXOc3+Nug0w8f+G/kBatNKkmsbMfW4x
         owsDYs7UEW2UCKTJhqhu45mWOvY4MBzGeUZR6LZQ+3Ufnz5fomvdbQbk1hJBzg9m6WK0
         eahn+NN8haoX9r1MjdaIi3xv5iwCHuL8tPAEHfnYD85HVesrh+TOJnCNQoZ3YrNSBBpS
         K1C4RYXKuQhoJ7dPvcv1ZTTumS9KGEICLGxAPwybCJRB04KQCwRg3x7g3nuE0R6Thu4q
         it/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796024749; x=1796629549;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FoglpP+VbTkm9x6o2wjqN2zRl4XhlKdCxiDEzEMwVgk=;
        b=ULGk/i060o2YacsT73Zi+Wu3LjM3XAFimpOhUluSUXT1gu7mCDZpeNP4Q08yodmJcj
         8AQSXGp+a6zToi6V+AHM1tswL33dGDFYI2f8vg18t4vQmvTsmT+MR58K2fLsecqx+BFL
         gv6LtFl+TrplVFw8eMbsuAYCrgQ1ua2NzGXzBPAtUkDvayB7jLvVtVmez041I0MXQz7Z
         5Bcx15DItVqYO4WFFfyFir9pFwuuJnW8nVWBdlimf2yoWEwEClegKPkbozzp9KMZVoYd
         5ovnF6go7Ri3nCMAtBD1e4lAFxjx1yLIewjAiILa2VoIdcaSEvhDk8P1i/fxI8c/st/Z
         Z8Cw==
X-Forwarded-Encrypted: i=1; AL+hErEvHIVJ6wpkbhEyFRr2cmdA48uAFVNGFbnD7QKeOZey1mYPiZeNWi7F05iTt641SkLbq9Rb4ytmTr9OYRnflaFx@lists.infradead.org
X-Gm-Message-State: APuU4Z91pbQGj66rM55RgVcIiuSOsMM82R7DHd1GA18bxxEZ/A3sA0g7
	3zkQQaiWIbpb5GZw4jGuc43tNEGASVUUOqAV9RzdeTuSNhjX+IuVHC3i
X-Gm-Gg: AZFdTZeOTcPldrwDKXEDnEIgy66tmdwqIGiFtFe7KaRTJt5/S6v7Zj5lvjV5DT5WG+n
	lDTZwmYXyjdGEpzDZYJBJDgBOcQpe9uVgCg+WStnFcw8L/66b8eDI4C376Y56PqsfX1r7QiOPMM
	ap/feJ1SY7tnJTpAb+b7SJwq6SmIUqafLtiwlLjK2Rmf/QCupgrGwxeiLl1LBHxcbihWWI1SdHs
	4msm2rgOGB4Idw3GS81PqlkwB+t9SSmYypm4Tgy9n6frOKmT6UZKjyV18QUZwpJMBE5fwcoLJhx
	gI1QaMZm9tmSVJ1TtWC0lP+pajj6S+2Yc6QvjsPlpCgmhfjYlm51qO5Oo11YkfpXj85jZmwatq3
	wXO1i1Kcur29lMVWOaQk8Y6y/+DlT5ep317DjEnuN7HihFnvR7LoDPKLH8AK9xVOiRnqXow1its
	lz565JQQlao7a/ahRejtY+OBGxa+3IEgY6TYQXB9VpLjaokI+1iv6kGco71qzz1GdNAGoUgBjqU
	x8FGg5meZp4paKAUXKmzgFYlhKMWrH6xW0DCrJ/PPga6QN+PnDKbtKDnYLXGLbM9ZLlQ6deonxt
	JvQ0+Tcwya3Lww/IqWUjZrwbAtR0dPm9D7Sx7Ui+pB7oYD2Ayw==
X-Received: by 2002:a17:902:cf08:b0:2f0:59dd:4d07 with SMTP id d9443c01a7336-2f059dd50f7mr307942855ad.38.1796024749495;
        Sun, 29 Nov 2026 23:45:49 -0800 (PST)
Received: from server227.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0667679d8sm143284175ad.48.2026.11.29.23.45.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 23:45:49 -0800 (PST)
From: Zxyan Zhu <zxyan0222@gmail.com>
To: maxime.chevallier@bootlin.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	rmk+kernel@armlinux.org.uk,
	Zxyan Zhu <zxyan0222@gmail.com>
Subject: Re: [PATCH net-next v6] net: stmmac: program the FSM timeout timer
Date: Mon, 30 Nov 2026 15:45:42 +0800
Message-Id: <20261130074542.3632073-1-zxyan0222@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <179578083166.3135.13505754138480842888@kernel.org>
References: <179578083166.3135.13505754138480842888@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_234550_598088_DD441EF4 
X-CRM114-Status: GOOD (  11.87  )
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On the High point (csr_clk_mhz == 0):

> What happens on platforms that request tmouten but have no stmmac_clk,
> or whose stmmac_clk runs below 1 MHz? In that case csr_clk_mhz stays 0.

Nothing changes for those platforms: NTMRMD is left at 0, exactly as it is
today, so the checker stays disabled there and the patch is a strict
improvement (it arms the timer where a CSR clock is available and is a
no-op elsewhere). Falling back to plat->clk_csr is not viable because
clk_csr is a frequency *band* index (STMMAC_CSR_250_300M and friends), not
a rate, so it cannot produce the exact TMR value (CSR clocks per 1us).
Leaving TMOUTEN off when the clock is missing would be a behavioural change
for platforms that already request it, which is worse than the status quo;
Maxime already agreed that ASP without a CSR clock is legitimate (e.g. the
GMAC5 PCI device). The separate observation that stmmac_clk is not always
the CSR clock is theoretical -- as the review notes, no in-tree platform
hits it (Intel has tmouten = 0 and no XGMAC).

On the Medium point (4s timeout and the resulting reset):

A safety timeout is an uncorrectable error by design, so the full reset via
stmmac_global_err() is the existing intended safety response, not something
this patch adds; "reported" in the commit message refers to the safety
interrupt now firing. The 4s value was chosen to exceed a single
maximum-quanta PAUSE frame (~3.36s at 10 Mb/s) with margin. Whether
back-to-back PAUSE frames keep the FSM "active" and thereby suppress the
timeout is undocumented hardware behaviour that cannot be confirmed from
the databook, so longer encodings only shift the threshold and add
detection latency. 4s was acked by Maxime.

The XGMAC side programs the timer whenever csr_clk_mhz is non-zero, without
checking tmouten; that matches how dwxgmac3_safety_feat_config() already
sets XGMAC_PRTYEN and XGMAC_TMOUTEN unconditionally.

Regards,
Zxyan

