Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D158C606A327
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 19:06:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CyhU0o12;
	dkim=pass (2048-bit key, unprotected) header.d=c127.dev header.i=@c127.dev header.a=rsa-sha256 header.s=purelymail2 header.b=Bp/TnprT;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=PJDxBFK/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=h1aazkn+k8H2mTwonrKn+dLOSjVdWe0ZG3SZ373jzT0=; b=CyhU0o12KPhQWhhoUyswL8OJeN
	Ta2oKd/n8EI4luLrASKpmxkppAiQM+nArBZfWDSowqRBL4WG+z7uq3fapF4TOgw+POTEYGJUSMNM8
	Rs3dPrOUamQCDcDAlPvhf4OJpATPTC0Y504RQJLpcZ/uaIxk8jJQJhjACkJL94xRM5uf1UyxVe3wk
	LVuOtFbECVI0bQSOaV7UBy2WwAVH4G4c6uWZuL3jIbWcf2bmdKoI0OEi6OWlSH+xUw/bxzLbMoMi9
	1pCBLfMVaik248cm9dx9ZKQ4n7qv+oIhuk+0i3frdsoxingjAjQGYa73t9VJ4W0vXJX0VISa/SKZS
	6Mpn6LyA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcotT-00000005ay7-2VYR;
	Sun, 13 Dec 2026 19:05:59 +0000
Received: from sendmail.purelymail.com ([34.202.193.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcotJ-00000005aw8-1VKw
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 19:05:50 +0000
DKIM-Signature: a=rsa-sha256; b=Bp/TnprTf+6XdPBcwO6n+4tKVn4urtx0ziXC/jI3Jgb1w+4Xkt5dN9IgNhwUxF0zHlFE/elDJxN8ylFZZCwbtagyCl8syG2E+I8UxYbake0m45zIk70uGEQwuGffNF3EfuqTR4o1znW/wuny6CGfuAHiGFVzLoWTJsW8rWaMVax5Lj6NW8Exh9eJE27rWtynN5JuJ2Wu2LwPw8lPO9k8+10OSQQaZ5ezgEOTTs2B/Y3e/ZKJzNIXSMzq26oYkzktWuXoJbY5Y005M6gjtMIwxtX3JwOFbQmycHNqmb5sWLM+KEoiV1YQ0Lvvs3HE69D2jUXKn8TvM9GzJ1GFhOI0Kw==; s=purelymail2; d=c127.dev; v=1; bh=h1aazkn+k8H2mTwonrKn+dLOSjVdWe0ZG3SZ373jzT0=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=PJDxBFK/+VNLQubRXC3wZCONtx8/aYZqAFyIs6R2BE3p3udqC/e/czwlqOd3pNQfy6G5LqUWGygWQPRHgwcFdhu5US72+H6l+3EkvTzBxcYTyRYnkgR81hbjnXa/F47+O6thZGlYhsd2FLQEmNK80sQn+hG/8MCfxx4/KsChV4tBaJiXL7Tartw4vpYYFEPFma0GJX5zS+qaWlQOvO7NwjqMyo+fM6im6fWPl6z5Px1fJdG14srsE2CtKHGWwfs0yHQYgU75LJl7xUF7zjYLb3wjaZSyHt5aFVkOXEVgU/4ykqDns+0FDNXUwrrkAYFoXbF3l3Ca9V9aLIVScXNfcw==; s=purelymail2; d=purelymail.com; v=1; bh=h1aazkn+k8H2mTwonrKn+dLOSjVdWe0ZG3SZ373jzT0=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1017243:43747:null:purelymail
X-Pm-Original-To: linux-arm-kernel@lists.infradead.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 891853844;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Sun, 13 Dec 2026 19:05:08 +0000 (UTC)
From: Johan Alvarado <contact@c127.dev>
To: netdev-bot+sashiko@kernel.org
Cc: kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	davem@davemloft.net,
	andrew+netdev@lunn.ch,
	maxime.chevallier@bootlin.com,
	me@ziyao.cc,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	zhangfeionline@gmail.com
Subject: Re: [PATCH net-next v2 3/3] net: stmmac: motorcomm: mask the MSI vector during NAPI
Date: Sun, 13 Dec 2026 14:04:45 -0500
Message-ID: <20261213190455.474704-3-contact@c127.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179697795601.3148.18029619962628994357@kernel.org>
References: <20261208173011.28240-4-contact@c127.dev> <179697795601.3148.18029619962628994357@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Content-Type: text/plain; charset=UTF-8
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_110549_487038_4C0712E7 
X-CRM114-Status: UNSURE (   5.53  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Should stmmac_tx_timer() also use the vector mask when the flag is set?
> Or should the unmask path track the DMA mask separately so TIE is
> always restored? Either way the fix probably belongs in the core patch

Yes. In v3, stmmac_tx_timer() uses the vector mask when the flag is set,
and stmmac_napi_mask_irq() never clears TIE while the vector is masked.
The change is in patch 2.

