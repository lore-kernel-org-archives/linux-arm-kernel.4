Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74577606A69A
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 13:02:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KMPiRuSM;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vs5F0Scg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=h2cJYoF+2LppMRu+LlQu6oVJqpkyO2Kg3Vynfoc8FJo=; b=KMPiRuSM8r/Nudbpf/o+AXwC5s
	mbYnVMhi/J79NaT63Py6BldH5NLXP1BXCA+AdShfqMoneO53xGr6ylsNtPGgXndA5MV4sDnTeRHSu
	O/8lygJp9OnuK/qmfqNTPeP+jXQVxlr4zvawQ2dQ+FgqC3KSwsM5yZXMrD3I+S2bOsSXPPUzQbG39
	HwCxL2kRRGAz+lRQceu7iEQhHllGTuVwFaA3ELqrVEa0lTgS+gqj5KdN3hVeMbd5QLIlcLVeA600D
	yrtKprp0uCKQdNRjU/mL3to1nWAHvB80mV935Kjwx1X2W3/ET+RgWba6+UWA3iqO9RlFwmuO0OKmf
	fjD3gQDg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjyke-00000002Xsl-4BCR;
	Sat, 02 Jan 2027 13:02:29 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjykb-00000002XsP-3ARF
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 13:02:27 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id B1CA2C63454;
	Sat,  2 Jan 2027 13:02:21 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BEE2F608CC;
	Sat,  2 Jan 2027 13:02:22 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1A7F91155006C;
	Sat, 02 Jan 2027 14:02:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798894942; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=h2cJYoF+2LppMRu+LlQu6oVJqpkyO2Kg3Vynfoc8FJo=;
	b=vs5F0ScgetwPjRv+7SdjVlZTQKWXU1suqvPFdL0WhKEo+dn5Q2Hd+5t65nm3Em1f0X1M3V
	JXMoCqylESOtJk+sCOyQqRRipm6VVpLREIai5AC3CMsbDS6fWmKxTBE/XKmSZVWM4jK3sE
	XA3pkI6kh9IOLz2+KKvE7yOsN0s88fPJGO0u6qyY+WWwNqY59NGuHsl4G2TpjX9vbFEOw1
	s5/z8DAJ89BWFwQABLb+hSmHzRUWSwgYPCKyreEAwIWi+EV+3VILeI2VwLZs5IwBA8q5wW
	vX3TL8qwsNWyyzXIIy/d17mWGYXarHE3ZwOWq3VhUDIuHlnw/YN0FRgCnbxyFQ==
Date: Sat, 2 Jan 2027 14:02:18 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Matthias Brugger <mbrugger@suse.com>,
	Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>,
	Ciprian Costea <ciprianmarian.costea@oss.nxp.com>
Cc: NXP S32 Linux Team <s32@nxp.com>, linux-arm-kernel@lists.infradead.org,
	linux-rtc@vger.kernel.org, imx@lists.linux.dev,
	Enric Balletbo <eballetb@redhat.com>
Subject: Re: [PATCH] rtc: s32g: switch to devm_device_init_wakeup
Message-ID: <179889490501.3079238.8132154307426390403.b4-ty@b4>
References: <20261210103006.2030397-1-ciprianmarian.costea@oss.nxp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210103006.2030397-1-ciprianmarian.costea@oss.nxp.com>
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_050225_979986_B951E118 
X-CRM114-Status: UNSURE (   7.15  )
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 11:30:06 +0100, Ciprian Costea wrote:
> Switch to devres managed version devm_device_init_wakeup() to avoid a
> possible memory leak as wakeup is never disabled.

Applied, thanks!

[1/1] rtc: s32g: switch to devm_device_init_wakeup
      https://git.kernel.org/abelloni/c/d1cd6ff0fa5c

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

