Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 297E6606A327
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 00:21:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PyMcqLVE;
	dkim=pass (2048-bit key) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=JztaOX31
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3Bb4C8uqQZ0s5w7sxirLap+C+vNbQ0SoM4rzOThr+No=; b=PyMcqLVEdYB7mM
	fbGQm2SmtQS7C+i7YQL1vEd622AJY8ZDn6KJz11nqMrFPsvj7jGusxpCUbFNVUHQ/LzsMH/MOBMhs
	XItOuaUB4ucrKfQI147UjkjlsUvitFi/26XMD7oCLB5pucCDZnNsuO1vEWEnCKUeVi7VQIE3zej1f
	xgMyCIgr0jwV5fPpqg6abLxcYvMJYRJ6hZ76jmfkVbgsAt2KkTf4rPg064+5nR8fSnmgY/w+YV7k0
	zxCYPZbZm1ERR+wXfmAZBJKsBXDW70txlqIUnujAfFSXUrMF654j2MXr0YIDtzOh5PFlQjETgD3KW
	T+LD5E5zWEp/rN9rTg2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xboOO-0000000GuzY-11Uu;
	Fri, 11 Dec 2026 00:21:44 +0000
Received: from mail-pl1-x62e.google.com ([2607:f8b0:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xboOH-0000000Guyg-3v4Z
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 00:21:39 +0000
Received: by mail-pl1-x62e.google.com with SMTP id d9443c01a7336-2f07a960666so2637845ad.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 16:21:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington-com.20260707.gappssmtp.com; s=20260707; t=1796948497; x=1797553297; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3Bb4C8uqQZ0s5w7sxirLap+C+vNbQ0SoM4rzOThr+No=;
        b=JztaOX316TZFLGIJEyspbc58rX+V91tlKmjtORWUPxF8rSVgszrFqVDa0u/d3n14Np
         qxxOavZ1LGnlYI0vqYrfm3cG68q+Tn9AfA0UF0hhYFNIIMZGsQWvKwydg/lFGm70DV0H
         gZUi5Wwu7C5TN/QvI/Mp7jMp9hTsx32Bp+nU9ADicynXOUDxDIdWf8Gbub9IJdGuM1HT
         wTcPTzL2JnwjeQCcH/R+El07j997yB6WFPMKBzrK5k2D5vXi+9Axmvj3NCShspao8Y20
         sYeZD7OWQc6yQEQYe2SDJXmRW/tlXa/fnCXWR9OB8R1Z5MzISuJ0dDC1GCJ15bnizSmY
         Fo3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796948497; x=1797553297;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3Bb4C8uqQZ0s5w7sxirLap+C+vNbQ0SoM4rzOThr+No=;
        b=hRInujIBH4/xalG2CtdBVGH8bVAb5jTarttY9F2SzC/YtZBpZkVV+Tc9TnqUjyuNNk
         y9H+if+/aZsvAnpFk9MN7PUKaPF4dRQzeyWFOTehwHO9d/cT9no9MZmzdSqH9zFP06TI
         IP5wxuHpVIPl5bV7XojxZZPznvx6Y2USZfeP1yNQfRP4Ty48tECz49KzwisDvV1Vmnlq
         0dDjgwH951jNqLaXXdxdFnZeSnrLFnoRQiuKNtplP72pA2PS23OTf1GUwuIaCQ+iFG8X
         rxpEKU5dN+E4AMIoVEQhcq3CN/+YoA7uXmtJZuvKmpkJCZ6ZB/BpFvy9t4OLPLSqPglY
         3xTw==
X-Forwarded-Encrypted: i=1; AL+hErHvAmPWtcyjVHDuAddYn6YyajcXBxo6N+qCY71/hZlIbj7HbYux9kPz+cI6RAuTrYkAN/fzjHqi5J4Vl0qbweEJ@lists.infradead.org
X-Gm-Message-State: AB4q+uGHMeaE0YNrwYfY0QOviiATidbFeq6P3/jNQY3haIimMp4KonK0
	skLban8w5V4GR8o571BOJJlVx6mhU5o1U3YsxfzynXBbWyDXUVCWAlsMFPdgLPIs444=
X-Gm-Gg: AZFdTZdpYPVWeckfi/KKOepeZ6X3j5q0imma13kwmQtW0l98W3j6pGfZEsf7sgLSxXc
	J9uoJfxlKsTP/nX2v1ioJfBCskq7DuL8otauJSq5x6fsnaJuYD6K0eO+5k4Q9hQPoCWSD355czt
	mKIYgMqrZh6gHkHGu1NcuUWi0KRsGdTz31CBNBQaKBcWPyJEG0acFtdD14IkAQJz2oBFX5VJbue
	aHCABalLDI7Ha51ZuIpBhX62pY69c1BGlk3Vy3/sm7s91QmWBiRfizjCLiyO5w4PVYJcwEeSZDa
	PV4kJAS3/vxekJjolcrlBgfwyQwM1Rck0nVnCnAuqEWeime3nwcePBTiP1h5HyW1gTCpQfd1xYi
	dOyf3Y0vNEjdJSlqfOd62tErJNI0QELrQxUWDOYvqo05GDfobyLCY7i8Sbb8VWYbtafZGoH8+j0
	yavY7HYQ18dReGNgjWxO9FD83iw60AGny+FqJ1+6wn4mkDgraeptoRIVijVaFz+69CaMSbEBjQv
	TC478HjGtvIumO69IOrcdeanEf1G3gxaMtyZduiepNrqPywXp0cu8PR7dg/CJSPK0J525Yeb6sH
	vH4o3d18pvSXs+UW/+XA+FgdVCdcyBFvY3bdTwcKbZzLZpJurKcjt9BWr4bDpNtaQsLPJGPh5JU
	mhan16Nh0Jdsclg==
X-Received: by 2002:a17:90b:4c0a:b0:3b3:ec88:72a6 with SMTP id 98e67ed59e1d1-3b8ba1c6724mr694945a91.3.1796948496844;
        Thu, 10 Dec 2026 16:21:36 -0800 (PST)
Received: from wak.c.googlers.com.com (246.21.127.34.bc.googleusercontent.com. [34.127.21.246])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d8d04d7sm3523245ad.7.2026.12.10.16.21.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 16:21:36 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Corey Minyard <corey@minyard.net>
Cc: Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	openipmi-developer@lists.sourceforge.net,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	openbmc@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 5/5] ipmi: kcs_bmc_cdev_ipmi: Refcount state across open files on remove
Date: Fri, 11 Dec 2026 00:21:35 +0000
Message-ID: <20261211002135.154006-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <axlSj8mIi4w2cTBb@mail.minyard.net>
References: <axlSj8mIi4w2cTBb@mail.minyard.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_162137_969762_DDC73C5C 
X-CRM114-Status: UNSURE (   7.61  )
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 07:07:27AM -0600, Corey Minyard wrote:
> > +			pr_err("channel=%u with too large data : %zu\n",
> > +			       channel, data_len);
>
> This should probably be rate limited.

Will switch that to pr_err_ratelimited() in v2.

