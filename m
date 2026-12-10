Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 053EA606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 09:15:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VFS7I5xw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6L4umiUEEryzIlrFangp8UxwFNFMYKqJBtz4yAOlg6s=; b=VFS7I5xwd6AuFn
	9HDZhDX5okXg+ILNXJ4Hrl4tV5AlkUtcRsOCvuicaIJn9i3cbnoSWChkSe8KVKm8SeqlmgAsSUvF6
	fL3Pa4Cw13rmaoBlcNPcgnwb9td0kb/QoietWmPApsrpjm69vGcjunUHQAq+M48PJ51kbH7L4Z13V
	tH+oe8v5Uae5/4aIMdNHrhDXsYFCZsk1mQD+rPNmRTO32dUu0rx9SAk8Wn80x1RrZmgPk81f0QExk
	e0PcATiPObl/Pn0Vvg+BE/ieqdg+q8u8myop2IllMNsKR/2xmWSBKiV9Bv/i228WaKopNwE0qaLPi
	GA0cbLrqzFG/bXQuhidw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaFY-0000000EHt6-0Jb9;
	Thu, 10 Dec 2026 09:15:40 +0000
Received: from mail.aspeedtech.com ([211.20.114.72] helo=twmbx01.aspeedtech.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaFV-0000000EHsO-0cYQ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 09:15:39 +0000
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Thu, 10 Dec
 2026 17:15:28 +0800
Received: from mail.aspeedtech.com (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Thu, 10 Dec 2026 17:15:28 +0800
From: Joe Wang <joe_wang@aspeedtech.com>
To: Jiawen Liu <1298662399@qq.com>
CC: Neal Liu <neal_liu@aspeedtech.com>, Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>, Joel Stanley <joel@jms.id.au>, Andrew Jeffery
	<andrew@codeconstruct.com.au>, <linux-aspeed@lists.ozlabs.org>,
	<linux-usb@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] usb: gadget: aspeed_udc: fix probe error cleanup
Date: Thu, 10 Dec 2026 17:15:28 +0800
Message-ID: <20261210091528.215924-1-joe_wang@aspeedtech.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <tencent_6E0FD0F7F7BD32B33EACC80AB25B97C26905@qq.com>
References: <tencent_6E0FD0F7F7BD32B33EACC80AB25B97C26905@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_011537_211056_3EB23EC0 
X-CRM114-Status: UNSURE (   4.69  )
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jiawen,=0D
=0D
Thanks for the patch.=0D
=0D
This issue has already been addressed by commit 97cee53a94be3=0D
("usb: gadget: aspeed_udc: check endpoint DMA allocation").=0D
=0D
https://github.com/torvalds/linux/commit/97cee53a94be3bd4fd8fbed6071bd2f32d=
ad1ab1=0D
=0D
Thanks,=0D
Joe Wang=0D

