Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CD87606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 07:27:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l9GBA2/s;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ecKgAq+f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BKO2oKikH5OGmbyNOw3G2kkqazKZx2eytpm30qg/bHI=; b=l9GBA2/sW5LRho
	IXWH9Bmh7CK+LLm/q0u1reMKrPRXYpAP4ouxwvaPTEftshTj7zRvpIoHUpi3L1E1jWi2Qt4FZ9X9p
	lvBR4S9JVLLctl/6Wuomdpif9s+cUigR7I6nCASrwSCWHwkzkE00lAeMPPFNdCfGOYpuyNJGqDzI3
	3v5RphbYQee7pXszyjNB5IJBPhoVctfCBZYJ1ZFHrBXtRpcJXkD0HqwRfRysoihDcJXefAriq6n7b
	A420Ctiho+J+d4sCN1N2Zjn+YKRnHb54wy5roaYYExGWqa2UYBK108MbU1cMaBLx8uvXlBjFzbKqe
	lvmZ66rdKb5B5Zt5x1Tg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0T9-00000006Qat-0vvy;
	Mon, 14 Dec 2026 07:27:35 +0000
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0T6-00000006QZB-2OYP
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 07:27:33 +0000
Received: by mail-ej1-x629.google.com with SMTP id a640c23a62f3a-c55e785b41fso332421866b.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 23:27:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797233250; x=1797838050; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BKO2oKikH5OGmbyNOw3G2kkqazKZx2eytpm30qg/bHI=;
        b=ecKgAq+fpe2URmVfglGt6tNd07YmzWvtOLm3oir4oz33zejCZmOn+d29bYlGhvnDHF
         Nxd7PiesE/GL3AZSd57exMojCSeDyIVD0v3k+2AtWZ7+sJhQCPaaDyocStMbeLv/qT9N
         jBcPS1NuwSCkJUuk81YZ3oQ0g49nUoTVIwmJ/3ORdvI66jOEYOQb4TJ48gO4ifn6PPNN
         JQ10R2Aqn0ZlNtRWkQ3mwOET1zVOip5ZNzTQBds6QJTCp41EP0hT2RrKuc2705mhTpdV
         fvoNUCKAgtCDiRtNwS1Jt1XPJgeFQ4AfVin67MRXvAnxwCWxSYpxPS5WV6iictWBT3/K
         m/eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797233250; x=1797838050;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BKO2oKikH5OGmbyNOw3G2kkqazKZx2eytpm30qg/bHI=;
        b=tzsCrf+TWQREHk7nXoI8ll1QPtND3Si5S7KDAxxf3cKdTAUoi2zkqincyWzk20zQvI
         pEJnoyIqerfk1vsHcaGrKnVmqXJDY2cqikZnvlYUZMjVsH7Fil7q6mqdLNUPKmeuRBd/
         9McWxDSz3SPgpcxYmiGgku499OYpTUNVEa3VY0fMtS8+wHgh0rm3VAu2Meos3aGZcO7M
         Ue/3OUweJbPqrC4Ex4RNPYNJPW97+Bo8NdLSuOvhTCQi+0PBcwwJY3eS1uZmZlKQpR7f
         fz1DawLz/Pvc+LUX60JfsaEryV+VMMx8e3pr5TPudWS7JGiLqL5CERr2WSONlZJf6Z/b
         CoRw==
X-Forwarded-Encrypted: i=1; AL+hErHt9C2weiLyyK4dtxY53o2duJ37j8CDyxv3lijdi8K+CAoBBQjTKN155DfYnjluvjI9Skt/5TIy1bft8op7QJBD@lists.infradead.org
X-Gm-Message-State: AB4q+uFT1O4dNR+cTe4/PngBxALJ3uPe3fZPg7WP+19zjWZpFhoCizIi
	Z6e0eg5a9crGlevf5qEVTxrBTvZqm5DhG3PfX1r8ytGLUknwEYFoCJxZ
X-Gm-Gg: AZFdTZc3Og3XkpDK1fpNX2jkajOSPtinmblR58eM/R7ASaKfofVtbtaLh2E/8X3Ae3j
	TI0KkLqajRkiFQmKFwdZoyotQ7NA4V1Rgci8BW3XQ4+jbQ9h/MKvznQhkbaGjjHed9lOingLTdQ
	01g9UNDsImwKRobTAg0F1BYdrdTTAdbp9tyIBUdlk2gqEGWDgspgIbDnSTrAy5/NhhUHAsgj4Lw
	YPEwvSyq4p1uBCOpxLNtEqadB1xDp1MkjqCcpZ6yWOX9fN0Fy51iCz5QfuooIv/1lqeS4OOx4AY
	atTo5Zkpdki7NNtxmnyUX9k00HBd6XUTUEP4UqS2QC9D6Idc0QXKjf3vz/t6wOng6isclJCnxBp
	r2jBaaenoRnSo/UElls3G/4AHYLgNK2Wq6IdaEK4xzylp4xvYiGKdBtJwlQ0PQM0zg5+jaeemsw
	P9R2N0KfVzN0FATmItFdPtwJ3axcrjO67b1XiAQuOQ5DSXknRF14nOUrkHw9VXdfxjMK8kbULLq
	5odQZmmzjvXrPQj4UCIX/trX4Fflflx19mKmEOho7MqnNr/VvO2nugDC82L466jP8jLEmteQOGy
	q/KHN+AfJm2dQNygx6fUgHnXvw==
X-Received: by 2002:a17:907:9408:b0:c55:8b99:e60b with SMTP id a640c23a62f3a-c55eddb114dmr365688666b.48.1797233249609;
        Sun, 13 Dec 2026 23:27:29 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:bfe9:2afd:b7e0:2df])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017fe359sm145637666b.75.2026.12.13.23.27.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:27:29 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Alessio Ferri <alessio.ferri@mythread.it>
Cc: anand.gore@broadcom.com,
	arend.vanspriel@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211-dev-list.pdl@broadcom.com,
	brcm80211@lists.linux.dev,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	florian.fainelli@broadcom.com,
	johannes@sipsolutions.net,
	krzk+dt@kernel.org,
	kursad.oney@broadcom.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-wireless@vger.kernel.org,
	robh@kernel.org,
	ulfh@kernel.org,
	william.zhang@broadcom.com,
	zajec5@gmail.com
Subject: Re: [RFC PATCH 00/25] wifi: brcmax: Add driver for the BCM47622 802.11ax MAC
Date: Mon, 14 Dec 2026 08:27:21 +0100
Message-ID: <20261214072724.2754410-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213165920.492db17b@fedora>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213165920.492db17b@fedora>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_232732_630082_D05AE789 
X-CRM114-Status: GOOD (  12.89  )
X-Spam-Score: 0.6 (/)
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

Hi Alessio,

On Sun, 13 Dec 2026 16:59:20 +0100, Alessio Ferri wrote:
> if you share a mmio trace (or a mmio-like trace) from the proprietary
> wl with me plus your nvram, I can try to generate the proper
> calibration code, so it will actually works on other devices.

Thanks, this sounds very useful. Before I collect data, some questions:

- What exactly do you need in the trace? Every register write in order
  (addr, value, read or write) from wl load up to "radio up", and again
  for one channel change? Or also the PHY table and radio accesses
  (they go through indirect address/data registers)?
- How did you trace on bcm4352/4360? I guess mmiotrace on x86 with
  PCIe. Here the d11 cores are inside an ARM SoC and wl.ko is a closed
  module for a 4.1 kernel, so there is no mmiotrace. I would need to
  hook the vendor register accessors myself. If you have a tool for
  this, please tell me.
- Today I have register, PHY table and radio dumps of the running
  vendor driver after init and per channel, not a write trace. Is this
  already enough for a first step?
- Which NVRAM values do you use? I can send the WLAN related part
  (pa*, rxgains, tssi, etc.) off-list, without secrets.

And where is your code for bcm4352/4360, so I can see how you turn
the trace into calibration code?

Thanks,
Wadim

