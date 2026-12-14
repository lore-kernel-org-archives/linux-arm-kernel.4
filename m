Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96769606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 02:10:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2J5Wo1jA;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MAFTfofg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4KgmG61q7RXHuTi0yD16nyEPgQA05y8Fo5mheKYsRMc=; b=2J5Wo1jApjYhQ+
	z3oL/e/WFjVFSmpl5c7PohRBSHwwHIioAPlAkHmIa7iImM65VSeh3K3aR0ub4pUSt+bl+sgnZiEGm
	/SQRSlE6y11jJyW1DJiNkAK8657zxYsczGllXPFGqlf6MhvEdXF6KJppd8gKKXDPE7q4Z12r3mLo/
	mHZ7yUbO+pbkUfuEM95M6Scvv+LHItkD+KvxbPL+pINPFg1OdQ4ZrUDpc8g8G40eZE/Q3tRYeFlSW
	2dhAQPkrv/CjLgazdYo45VJIIDezuZxjtNnl+jfWvPpTuLlmkCJOazitUHGl22yiY8k1Okh9/fQY8
	XEw7jWRO3iA6+/tlPs7g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcvVv-00000005z70-0IVt;
	Mon, 14 Dec 2026 02:10:07 +0000
Received: from mail-oi1-x22c.google.com ([2607:f8b0:4864:20::22c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcvVs-00000005z5o-0kNK
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 02:10:05 +0000
Received: by mail-oi1-x22c.google.com with SMTP id 5614622812f47-57e49de1d8bso1195914b6e.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 18:10:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214202; x=1797819002; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4KgmG61q7RXHuTi0yD16nyEPgQA05y8Fo5mheKYsRMc=;
        b=MAFTfofgqCmJ9Ao+ftTa9g3oAFTfFeyUuXwuhPJl+DaRykn782tm+/MVfPDjWuSLDF
         ECAEFTU1fyJjkyojD3VVUmTzEIXPpE8PypZEGHBcj0LsDInEEiotay0bAz6luTSFGipU
         LmnpWWpFbOb7eev12cagkjxXGKFZW6Skmw2lO8JUoqA8BjBK42Ix99+KxYekgXtBuNws
         Ru/5dsEXK057b7xuMmIhBnUvvt5jxFJOug6NOOP1tGN8Vqat1lN1NE6HmyItAEgbPNZp
         nus7O+R1oCWy1GXE69IL7QQN9xoTvh7tx22HOFxybaEUc3kh+bh9VDYv7Em7RYGl/wGD
         ly1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214202; x=1797819002;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4KgmG61q7RXHuTi0yD16nyEPgQA05y8Fo5mheKYsRMc=;
        b=1/rJlmLXZDTtOYRbSeOyrDqSS8OHFQN0psh/JykW1fVpgUkqZjIrYrF03M5h9v49S6
         9eKZFgIfmwsO464gGzFTN13VOUM9cBFzxhU1xHaNov0+fN1/OZJhNpMn8vH7TmeJVt5h
         voVw9+5NuEkZFqJ+Z37FfNomn4hEWQoopWMrZPNPEWDfTl78rMCWXkyvQfFitWc8u+xc
         r6tN2RSqNb3kED6xalceHLyEif6Gh7jJq6AH3uxCXFontvI1HIgMaX646S57q7swTvfj
         VwA7t2A2++ApNgzOBRbk/KyIwRRjDuzKB1DHqkNSTJKCxKOmk21FpL7JrUVNnZrwUN36
         PbnA==
X-Forwarded-Encrypted: i=1; AL+hErGXQPHhMIYsjunyNDwuypfP+9Rc84MzFeB6cY1ncI7ZWtEaEPG23AB7aytbYb91ncCQi0U2LmhJom1cmsCpDyBM@lists.infradead.org
X-Gm-Message-State: APuU4Z+/y80lqq6maRlHe8MDXDMFLajBh4IsUxd4FY6aBaPh+2SvQ4CZ
	tSU3y4r7BJR4/SBsk+6677h0HRZKzZ6SNe/4JHMOIMj9ulSnYRzxZ7vZ
X-Gm-Gg: AZFdTZdCHVqnFKysj76I2PDIq4ctWC8kaPfvATPvqoEhzP6ArlJT4OCoA+EfzHsQBi9
	Mf57gu96zgu8eLQxFt0iBfpjq0P3dlAqLiBbvc4Usa33MsnhFolHY/Dp8e8I4CnZ3Q+06Wunx6U
	XRMeBlM7kqkQT8zSbyTK3RXORfjfpAGi77sFVKr4A/jZm8xOBnx5TT+k3WYlt/vNcFJDenGzINB
	zZjzzutvwiYkXTsstjraGeMbUl66PwIFs7DX18WmRqqHPa0ZXowS7OKIrANAM0ocTpxccknhlsa
	chJUpFhsAK3jHYv0/vvU8X/UZ/TKcUbvACP64SPFif+y3k7WPy3BF1eU23YDjmtyStESQYuFC3N
	RdURAHIIQUB0Hhd131zeYec9DD/udnuc+FqpIheWLxneTX6n5ehwMt35lJ8PFhFSww9p1m8nPFP
	AkOYyrLQD/yxu+AHheRuzTiNrsmVSGwLnfPHSgcK0EHgX2E3BelfrQm5zqNGr7IZFD2qI698dZ3
	wEfoGEVIC3wSFX8boZyIZYN4xQAhrNyC0/2Lr0U29v+uU8PdMexumAqLK2B5sE46LDaoitgxk5A
	RKHKgBT99x6M4LtwL9mQh8NfHnrvi6PBGK2iaJ8Gqie2S18ztZZ2tT4KWScQ2yOX+PlsAYQCFEz
	mZRBOuAKCl7YJ0wdtgHJGmAbvhFyKWA==
X-Received: by 2002:a05:6808:2219:b0:4c1:e6f4:f2c5 with SMTP id 5614622812f47-57fe97cdbb0mr6347071b6e.2.1797214202176;
        Sun, 13 Dec 2026 18:10:02 -0800 (PST)
Received: from desktop.. (S01063c2d9e67a48e.wp.shawcable.net. [50.70.126.132])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe7244c21sm4724567b6e.16.2026.12.13.18.10.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:10:01 -0800 (PST)
From: Jassi Brar <jassisinghbrar@gmail.com>
To: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Michal Simek <michal.simek@amd.com>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH] mailbox: Convert to subsys_platform_driver()
Date: Sun, 13 Dec 2026 21:09:59 -0500
Message-ID: <20261214020959.2367324-1-jassisinghbrar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261104113324.1634161-1-peng.fan@oss.nxp.com>
References: <20261104113324.1634161-1-peng.fan@oss.nxp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_181004_220790_7D8F0B11 
X-CRM114-Status: UNSURE (   5.27  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Applied to for-next branch, thanks.

[1/1] mailbox: Convert to subsys_platform_driver()
      commit: 0c86824251e7

Best regards,
Jassi

