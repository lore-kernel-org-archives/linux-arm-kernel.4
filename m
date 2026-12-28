Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30D76606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 21:18:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=knBbWLp4;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vfrII2jS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VRMrkDAp+z4/R81cFHQJ3IXlltfQLlgvlnokBGsHQJM=; b=knBbWLp4S6O6cX
	w8+HHu2vFk+tuZrfKkjfh2JdO14/CDd7l/Gw+HItek/NqyFDeyZ+8W6YP3mNdUtW1JBXxeDYsPA1O
	k641Lq7RGPsqyYcpmTMj6GJIXEJ2tMd+PIGNfVD3wlzBBRLJNC3dvBGtt0Kz99sH/u/uRlPLGMs+i
	c5P/SX8H1GkjQEPSzfiWe8zDuvIJryQ0MI0D0Wf3I6IbBGuyLJ/DoMSbLVJ5YRUjbOXLbHhtLBupG
	mxFq1mgop+tZ81BAQnmuIrYzZ+/TsNHwAxQ6Qyy5jBwG1kNidHYoFmenB8QP/rNaHS9bZOwnWTwE2
	JjCnjfSeguPA1jit5jeg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiI6c-00000002tQ5-0ScP;
	Mon, 28 Dec 2026 21:18:10 +0000
Received: from mail-wm2-x07.google.com ([2a00:1450:4864:31::7])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiI6X-00000002tOg-0Pwg
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 21:18:08 +0000
Received: by mail-wm2-x07.google.com with SMTP id 5b1f17b1804b1-4bdd39802fbso13472665e9.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 13:18:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492683; x=1799097483; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VRMrkDAp+z4/R81cFHQJ3IXlltfQLlgvlnokBGsHQJM=;
        b=vfrII2jSgWkFr2boINb0KPCjDFCssiCxLh33PracYs14wf8jOgPDgE7r6Zi26TAo+J
         MD10hd+3DZ7F8kjuA7fiW+o2mqvzLuYUQzlvDLInR5vjo4A5b9/fevceE1wh2xWAStMB
         jcnztCd/CiiDIQWtnlVHpKmulUkobGZkXHq5pRfC5t7x99R+bq7hjUwm8p31Z03VasdV
         WlZ//gVZkNpnDx8xMFQrCKXlLNr5BhgjSMYdYeRH37EIzubSm8r8yYn9+MN9Cezhi2rq
         JtvH+EiIEM/rqSyd4gv/uc3rh0/3j2uI/+Ird1a7kAdvZRzZ10NUOvS24YWzhnOiC5JN
         OXLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492683; x=1799097483;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VRMrkDAp+z4/R81cFHQJ3IXlltfQLlgvlnokBGsHQJM=;
        b=aNzUKClnM6i2PMoXTCS1BYoapksJsoIU7KiHaj66k1GFprrAUPl94/4x6+SYJaaW1N
         cvJ4ZdavpQF3fRJJnyC2uUkNz7ngatvASUXdIIQPHS8waMEBVKbxZvzSeLvYhGIy3gnA
         7KZLUamcyKoRnt2vcy8N6z9cDE25Jgiallb+9KHp37ePsVRpQWuTpR2ez2dPtr4sCT05
         xI4RjYsBz9Ws5Ty7GQfd/R0cWzI46f7r24yzaMZGEvdhicF75g0d+XtwVvPKtzsUKpqx
         LygBw3rHNxn96eWnwuIEjTm7g51l739gaEBkhzo5u3Jj4dPTmGRgi5k2SBHs9W5ny4Fj
         e/Ww==
X-Forwarded-Encrypted: i=1; AL+hErEGOSPKEzIAhgIPHUa2XpIMmFck/vNCRqfUq6w7QAAGSJwc4sgXByfY0jmQAPglKiSVlvSVhKe8RDcduHfc0+JQ@lists.infradead.org
X-Gm-Message-State: AB4q+uGlwd+IVhmgs4d7MQRJ619Dud900aVeJU5l+XYJj8xt9BAk+4H0
	8LefKWSQOWvdpsJvpOvAs2h7MYGzvmUfaHPaowIk/1TN07ddwLZs6kd+
X-Gm-Gg: AZFdTZcjYyXXFxVmD30Pjo3+F7zBgfoEQ40XEEzSr1SMiU54jGQjE4V8Q6Zy0XgnYGG
	VcScCaYc8gTX2Ctzc+H5MWlSC2blUIxn9cl/8V4QXYku36yPnLcy26qo4BgwCvuS1i57mj2Axgo
	I5W8nAwEIt1/rrz3yyldg9+C7CZOpoP5mSqhECz2utlQW/2LWUYfJAkzXfTGa3Wuuw9gDY+9pKe
	sLPdHxU387BkdsPeo0ZqJM9cGdI1pkRZXvFfRPYbiDotvDLN881vh2G3RPDiDhK+ql5wWAQJHB5
	ibEs/9v2+/rmR9YKyoNoCoFnUPpxM8YLGjfRDXuJg0zQytMY++bkh8DT9TOrH6xx7e1UEn94qj2
	WIDSv54BKWDHE3klgSwMKv3ANpErTlG1nLk4ev6zn1KgGLLlHuNGHLzAmpVlUecKrEHcdNQTFtP
	Pq8pFrI7Nn/KVUIvXcxEqHzKwz8A8RU+cKUVjo4LdHkSTR5SkvevbUav7F8COpJhszgIXN5vT2c
	Ja2kdG8Ogfizbt9Ch+suYBFxZ1Ao6cKCzg5/iA9xMQQu/LEbS6QBJW/XY1kESf+r5RwPtnLDjvl
	wvEbFlHbq9i+NFSCwuBKciVSSwqdwxJt/JCxdMdup84dGhanFFIY7IlrC3MD4pvKp18zGRf62gB
	XNxzl6r+HbE2Ipb0XQycKaNEgtyA0P7pyCs8lMQyl5UPYaXRll8fLCg==
X-Received: by 2002:a05:600c:6610:b0:4bd:c1d2:ef1c with SMTP id 5b1f17b1804b1-4bdcf8c0573mr310945735e9.32.1798492683080;
        Mon, 28 Dec 2026 13:18:03 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdd83888d2sm394346515e9.4.2026.12.28.13.18.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:18:02 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: tien.nguyenminh@embeddedlinux.blog
Cc: wilken.gottwalt@posteo.net,
	andersson@kernel.org,
	baolin.wang@linux.alibaba.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	p.zabel@pengutronix.de,
	andre.przywara@arm.com,
	bage@debian.org,
	linux-remoteproc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] hwspinlock: sun6i: Get the clock and the reset without names
Date: Mon, 28 Dec 2026 23:17:59 +0200
Message-ID: <20261228211759.467573-1-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260927025626.69614-2-tien.nguyenminh@embeddedlinux.blog>
References: <20260927025626.69614-2-tien.nguyenminh@embeddedlinux.blog>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_131807_046356_68659F44 
X-CRM114-Status: UNSURE (   9.89  )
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

this is needed and works on the Allwinner A733 too (Orange Pi 4 Pro). I had
made the same two-line change there, the patch id is identical to yours. The
node is in my local device tree, the A733 isn't described in mainline yet.

The driver probes and finds 32 locks. On each of them a lock taken through the
hwspinlock API reads back as taken and shows up in the status register, and one
taken directly in the register is refused by hwspin_trylock().

The API also takes a software lock, so for contention I used the lock register
directly: all eight cores (A55 and A76) added 1 to a shared counter 200000
times each. With the lock the total was exact, without it over 80% of the
updates were lost. I didn't test against the other processors on the chip.

Tested-by: Alexander Grec <alex092lap@gmail.com> # Orange Pi 4 Pro

Thanks,
Alexander

