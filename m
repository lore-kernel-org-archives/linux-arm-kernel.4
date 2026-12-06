Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55CB2606A321
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 16:58:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YCA+aHeS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fN+PTkuk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oNEw0D1T41IUt9womQGHSegUN7AnaRA4UV3BlbkoALY=; b=YCA+aHeS47j9Pz
	cY1QtyjEYPdiyHZVFx3fBM8OEBqolJrOKSXFl69ZkJqAJ9scuXLePvRwVu40FqY5RM6bqvkGeC93U
	zik7i9QHh+ffq3ne3mqibYmXCwxhbTLQu5zQGb4RxxCk/51o9K3RaWoTy4kIsDawBG6w5AaEYSoMh
	6ygz2FJjRQJU39ePS+hxahaa+7bzC0bKrKVDMdoB43Vz6lBycIcyZc84jlXHsRuqR9HawE2alucAv
	sWJ3pPSQcJ6Ixv/QDa6dGrzWDcSIQ6PAAiG4IAcKtqunV5qbePhPTI1ci2oyTTkl1Wh3MoZDShAMU
	/KwqRYuSz6xDt31+P+6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFYg-00000003p2O-38S8;
	Sun, 06 Dec 2026 16:57:54 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFYe-00000003p0F-1ZG2
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 16:57:54 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so26328205e9.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 08:57:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796576270; x=1797181070; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oNEw0D1T41IUt9womQGHSegUN7AnaRA4UV3BlbkoALY=;
        b=fN+PTkukW2er1gSikmc7+DuhvXbx5PdsUJDVmlIUQJpg1PNt0d3Ugh3mVj1NYz4GAa
         87cTmaSvWAauwiYr6dFRbb0Kvrzb6eRPxVoZgvszNkU0jxDxlDiqWHeDBNRGA7JV2bo+
         0e7bZowjbrZxrYCsUzFzz2prX6pJdyUd6L2BWIumcGJVUAK3Trs3OlGrU5yUDRkEVFAJ
         bp7oWAw3Ss11cUWhosr5yDF/PZd4xq/n453ZdIsantlVSgZ8jfnH2Supu8dIIbmd4Zsa
         npGJJFmslkVzaPL6mhpUtzRaN+GGeLpkCFJWaIXja9/9YVUPlxgKPX9v3kAMkcVPAbVq
         +nAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796576270; x=1797181070;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oNEw0D1T41IUt9womQGHSegUN7AnaRA4UV3BlbkoALY=;
        b=msyUes/xFdS8GUgAlp0Ntqr3RlGp8SnZMSnBJeOU0HH0Lj3ZL5HgSUzM5C1DR0hL6i
         6mftYPR74ozTCxWsjNFJJAGpRnlEGZ+ziljXhCPrcJJz5iexgte1FHOD6SbcRpA/AAXQ
         vmz6pmQ1yE/wxxe7KpI0xeuNJ66RV//uO4Y3xWwxvYf7AFlLK9brsmCKLgvXMrfOCJm6
         w+G5dezlk3OWy+E1fDRnwnN7Rgis9JlkkPnOEL4TQuCfl3jdC9nApipvt270HINu70YT
         GaXpT6UQ9qLZS2jqb2hxFbDJV+6ldBS//JHsWiXREd76dh9lXm+FG6x0nmQewBX801rI
         KcxA==
X-Forwarded-Encrypted: i=1; AL+hErEQfllUdJ4NTcectzMNlCz1TkkQ5tybisK5rmOY/vplhTOzQ12dO7HHu849oR+RW3d8eXlkkzJpVPFu1kUdNU8i@lists.infradead.org
X-Gm-Message-State: APuU4Z8Vd0JJ6OY1UlFnxqnaXgSsGIWdldGfrZbfRH9htsJZtPIpIoVj
	FKfLHzXH2Kii9vIAyKzZTXnD1tGbFvWJ7KKssPS+eiKncW4ZQgBnIk35
X-Gm-Gg: AZFdTZdnLq5GGPC/gJq5VaQR7I85bYIFVeGp46bs0C7+UKyz78GxEIZFBIHqh//494l
	40cKLG/QxDUEqjdULNv/ffjk4my9TkqkNzgq/mq4NWseT3T59b/e2J/XxHyZQNvq7OVWlCP6Lwh
	FyD7Ehl5jZ4ZWEP2Pl1vsAJFeSK/5lgy+agIjju168Bi61TUBikV0oZGfTHInHjqAPGyYrVR3Go
	Ev4RDNnjNWpd0jc+mhrvewhGoXQFjx0dbMul1HSIZgflqgEelvZVWkjtMoe4P6qwzOzHJ7PC3jp
	1ZvCWbki9eAiUuGyZqWUXsYoJ3WoCV493u8Uiv0J97Ow10Y5KuE9+TLUKEzYhzWXFJ+M4VBd1qi
	IMG1FgdYGG+EcKvZhmMCv2hSw0Oxg8mV2juo3MubkBt0RTIWFvwVW41HgnmfzeRZ/FW41N3Q7hq
	ds0xXj2V6l8IrcowE2fsB6ow6Ks0RgRtibDQ3z3TjGAFykuOxL+1QyAnVgKXOqdKx+wSPFEMupK
	7eznikymtAnlKBPe92jB478DEjtmJ9kvmCy8jr4MYJ3m7Tcqx6tXf3yND2s5cVGyltgrsGdHsK6
	j6FmFseDLxlXKMzzak/u1jnVhR/VEx1EVLAlYhIPux/LcAQxLr5WKe+pyyZmkCP5PeWCpOILSQ=
	=
X-Received: by 2002:a05:600c:1d8e:b0:4bb:6687:5386 with SMTP id 5b1f17b1804b1-4bbeb89ba77mr165361865e9.19.1796576270452;
        Sun, 06 Dec 2026 08:57:50 -0800 (PST)
Received: from localhost (ip-084-119-181-099.um24.pools.vodafone-ip.de. [84.119.181.99])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8aadsm18472648f8f.18.2026.12.06.08.57.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:57:50 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?utf-8?b?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Russell King <linux@armlinux.org.uk>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH net-next 0/2] Add Broadcom BCMBCA SYSTEMPORT driver
Date: Sun,  6 Dec 2026 17:57:44 +0100
Message-ID: <20261206165745.71153-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <5d62463a-0a8e-497c-92d1-12b8d513c110@broadcom.com>
References: <20261204143652.386911-1-wafgo01@gmail.com> <5d62463a-0a8e-497c-92d1-12b8d513c110@broadcom.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_085753_095966_3D0CA5D4 
X-CRM114-Status: GOOD (  16.45  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Florian,

On 12/4/26 19:22, Florian Fainelli wrote:
> A separate driver makes sense here, bcmsysport.c is an older version of
> the block which does not have all of the features and the register
> layout is different. We could consider creating a sort of UniMAC library
> at some point to serve all of our drivers: genet, bcmsysport, asp2,
> bcm4908_enet, and bcmbca_sysport.

Thanks. A common UniMAC library sounds good, I can help with it when
this driver is in.

> Are you going to add support for the Archer data path as well?

Not in this series. I would like to look at it later, but I cannot
promise it now. The Archer parts (classifier, SPE, TM) are only binary
objects in the GPL sources, so I would need to reverse engineer them.
I think upstream this would be nf_flowtable offload like mtk_ppe, and
that makes sense only after the LAN switch (BCM53134) works. This is my
next step.

If there is some documentation for the classifier and SPE that Broadcom
can share, this would help a lot.

Thanks,
Wadim

