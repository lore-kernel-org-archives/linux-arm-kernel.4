Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51414606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 02:33:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B/Pc1DJi;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=R6JxgDHu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-ID:MIME-Version:
	Content-Type:Content-Transfer-Encoding:References:In-Reply-To:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MTX1Ibs6+86eC+jPcFZQjBOfvxm0eG3BsB04vvjWy7Q=; b=B/Pc1DJigr9jKE
	KrTHWEofWODTFtnd+ZPB+gneXWFqWGy3LQG+azItWGCquuhHKT2/P4NvwK4Tg9EVty4G36xlpqOFC
	DLHfhgghGi5Z179pTpVY+XtA1LbjsM4AK8miDCq4jv0zkNXY9QBLjMP/DlE/aIBqrTrciXvtiBHiS
	YEK5WbBE5Z9NakcjyzJKzZUdKRS8qjuiui8Vxf0G0Bx88QHYUDU9BMFbTYBTwNK/hyKVK3jIH+HTL
	yqDJY9RcvWfTyTQMSfvShxXd8VuS4NuOhGP1FYlJPVeqLWeYEqQpD3kCiJj/4w/UPNYNAyS75LOKO
	qF6W67grDvGGsCU4sMJA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYwcx-0000000DEu8-29ar;
	Thu, 03 Dec 2026 02:32:55 +0000
Received: from m16.mail.163.com ([220.197.31.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYwcu-0000000DEss-2KuW;
	Thu, 03 Dec 2026 02:32:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Date:From:To:Subject:Content-Type:MIME-Version:
	Message-ID; bh=MTX1Ibs6+86eC+jPcFZQjBOfvxm0eG3BsB04vvjWy7Q=; b=R
	6JxgDHuS0ehULxn4rXZDYwK73+w2Uq82Xg/UDqg50gGgKgEJtdCnsOr1Ofk7yPHt
	6trfqClqHLLkP3eG0Bd5xoIuFYPFl8g9DVbAE3K4AB/My9pj/UEN1zlpBQe9s0nr
	GeeLUMWdiXhIMsjSGANHLU8XCVW/4vaqo0KZpEtvfw=
Received: from fuwh1120$163.com ( [240e:604:311:b4ab:b272:dd3b:715f:f01b] )
 by ajax-webmail-wmsvr-40-139 (Coremail) ; Thu, 3 Dec 2026 10:32:12 +0800
 (CST)
Date: Thu, 3 Dec 2026 10:32:12 +0800 (CST)
From: fuwh1120  <fuwh1120@163.com>
To: "Maxime Chevallier" <maxime.chevallier@bootlin.com>
Cc: heiko@sntech.de, andrew+netdev@lunn.ch, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
	david.wu@rock-chips.com, linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org, netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com
Subject: Re: [PATCH net] net: stmmac: rk: Fix clock reference leak on probe
 failure
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2023.4-cmXT build
 20260511(2e539873) Copyright (c) 2002-2026 www.mailtech.cn 163com
In-Reply-To: <51b51d0f-ecc2-4364-b071-99d61f4ece97@bootlin.com>
References: <20261201082932.3199297-1-fuwh1120@163.com>
 <51b51d0f-ecc2-4364-b071-99d61f4ece97@bootlin.com>
X-NTES-SC: AL_Qu2SBP6dukko5CKQY+kfmUwSj+s8WsO0vf4i245fO5B+jBHoyyYOQnpdJ1XQzsChMAyliTWLUCVXyMhfXLdoc4c1wXm3eta+emwBJ+DKaFDrsw==
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset=GBK
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID: <492a128b.24c1.1a239bec10a.Coremail.fuwh1120@163.com>
X-Coremail-Locale: zh_CN
X-CM-TRANSID: iygvCgD3n_6s1BBr5v16AA--.1985W
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7Qw-3msQ1Ky5yAAA3y
X-Coremail-Antispam: 1U5529EdanIXcx71UUUUU7vcSsGvfC2KfnxnUU==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_183253_150221_DCD3011C 
X-CRM114-Status: UNSURE (   2.98  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CkhpLAoKQXQgMjAyNi0xMi0wMyAwMjo1NjoyMiwgIk1heGltZSBDaGV2YWxsaWVyIiA8bWF4aW1l
LmNoZXZhbGxpZXJAYm9vdGxpbi5jb20+IHdyb3RlOgo+Cj5UaGlzIHNob3VsZCBnbyB0byBuZXQt
bmV4dCwgaXQncyBub3QgYSByZWdyZXNzaW9uIGFuZCBvbmx5IGhhcHBlbnMgaW4KPnRoZSBmYWls
dXJlIHBhdGgsIGxpa2VseSBub3QgZWFzeSB0byBoaXQgaW4gcmVhbCBsaWZlLgo+Cj5QbGVhc2Ug
cmVwb3N0LAo+CgpUaGFua3MgZm9yIHN1Z2dlc3Rpb24hIEkgd2lsbCByZXBvc3QgaXQu

