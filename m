Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8094D606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 25 Dec 2026 12:27:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MCOKvX1s;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WM4aZoOY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eAqAQioh2HYbv+C930GhON7uFGueaik42R3Yund78M4=; b=MCOKvX1s7JmeaI
	0t83HdyHRBuEkStCnGz9zGNjOiWZiJRMJfzjMeut0Ms50LyrvQ+drAzEbYhBwrfEQ2T7K/YvF3wHW
	Svzn6My07JxauapJo28jfGBO+vZEiE6dPMOZ5qrj7YKA9+oe9eYvENgwfU8i3cIJmKxGXGc1wP2f6
	3BJFIZcWnjTvcJ0mFlOPZ2aXRjwogcW0pQbXBxFd4+MrmX96ywi7+fktnAspGt9cOzqocagg3sUnv
	k8j1G/l+SFmIIROlMRN6bZuIII/oaHHJ+Cc66Dq37qSf8xosgRYoGH7+zXkIGTakbolMTv6FuBVC7
	3rFmoKVUs3t78RcL88rA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh4OC-0000000GML4-1sCI;
	Fri, 25 Dec 2026 12:27:16 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh4OA-0000000GMKY-0r7q
	for linux-arm-kernel@lists.infradead.org;
	Fri, 25 Dec 2026 12:27:15 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-4f154008758so677300f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 25 Dec 2026 04:27:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798201632; x=1798806432; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eAqAQioh2HYbv+C930GhON7uFGueaik42R3Yund78M4=;
        b=WM4aZoOYqRb++sYxJ0lx4+D/wXqoITMuFtsCAs/9wmBuB1Uji9U3Ykb8S3m7FtjP9o
         Y1tOS/x7Ci0GuaHTC7QSkUAKJ66oLVBLFo1wHW2nHdAXH+IvEoDvQBck4wtuNOPBjXvH
         GGYgeAkz+OV8mTz9ue+aQBx4Bncx8zEOew0K7Hl4YKV0MOFrogrt7TDE+R1inG4wQ36y
         XkjAwF5EIPGUVTDKfTyrDfmNLlkRiOdBptTosWWaW5oO9seVkAZ5HcCfZMNE+LI4NytH
         E8SyHDek5V6SI2/e6p2orpk0SdNqY8MzqXSu09nZx4JQQQ7MMipB5+W/q7FT0UGBwbB1
         iFEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798201632; x=1798806432;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eAqAQioh2HYbv+C930GhON7uFGueaik42R3Yund78M4=;
        b=uTVCbpV9PZdwSarh46OFQMKucfpRjJizF2Q+ULjahyCtNklFpT1ui6pIwRc2cI+THB
         KdzhBZbnb37jBh3tdlXmfL4rJjxYoTwBwJOiOwRtdWkdO7HuoEy4M3bu6QacUX5rftyP
         K8PzD/P9jw9ZXelV3HAYD3YVZSaRWPufYDG9zxI7A571fbCGTr/+OpPrRxlx3ffOv9lL
         G4nylswpeP27oZ7XZIVlFYK4FrgGZWVcDea0jz1dPlVWuMwe6NKLUpkZMOaw6zSiiW4G
         sXS4K1vD3C4LcuQ+sC4bDJt/Wn2plR6vpa6pL+hvXvDKdhVyPG/qe/7crPMJx4S6FChI
         GEdw==
X-Forwarded-Encrypted: i=1; AL+hErE1C87eq4cwBKBcOKzy4DKr8GOu2O3hSPEuGLLq7tQYoagjfviT1GW+ZA9BoBozf4LrEKYUm6FoxFSG8gASogCo@lists.infradead.org
X-Gm-Message-State: AB4q+uG3PkDeI2qNSWCGL9hbJN39F6b5nhFJP5tY7VrnHYA5Y+CauB2I
	SGA4Wl+OVSWZHwuY06Sy1ctEm00lsnh4qoqtv9qX1nq5uufM8jobCLFe
X-Gm-Gg: AZFdTZddNAC9v4oU/dbfXqhmKtIjtIpR0/PxvXVTqD2T53XCDqjI4r3Ta9bbsgBla+k
	6OsMxhZAiIgiuzCHGONfnVTl8rwDNWWpzv6grdfqcLEKkxq2PwX/a6WJBtmOBU0Tc1DIB3oLbul
	315LqiS5utJ+0TGCVJbRdePYkCp7WEdN8ri2sVK2PoleU8r5/X8jXhwdJ4PidBBp9J9f4Dal6wW
	iMKEL1/6zqbEliPFWiLrlOx0ILPu7xSAGneuXLSh9G0JF/6MCeSQioyw8SYosqRbdwbP6A1C/rz
	iNhT1SvGlHIMxV9z9BbHj9KuNtSKuDGnP4egD0WskbJvto1kPY/Ga72kNTWVjz4tMUkX6JyBBW6
	MEDAO0PSNC9iewaIGfZksVxDjNRiWEVH0/87zPqbX4LoDATU3MaBx3Yoe57loJt+SvM+WquzXcu
	4MvcQWrKdZTpoETT1wBt8U2a1rdWE8Ytl5SsESmMMfoV6Ptxab62N3T2WIeLDFYgOnRoK6TXGOD
	+JwtzTSNL6efvTcvVjYdfnTivwGl+NkStcamC+V3XIh0EZLAGz97826G/+4j1MMM+7lHgeAWQ5Q
	ax3LNj2hUSHvpXPX+dVOIZHw/388iILOU4iYDbya/UsghYTgxRvDVbtV
X-Received: by 2002:a05:6000:2c05:b0:4ec:ba9e:bce4 with SMTP id ffacd0b85a97d-4f005e129b4mr20404934f8f.14.1798201632145;
        Fri, 25 Dec 2026 04:27:12 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm16115543f8f.29.2026.12.25.04.27.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 04:27:11 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH v7 1/2] i2c: imx: end a transfer under the lock of the interrupt handler
Date: Fri, 25 Dec 2026 13:27:10 +0100
Message-ID: <20261225122710.1360276-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <sashiko-outbox-288174@kernel.org>
References: <20261225104133.1249134-1-mehmet.fide@gmail.com> <20261225104133.1249134-2-mehmet.fide@gmail.com> <sashiko-outbox-288174@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_042714_249642_25D51A18 
X-CRM114-Status: UNSURE (   7.53  )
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

> Does this Fixes: tag point to the commit that introduced the race?

No. v8 names aa11e38ce6fe ("i2c: iMX/MXC support").

> Does leaving I2CR_IIEN enabled in i2c_imx_end_xfer() race with disabling
> the controller at the end of i2c_imx_stop()?

Yes, the controller is disabled there anyway. v8 clears I2CR_IIEN in
i2c_imx_end_xfer() and corrects the comment.

Mehmet

