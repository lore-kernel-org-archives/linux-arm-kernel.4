Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA550606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 01:03:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QCvtB96j;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=m9M4ptWA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KMOBbWJGm1gEqGw+VcHHIg+iiai0RIHUR76SFvrIh3Q=; b=QCvtB96jdxWWz7JREJbOcH1fYS
	gCAQVx9eUfnxxvKV8fZwYcQH/3Z9StstgCiich3q3OowXvxz+iNkKh07zQDxixq9BDZsFwKBNwxtp
	H77/42yhtS+DATPrdUaQv6LrQDtCrfSI8WuOFL6JzK5D4rT85uEC08w7hVEchbgfQpjo3s0NZ88MR
	eFfSfYTk74tFc36RjsY5YGf7og9Oq7Wdb2QmuFxXTuEG8h+tQRp0wuJvcfVMNeEumYcKNrZyEUlQQ
	xvFiXV4oqE34fcQ0bq0QYGpHwqX4akJdX9zWHIMKzCjHepntXxzoBh2ykiFbsJ77hjZvy7crdawwO
	f6nN2tWg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdztV-0000000FRPN-3eRw;
	Thu, 17 Dec 2026 01:02:53 +0000
Received: from mail-qv1-xf45.google.com ([2607:f8b0:4864:20::f45])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdztS-0000000FROk-3CgH
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 01:02:51 +0000
Received: by mail-qv1-xf45.google.com with SMTP id 6a1803df08f44-91256a7b7b3so1769656d6.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 17:02:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797469369; x=1798074169; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KMOBbWJGm1gEqGw+VcHHIg+iiai0RIHUR76SFvrIh3Q=;
        b=m9M4ptWA59lmFJB0D5/rjoZb3MHionES2u83rgh9EGXvGmFdofDdqPpiv1qjiw9og0
         5C6NTm+UNPsNfAy7ysu+gHOkCkaNxgrQ21AVQAElPZ7UeiyG7mlLvprgSBrjLNPV93ey
         eTIfzwdCnLeHMBKdmNUWpJBJ23IsmREYoI/mxWj8JVJSnM8rQbTQ2PF/FuxgkXgq+Rl5
         i3Lq76mymt0eH9c1lI2T5GQVzAYztAy9yx8ujx6fwu9kY1cecv2uecj/jgoI3Hse9v0l
         ZEymhtCINnzV+IGCTkdbu4sts0Qaui2wN+MwvSZzQ4U2g11olHpALyoydouxqYDtxUVq
         s71g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797469369; x=1798074169;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KMOBbWJGm1gEqGw+VcHHIg+iiai0RIHUR76SFvrIh3Q=;
        b=iaThV1k/GucEJGguAdJH7HoLzOEjDJW/aNst2iYxGWcABhHrtv1+mIgpyNwb0QOFNk
         /KeuLCKGKkiDkdCfzVEdkAjbB13wnGSzoey7Z+PVa4kHClh7H9N7o36VklSW02FnYaD1
         3WTLqfgK3d5c99re80uTwnw91ObaWyqMkF6qWnk1r8fWV5stRIb3GYgMQWvLDaiUrQem
         eI9yt1hOWRvBavbHSEszVvH/T8HhmNl3s/6MauFdCfjbRSe+rJ1AZyrPMR00BlSOVDf0
         Jq6JB6BNIz4/ICyaQezyr1vlrb3F+0yf8i0bUFrv8BeDjSbIC89GIaT3LQ6IMG00Ndc2
         zQOQ==
X-Forwarded-Encrypted: i=1; AL+hErGoeK8pFGPOVyhYzlonOo34a+E/Dmp2tWTxldQUJMBxUqUlsj6YakEzV+7EN0hCKh2TSQBfQhNb5dIA7y15n5uz@lists.infradead.org
X-Gm-Message-State: AB4q+uENvjnv4Wiy0HpGPbrfuQtJGxKWbjXR2fI2Wh/JbwivP+J2Y9i9
	fm75pLEnu6OjTXTio5ON2jro/q2XRLelRDq1/Bw2Nl5V8QgBJL5TwbSbXfXn6XpSIJ5zl0lyMjR
	EgFyyuJLmeg==
X-Received: from qvbke10.prod.google.com ([2002:a05:6214:300a:b0:91f:8f6:9128])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:ad4:5ae7:0:b0:921:dacb:cc31
 with SMTP id 6a1803df08f44-92453391227mr5368266d6.52.1797469368440; Wed, 16
 Dec 2026 17:02:48 -0800 (PST)
Date: Wed, 16 Dec 2026 20:02:47 -0500
In-Reply-To: <20261210-phylink-generic-pcs-v26-0-5d6de3c16e33@gmail.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210-phylink-generic-pcs-v26-0-5d6de3c16e33@gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217010247.577731-1-willemb@google.com>
Subject: Re: [PATCH net-next v26 00/15] net: pcs: Introduce support for fwnode PCS
From: Willem de Bruijn <willemb@google.com>
To: Christian Marangi <ansuelsmth@gmail.com>
Cc: Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew@lunn.ch>, 
	Heiner Kallweit <hkallweit1@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	"Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>, 
	Maxime Chevallier <maxime.chevallier@bootlin.com>, Simon Horman <horms@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Lorenzo Bianconi <lorenzo@kernel.org>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, Daniel Golle <daniel@makrotopia.org>, 
	Zhengping Zhang <zhengping.zhang@airoha.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_170250_795326_D8C8B412 
X-CRM114-Status: UNSURE (   7.01  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series does not apply cleanly to the current net-next tree.
Please rebase onto the latest net-next and resend as v27.

-- 
pw-bot: cr

