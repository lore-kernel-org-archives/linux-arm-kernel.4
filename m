Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29D29606A321
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 09:27:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u4n7jQnB;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fx3rMKsq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1o58thkK2cZSV22G/HR4c2o6NKHWf3P0NC27qDSn4q0=; b=u4n7jQnBpN7jbi
	I6gYnDchjj0Xkk8RmLU556kJcTklrC+1dJ9zAwYtdxgDEgp5R5JCMe0xYTvH9JFuyUWEPfNcsUEdd
	QqycOYkuyjQKRrPe+5LMipZ9rQfBtMoER4mRCtWmowrOx/og7vaGDkC7dp4FeRPbwgoehIMuBJ5ea
	n5QOLmDQ75/7VyCx9bWKefN7G27k+NObPyw+Sj1zCJfqFHXcwKhtDIT3//FUi0gvWF9nV6tPQe4tV
	OKlx8Vx7K/+Bxqja1RGjuq5VkDXVpFFlOXtPJfxZeNvyYuZEyFVPlAK8BDiHBcyFS4ZJkcagX6+dm
	AJENMgatqzkzBG8pwBNQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlIH-0000000D90J-078J;
	Wed, 16 Dec 2026 09:27:29 +0000
Received: from mail-pg1-x535.google.com ([2607:f8b0:4864:20::535])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlID-0000000D8yE-3BQx
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 09:27:28 +0000
Received: by mail-pg1-x535.google.com with SMTP id 41be03b00d2f7-ce14d974ca7so552981a12.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 01:27:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797413245; x=1798018045; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1o58thkK2cZSV22G/HR4c2o6NKHWf3P0NC27qDSn4q0=;
        b=Fx3rMKsq2UsWdgUi/jPyUvfz2LR1fotnpy8YHjxTa3e6P/6SO24EGzU95y/r8BJ86I
         6GoeP3rt3kUeVmv+9EO1ThsLBnjPr39ulNaDdi+dom+hSyatPT8hgmNgvV12RoaQhNNr
         h52iBxHZTzQOtuFk6IU53bgeYzz4nGopPLX7SlP/HxJnjJ/mVqlOKJ2p9kz9EISoHhZ8
         oNpVPtWHYO+Qga8AX1ZmuYrJVlrO6Zg3bUQ7Gqw/tEn2GxefE70XwPpbxHPRvt05uMJy
         Rdcpf7ofI/EB7URuKH6ZXqCi0ufYXMwdTugaOXNggLQtijjgiY4wINGJA04skTbKgy9v
         G6cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413245; x=1798018045;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1o58thkK2cZSV22G/HR4c2o6NKHWf3P0NC27qDSn4q0=;
        b=X+lDgVbXRhFvaQMkj0gKCwulVhgehsg61f6sy2BYvBuqEI+tYd4Ug9u3YJMU57cBD9
         katUBBEM3iVcNybnPkbxBDa7fm91oWbgoTuBOhomOVjN9SRC174s7xiBZHLrn80OP1nx
         1Z1A3Ct9tjoJ6w5TAnhzfZ+5VYuTwKsViakyTC05ioAB/O9IAP+l4lbb3tLbR4KiTQox
         bNsLOKLVK5022ZXl7GV7m7rIzI0eUHw7sT59rvr5hDr2sDe1yXBOwei7c+SZhCyeqTZg
         ZE2XIkmlltvDtWdilYu1+GLrTzRBRBfC7/+/TZ3hSH/R3UxX7SWIyzr59mRY1zTSDj4s
         IFIg==
X-Forwarded-Encrypted: i=1; AL+hErHK5cu8o25gdxfD0rIVFti/UZPx7MqqHB735BMwcJaa0yuqLjAlpj9h9wPdbfrHEG8AcZAFqlbqlZtQaDtDRDN+@lists.infradead.org
X-Gm-Message-State: AB4q+uG6rF/fE3BOmOzxY1SG18c7VZNDAZ49z2HVCyu6hVI7BgqFnsqT
	qNIDS4Rdg1xuvnTRKX94Obxq+l4FY0B/tRMLuZm+flsp4qxmcXgUFz/V
X-Gm-Gg: AZFdTZc4G2K4y7AQfeUPffvNHPjaabYLWN/GcJ69iHW2j2X1WXM0fD/2W20Ke7heJEe
	x2td1ohV6LL9pEm5oJM6A0Skgm+cea5a2cLeng/nXywbHsjek2AKh/GRCp95OYaeXUKHzF/YRKL
	5uu6YPf+yjTNakbtUY+nas2wFac71HKQ56HUmkxI6DTadkBiTECIpQh2IJN2TCkYY8K8liHktTP
	ileEk7Ff4DeF8bWCYRSXb+I8lrrhgN57NdM7qN/iHh9k0C0WqI5CLCBvR0cuHwr/DKS0vtSP0iM
	b68IOtnXrC8hnqaY0KGYJbRqKheFtLkjdcFJplAvvHnH2e48QUyoCupIH/ztieUgOPE+cISpiGy
	24zX/EhUc/EeEtGKD1FBXQ63QqJWGmi/SCV1AfrEX/SYG21Sq7dg1nDJqHGgNMJJlq+RtKUH0l4
	tNoz/P25GW/htbAKSq0xARrcU+Ul8KS4QNbOe9/7D0dX/UePHgxV0BEx+fLakKX9sCRLCFhW3Lz
	y3ambskZLbsk1zOIs8d6sbkJX7rEGsd9ARCnrwzcTHks6L2bVXNd+JGcjOLBqJyFyp/LjDQcj/k
	1dkSsf0Krdw00YYhiGxKUuMHFJLDZzPr2Oezd8k4hzxbPulR3fLEhF7gmzdO
X-Received: by 2002:a05:6a21:8201:b0:41d:5a39:ec09 with SMTP id adf61e73a8af0-42831cd2de6mr2063361637.89.1797413244758;
        Wed, 16 Dec 2026 01:27:24 -0800 (PST)
Received: from shan-YTG-XXX.. ([64.118.131.22])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf7d1c1sm1823133a12.22.2026.12.16.01.27.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:27:24 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Cc: ShanShanZhang <shanshanzhang711@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Lee Jones <lee@kernel.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
	Benjamin Larsson <benjamin.larsson@genexis.eu>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: Re: [PATCH v3] soc: airoha: Add EN7581 GPIO system controller provider
Date: Wed, 16 Dec 2026 17:27:05 +0800
Message-ID: <20261216092706.126264-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <ayACBAA_RyujMvu7@monoceros>
References: <20261209124817.322096-1-shanshanzhang711@gmail.com> <axnG1S3C390grrCm@monoceros> <20261211051729.542007-1-shanshanzhang711@gmail.com> <ayACBAA_RyujMvu7@monoceros>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_012726_009926_548F958F 
X-CRM114-Status: UNSURE (   6.62  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Uwe,

You are right, and the tag was my mistake: your v1 review only asked
to drop <linux/mod_devicetable.h>; the provider design was not your
suggestion. The tag is removed in v4, posted here:

  https://lore.kernel.org/all/20261216092244.125599-1-shanshanzhang711@gmail.com/

Sorry for the confusion, and thanks for catching it.

Best regards,
ShanShanZhang

