Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65441606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:09:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Uv+Txpjl;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kdt95tJs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0wxsBp6wYtEFI/5IRcy3KB1CtfW+GnD+ensv6oUiN78=; b=Uv+TxpjlGf+DjY
	4G2TrpDtpehpatdtNRHOo26i3Kmd5TgFifWkenPt1xOQVM6DA6ERs3aLA5lssC73UlXCzNCJyyFIp
	usPODX8YHZnnx1EpCo0G4RsDxzK+5ls+F4sdVqsn2WKSKc1XA4/B5/XkFziMfgjYAuRC0IDXtB/Sx
	H5SqzMKRk/0iyrSLoS7qRkpY5Fr45+uAto1sPrwk4ThOuDJOJCrg2Imz1XjDomkaEtlez8g1g2tx0
	QwaYBtee7Fo9ebW5tJB44d7zsjxDAZpZCf9v0T+ynHj19O6cVDJQ98p/xEj/IAD6IiA8Z19vYInmT
	8q52Ps+U2Jp74w5oB1yQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc47o-00000001PQ8-1vMA;
	Fri, 11 Dec 2026 17:09:40 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc47m-00000001PPZ-0ygK
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 17:09:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AABD940B54;
	Fri, 11 Dec 2026 17:09:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8BCB1F01562;
	Fri, 11 Dec 2026 17:09:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797008977;
	bh=0wxsBp6wYtEFI/5IRcy3KB1CtfW+GnD+ensv6oUiN78=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=kdt95tJsj4FRKO7P9QGq7CThCATYkbp84ywAbB624h5fxT1D1OZgNa2lUXbvpzaBs
	 P6wZkBPGxQyiXSuT+NZzgi95dX7qicAhoTwhrLp1OmaXtGIGE3P/B4rrNCSzKYEokh
	 YeYbwpqJY0AV1FVa/Cp/OBvqToh62t09mlB8hI1RajZbp+YgNe+qwS9UpaSn4CxsZ+
	 EVZ/AX/YwAZBnH67LLhob/n0c6Asomk4r0DKxHC6c4Bq0hHDqqjl2enzKyRAS1sqSe
	 AOR6qPyUxxwpEpuU+yFX06F3iEjGpLEjpwHFf14MIOEWV8Gch23IKr5JoSNwCZclB1
	 3ptvB/Ed7aHdg==
From: Brian Masney <masneyb@kernel.org>
To: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, 
 sugaya.taichi@socionext.com, orito.takao@socionext.com, 
 Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 masneyb@kernel.org
In-Reply-To: <20261210130924.211920-1-liguangshuo@mail.sdu.edu.cn>
References: <20261210130924.211920-1-liguangshuo@mail.sdu.edu.cn>
Subject: Re: [PATCH v2] clk: milbeaut: Disable manual unbind of the M10V
 clock driver
Message-Id: <179700897237.65042.17520784031048304070.b4-ty@b4>
Date: Fri, 11 Dec 2026 12:09:32 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=325; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=6DPAbCu2kNuw8I0uqMGVYS6C1zfN3lrVX7/O+Vb35Og=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLJl9PwuiicK2/KbVoupbAj5u3DVJ8dvqbEXOO8VLFh7U
 s5iPYNIRykLgxgXg6yYIsuSXKOCiNRVtvfuaLLAzGFlAhnCwMUpABNJT2T4H3F/x4qrHestDj2M
 XH15L69QrZbergtq+exPWv9Kyt/7t56RoUdQ0SQputiMyddg9Y31mzUCVWedZq/4+WvxngliF+f
 WcwMA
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


On Thu, 10 Dec 2026 21:09:24 +0800, Guangshuo Li wrote:
> clk: milbeaut: Disable manual unbind of the M10V clock driver

Applied, thanks!

[1/1] clk: milbeaut: Disable manual unbind of the M10V clock driver
      https://git.kernel.org/clk/linux/c/e7714c295127

Best regards,
-- 
Brian Masney <masneyb@kernel.org>


