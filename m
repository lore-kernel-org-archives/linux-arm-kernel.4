Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51122606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:02:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q1dIhBRD;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HhOr2g3b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DdUC9rUQMjvY/1tIlzsnwDSu0QG6V6GW25pIp17roDM=; b=Q1dIhBRDS8b9wT
	HapKjHng25qD+XCfN1yy5IusvjqsDjUpEqCwP/PM59L4srwcM/DSCiHokFdoXlUZfDfjOB5f44YWP
	NwPt12PFLO9eCB5GZEfax0b86WKoKOniLDGzHxc1ouvsBushwnfDJ17dKG/r2ZSWY/adIJP6Nfk0R
	VuCypbH9b0UW56w59dRKxhpM3ZFgHVLMvMnDZXHSCzi4C1vK/CmzhVz79pxzK7WwmGhibi7koVY+3
	HRdg3kbPgqvILvI7gshH6lSTgSEtfGIkjd3/SCgo4w35PFjIBFXFoRpWqOO9wkd7CVekNI32+bQ+z
	nqur28578dnmUn82otRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc40j-00000001OTd-3LNQ;
	Fri, 11 Dec 2026 17:02:21 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc40i-00000001OTW-20Wl
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 17:02:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6CBCB61271;
	Fri, 11 Dec 2026 17:02:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 518861F01569;
	Fri, 11 Dec 2026 17:02:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797008539;
	bh=DdUC9rUQMjvY/1tIlzsnwDSu0QG6V6GW25pIp17roDM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=HhOr2g3bGsCEPNXC34iNoSK+9rT8qXhwDYCvPxvdQ6ld4gXbuBK3YsT64awV/qhmH
	 1MT8mXjz6ytRBdMnlZ9bU3W5d8Di/g9BET1nl15hbZw/aBJRQLaPUcQcY/HpfZen3K
	 g5U0Wh2MuDxaCZRsGCTD29ofw2HVM32RMvHrBrUvwyD8Ye1Oku3oNwr+Vhf/TB75Zv
	 aT6ScyK63iU61ebmWg41UOxr6TzaUkzgBnMKVFipcHyqq4zSvlP768aauQkHiZEXJQ
	 YBjF/2v/SxpgaI1/8LsduAtDUtSof1i/1RCF10UbuG/y2Wf/9FrdxmDFTBwlml0rhI
	 CvhahZGkLWBag==
From: Brian Masney <masneyb@kernel.org>
To: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, 
 nobuhiro.iwamatsu.x90@mail.toshiba, 
 Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 masneyb@kernel.org
In-Reply-To: <20261210125250.181888-1-liguangshuo@mail.sdu.edu.cn>
References: <20261210125250.181888-1-liguangshuo@mail.sdu.edu.cn>
Subject: Re: [PATCH v2] clk: visconti: Fix potential use-after-free of
 provider data
Message-Id: <179700852565.65042.15111478485027568622.b4-ty@b4>
Date: Fri, 11 Dec 2026 12:02:05 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=323; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=8Ne17cpNQx2s8kA4MdeIWdO2pv5vkqJAAVOiL2Qohv0=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLJldKY8YSwzTOS6++td0IKoF/rimy9mXp4TUHB/knLDX
 pdfkiZSHaUsDGJcDLJiiixLco0KIlJX2d67o8kCM4eVCWQIAxenAEwk9RPD/9DqJ5M4Bcq2vE5V
 KJaNy5icw2h24Wj28rBeE434O0qGaQz/I89wG7X0zfC9usm8ysbeUHlCZfRTo23X7N6pXHGaP8O
 fDQA=
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 10 Dec 2026 20:52:50 +0800, Guangshuo Li wrote:
> clk: visconti: Fix potential use-after-free of provider data

Applied, thanks!

[1/1] clk: visconti: Fix potential use-after-free of provider data
      https://git.kernel.org/clk/linux/c/fad2487c7d7e

Best regards,
-- 
Brian Masney <masneyb@kernel.org>


