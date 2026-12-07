Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C97FA606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 17:13:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j7WYxmmw;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qt9wBmoY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EslYmH7sA91++LLrvZlhq1nCt3p1L1f+riIa7k1Uzgw=; b=j7WYxmmw8CHUvo
	3wIpm5jt3d3kNZf1w7Ih64kKaz11ikr8GH4WUn4P8PefxAQUMI+hpu+86OFNdDV/3S/O3OPe9wOyL
	BYgLhTLMux0cmPA0uY/yT0wKoT24JGJS0cpBBI3+2iXLRlxozx0LcUYX+5ReIA2w2JoM2+3YBMeC5
	VIdFLfdZxg9Lll7XYb6GN9cMXTb0K+1vCNw7DV+qvMlijqSUqcFPvwmWMPH1Gy6+P+hS9sMFk124I
	OzBdg/LuNkE6gDdejMs613n1qnMnzff5kdrvkRe/ZD3tvHIEzcFZbBGaaW4PwcKl7ADBerBDH0gLz
	dPS531Ooif1FD1sjc2qg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacHD-00000006e9W-37zY;
	Mon, 07 Dec 2026 17:13:23 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacHB-00000006e8p-2nI9
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 17:13:22 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso22783575e9.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 09:13:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796663598; x=1797268398; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EslYmH7sA91++LLrvZlhq1nCt3p1L1f+riIa7k1Uzgw=;
        b=Qt9wBmoYjgS6JGYGhL9ZL0fUvIVJfHKORVlbH8N5U3fCT3Xx0WUoumIGm28L/mavcj
         WvofKoWWh2xM8hvfiJkG6Werpf/LGU7RsOrE9pfLcDwjL4BaVnnvhKi+sar6tFp1ZItJ
         vH8CMcILlKudprGD8KJNWM+wZpg7j/uRQhmZboZhyFPM07ysh1gmacotXAVyKfqBCWCo
         W5Ho9EBAQvWsWZW3WGCJp/FICTXqxpCaNwPsDF6iCuxFV0UfOMJMeRY0ZVMY+x1Zbrku
         F71WndeJppPSnWbYaM+QmSgdqBaAcGyD7OMiNck7EYwudl9vVpdodHwwqHlqxvHTMmWc
         NrgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663598; x=1797268398;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EslYmH7sA91++LLrvZlhq1nCt3p1L1f+riIa7k1Uzgw=;
        b=A1kCcWCOP3njxAfz6Q81rpRl6KLeIf0iyDZaEzREWfG6TFyBGPbdD+K1MozgQE1eC4
         KzSU9OE+aickD0sFTcRC0Yvcfj9HFa+5EAGZqUVVk152L/bkBtwpF6NIESdQNz++mgqm
         LyQ80W71Q4xQuqgxXCgYuxRR3IwOlPKK211IQwQYVYLrWoUYGh+OJgxppqrXdygy52rS
         Y0et6kdLDct5+oKOePfMSGo3fRrw9v+EaNjKsDYGVI9jbepG97o0TUTfjtyvyrM2Z6oH
         R6ZEk+xakFkqyi6T3b7WSsYsIuX4vCq5biVaQoURVcBw8572mIIlnI8L+ruUMoWDZ9xg
         hqvA==
X-Forwarded-Encrypted: i=1; AL+hErF2yCgvXgHOKmrI1vBNh4LcQHcw049mengkj+7Hz0ySOn5S8+Ta965LJUsOol8sILlvto8308mB55Fyh5m/J9dJ@lists.infradead.org
X-Gm-Message-State: APuU4Z8cIoajMKiFseVdiAZd2zhbPJWEP4s7+5EaFHX8GBZlKQCkhcpf
	aHQdG4VHosb1xkhfSsOFFiJS5xq/9E0QrK7Tzz+sC9F6QSf+946ASnnW
X-Gm-Gg: AZFdTZcHcKShfUZXLufywr6qdiZuFVAyZZUxSrPyP7ozlvOertzbtsYxyl6LL2xwoz+
	yMDz07Q+pmn/BohqSYkmqbQlWM0K9dDnd7GOhw4SQkNFqpdpZfV89QjJljAf/k1clq2NP4A8tpt
	VV2pNFoYpbwayCPnN34Ya7upxx2vOF0LeB8SZkrv1ugRfgX0Cx15cH0vvmuo9Q6iWoDozKZh3Be
	ZTD+/StqojbmwN+jBzYLMjrCK+AgJhPUTb9eCuf8bVZrUg3uQUyUyYc0KzaW/vy7ufOcDTgLf63
	BM/2+6qIv4RgDITH0X7k2Rp0QjnrIqXkRUBcFPpTwAsvIXhSPwF5kGqaGRouZ3zsggjTsv9ieim
	iAc5PW1RaSUIyNAwaVEP6qNssHFRGANyNfPkGNi6+i4S9zj0VlHv38gCJ+eX4W14OhtTlCLYkHk
	O2KSN3tb5Sz7PkggP7UoiHAkgIYbO+qhj+XqOX0WSpwovHeNiOfpVGga5Uev0X9Hq7BWHiPftfT
	P2CRKMIF6hKTPtZagwN1ECuoiAfYXBvXUI3Ryxbh6xL/haMdaFKyhAAcgQAuONReinZgkzVkh/I
	FdvK8g8kJDBzk1r35oV2zzBYDxqpj1aujj4=
X-Received: by 2002:a05:600c:8b13:b0:4bb:68b9:f615 with SMTP id 5b1f17b1804b1-4bbeb8c9438mr235120675e9.17.1796663598117;
        Mon, 07 Dec 2026 09:13:18 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174c08b17sm25048756f8f.54.2026.12.07.09.13.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:13:17 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Frank Li <Frank.Li@oss.nxp.com>
Cc: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Yao Yuan <yao.yuan@freescale.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH v2 2/3] i2c: imx: unmap the DMA buffer when a transfer is terminated
Date: Mon,  7 Dec 2026 18:13:16 +0100
Message-ID: <20261207171316.3607343-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <axbfBYgaTqIhRzrX@SMW015318>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_091321_711200_7D913AA1 
X-CRM114-Status: UNSURE (   9.09  )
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

Frank Li <Frank.Li@oss.nxp.com> writes:

> Actaully, your patch have two part, first part add helper i2c_imx_dma_wait()
> to avoid duplicate code.
>
> the second part to move dma_unmap_single() to these helper funcition.
>
> Please use two patch to do that

Will do in v3.

Mehmet

