Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47E72606A68C
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 09:43:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eGvpQndE;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JOv432xR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZscaLgEKj6vNqV7zBNsvXjlSUuerVrZ1HooA/55p+lg=; b=eGvpQndEfPGwTI
	ceUeWrbvTir3qxhCv5inxZ/tUd6nrVhoWiVeIA16JZ55mQZ4dFeChmbNalZyu7hFw3J5gN0rEU0qU
	QSKtNJWrCZ9pJm5dEIxs9273BkCmCzOxdjYhxEAlhd/0dyPT2iYuzw0ETYrbGbVqMcucz2CYWj0lW
	el5UNOs+bcOyOHdf63tRLtGLDV75fZDL0TAvnHBCkCXM6eLpGZFjQJ3eNwONV/o8NPlnkrEaxHuGA
	Tm4cqMINjB2G3GSNg5NELoEOL7x9MWJfZKB4qT4WSOeOxPqn78iT2nic6GYJSCgy401D4JYo6s7ap
	jVGxyPpQo5M1tiE2uOUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVG2-0000000585o-1vgq;
	Mon, 07 Dec 2026 09:43:42 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVFz-00000005851-04Ee
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 09:43:41 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 50D37C08F42;
	Mon,  7 Dec 2026 09:43:48 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 26BCD602E2;
	Mon,  7 Dec 2026 09:43:35 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7EFEA11EA0DEF;
	Mon, 07 Dec 2026 10:43:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796636614; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=ZscaLgEKj6vNqV7zBNsvXjlSUuerVrZ1HooA/55p+lg=;
	b=JOv432xRHc9OCwZm3usxXTa60oNuGqqv7naL2MEx1VB+bEOfwRvN0sE3/GZoPwYep3Wr/J
	MWNnTvcFzfdtDr+qef8jzfBi6SWTi4iwpIM/RRoRochTbUR43Dnifp+WRAusejIZ6eVZpy
	s7tHd/L+/dASbgDpgBSmQ1z2FpcVRjTvDWqDVP3d8o31F+n+aC48w2Ge6hkJ+pa3XsTO2n
	6JXF1yl+DjrJ2jBY4XgYLtkmQctJaiHyidWIywZmjkV2PQGATiEVCH3QyR39dcpHwlwbn6
	+rDkSZfcqVL5Mia6YYAzZALY4qj6sDN2NhehCOPOZuPDfzGO9lbQe6GPmIz8Tg==
Message-ID: <b54314af-b76a-4793-8fa5-5e8589a62cae@bootlin.com>
Date: Mon, 7 Dec 2026 10:43:29 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Subject: Re: [PATCH] arm64: dts: st: fix ethernet2 PHY reset deassert delay on
 stm32mp257f-ev1
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Christophe Roullier <christophe.roullier@foss.st.com>,
 Marek Vasut <marex@denx.de>, Andrew Lunn <andrew@lunn.ch>
Cc: thomas.petazzoni@bootlin.com, devicetree@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261206085434.77855-1-maxime.chevallier@bootlin.com>
From: Kory Maincent <kory.maincent@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261206085434.77855-1-maxime.chevallier@bootlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_014339_217601_027FDBA3 
X-CRM114-Status: GOOD (  17.67  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/6/26 09:54, Maxime Chevallier wrote:
> The 2 network interfaces on the stm32mp257f EV1 devkit have the same
> characteristics. It's the same kind of MAC, and the same Realtek
> RTL8211F PHY is used.
> 
> However ethernet1's PHY has a reset deassert delay of 80ms, whereas the
> one on ethernet2 has only 300 microseconds, which is way too short.
> The PHY needs more time to come out of reset.
> 
> This causes some bad register values to be read at PHY bringup,
> especially the PHY capabilities appear corrupted.
> 
> ethernet2's PHY reports 1000BaseX support, and no EEE available, whereas
> it can do EEE but can't do fiber.
> 
> Bump the deassert delay to 80ms, like on ethernet1.
> 
> The value comes purely from the ethernet1 configuration, not from
> datasheets. Looking at other DT files for boards with a similar PHY,
> it's always in the order of 50 to 100ms, so this sounds about right and
> is enough to get reliable readings from the PHY after reset.
> 
> This has been found while trying to test EEE on stm32mp2 while
> implementing kselftests for this feature.

Reviewed-by: Kory Maincent <kory.maincent@bootlin.com>

Thank you!
-- 
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com


