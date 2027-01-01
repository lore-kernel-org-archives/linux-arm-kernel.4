Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4AD9606A683
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  1 Jan 2027 15:03:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Hf46p2Zm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ip4Vscif
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=impyicma80nr5iCW1F2V01jSlS5N+59B8LWFc9AXq0o=; b=Hf46p2Zmh0a6bygUchdojsjlu3
	Q6AloIoZkrnSbR2lPAQG9lfhxcdMwMpRovVOjsNoTIKgrdOZL6sbn9V3GimXYNLBN8cid8sJfzdIz
	tQRkOewkyTD3K2eqwGs0+3k1aqLDfgkhfW/PeeXNofkD31lZ9H+qrPF72KTO/qcS5ywzOhDZvIy+S
	SPSO1ExAfkND6b5Z/r1KdhRL4wXasAfYE3nyX1gp3TgBcraExrD9fiO0oQJ6TKbbhScZOcsht7Aok
	xNvw1pQ8fu/bU66oFHN97xDo2HeQ69RAIkRCcIAodLcPHsB2kU9WDBUzLhrpNRfFa23ZaPZKChiyd
	uZ1TMmeQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjeAc-00000001aE0-1Qku;
	Fri, 01 Jan 2027 15:03:54 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjeAZ-00000001aDE-32JC
	for linux-arm-kernel@lists.infradead.org;
	Fri, 01 Jan 2027 15:03:53 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bf4602d727so15341535e9.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 01 Jan 2027 07:03:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798815830; x=1799420630; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=impyicma80nr5iCW1F2V01jSlS5N+59B8LWFc9AXq0o=;
        b=ip4VscifcRbUPgpEOeo+BZuMLwHFWiT7CDNlLwH6mK9keHJmc+IMbPvd3nVlCnoyWR
         fd6DyGrmNJlsM1tr0WH8Aoet5KwmP8jvfUhnm09dMyWsisWqJKheLPiN8yfgKCC6xGgM
         Cnh1KYevanPxIDsaV8Y91ouSRZFmJj6fVulJZIFj0f2pF0WVoDAcqbjaItTktyPQz+iH
         7WplIf4kbDd77JDDZGYe0F2y6M+YzGSmQ4ExrTeih2BwIe09NocgdPetkMMmNfraZvye
         MOfotbh4XBFg64HVNa2HEP8Ix0Sa7Cspbhr9/lIR8fTIelBwsR5seJ4z184JUn/EdAW6
         EUpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798815830; x=1799420630;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=impyicma80nr5iCW1F2V01jSlS5N+59B8LWFc9AXq0o=;
        b=rw6Ubol7lvof0axMd5kJh+4Hm2knXFl65xfcLieIxeCeoRsavloBvnLzg6nL4d6lcl
         Jft+Nw9j8CDFYdxQrrUSo9GlQhAF2HqwuWmQmxqwMBl5wpCRZ6CV5yKwmVvbxfCIsber
         t5r/VMQ7bPajMTYuQlKAHUz3CvBgE23HvrtdG+1MBfM7iDyp8ujnFWlfphZTjDRq/DRX
         S5I9Go5YKsr85L1bEBb08dsYHGqEUlpkWx7jqm/1gRQCyVR9DotR/fU7xXFZF9Fim8qr
         N1AerQPfncAKo2mZktLdaD9bqvGgLWDJrBoC3Rsaw8Ys/GIOPSDCAvNu8jOPCGlGhNta
         byxw==
X-Forwarded-Encrypted: i=1; AL+hErHW3sNqj0Z+gAugBjbxUVZceYMJ1I4u+uiPNjmHnxUUCYDj7dNfwnL3i7vqgmpQuiaQCwE5Hml8fRwRm2t4V1q+@lists.infradead.org
X-Gm-Message-State: AB4q+uGQpwmXFXGYmg2ayU5Ne3kUzQWbNVeEyJ41YbgKTYfCcVXsbrkj
	km3kEHJtV2B09qwhgcESKSMc3+j6oIL/3Qgk2JH1e9DYROieuam+Te/+
X-Gm-Gg: AZFdTZckm8b3UBwba4UBm+FAYhj6+DkJQUk6by1GAMINJKC3ONoYIFTayXM7lN1n62Q
	QPet+RG/MTG4ZYdy4DRpzPbVJmTTGSYGHhXmMIEE82rAVJais67EDMI4oWxykpFLC/exYZz5qjB
	RY7fWECAle+R5EMlIu/fnW/eVqtsAj/I1CQGcKy1FAf/TVSxeU3r5H4Vr1UNoPH/0UcHQxzdRTG
	8hKP4P8tBtESsegUJzlSxTT4tOkgR1QyukALpuTXbUh79rBEdgMBapQkt6ym5n04l/yIde8RV1r
	hP2Zae3Dn9uLQ7jE5OtDXyQmgCx3dBaCsvIp4yz+rZzMLx9n4zCdyRzbzfAmtljP5bGZvItX7lp
	1WmxAaCmt11EqFRjphU4btJ+Lc3vOd0tHBfoPBz4LofC0jsKnn3RxUgZZy91dPmWEyrslkNi+M8
	MT1LdHxZ1If0SdhYUWh87IPMyvKWKnKlrOhCZogRDUf2lw8oywJXusiPbL1ytuvr520PFq1MTKE
	TqTt+iv3t+iSlNG1rvF33DZNMMyj3dKX0im6Fpfip8pgxDjPlDAEEiKQOuxiPdhrCtt9oDFP5w9
	dQHTB1BTYB7GTgqjrwigzLs8ZlBpPnESsMBlsfPhdf6CDU1zJpQ8PSpEznSOX4zr7Rf4zHMseS6
	aE5xzqw9B9oS5pqg1vPI=
X-Received: by 2002:a05:600d:82f1:b0:4bf:3937:a9e with SMTP id 5b1f17b1804b1-4bf39370c50mr222197365e9.3.1798815829555;
        Fri, 01 Jan 2027 07:03:49 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm671264415e9.0.2027.01.01.07.03.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 07:03:49 -0800 (PST)
From: =?UTF-8?q?St=C3=A9phane=20ANCELOT?= <sancelot88@gmail.com>
To: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] media: meson: vdec: ignore the IRQ while a session is torn down
Date: Fri,  1 Jan 2027 16:03:11 +0100
Message-ID: <20270101150311.1746-1-sancelot88@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
In-Reply-To: <sashiko-outbox-294737@kernel.org>
References: <sashiko-outbox-294737@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_070351_778098_D08301FC 
X-CRM114-Status: GOOD (  13.34  )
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
Cc: neil.armstrong@linaro.org, nicolas.dufresne@collabora.com, martin.blumenstingl@googlemail.com, khilman@baylibre.com, linux-staging@lists.linux.dev, christianshewitt@gmail.com, linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, doruk@0sec.ai, gregkh@linuxfoundation.org, linux-amlogic@lists.infradead.org, mchehab@kernel.org, sancelot88@gmail.com, linux-arm-kernel@lists.infradead.org, jbrunet@baylibre.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

I looked at the three points of the automatic review. I do not think any
of them needs a v3, but I will send one if a maintainer prefers.

> [Medium] synchronize_irq() called before stopping hardware IRQ

Possible in theory. To reach the next session, the IRQ would have to stay
undelivered during the whole teardown, and then while the next session loads
its firmware and starts. A second synchronize_irq() after vdec_ops->stop()
is one line, but it waits for a handler that runs or an IRQ that is active
at the chip, not for one that is only pending. It would narrow the window,
not close it. I can add it in a v3.

> [Medium] vdec_poweron() enables IRQ before setting irq_sess

The patch does not open this window. Before it, cur_sess was still NULL
there too, and vdec_isr() would have dereferenced it. The decoder also has
no bitstream at that time: esparser_queue_all_src() needs sess->lock, which
is held during start_streaming.

On 6.12.122 with my local patches, a build that logs any IRQ that comes
without a session showed none, for H.264, HEVC and VP9. MPEG-2 was not
tested.

I would rather not set irq_sess before vdec_poweron(): the handlers could
then run before codec_ops->start() has set sess->priv.

> [Low] missing release-acquire ordering on core->irq_sess

Right in theory, I have not seen any effect. smp_store_release() in
vdec_start_streaming() would be enough, as the handlers only read through
the pointer. I can add it in a v3.

This text was written with an AI assistant (Claude Code).

Stéphane

