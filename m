Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99672606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 07:36:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gfHWgo6S;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=mZrt51m/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Date:References:In-Reply-To
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KFoOG9dS2sKI3yJXddylX9lDPp7gMbCK6q42Ex3XNtk=; b=gfHWgo6SgGYb3Qjc+Msc2qWlU7
	lU7XmAsr4qNsLNNViucrLMUnNSUmxDQ+/NEdwlOyu1sPb7voL9xVUPxjUbqJEjNT3O7LvoHFPA5bg
	L+aYBRalLZmOOxjN/NB7x8fzmRWHBzyhwX1vYR6bS1mYVYoOKlg9DicNUPaaYjst/1qmFiwQci8Jz
	SCB+gNr4md+x9D6wGPIJ6ZiwappIbMiHLmsJrpD88ibdWqc+ELWd1UY9lg3oWCq940FonsKSuOSVp
	vW85GSg7l8KpIJk4QEopxcpq5z/FExqhITXWs/VBwKqqgpIS4tr4guDCq6kRmfcC/wX23rMgKkwtm
	eUxgv0VQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgdMz-0000000EdVI-2swT;
	Thu, 24 Dec 2026 07:36:13 +0000
Received: from cmccmta4.chinamobile.com ([111.22.67.137])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgdMu-0000000EdSN-1lZI
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 07:36:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=mZrt51m/mnrilIENn9Gy8okJuOv/wAbp6Z8frw4BlnvKDo693s7/6W6VfoSQDBXm7zCIdo1dkl3N7
	 34QMYR4dNIPZwQ64Zg+nqf4h30m3VtVBNT0lD75cFJYEQ3M+a2t04HFtELqnyC3FGg9eARwwDXLtng
	 EtCUFgvcQWe1QNHE=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG: 00000000
Received: from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app04-12004 (RichMail) with SMTP id 2ee46b2ccb57d78-f9824;
	Thu, 24 Dec 2026 15:35:51 +0800 (CST)
X-RM-TRANSID: 2ee46b2ccb57d78-f9824
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG: 00000000
Received: from [198.18.1.41] (unknown[223.108.79.100])
	by rmsmtp-syy-appsvr02-12002 (RichMail) with SMTP id 2ee26b2ccb54747-f540a;
	Thu, 24 Dec 2026 15:35:51 +0800 (CST)
X-RM-TRANSID: 2ee26b2ccb54747-f540a
From: Xia Yan <yanxia@cmss.chinamobile.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: andrew+netdev@lunn.ch, kuba@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, willemb@google.com, pabeni@redhat.com, horms@kernel.org,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 linux@armlinux.org.uk, lorenzo.bianconi@oss.qualcomm.com, nb@tipi-net.de,
 thomas.petazzoni@bootlin.com, alexis.lothore@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, yana06070@163.com
Subject: Re: [PATCH net] net: stmmac: dwmac4: don't try to dump extended descriptors
In-Reply-To: <20261223153712.1605730-1-maxime.chevallier@bootlin.com>
References: <20261223153712.1605730-1-maxime.chevallier@bootlin.com>
Date: Thu, 24 Dec 2026 15:35:49 +0800
Message-ID: <20261224073549.79c80d1413fe9744.reply@cmss.chinamobile.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_233609_028430_6FF3C220 
X-CRM114-Status: UNSURE (   4.69  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.4 (--)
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
X-Spam-Status: No, score=-5.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Maxime,

> -	} else if (desc_size == sizeof(struct dma_extended_desc)) {

On a 512-entry TBS ring the last line covers bytes 16368-16399,
16 bytes past the end. With your patch it's 16352-16383. The DMA
address printed on that line doesn't change.

Traced the offsets in userspace with the driver's own helpers.
Same result with STMMAC_TBS_EN set or clear.

Thanks,
Xia Yan



