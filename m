Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 591BC606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 03:20:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PKPSP1QV;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KIdKttQj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SRysOtQ1GcCxSIip6OSH5OwlcazymNbAVcMBxFSUqS0=; b=PKPSP1QV/BhVlu
	0HGqL8WlE0vAQGfe/pYOvzJ41U79tfbZJILt4UtYAsvbQC/A2DoCVnJRGmg9dE0ge8WGTzXxDFky9
	Jr2zVI7TJBnqHoyikFAkCan8NuqXVFZc1J8dStQHguWwy6XHEDeDKUh3oZB78829ma/A/42b9SzAg
	7tgQjNBe9U0gZtf4i60lhO5aW48ef0y+hwT9ZQAiEpSIFtC2IqKKwl4SqVzEI79gyoxELGCDNJQ4N
	LdrXAfgvO3058R2RWQekzHCyYXcARgQHl0gMbEh8SO2sik2cUCUyt9g7gGmOXnpk6s53iw9Il/s1a
	Puu4Bj8TCfV32sMElNxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxNG-0000000DM5F-0IDO;
	Thu, 03 Dec 2026 03:20:46 +0000
Received: from mail-pf1-x434.google.com ([2607:f8b0:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxND-0000000DM3X-0u47
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 03:20:44 +0000
Received: by mail-pf1-x434.google.com with SMTP id d2e1a72fcca58-8a0880a46e7so327787b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 19:20:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796268042; x=1796872842; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SRysOtQ1GcCxSIip6OSH5OwlcazymNbAVcMBxFSUqS0=;
        b=KIdKttQj1JuSMPeHLZZEs/saiffV6AYuPTheXPdbdHb/UTIBPK1gxeYdhtMAQEOL4E
         KC2t3C4pgUrIrwODZLaQM4A1ug5wru36F7dGrD02w5fjLRIeZzpK0eEWZ/Ei2yfIeyLn
         njJ1d+j+FcIfLGOeJ7c2bnMKGTlr1us0G8B3kaxm05YpbAwV2rGifBVOCgmG+rh3mj7Z
         ujzWoYQkb89hhoUuzT9N41cqOv4B06gGFy5p7oo80r4lxvF4jnA1teA2HEkFmm1uUIcD
         iTrYgPK7RWHfydC6dYDily9BWHXxBts6MYSD55SWdDTmrv/tGobnIYl6s+coXS+OOO4S
         0xfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796268042; x=1796872842;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SRysOtQ1GcCxSIip6OSH5OwlcazymNbAVcMBxFSUqS0=;
        b=GIBlC/6I9rMja8W9jbCFqTN1Yr9GKXlFzbyskFo9sOF0ODHiLq//Mgxw69h48t9bmS
         +B8H2WOYea7STDihUg/iUiFTqVLynQbnO0MHHHHQeuSKAxi/+eIS0VfUZlSleK8MqcDe
         sXAmkxxrwTY8AyhtqQr8Uyt7pQ9C3Qay4ZC6QGncjxLQibBClSuP+DqQBdmQ7cXnE29G
         Hx6/RAdacoDEJPEMO5rbNS9dTmM5sVZp7gIEHqCHZJk6D8+O2ot3JUAhVu9bVL7GetpF
         LybIKUDPxbspemsOTmq0YknsAUyNm5YMqQgIttsdvdVr1xReirClQCvQRdvrqatRNh2O
         9Pkw==
X-Forwarded-Encrypted: i=1; AL+hErFr7EKxLWvg8f0USNGVxiskKfYBvk7HiyLHnSCHjn8sdOkKu6DOwzeyefpbj9XCDktIIb7cY9yShci25ksxnGqF@lists.infradead.org
X-Gm-Message-State: APuU4Z/dXMr2Tp2BbWvbiIhqPNwKhhHX+PlfkukVPGptUdp7gefXm186
	zFZ+FdrKXmEVx2F3n6e/M+HEU6XvYrxuwbL8GvZbWvrkbr6qh6F6fzlmVLiNnRr7rw==
X-Gm-Gg: AZFdTZfNswLgJ/zles8dk9a5/eKI1aAv7qB7NWco5Qobgq3CszM8JQZ1GN26W2LKH4H
	c4HpVd4YWP3+K/wvfy9rO6UkqGHgCaGMS+tUt/2o+HPVESjvQ2/F45Zo/OeWqPkOMW5Z7cLdMS6
	eywNZx8o8zbMgyG1GME77y26LffZo+u08hkfNCBeGYk8mOv41VTYC2iDIcnF7Jmv4bw3o8uELGs
	DgGui7l4w04A2FZXV9kXqlpOEZx5osdwXxUXLSCtbDxq125WTa7Ivuu+9sKU+iw+ifIKvl4hUUL
	BLD8nLcSGJqws0OiclarYvgyFBFCTncEmyMBanTWONfyAun+y6M2ICe4dr0d5amsPWC6aJf5LDW
	HlXJO2VT+KwYp7Vgxlo5kB1H8Peq5Z5b78oCBm572IipAzGiR1SSU03OzcaNFl1Mqtq0pr5OE26
	ESVR2ihXcA8Gwh2dgWgjVRZ2kForcD4+YaGFQTwCxzmO0rzoXtO3YMbv1ZJZssuQavN0nwGesg3
	bHWUXsFbA8EZBfo7X7LCPAQyvbxVu4UIOO1xBFeQIihBJuIBzGj0Xj9+P0hSLRwTJ073QFidaHT
	JRdanX8adgjYZ56qZTZGx+ga6DI7HFwD+9zGhc2qW0BiDkABgn8MR9FKTsKVniLuYJC6HQ45YRY
	xEdCSRSFJNVTi/JAyddBnEZVb7/9DVnTeNFoFgslu
X-Received: by 2002:a05:6a00:a209:b0:88b:8701:b869 with SMTP id d2e1a72fcca58-8dccbc1dc9emr507987b3a.24.1796268042158;
        Wed, 02 Dec 2026 19:20:42 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873b278f0sm22915229b3a.51.2026.12.02.19.20.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 19:20:41 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	richardcochran@gmail.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	s-vadapalli@ti.com,
	rogerq@kernel.org,
	bigeasy@linutronix.de,
	martin.kaistra@linutronix.de,
	vadim.fedorenko@linux.dev,
	r-sharma3@ti.com,
	robertcnelson@gmail.com,
	horms@kernel.org,
	nm@ti.com,
	vigneshr@ti.com,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next v3 3/3] net: ethernet: ti: am65-cpts: implement PTP_SYS_OFFSET_PRECISE
Date: Thu,  3 Dec 2026 10:20:34 +0700
Message-ID: <20261203032034.3938726-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179626594629.3146.11520970966751095781@kernel.org>
References: <023fbf9c6866eb976bb77673aca2704b5c6121e7.1796179313.git.jjc@jclark.com> <179626594629.3146.11520970966751095781@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_192043_297644_F8F1EB85 
X-CRM114-Status: GOOD (  12.73  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> [Severity: Medium]
> What happens here when the arch timer clocksource is reading the virtual
> counter with a non-zero CNTVOFF?
[ ... ]
> The commit message states the assumption:
>
>   The driver reads the GTC through the clocksource, which assumes that
>   the clocksource counter value equals the GTC count, that is a CNTVOFF
>   of 0.
>
> The code does not enforce it, though. Could getcrosststamp be withheld
> when !is_hyp_mode_available(), or the setup otherwise detected, so that
> an unsupported configuration gets -EOPNOTSUPP instead of wrong values?

is_hyp_mode_available() can't be used from a module. The other drivers
that cross-timestamp a hardware capture of the Arm counter
(dwmac-socfpga, and mlx5 and idpf on arm64) make the same assumption
without checking it. A check would belong in common code rather than in
each driver, so I would rather leave the assumption stated in the commit
message.

James

